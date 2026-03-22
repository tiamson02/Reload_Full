CWeapon = {
  Model = "DRG",
  Pos = Vector:New(0, 0, 0),
  Ang = Vector:New(0, 0, 0),
  WidescreenPos = Vector:New(0, 0, 0),
  WidescreenAng = Vector:New(0, 0, 0),
  _curPos = Vector:New(0, 0, 0),
  _curAng = Vector:New(0, 0, 0),
  DefaultAnims = true,
  Scale = 1,
  ShotTimeOut = -1,
  Animation = "",
  ObjOwner = nil,
  Type = 0,
  _ActionState = "Idle",
  _CurAnimLength = 0,
  _CurAnimTime = 0,
  _LastAnimTime = -1,
  _Class = "CWeapon",
  _fire = false,
  _altfire = false,
  FireCount = 0,
  AltFireCount = 0,
  ComboFireCount = 0,
  randomIdleNum = 1,
  BoneDelay = "",
  DelaySetX = "Z",
  DelaySetY = "Y",
  DelayXInvert = 1,
  DelayYInvert = 1,
  DelayStrenght = 350,
  upAngleWhenShot = 0.08,
  backTimeAfterShot = 0.6,
  maxHorizontalDisplace = 0.01,
  UpTimeAfterShot = 0,
  NeedReload = false
}
Inherit(CWeapon, CObject)

function CWeapon:RestoreFromSave()
  self._CurAnimLength = MDL.GetAnimLength(self._Entity, self._CurAnimIndex)
  self._lastTime = nil
end

function CWeapon:Delete()
  if self.OnReleaseEntity then
    self:OnReleaseEntity()
  end
  ENTITY.Release(self._Entity)
  self._Entity = nil
end

function CWeapon:ForceAnim(anim, loop, speed, bt)
  self.Animation = ""
  self:SetAnim(anim, loop, speed, bt)
end

function CWeapon:GetSubClass()
  if Game.GMode ~= GModes.SingleGame then
    return self.s_MPSubClass
  end
  return self.s_SubClass
end

function CWeapon:SetAnim(anim, loop, speed, blendtime)
  if anim == self.Animation then
    return
  end
  Game:Print(anim)
  self._CurAnimEvents = self._AnimEVENTS[anim]
  local s = self:GetSubClass()
  if s and s.Animations and s.Animations[anim] then
    if not speed and s.Animations[anim][1] then
      speed = s.Animations[anim][1]
    end
    if not blendtime and self.s_SubClass.Animations[anim][1] then
      blendtime = s.Animations[anim][2]
    end
  end
  speed = speed or 1
  blendtime = blendtime or 0.5
  speed = speed / Game.ReloadSpeedFactor
  if anim == "idle" or anim == "walk" then
    speed = speed * Game.ReloadSpeedFactor
  end
  self.Animation = anim
  self._CurAnimIndex = MDL.SetAnim(self._Entity, anim, loop, speed, blendtime)
  self._CurAnimLength = MDL.GetAnimLength(self._Entity, self._CurAnimIndex)
  self._LastAnimTime = 0
  self._LastCheckedEvent = 1
end

function CWeapon:Apply(old)
  if not old or old.Model ~= self.Model then
    ENTITY.Release(self._Entity)
    self._Entity = ENTITY.Create(ETypes.Model, self.Model, "", self.Scale * 0.1, true)
    ENTITY.EnableGunPass(self._Entity, true)
    if self.OnCreateEntity then
      self:OnCreateEntity(self._Entity)
    end
    ENTITY.EnableDraw(self._Entity, Cfg.ViewWeaponModel)
    self:LoadHUDData()
    self.FireCount = 0
    self.AltFireCount = 0
    self.ComboFireCount = 0
  end
  self._AnimEVENTS = {}
  if self:GetSubClass().Animations then
    for i, v in self:GetSubClass().Animations, nil do
      self._AnimEVENTS[i] = {}
      if v[3] then
        for ii, vv in v[3], nil do
          table.insert(self._AnimEVENTS[i], vv)
        end
      end
    end
  end
  
  function c(a, b)
    if a[1] < b[1] then
      return true
    else
      return false
    end
  end
  
  for i, v in self._AnimEVENTS, nil do
    table.sort(v, c)
  end
  c = nil
end

function CWeapon:OnSelectWeapon()
end

function CWeapon:OnChangeWeapon()
end

function CWeapon:HitTest(target)
end

function CWeapon:LoadHUDData()
end

function CWeapon:DrawHUD(delta)
end

