if Game:GetProfile().AllowWS_MiniGunRL and Cfg.WeaponSkin_MiniGunRL == "PKHD" then
  o.Model = "CRLHD"
else
  o.Model = "CRL"
end

function MiniGunRL:OnReleaseEntity()
  if self._sndRotor then
    SOUND2D.Delete(self._sndRotor)
    SOUND2D.Delete(self._sndRotor2)
  end
  ENTITY.Release(self._smokepfx)
end

function MiniGunRL:OnSelectWeapon()
  if self.Holdfiremode == true then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  self.Breakanim = false
end

function MiniGunRL:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function MiniGunRL:OnCreateEntity()
  self:ReloadTextures()
  self._sndRotor = SOUND2D.Create(self:GetSndInfo("rotor_loop", true))
  self._sndRotor2 = SOUND2D.Create(self:GetSndInfo("rotor_loop2", true))
  self._lastfirestart = 0
  if not self.RocketsInGun then
    self.RocketsInGun = 1
  end
end

function MiniGunRL:OnPrecache()
  CloneTemplate("MiniGunRL.CWeapon"):LoadHUDData()
  Cache:PrecacheParticleFX("hainrl_fx")
  Cache:PrecacheParticleFX("HaingunHitWall")
  Cache:PrecacheParticleFX("HaingunHitWater")
  Cache:PrecacheItem("TrapMine.CItem")
  Cache:PrecacheItem("KamykWybuchRakieta.CItem")
  Cache:PrecacheItem("Rocket.CItem")
  Cache:PrecacheItem("Gew98_shell.CItem")
  Cache:PrecacheDecal("bullethole")
end

function MiniGunRL:ReloadTextures()
  if not self._Entity then
    return
  end
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function MiniGunRL:LoadHUDData()
  self._matTrapmineIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_upgr_Trapmine", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcomboIcon = MATERIAL.Create("HUD/hud_multi/Main/eskulap", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matupgr_x2rocket_Icon = MATERIAL.Create("HUD/Weapons/Weapon_icons/i_upgr_rocket_x2", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matupgr_x3rocket_Icon = MATERIAL.Create("HUD/Weapons/Weapon_icons/i_upgr_rocket_x3", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
end

function MiniGunRL:MuzzleFlashFX(mode)
  if not self._LightName or getfenv()[self._LightName] == nil then
    local light = light
    if mode == 1 then
      light = AddAction({
        {
          "Light:PX,PY+2.3,PZ,200,200,150, 5, 8 , 1, 0,0.065,0"
        }
      })
      self:MuzzleFlash("joint4", 0, 0, 0, 0.35)
    elseif mode == 2 then
      light = AddAction({
        {
          "Light:PX,PY+2.3,PZ,255,255,215, 5, 8 , 2, 0,0,0.2"
        }
      })
      self:MuzzleFlash("joint4", 0, 0, 0, 0.35)
      self:MuzzleFlash("joint4", 0, 0, -0.3, 0.4)
      self:MuzzleFlash("joint4", 0, 0, -0.6, 0.7)
    elseif mode == 3 then
      light = AddAction({
        {
          "Light:PX,PY+2.3,PZ,200,200,150, 5, 8 , 1, 0,0.065,0"
        }
      })
      self:MuzzleFlash("joint4", 0, 0, 0, 0.35)
      self:MuzzleFlash("joint4", 0.1, 0.2, -0.3, 0.55)
      self:MuzzleFlash("joint4", 0.1, -0.2, -0.3, 0.55)
      self:MuzzleFlash("joint4", -0.1, -0.2, -0.3, 0.55)
    end
    self._LightName = light._Name
  end
end

function MiniGunRL:OnChangeWeapon()
  self._ActionState = "Idle"
  self._altfire = false
  SOUND2D.Stop(self._sndRotor)
  SOUND2D.Stop(self._sndRotor2)
end

function MiniGunRL:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  local rocketicon = Hud._matRocketIcon
  local rpos = 0
  if self.RocketsInGun == 2 then
    rocketicon = self._matupgr_x2rocket_Icon
    rpos = 2
  elseif self.RocketsInGun == 3 then
    rocketicon = self._matupgr_x3rocket_Icon
    rpos = 2
  end
  if not INP.IsFireSwitched() and (Game.SwitchFire[4] or not Cfg.SwitchFire[4]) and (Cfg.SwitchFire[4] or not Game.SwitchFire[4]) then
    Hud:Quad(rocketicon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 24 - rpos - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matMinigunIcon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 68 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Grenades), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.MiniGun), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.MiniGun)
  else
    Hud:Quad(Hud._matMinigunIcon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 24 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(rocketicon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 70 - rpos - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.MiniGun), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.MiniGun)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Grenades), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
  end
  Hud:Quad(self._matcomboIcon, (1024 - 140 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 35 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
  if Game:GetProfile().WeaponUpg_CRL_HeavyEquipment then
    Hud:Quad(self._matTrapmineIcon, (1024 - 160 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * -10 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.3, false)
    Hud:DrawDigitsText((1024 - 120 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * -10 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%01d", Player.Ammo.TrapMine), -3), 0.65 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.TrapMine)
  end
end

function MiniGunRL:AltFire()
  if self.ObjOwner.Ammo.MiniGun > 0 then
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 15, 30, self.ObjOwner)
    self.StartAltFireFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.MiniGun)
  else
    local s = self:GetSubClass()
    self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
    self.ShotTimeOut = s.AltFireTimeout * 5
    self._ActionState = "Idle"
    self._altfire = false
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function MiniGunRL:StartAltFireFX(pe, ammo)
  local player = EntityToObject[pe]
  if not player then
    return
  end
  local s = Templates["MiniGunRL.CWeapon"]:GetSubClass()
  player.Ammo.MiniGun = ammo
  local cw = player:GetCurWeapon()
  cw._ShotInterval = 0
  cw.ShotTimeOut = s.AltFireTimeout * (s.MinBurst - 1)
  QuadSound(pe)
  if player == Player then
    SOUND2D.SetLoopCount(cw._sndRotor, 0)
    SOUND2D.SetLoopCount(cw._sndRotor2, 0)
    SOUND2D.Play(cw._sndRotor)
    SOUND2D.Play(cw._sndRotor2)
    cw:SetAnim("cshot", true)
    cw._ActionState = "AltFire"
  end
end

Network:RegisterMethod("MiniGunRL.StartAltFireFX", NCallOn.ServerAndSingleClient, NMode.Reliable, "eu")

function MiniGunRL:OnFinishAltFire()
  self.FinishAltFireFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.MiniGun)
end

function MiniGunRL:FinishAltFireFX(pe, ammo)
  local player = EntityToObject[pe]
  if not player then
    return
  end
  player.Ammo.MiniGun = ammo
  local cw = player:GetCurWeapon()
  local s = Templates["MiniGunRL.CWeapon"]:GetSubClass()
  cw._ActionState = "Idle"
  cw._altfire = false
  if player == Player then
    Game.MNGCounter = 0
    cw:SetAnim("endshot", false)
    cw._ActionState = "End"
    cw._altfire = false
    SOUND2D.Stop(cw._sndRotor2)
    SOUND2D.SetLoopCount(cw._sndRotor, 1)
    cw:SndEnt("rotor_stop", pe)
  end
end

Network:RegisterMethod("MiniGunRL.FinishAltFireFX", NCallOn.ServerAndSingleClient, NMode.Reliable, "eu")

function MiniGunRL:Client_FirePrediction(first)
  if first and self.ObjOwner.Ammo.Grenades > 0 then
    RawCallMethod(self.FireSFX, self.ObjOwner._Entity, nil)
    self.AfterPrediction = true
    Game:Print("Fire - prediction")
  end
end

function MiniGunRL:OnFinishFire()
  self.Holdfiremode = false
end

function MiniGunRL:Fire()
  local s = self:GetSubClass()
  if (self.ObjOwner.Ammo.Grenades > 0 or self.ObjOwner.Ammo.Grenades == 0 and self.RocketsInGun > 1) and not self.ObjOwner._jammed then
    if Player then
      Player.ExplosiveFired = true
    end
    Game:UpdateWeaponCounter(self)
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rv = self.ObjOwner.RightVector
    local rmod = -0.15
    x = x - rv.X * rmod
    y = y - rv.Y * rmod
    z = z - rv.Z * rmod
    local b = self.ObjOwner:Trace(0.2)
    if not b then
      x, y, z = x + fv.X * 1, y + fv.Y * 1 - 0.15, z + fv.Z * 1
    end
    local speed = s.RocketSpeed
    if self.RocketsInGun > 1 then
      speed = speed * 1.2
    end
    if self.ObjOwner.HasWeaponModifier then
      speed = speed * 1.5
    end
    if self.ObjOwner.Ammo.Grenades == 0 and self.RocketsInGun > 1 then
      self.RocketsInGun = self.RocketsInGun - 1
    end
    local sheaf = {0}
    if self.RocketsInGun == 2 then
      sheaf = {-4, 4}
    elseif self.RocketsInGun == 3 then
      sheaf = {
        -5,
        0,
        5
      }
    end
    local i = 1
    while sheaf[i] do
      local angleDiff = sheaf[i] * math.pi / 180
      local obj = GObjects:Add(TempObjName(), CloneTemplate("Rocket.CItem"))
      obj.Pos:Set(x, y, z)
      obj.Rot:FromEulerZYX(1.57 - fv.Y, -orientation + 1.57 - angleDiff, 0)
      obj:Apply()
      obj.ObjOwner = self.ObjOwner
      local forward = math.sqrt(fv.X * fv.X + fv.Z * fv.Z)
      local v = Vector:New(0, 0, 1)
      v:Rotate(0, angleDiff, 0)
      v:Rotate(-math.atan2(fv.Y, forward), orientation, 0)
      v:Normalize()
      ENTITY.SetVelocity(obj._Entity, v.X * speed, v.Y * speed, v.Z * speed)
      ENTITY.PO_EnableGravity(obj._Entity, false)
      obj.ExplosionStrength = s.RocketExplosionStrength
      obj.ExplosionRange = s.RocketExplosionRange
      obj.Damage = s.RocketDamage
      if self.RocketsInGun > 1 then
        math.floor(obj.Damage * 0.9)
        obj._altFX = true
      end
      if self.ObjOwner.HasQuad then
        obj.Damage = math.floor(obj.Damage * 4)
      end
      i = i + 1
    end
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 30, self.ObjOwner)
    self.FireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 1)
    self.ShotTimeOut = 2
  end