function CWeapon:InterpretAction()
  if self.ObjOwner._died then
    return
  end
  local entity = self.ObjOwner._Entity
  local specialfire = false
  if self._altfire and ENTITY.PO_IsActionState(entity, Actions.Fire) and not self.ObjOwner._SwitchToWeapon and self.ObjOwner._CurWeaponIndex == 2 then
    specialfire = true
    self._altfire = false
  end
  if self._altfire and ENTITY.PO_IsActionState(entity, Actions.Fire) and not self.ObjOwner._SwitchToWeapon and self.ObjOwner._CurWeaponIndex == 3 and self.ObjOwner.HasWeaponModifier then
    specialfire = true
    self._altfire = false
  end
  if not WEAPON_PREDICTION and self.ComboCheck then
    self:ComboCheck()
  end
  if specialfire or self.ShotTimeOut * Game.ReloadSpeedFactor < 0 then
    if not ENTITY.PO_IsActionState(entity, Actions.Fire) and self._fire then
      local oldstate = self._ActionState
      self._ActionState = "Idle"
      self._fire = false
      self.Holdfiremode = false
      if not WEAPON_PREDICTION and self.OnFinishFire then
        self:OnFinishFire(oldstate)
      end
    end
    if not ENTITY.PO_IsActionState(entity, Actions.AltFire) and self._altfire then
      local oldstate = self._ActionState
      self._ActionState = "Idle"
      self._altfire = false
      self.Holdfiremode = false
      if not WEAPON_PREDICTION and self.OnFinishAltFire then
        self:OnFinishAltFire(oldstate)
      end
    end
    if self._combo and (not ENTITY.PO_IsActionState(entity, Actions.Fire) or not ENTITY.PO_IsActionState(entity, Actions.AltFire)) then
      self._ActionState = "Idle"
      self._combo = false
    end
    if (specialfire or self._ActionState == "Idle" or self._ActionState == "End") and not self.ObjOwner._jammed then
      if not specialfire and ENTITY.PO_IsActionState(entity, Actions.ComboFire) then
        local of = self._combo
        self._ActionState = "Combo"
        if not WEAPON_PREDICTION then
          self._combo = self:Combo(not of)
        end
        if self._combo then
          self.ComboFireCount = self.ComboFireCount + 1
        end
        return
      end
      if ENTITY.PO_IsActionState(entity, Actions.Fire) then
        local of = self._fire
        self._fire = true
        if WEAPON_PREDICTION then
          if self.Client_FirePrediction then
            self:Client_FirePrediction(not of)
          end
        else
          self._ActionState = "Fire"
          self:Fire(not of)
        end
        self.FireCount = self.FireCount + 1
        return
      end
      if not specialfire and ENTITY.PO_IsActionState(entity, Actions.AltFire) then
        local of = self._altfire
        self._altfire = true
        if WEAPON_PREDICTION then
          if self.Client_AltFirePrediction then
            self:Client_AltFirePrediction(not of)
          end
        else
          self._ActionState = "AltFire"
          self:AltFire(not of)
        end
        self.AltFireCount = self.AltFireCount + 1
        return
      end
    end
  end
end

function CWeapon:ClientTick(delta)
  if self.OnClientTick then
    self:OnClientTick(delta)
  end
end

function CWeapon:Update()
  local curAnimTime = MDL.GetAnimTime(self._Entity, self._CurAnimIndex)
  if self._CurAnimEvents and self.ObjOwner == Player and self._CurAnimEvents[self._LastCheckedEvent] then
    local ev = self._CurAnimEvents[self._LastCheckedEvent]
    if curAnimTime >= ev[1] then
      self[ev[2]](self, ev[3], ev[4], ev[5], ev[6], ev[7], ev[8], ev[9], ev[10], ev[11], ev[12], ev[13], ev[14], ev[15], ev[16], ev[17], ev[18], ev[19])
      self._LastCheckedEvent = self._LastCheckedEvent + 1
      self:Update()
      return
    end
  end
  if self.OnUpdate then
    self:OnUpdate()
  end
end

function CWeapon:Combo()
  self._ActionState = "Idle"
  self._combo = false
  return false
end

function CWeapon:Reload()
end