end

function MiniGunRL:FireSFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["MiniGunRL.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  local fx = true
  local cw = player:GetCurWeapon()
  if player then
    if WEAPON_PREDICTION or Game.NoAmmoLoss or cw.ObjOwner.Ammo.Grenades == 0 then
    else
      player.Ammo.Grenades = player.Ammo.Grenades - 1
    end
    cw.Holdfiremode = true
    cw._ActionState = "Idle"
    local timeout = s.FireTimeout
    if 1 < cw.RocketsInGun then
      timeout = s.SpreadFireTimeout
    end
    cw.ShotTimeOut = timeout
    if cw.AfterPrediction then
      fx = false
      cw.AfterPrediction = false
    end
    Game._EarthQuakeProc:Add(x, y, z, 15, 4, s.ShotCamMove, s.ShotCamRotate, false)
    if fx and player == Player then
      if Cfg.ViewWeaponModel then
        local fx = AddPFX("Ai_Shotgun_FX", 0.4)
        ENTITY.RegisterChild(cw._Entity, fx)
        local joint = MDL.GetJointIndex(cw._Entity, "joint4")
        PARTICLE.SetParentOffset(fx, 0, -0.08, 0, joint, nil, nil, nil, 0, 0, -math.pi / 2)
        cw:OnClientTick()
      end
      local mf = 1
      if 1 < cw.RocketsInGun then
        cw:ForceAnim("SpreadFire", false)
        mf = 3
        cw.upAngleWhenShot = 0.3
      else
        cw.upAngleWhenShot = 0.12
        if player.Ammo.Grenades >= 1 then
          cw:ForceAnim("RL", false)
        else
          cw:ForceAnim("RL_last_fire", false)
        end
      end
      cw:MuzzleFlashFX(mf)
      cw:CamUpWhenShoot()
    end
  else
    local px, py, pz = BindPoint(pe, 0, 2.3, 1)
    AddAction({
      {
        "Light:a[1],a[2],a[3],255,255,185, 3, 4 , 2, 0, 0, 0.1"
      }
    }, nil, nil, px, py, pz)
  end
  if fx then
    if 1 < cw.RocketsInGun then
      t:SndEnt("CRL_spread_shot", pe)
      t:SndEnt("CRL_spread_add_shot", pe)
    end
    t:SndEnt("rocket_launch", pe)
    QuadSound(pe)
  end
  cw.RocketsInGun = 1
end

Network:RegisterMethod("MiniGunRL.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function MiniGunRL:OnFinishAnim(anim)
  if anim == "endshot" then
    self._ActionState = "Idle"
  end
  if anim == "respect" or anim == "respectUpgrade" then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if anim == "ReloadAmmo_1" or anim == "ReloadAmmo_2" then
    self.NeedReload = false
    self._ActionState = "Idle"
    self.Holdfiremode = false
  end
  if anim == "load_2_rockets" or anim == "load_3_rockets" then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
end

function MiniGunRL:Dropshell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("Gew98_shell.CItem"))
  local j = MDL.GetJointIndex(self._Entity, "joint15")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, 0.3, -1.5, -0.2)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function MiniGunRL:DropRLShell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("CRL_EmptyRocket.CItem"))
  local j = MDL.GetJointIndex(self._Entity, "joint15")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, 0.6, -1.2, 0)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function MiniGunRL:ComboCheck()
  if self._ActionState ~= "AltFire" or Game.GMode ~= GModes.SingleGame then
    return
  end
  local s = self:GetSubClass()
  if ENTITY.PO_IsActionState(self.ObjOwner._Entity, Actions.Fire) and Game:GetProfile().WeaponUpg_CRL_HeavyEquipment then
    if Player then
      Player.ExplosiveFired = true
    end
    Game:UpdateWeaponCounter(self)
    self:OnFinishAltFire()
    if self.ObjOwner.Ammo.TrapMine < s.TrapMineCost then
      self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
      return
    end
    local obj = GObjects:Add(TempObjName(), CloneTemplate("TrapMine.CItem"))
    obj.ObjOwner = self.ObjOwner
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rv = self.ObjOwner.RightVector
    y = y - 0.2 + Player._CamDisplacement
    local rmod = -0.13
    x = x - rv.X * rmod
    y = y - rv.Y * rmod
    z = z - rv.Z * rmod
    local b = self.ObjOwner:Trace(1)
    if not b then
      x, y, z = x + fv.X * 1, y + fv.Y * 1, z + fv.Z * 1
    end
    obj.Pos:Set(x, y, z)
    local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
    obj.Rot:FromEulerZYX(-fv.Y, -orientation + 1.5, 0)
    obj:Apply()
    obj.ExplosionStrength = s.TrapMineExplosionStrength
    obj.ExplosionRange = s.TrapMineExplosionRange
    obj.ExplosionDamage = s.TrapMineExplosionDamage
    obj.Damage = s.TrapMineDamage
    obj._ExplodeTimer = s.TrapMineExplodeAfterTime
    if self.ObjOwner.HasQuad then
      obj.ExplosionDamage = math.floor(obj.ExplosionDamage * 4)
      obj.Damage = math.floor(obj.Damage * 4)
    end
    if self.ObjOwner.HasWeaponModifier then
      obj._ExplodeTimer = 0.15
      obj.ExplosionRange = 6.2
    end
    ENTITY.SetVelocity(obj._Entity, fv.X * s.TrapMineSpeed, fv.Y * s.TrapMineSpeed, fv.Z * s.TrapMineSpeed)
    self.ComboFX(self.ObjOwner._Entity)
    PlayLogicSound("FIRE", x, y, z, 26, 52, player)
  end
end

function MiniGunRL:ComboFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["MiniGunRL.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not Game.NoAmmoLoss then
      player.Ammo.TrapMine = player.Ammo.TrapMine - s.TrapMineCost
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.ComboTimeout
    cw._ActionState = "Idle"
    if player == Player then
      cw:SetAnim("Comboshot")
      cw:MuzzleFlashFX(2)
      cw:CamUpWhenShoot()
    end
  end
  t:SndEnt("TrapMine_Shot", pe)
  t:SndEnt("rotor_stop", pe)
  QuadSound(pe)
end

Network:RegisterMethod("MiniGunRL.ComboFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function MiniGunRL:OnUpdate()
  local s = Templates["MiniGunRL.CWeapon"]:GetSubClass()
  if self._ActionState == "AltFire" and self.ObjOwner.Ammo.MiniGun > 0 then
    self._ShotInterval = self._ShotInterval - 1
    if 0 >= self._ShotInterval then
      self.shotFX = true
      if not Game.NoAmmoLoss then
        self.ObjOwner.Ammo.MiniGun = self.ObjOwner.Ammo.MiniGun - 1
      end
      Game:UpdateWeaponCounter(self)
      self._ShotInterval = s.AltFireTimeout
      if Game.GMode ~= GModes.MultiplayerClient then
        self:HitTest()
        self:Dropshell()
        if self.ObjOwner.Ammo.MiniGun <= 0 then
          self.ObjOwner.Ammo.MiniGun = 0
          self:OnFinishAltFire()
        end
      end
    end
    self.ObjOwner.State = 41
  else
    self.ObjOwner.State = 4
  end
  if Game:GetProfile().WeaponUpg_CRL_HeavyEquipment then
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", true)
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_lenta", true)
  else
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", false)
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_lenta", false)
  end
end

function MiniGunRL:OnClientTick(delta)
  if self._ActionState == "AltFire" and self.shotFX then
    self:MuzzleFlashFX(1)
    local x, y, z = ENTITY.GetPosition(self.ObjOwner._Entity)
    local t = Templates["MiniGunRL.CWeapon"]
    local s = t:GetSubClass()
    t:Snd2D("shot")
    local globallowammo = CPlayer.s_SubClass.AmmoWarning.MiniGun
    if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.MiniGun then
      t:Snd2D("low_ammo")
    end
    PlayLogicSound("FIRE", x, y, z, 8, 16, player)
    Game._EarthQuakeProc:Add(x, y, z, 2, 4, s.ShotCamMove, s.ShotCamRotate, false)
    self.shotFX = false
  end
  local profile = Game:GetProfile()
  if profile.WeaponUpg_CRL_HeavyEquipment and not self.Holdfiremode and ENTITY.PO_IsEnabled(Player._Entity) and (INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 2 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 2) and self.RocketsInGun ~= 3 and self.ObjOwner.Ammo.Grenades > 0 then
    self._ActionState = "changefiremode"
    self.Holdfiremode = true
    if self.RocketsInGun == 1 then
      self.RocketsInGun = 2
      self:ForceAnim("load_2_rockets", false)
    elseif self.RocketsInGun == 2 then
      self.RocketsInGun = 3
      self:ForceAnim("load_3_rockets", false)
    end
    if not Game.NoAmmoLoss then
      self.ObjOwner.Ammo.Grenades = self.ObjOwner.Ammo.Grenades - 1
    end
  end
  if self.Breakanim and (INP.Action(Actions.Fire) or INP.Action(Actions.AltFire)) then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if self.ObjOwner.Ammo.Grenades == 0 then
    self.NeedReload = true
  end
  if self.NeedReload and self.ObjOwner.Ammo.Grenades > 0 then
    self:ForceAnim("ReloadAmmo_" .. math.random(1, 2), false)
    self._ActionState = "Reload"
    self.NeedReload = false
    self.Holdfiremode = true
  end
end

function MiniGunRL:HitTest()
  local s = Templates["MiniGunRL.CWeapon"]:GetSubClass()
  local b, d, x, y, z, nx, ny, nz, he, e = self.ObjOwner:Trace(s.MinigunRange)
  if b and e then
    local fv = self.ObjOwner.ForwardVector
    if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then
      self:HitWaterSFX(x, y, z, nx, ny, nz, fv.X, fv.Y, fv.Z, e)
    else
      local damage = s.MinigunDamage
      if self.ObjOwner.HasWeaponModifier then
        damage = math.floor(damage * 1.5)
      end
      if self.ObjOwner.HasQuad then
        damage = math.floor(damage * 4)
      end
      local obj = EntityToObject[e]
      if obj and 0 < damage and obj.OnDamage then
        obj:OnDamage(damage, self.ObjOwner, AttackTypes.MiniGun, x, y, z, nx, ny, nz, he)
      end
      if obj and (obj._Class == "CActor" or obj._Class == "CPlayer") then
        local ib = s.EnemyThrowBack
        local iu = s.EnemyThrowUp
        if self.ObjOwner.HasWeaponModifier then
          ib = ib * 1.5
        end
        if not (obj.NeverMove or obj._disableHits) or damage >= obj.Health then
          ENTITY.PO_Hit(e, x, y, z, fv.X * ib, fv.Y * ib + iu, fv.Z * ib)
          if not CanBurning(obj) then
            self:HitWallSFX(e, x, y, z, nx, ny, nz, fv.X, fv.Y, fv.Z)
          end
        end
        WORLD.HitPhysicObject(he, x, y, z, fv.X * 150, fv.Y * 150, fv.Z * 150)
      else
        WORLD.HitPhysicObject(he, x, y, z, fv.X * 150, fv.Y * 150, fv.Z * 150)
        if Game.GMode == GModes.SingleGame then
          self:HitWallSFX(e, x, y, z, nx, ny, nz, fv.X, fv.Y, fv.Z)
        end
      end
      CheckStartGlass(he, x, y, z, 0.1, fv.X * 50, fv.Y * 50, fv.Z * 50)
    end
    if self.ObjOwner.HasWeaponModifier then
      local fv = self.ObjOwner.ForwardVector
      local rv = self.ObjOwner.RightVector
      local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
      local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
      local obj = GObjects:Add(TempObjName(), CloneTemplate("W_BulletFire.CItem"))
      local rmod = -0.15
      x = x - rv.X * rmod
      y = y - rv.Y * rmod
      z = z - rv.Z * rmod
      local b = self.ObjOwner:Trace(0.2)
      if not b then
        x, y, z = x + fv.X * 1, y + fv.Y * 1 - 0.15, z + fv.Z * 1
      end
      obj.Pos:Set(x, y, z)
      obj.Rot:FromEulerZYX(2 - fv.Y, -orientation + 2)
      obj:Apply()
      local speed = 150
      ENTITY.SetVelocity(obj._Entity, fv.X * speed, fv.Y * speed, fv.Z * speed)
    end
    PlayLogicSound("RICOCHET", x, y, z, 8, 16, nil)
  end
end

function MiniGunRL:HitWallSFX(entity, x, y, z, nx, ny, nz, fx, fy, fz)
  local px, py, pz = x - fx, y - fy, z - fz
  if entity then
    ENTITY.SpawnDecal(entity, "bullethole", x, y, z, nx, ny, nz)
  end
  local t = Templates["MiniGunRL.CWeapon"]
  local r = Quaternion:New_FromNormal(nx, ny, nz)
  local obj = EntityToObject[entity]
  if obj and obj.s_SubClass and obj.s_SubClass.SoundsDefinitions and obj.s_SubClass.SoundsDefinitions.SoundHitByBullet and math.random(100) < 50 then
    obj:PlaySound("SoundHitByBullet", nil, nil, nil, nil, x, y, z)
  else
    if math.random(100) < 50 then
      t:Snd3D("bullet_hit_wall", x, y, z)
    end
    if Game.GMode == GModes.SingleGame and math.random(0, 2) == 1 then
      local vx, vy, vz = r:TransformVector(FRand(-60, 93), FRand(40, 60), FRand(-60, 93))
      local sizes = {0.7, 1.4}
      local ke = AddItem("hainKamyk.CItem", sizes[math.random(1, 2)], Vector:New(px + FRand(-0.03, 0.03), py + FRand(-0.03, 0.03), pz + FRand(-0.03, 0.03)), false, Quaternion:New_FromNormal(-vx, -vy, -vz))
      ENTITY.SetVelocity(ke, vx, vy, vz)
      ENTITY.SetTimeToDie(ke, FRand(0.2, 0.3))
    end
  end
  AddPFX("HaingunHitWall", 0.25, Vector:New(px, py, pz), r)
end

function MiniGunRL:HitWaterSFX(x, y, z, nx, ny, nz, fx, fy, fz, e)
  local px, py, pz = x - fx, y - fy, z - fz
  AddPFX("HaingunHitWater", 0.3, Vector:New(px, py, pz), Quaternion:New_FromNormal(nx, ny, nz))
  Templates["MiniGunRL.CWeapon"]:Snd3D("bullet_hit_water", x, y, z)
end

function MiniGunRL:OutOfAmmoFX(entity, fire)
  Templates["MiniGunRL.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("MiniGunRL.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")