function CWeapon:Tick(delta)
  local tm = INP.GetTime()
  if not self._lastTime then
    self._lastTime = tm
  end
  self.ShotTimeOut = self.ShotTimeOut - (tm - self._lastTime) * 30 / Game.ReloadSpeedFactor
  self._lastTime = tm
  if self.ShotTimeOut < -1 and self._ActionState == "Idle" then
    self._pfx = nil
    if self.DefaultAnims == true then
      if self.ObjOwner._Walking then
        self:SetAnim("walk")
      elseif self.SecondaryIdle then
        if not self._Idledelay or self.Animation ~= "idle" and self.Animation ~= "idle1" and self.Animation ~= "idle2" then
          self._Idledelay = 4
          self._isanim = "idle"
          self:SetAnim(self._isanim)
        end
        if self._AnimEnded then
          self._AnimEnded = false
          self._Idledelay = self._Idledelay - 1
          if 1 > self._Idledelay then
            if self._isanim == "idle" then
              self._isanim = "idle" .. math.random(1, self.randomIdleNum)
              self._Idledelay = 1
            elseif self._isanim == "idle1" or self._isanim == "idle2" then
              self._isanim = "idle"
              self._Idledelay = 4
            end
          end
          self:ForceAnim(self._isanim, false)
        end
      else
        self:SetAnim("idle")
      end
    end
  end
  if self.ShotTimeOut < 0 then
    self.ShotTimeOut = -2
  end
  WeaponDelay:Tick(delta)
  if self.OnFinishAnim then
    self._CurAnimTime = MDL.GetAnimTime(self._Entity, self._CurAnimIndex)
    if (self._CurAnimTime < self._LastAnimTime or self._CurAnimTime == self._CurAnimLength) and self._CurAnimTime ~= self._LastAnimTime then
      self:OnFinishAnim(self.Animation)
      self._AnimEnded = true
    end
    self._LastAnimTime = self._CurAnimTime
  end
  if self._fired then
    self._fired = false
    self._moveDownTime = 0
    self._moveDownAmount = 0
    self._moveUpTime = 0
    self._moveUpAmount = 0
    self._ts = 0
  end
  if self._moveUpTime and 0 <= self._moveUpTime then
    local ax, ay = self.ObjOwner.RawRotation.X, self.ObjOwner.RawRotation.Y
    self._moveUpTime = self._moveUpTime + delta
    local percet = self._moveUpTime / self.UpTimeAfterShot
    if 1 < percet then
      percet = 1
      self._moveUpTime = nil
    end
    local shift = percet * math.deg(self.upAngleWhenShot) - self._moveUpAmount
    self._moveUpAmount = self._moveUpAmount + shift
    ay = ay - shift
    if self._RandomShift then
      if self._RandomShift == 1 then
        ax = ax + shift / 5
      else
        ax = ax - shift / 5
      end
    end
    self.ObjOwner.RawRotation:Set(ax, ay, 0)
  end
  if not self._moveUpTime and self._moveDownTime and 0 <= self._moveDownTime then
    local ax, ay = self.ObjOwner.RawRotation.X, self.ObjOwner.RawRotation.Y
    self._moveDownTime = self._moveDownTime + delta
    local percet = self._moveDownTime / self.backTimeAfterShot
    if 1 < percet then
      percet = 1
      self._moveDownTime = nil
    end
    local shift = percet * math.deg(self.upAngleWhenShot) - self._moveDownAmount
    self._moveDownAmount = self._moveDownAmount + shift
    ay = ay + shift
    if self._RandomShift then
      if self._RandomShift == 1 then
        ax = ax - shift / 5
      else
        ax = ax + shift / 5
      end
    end
    self.ObjOwner.RawRotation:Set(ax, ay, 0)
  end
  if self.OnTick then
    self:OnTick(delta)
  end
end

function CWeapon:CamUpWhenShoot()
  if Cfg.NoWeaponRecoil then
    return
  end
  local TupAngleWhenShot = self.upAngleWhenShot
  local TmaxHorizontalDisplace = self.maxHorizontalDisplace
  TmaxHorizontalDisplace = TmaxHorizontalDisplace or self.maxHorizontalDisplace
  local ax, ay = self.ObjOwner.RawRotation.X, self.ObjOwner.RawRotation.Y
  local ax = ax + math.deg(FRand(-TmaxHorizontalDisplace, TmaxHorizontalDisplace))
  self._fired = true
end

function CWeapon:GetTopPos()
  local cx, cy, cz = CAM.GetPos()
  local fx, fy, fz = CAM.GetForwardVector()
  local rx, ry, rz = CAM.GetRightVector()
  local ux, uy, uz = CAM.GetUpVector()
  local x = cx + fx * 0.22 + rx * 0.034 + ux * -0.05
  local y = cy + fy * 0.22 + ry * 0.034 + uy * -0.05
  local z = cz + fz * 0.22 + rz * 0.034 + uz * -0.05
  return x, y, z
end

function CWeapon:PositionParticle(pfx, pe)
  if 1 == 1 then
    return
  end
  if pfx then
    local x, y, z
    if pe == Player._Entity then
      x, y, z = self:GetTopPos()
    else
      x, y, z = BindPoint(pe, -0.03, 1.45, 0.15)
    end
    ENTITY.SetPosition(pfx, x, y, z)
    ENTITY.SetRotationCAM(pfx, 0.15, 0, 0.15)
  end
end

GX = 0.39
GY = -0.49
GZ = -1.2
GAX = 0
GAY = -1.57
GAZ = -0.03

function CWeapon:ClientTick2(delta)
  local back = 0
  if Cfg.FOV > 90 then
    back = -(Cfg.FOV - 90) / 150
  end
  local wShift = 0
  self._curPos = self.WidescreenPos
  self._curAng = self.WidescreenAng
  if Cfg.Resolution == "1280X720" or Cfg.Resolution == "1360X768" or Cfg.Resolution == "1366X768" or Cfg.Resolution == "1920X1200" then
    wShift = -0.025
  elseif Cfg.Resolution == "1280X800" or Cfg.Resolution == "1440X900" then
    wShift = 0.012
  elseif Cfg.Resolution == "1280X960" or Cfg.Resolution == "1280X1024" or Cfg.Resolution == "1600X1200" then
    wShift = 0.03
    self._curPos = self.Pos
    self._curAng = self.Ang
  elseif Cfg.Resolution == "1600X900" or Cfg.Resolution == "1920X1080" or Cfg.Resolution == "2560X1440" or Cfg.Resolution == "2715X1527" or Cfg.Resolution == "3840X2160" then
    wShift = -0.03
  elseif Cfg.Resolution == "1600X1024" or Cfg.Resolution == "1680X1050" then
    wShift = 0.03
  elseif Cfg.Resolution == "3440X1440" then
    wShift = -0.15
  else
    self._curPos = self.Pos
    self._curAng = self.Ang
  end
  ENTITY.SetPosAndRotRelativeToCamera(self._Entity, self._curPos.X, self._curPos.Y, self._curPos.Z + wShift - back, self._curAng.X, self._curAng.Y, self._curAng.Z)
  local DRotX1, DRotX2, DRotX3 = CWeapon:DelaySet(self.DelaySetX, WeaponDelay.DelayX / self.DelayStrenght * self.DelayXInvert)
  local DRotY1, DRotY2, DRotY3 = CWeapon:DelaySet(self.DelaySetY, WeaponDelay.DelayY / self.DelayStrenght * self.DelayYInvert)
  if self.BoneDelay ~= "" then
    MDL.ApplyJointRotation(self._Entity, MDL.GetJointIndex(self._Entity, self.BoneDelay), DRotX1 + DRotY1, DRotX2 + DRotY2, -DRotX3 + DRotY3)
  end
  if self.OnTick2 then
    self:OnTick2(delta)
  end
end

function CWeapon:DelaySet(set, item)
  local DRotX1, DRotX2, DRotX3 = 0, 0, 0
  if set == "X" then
    DRotX1 = item
  elseif set == "Y" then
    DRotX2 = item
  elseif set == "Z" then
    DRotX3 = item
  end
  return DRotX1, DRotX2, DRotX3
end

MuzzleFlash = Clone(CProcess)
MuzzleFlash.Pos = Vector:New(0, 0, 0)
MuzzleFlash.TimeOut = 0.14
MuzzleFlash._Joint = -1
MuzzleFlash._Obj = -1

function MuzzleFlash:Init(obj, jointname, ox, oy, oz, size)
  self._Joint = MDL.GetJointIndex(obj._Entity, jointname)
  self.Pos = Vector:New(ox, oy, oz)
  size = size or 1
  self.Size = size
  self._Obj = obj
end

function MuzzleFlash:Render(delta)
  self.TimeOut = self.TimeOut - delta
  if self.TimeOut < 0 then
    GObjects:ToKill(self)
  else
    local x, y, z = MDL.TransformPointByJoint(self._Obj._Entity, self._Joint, self.Pos.X, self.Pos.Y, self.Pos.Z)
    local tex = "Items/" .. math.random(1, 3)
    if self._tex then
      tex = self._tex .. "_0" .. math.random(0, 4)
    end
    local rot = FRand(0, 6.28)
    if self._rot then
      rot = self._rot
    end
    R3D.DrawSprite(x, y, z, FRand(0.6, 0.6) * self.Size, rot, Color:New(150, 150, 150, 255):Compose(), tex)
  end
end

function CWeapon:MuzzleFlash(jointname, ox, oy, oz, size, tex, rot)
  if Cfg.ViewWeaponModel == false then
    return
  end
  local p = GObjects:Add(TempObjName(), Clone(MuzzleFlash))
  p._tex = tex
  p._rot = rot
  p:Init(self, jointname, ox, oy, oz, size)
end

function CWeapon:ClientRender(delta)
  if not self._Entity or Game.IsDemon or INP.Key(Keys.E) ~= 2 then
  end
end

function CWeapon:MeshVisibility(name, var)
  if not name then
    return
  end
  if type(name) == "table" then
    for i, v in name, nil do
      MDL.SetMeshVisibility(self._Entity, v, var)
    end
  else
    MDL.SetMeshVisibility(self._Entity, name, var)
  end
end
