o._stakeTime = 0
o._zoom = 0
o._curFOV = Cfg.FOV
o._destFOV = Cfg.FOV
o._zoomdelay = 0

function BoltGunHeater:OnCreateEntity()
  self:ReloadTextures()
  self._sndZoom = SOUND2D.Create(self:GetSndInfo("zoom_loop", true), false, true)
  self._lastfirestart = 0
  if Game.UpgradeBoltGun then
    Game.UpgradeBoltGun = false
  end
end

function BoltGunHeater:OnPrecache()
  CloneTemplate("BoltGunHeater.CWeapon"):LoadHUDData()
  Cache:PrecacheItem("BoltStick.CItem")
  Cache:PrecacheItem("BoltEStick.CItem")
  Cache:PrecacheItem("HeaterBomb.CItem")
  Cache:PrecacheTrail("trail_kolek")
  Cache:PrecacheTrail("trail_kolek_combo")
end

function BoltGunHeater:OnChangeWeapon()
  self._stakeTime = 0
  self._zoom = 0
  self._curFOV = Cfg.FOV
  self._destFOV = Cfg.FOV
  Hud.NoCrosshair = nil
  R3D.SetCameraFOV(Cfg.FOV)
  MOUSE.SetSensitivity(Cfg.MouseSensitivity)
  SOUND2D.Stop(self._sndZoom)
  WORLD.UseSwitchZones(true)
end

function BoltGunHeater:OnSelectWeapon()
  if self.Holdfiremode == true then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  self.Breakanim = false
end

function BoltGunHeater:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
    MDL.SetMeshVisibility(self._Entity, "stickShape1", false)
    MDL.SetMeshVisibility(self._Entity, "stickShape2", false)
    MDL.SetMeshVisibility(self._Entity, "stickShape3", false)
    MDL.SetMeshVisibility(self._Entity, "stickShape4", false)
    MDL.SetMeshVisibility(self._Entity, "stickShape5", false)
    MDL.SetMeshVisibility(self._Entity, "stickEShape1", false)
    MDL.SetMeshVisibility(self._Entity, "stickEShape2", false)
    MDL.SetMeshVisibility(self._Entity, "stickEShape3", false)
    MDL.SetMeshVisibility(self._Entity, "stickEShape4", false)
    MDL.SetMeshVisibility(self._Entity, "stickEShape5", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape1", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape2", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape3", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape4", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape5", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape6", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape7", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape8", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape9", false)
    MDL.SetMeshVisibility(self._Entity, "ballShape10", false)
    self._stakeTime = 6.7
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function BoltGunHeater:OnReleaseEntity()
  if self._sndZoom then
    SOUND2D.Delete(self._sndZoom)
  end
  WORLD.UseSwitchZones(true)
end

function BoltGunHeater:ReloadTextures()
  if not self._Entity then
    return
  end
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function BoltGunHeater:LoadHUDData()
  self._matZoom = MATERIAL.Create("HUD/zoom", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcomboIcon = MATERIAL.Create("HUD/hud_multi/Main/eskulap", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
end

function BoltGunHeater:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  Hud.NoCrosshair = nil
  if self._zoom > 0 then
    HUD.DrawQuad(self._matZoom, 0, 0, w, h)
    Hud.NoCrosshair = true
  end
  local EMBicon = Hud._matBoltIcon
  if Game.UpgradeBoltGun then
    EMBicon = Hud._mat_boltgun_upgrd_icon
  end
  if not INP.IsFireSwitched() and (Game.SwitchFire[7] or not Cfg.SwitchFire[7]) and (Cfg.SwitchFire[7] or not Game.SwitchFire[7]) then
    Hud:Quad(EMBicon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matHeaterIcon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 66 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Bolt), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Bolt)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.HeaterBomb), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.HeaterBomb)
  else
    Hud:Quad(Hud._matHeaterIcon, (1024 - 40 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(EMBicon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 66 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.HeaterBomb), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.HeaterBomb)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Bolt), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Bolt)
  end
  Hud:Quad(self._matcomboIcon, (1024 - 140 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 35 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
end

function BoltGunHeater:StickShot(nr, player, ox, oy, oz)
  local s = self:GetSubClass()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("BoltStick.CItem"))
  local x, y, z = ENTITY.PO_GetPawnHeadPos(player._Entity)
  local fv = player.ForwardVector
  local orientation = ENTITY.GetOrientation(player._Entity)
  local tv = Vector:New(ox, oy, oz)
  tv:Rotate(-math.atan(fv.Y), orientation, 0)
  obj.Pos:Set(x + fv.X * 0.7 + tv.X, y + fv.Y * 0.7 + tv.Y, z + fv.Z * 0.7 + tv.Z)
  obj.Rot:FromNormalZ(fv.X, fv.Y, fv.Z)
  obj._lastTraceStartPoint = obj.Pos:Copy()
  obj.ObjOwner = player
  obj:Apply()
  obj.Damage = s.BoltStickDamage
  if 0 < self._zoom then
    obj.Damage = math.floor(obj.Damage * 1.3)
  end
  if player.HasQuad then
    obj.Damage = math.floor(obj.Damage * 4)
  end
  obj.EnemyThrowBack = s.BoltStickEnemyThrowBack
  obj.EnemyThrowUp = s.BoltStickEnemyThrowUp
  local speed = s.BoltStickSpeed
  if player.HasWeaponModifier then
    speed = speed * 1.2
    obj.Damage = obj.Damage * 1.5
  end
  ENTITY.SetVelocity(obj._Entity, fv.X * speed, fv.Y * speed, fv.Z * speed)
  ENTITY.PO_EnableGravity(obj._Entity, false)
  MDL.SetMeshVisibility(self._Entity, "stickShape" .. nr, false)
  local t = Templates["BoltGunHeater.CWeapon"]
  t:SndEnt("bolt_shot", player._Entity)
  local globallowammo = CPlayer.s_SubClass.AmmoWarning.Bolt
  if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.Bolt then
    t:SndEnt("low_ammo", player._Entity)
  end
end

function BoltGunHeater:EStickShot(nr, player, ox, oy, oz)
  local s = self:GetSubClass()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("BoltEStick.CItem"))
  local x, y, z = ENTITY.PO_GetPawnHeadPos(player._Entity)
  local fv = player.ForwardVector
  local orientation = ENTITY.GetOrientation(player._Entity)
  local tv = Vector:New(ox, oy, oz)
  tv:Rotate(-math.atan(fv.Y), orientation, 0)
  obj.Pos:Set(x + fv.X * 0.7 + tv.X, y + fv.Y * 0.7 + tv.Y, z + fv.Z * 0.7 + tv.Z)
  obj.Rot:FromNormalZ(fv.X, fv.Y, fv.Z)
  obj._lastTraceStartPoint = obj.Pos:Copy()
  obj.ObjOwner = player
  obj:Apply()
  obj.Damage = s.BoltEStickDamage
  if player.HasQuad then
    obj.Damage = math.floor(obj.Damage * 4)
  end
  obj.EnemyThrowBack = s.BoltStickEnemyThrowBack
  obj.EnemyThrowUp = s.BoltStickEnemyThrowUp
  local speed = s.BoltStickSpeed
  if player.HasWeaponModifier then
    speed = speed * 1.2
    obj.Damage = obj.Damage * 1.5
  end
  ENTITY.SetVelocity(obj._Entity, fv.X * speed, fv.Y * speed, fv.Z * speed)
  ENTITY.PO_EnableGravity(obj._Entity, false)
  MDL.SetMeshVisibility(self._Entity, "stickEShape" .. nr, false)
end

function BoltGunHeater:CHARGEFIRE()
  if not Game.NoAmmoLoss then
    self.ObjOwner.Ammo.Bolt = self.ObjOwner.Ammo.Bolt - 20
  end
  local action = {
    {
      "L:p:EStickShot(1,p.ObjOwner,-0.27,-0.21,0)"
    },
    {
      "L:p:EStickShot(2,p.ObjOwner,-0.25,-0.12,0)"
    },
    {
      "L:p:EStickShot(4,p.ObjOwner,0.25,-0.12,0)"
    },
    {
      "L:p:EStickShot(3,p.ObjOwner,-0.25,-0.48,0)"
    },
    {
      "L:p:EStickShot(5,p.ObjOwner,0.25,-0.48,0)"
    }
  }
  AddAction(action, self)
end

function BoltGunHeater:Fire(prevstate, combo)
  combo = combo or 0
  local s = self:GetSubClass()
  local minammopershot = 4
  if Game.UpgradeBoltGun then
    minammopershot = 19
  end
  if minammopershot < self.ObjOwner.Ammo.Bolt then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    if Game.UpgradeBoltGun then
    else
      local action = {
        {
          "L:p:StickShot(1,p.ObjOwner,0,0,0)"
        },
        {"Wait:0.1"},
        {
          "L:p:StickShot(2,p.ObjOwner,-0.25,-0.12,0)"
        },
        {
          "L:p:StickShot(4,p.ObjOwner,0.25,-0.12,0)"
        },
        {"Wait:0.1"},
        {
          "L:p:StickShot(3,p.ObjOwner,-0.5,-0.24,0)"
        },
        {
          "L:p:StickShot(5,p.ObjOwner,0.5,-0.24,0)"
        }
      }
      AddAction(action, self)
    end
    self.FireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 1)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
  PlayLogicSound("FIRE", PX, PY, PZ, 12, 24, Player)
end

function BoltGunHeater:OnFinishFire(oldstate)
end

function BoltGunHeater:BombShot(nr, player, ox, oy, oz)
  local obj = GObjects:Add(TempObjName(), CloneTemplate("HeaterBomb.CItem"))
  obj.ObjOwner = player
  local s = self:GetSubClass()
  local x, y, z = ENTITY.PO_GetPawnHeadPos(player._Entity)
  local fv = Clone(player.ForwardVector)
  local orientation = ENTITY.GetOrientation(player._Entity)
  local tv = Vector:New(ox, oy, oz)
  local forward = math.sqrt(fv.X * fv.X + fv.Z * fv.Z)
  tv:Rotate(-math.atan2(fv.Y, forward), orientation, 0)
  obj.Pos:Set(x + tv.X + fv.X * 0.8 + FRand(-0.2, 0.2), y + tv.Y + fv.Y * 0.8 + FRand(-0.1, 0.1), z + tv.Z + fv.Z * 0.8 + FRand(-0.2, 0.2))
  obj.Rot:FromNormalY(fv.X, fv.Y, fv.Z)
  obj:Apply()
  obj.ExplosionStrength = s.HeaterBombExplosionStrength
  obj.ExplosionRange = s.HeaterBombExplosionRange
  obj.Damage = s.HeaterBombDamage
  if player.HasQuad then
    obj.Damage = math.floor(obj.Damage * 4)
  end
  local gvf = s.HeaterBombSpeed
  local tv = Vector:New(0, 0, 1)
  tv:Rotate(0, (nr - 5.5) * 0.02, 0)
  tv:Rotate(-math.atan2(fv.Y, forward), orientation, 0)
  tv:Normalize()
  MDL.SetMeshVisibility(self._Entity, "ballShape" .. nr, false)
  ENTITY.SetVelocity(obj._Entity, tv.X * gvf + FRand(-2, 2), tv.Y * gvf + FRand(-1, 1), tv.Z * gvf + FRand(-2, 2))
end

function BoltGunHeater:AltFire()
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.HeaterBomb > 9 then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    self.upAngleWhenShot = 0.33
    self.backTimeAfterShot = 0.33
    if Player then
      Player.ExplosiveFired = true
    end
    self:BombShot(1, self.ObjOwner, -0.5 / 2, 0, 0)
    self:BombShot(2, self.ObjOwner, -0.4 / 2, 0, 0)
    self:BombShot(3, self.ObjOwner, -0.3 / 2, 0, 0)
    self:BombShot(4, self.ObjOwner, -0.2 / 2, 0, 0)
    self:BombShot(5, self.ObjOwner, -0.1 / 2, 0, 0)
    self:BombShot(6, self.ObjOwner, 0.1 / 2, 0, 0)
    self:BombShot(7, self.ObjOwner, 0.2 / 2, 0, 0)
    self:BombShot(8, self.ObjOwner, 0.3 / 2, 0, 0)
    self:BombShot(9, self.ObjOwner, 0.4 / 2, 0, 0)
    self:BombShot(10, self.ObjOwner, 0.5 / 2, 0, 0)
    self.AltFireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
  PlayLogicSound("FIRE", PX, PY, PZ, 26, 52, Player)
end

function BoltGunHeater:OnTick(delta)
  if self._stakeTime > 0 then
    self._stakeTime = self._stakeTime - delta
  else
    if self._stakeTime < 0 then
      self._stakeTime = 0
    end
    if Game.UpgradeBoltGun then
      MDL.SetMeshVisibility(self._Entity, "stickShape1", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape2", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape3", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape4", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape5", false)
      if 0 < self.ObjOwner.Ammo.Bolt then
        MDL.SetMeshVisibility(self._Entity, "stickEShape1", true)
        if self.ObjOwner.Ammo.Bolt > 1 then
          MDL.SetMeshVisibility(self._Entity, "stickEShape3", true)
          if self.ObjOwner.Ammo.Bolt > 2 then
            MDL.SetMeshVisibility(self._Entity, "stickEShape5", true)
            if self.ObjOwner.Ammo.Bolt > 3 then
              MDL.SetMeshVisibility(self._Entity, "stickEShape2", true)
              if self.ObjOwner.Ammo.Bolt > 4 then
                MDL.SetMeshVisibility(self._Entity, "stickEShape4", true)
              end
            end
          end
        end
      else
        MDL.SetMeshVisibility(self._Entity, "stickEShape1", false)
        MDL.SetMeshVisibility(self._Entity, "stickEShape2", false)
        MDL.SetMeshVisibility(self._Entity, "stickEShape3", false)
        MDL.SetMeshVisibility(self._Entity, "stickEShape4", false)
        MDL.SetMeshVisibility(self._Entity, "stickEShape5", false)
      end
    else
      MDL.SetMeshVisibility(self._Entity, "stickEShape1", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape2", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape3", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape4", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape5", false)
      if 0 < self.ObjOwner.Ammo.Bolt then
        MDL.SetMeshVisibility(self._Entity, "stickShape2", true)
        if self.ObjOwner.Ammo.Bolt > 1 then
          MDL.SetMeshVisibility(self._Entity, "stickShape5", true)
          if self.ObjOwner.Ammo.Bolt > 2 then
            MDL.SetMeshVisibility(self._Entity, "stickShape1", true)
            if self.ObjOwner.Ammo.Bolt > 3 then
              MDL.SetMeshVisibility(self._Entity, "stickShape3", true)
              if self.ObjOwner.Ammo.Bolt > 4 then
                MDL.SetMeshVisibility(self._Entity, "stickShape4", true)
              end
            end
          end
        end
      else
        MDL.SetMeshVisibility(self._Entity, "stickShape1", false)
        MDL.SetMeshVisibility(self._Entity, "stickShape2", false)
        MDL.SetMeshVisibility(self._Entity, "stickShape3", false)
        MDL.SetMeshVisibility(self._Entity, "stickShape4", false)
        MDL.SetMeshVisibility(self._Entity, "stickShape5", false)
      end
    end
    if 0 < self.ObjOwner.Ammo.HeaterBomb then
      MDL.SetMeshVisibility(self._Entity, "ballShape4", true)
      if 1 < self.ObjOwner.Ammo.HeaterBomb then
        MDL.SetMeshVisibility(self._Entity, "ballShape8", true)
        if 3 < self.ObjOwner.Ammo.HeaterBomb then
          MDL.SetMeshVisibility(self._Entity, "ballShape10", true)
          MDL.SetMeshVisibility(self._Entity, "ballShape5", true)
          if self.ObjOwner.Ammo.HeaterBomb > 5 then
            MDL.SetMeshVisibility(self._Entity, "ballShape1", true)
            MDL.SetMeshVisibility(self._Entity, "ballShape9", true)
            if self.ObjOwner.Ammo.HeaterBomb > 7 then
              MDL.SetMeshVisibility(self._Entity, "ballShape7", true)
              MDL.SetMeshVisibility(self._Entity, "ballShape3", true)
              if self.ObjOwner.Ammo.HeaterBomb > 9 then
                MDL.SetMeshVisibility(self._Entity, "ballShape6", true)
                MDL.SetMeshVisibility(self._Entity, "ballShape2", true)
              end
            end
          end
        end
      end
    else
      MDL.SetMeshVisibility(self._Entity, "ballShape1", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape2", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape3", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape4", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape5", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape6", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape7", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape8", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape9", false)
      MDL.SetMeshVisibility(self._Entity, "ballShape10", false)
    end
  end
  if self._zoomdelay and 0 < self._zoomdelay then
    self._zoomdelay = self._zoomdelay - delta
  end
  if not Game.UpgradeBoltGun and ENTITY.PO_IsEnabled(Player._Entity) and INP.UIAction(UIActions.Zoom) and 0 >= self._zoomdelay then
    self._zoomdelay = 0.3
    self._zoom = self._zoom + 1
    if 1 < self._zoom then
      self._zoom = 0
    end
    if self._zoom == 1 then
      self:SndEnt("zoom_in", self.ObjOwner._Entity)
      self._destFOV = 50
      if Cfg.ZoomFOV then
        self._destFOV = Cfg.ZoomFOV
      end
      SOUND2D.Play(self._sndZoom)
      SOUND2D.SetLoopCount(self._sndZoom, 0)
    end
    if self._zoom == 0 then
      Cfg.ZoomFOV = self._destFOV
      self._destFOV = Cfg.FOV
      MOUSE.SetSensitivity(Cfg.MouseSensitivity)
    end
  end
  if self._zoom == 1 then
    if INP.Key(Keys.MouseWheelBack) == 1 or INP.Action(Actions.PrevWeapon) then
      self._destFOV = self._destFOV + 7
      if self._destFOV > 50 then
        self._destFOV = 50
      end
    end
    if INP.Key(Keys.MouseWheelForward) == 1 or INP.Action(Actions.NextWeapon) then
      self._destFOV = self._destFOV - 7
      if 3 > self._destFOV then
        self._destFOV = 3
      end
    end
  end
  MOUSE.SetSensitivity(Cfg.MouseSensitivity * (self._destFOV / Cfg.FOV))
  self._curFOV = self._curFOV + (self._destFOV - self._curFOV) * delta * 12
  R3D.SetCameraFOV(self._curFOV)
  if 50 > self._curFOV then
    WORLD.UseSwitchZones(false)
  else
    WORLD.UseSwitchZones(true)
  end
  local vol = math.abs(self._destFOV - self._curFOV) * 100
  SOUND2D.SetVolume(self._sndZoom, vol)
  local profile = Game:GetProfile()
  if profile.WeaponUpg_KK2_Electromagnetic == false then
    Game.UpgradeBoltGun = false
  end
  if profile.WeaponUpg_KK2_Electromagnetic and not self.Holdfiremode and ENTITY.PO_IsEnabled(Player._Entity) and (INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 1 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 1) then
    if Game.UpgradeBoltGun == true then
      self:ForceAnim("Back_to_normal_" .. math.random(1, 2), false)
    else
      self:ForceAnim("setUpgr_" .. math.random(1, 2), false)
      if 0 < self._zoom then
        self._zoom = 0
        Cfg.ZoomFOV = self._destFOV
        self._destFOV = Cfg.FOV
        MOUSE.SetSensitivity(Cfg.MouseSensitivity)
      end
    end
    self._ActionState = "changefiremode"
    self.Holdfiremode = true
    self._stakeTime = 0.8
    if Game.UpgradeBoltGun then
      Game.UpgradeBoltGun = false
    else
      Game.UpgradeBoltGun = true
    end
  end
  if profile.WeaponUpg_KK2_Electromagnetic then
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh", true)
  else
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh", false)
  end
  if Game.hideweaponhand then
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", false)
  else
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", true)
  end
  if self.Breakanim and (INP.Action(Actions.Fire) or INP.Action(Actions.AltFire)) then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if self.ObjOwner.Ammo.Bolt < 5 then
    self.NeedReload = true
  end
  if self.NeedReload and self.ObjOwner.Ammo.Bolt > 4 then
    self:ForceAnim("stick_recharge", false)
    self._ActionState = "Reload"
    self.NeedReload = false
    if Game.UpgradeBoltGun then
      MDL.SetMeshVisibility(self._Entity, "stickEShape1", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape2", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape3", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape4", false)
      MDL.SetMeshVisibility(self._Entity, "stickEShape5", false)
    else
      MDL.SetMeshVisibility(self._Entity, "stickShape1", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape2", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape3", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape4", false)
      MDL.SetMeshVisibility(self._Entity, "stickShape5", false)
    end
    self._stakeTime = 0.3
  end
end

function BoltGunHeater:OnFinishAnim(anim)
  if anim == "stickshot" then
    self:SetAnim("stick_reload", false)
    self:SndEnt("bolt_reload", self.ObjOwner._Entity)
  end
  if anim == "respect" or anim == "respectUpgrade" then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if anim == "stick_recharge" then
    self.NeedReload = false
    self._ActionState = "Idle"
  end
  if anim == "setUpgr_1" or anim == "setUpgr_2" or anim == "Back_to_normal_1" or anim == "Back_to_normal_2" then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
end

function BoltGunHeater:FireSFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["BoltGunHeater.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player and player._Class ~= "CPlayer" then
    MsgBox("Bad player object: " .. player._Class)
  end
  if player then
    local costammo = 5
    if Game.UpgradeBoltGun then
      costammo = 0
    end
    if not Game.NoAmmoLoss then
      player.Ammo.Bolt = player.Ammo.Bolt - costammo
    end
    if 0 > player.Ammo.Bolt then
      player.Ammo.Bolt = 0
    end
    local cw = player:GetCurWeapon()
    if Game.UpgradeBoltGun then
      cw.ShotTimeOut = s.UpgrTimeout
    else
      cw.ShotTimeOut = s.FireTimeout
    end
    cw._ActionState = "Idle"
    if player == Player then
      if Game.UpgradeBoltGun and Cfg.ViewWeaponModel then
        local pfx = AddPFX("Ai_Electromagnetic_Start_FX", 0.05)
        ENTITY.RegisterChild(cw._Entity, pfx)
        local joint = MDL.GetJointIndex(cw._Entity, "|joint9|joint6")
        PARTICLE.SetParentOffset(pfx, 0, 0, 0, joint, nil, nil, nil, 0, 0, -math.pi / 2)
        ENTITY.EnableGunPass(cw._Entity, true)
      end
      if Game.UpgradeBoltGun then
        cw:ForceAnim("Upgr_Shot_" .. math.random(1, 2), false)
      elseif player.Ammo.Bolt >= 1 then
        cw:ForceAnim("stickshot", false)
      else
        cw:ForceAnim("stick_last_fire", false)
      end
      local stime = 1.1
      if Game.UpgradeBoltGun then
        stime = 5.3
      end
      cw._stakeTime = stime
    end
  end
  if not Game.UpgradeBoltGun then
    QuadSound(pe)
  end
end

Network:RegisterMethod("BoltGunHeater.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function BoltGunHeater:AltFireSFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["BoltGunHeater.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not Game.NoAmmoLoss then
      player.Ammo.HeaterBomb = player.Ammo.HeaterBomb - 10
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.AltFireTimeout
    cw._ActionState = "Idle"
    Game._EarthQuakeProc:Add(x, y, z, 2, 4, s.ShotCamMove, s.ShotCamRotate, false)
    if player == Player then
      cw:ForceAnim("ballshot", false)
      cw:CamUpWhenShoot()
    end
    cw._stakeTime = 0.7
  end
  t:SndEnt("heater_shot", pe)
  QuadSound(pe)
end

Network:RegisterMethod("BoltGunHeater.AltFireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function BoltGunHeater:OutOfAmmoFX(entity, fire)
  Templates["BoltGunHeater.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("BoltGunHeater.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")

function BoltGunHeater:CamUpWhenUpgrShotFX(pe)
  local player = EntityToObject[pe]
  if player then
    local cw = player:GetCurWeapon()
    if Game.UpgradeBoltGun and Cfg.ViewWeaponModel then
      local pfxa = AddPFX("Hellbound_brutal_7", 0.3)
      local pfxb = AddPFX("Ai_Electromagnetic_End_FX", 0.3)
      ENTITY.RegisterChild(cw._Entity, pfxa)
      ENTITY.EnableGunPass(cw._Entity, true)
      ENTITY.RegisterChild(cw._Entity, pfxb)
      local joint = MDL.GetJointIndex(cw._Entity, "|joint9|joint6")
      PARTICLE.SetParentOffset(pfxa, 0, 0, 0.3, joint, nil, nil, nil, 0, 0, -math.pi / 2)
      PARTICLE.SetParentOffset(pfxb, 0, 0, 0.3, joint, nil, nil, nil, 0, 0, -math.pi / 2)
    end
    cw:CamUpWhenShoot()
    QuadSound(pe)
  end
end

Network:RegisterMethod("BoltGunHeater.CamUpWhenUpgrShotFX", NCallOn.ServerAndAllClients, NMode.Reliable, "ebb")

function BoltGunHeater:CamUpWhenUpgrShot()
  self.upAngleWhenShot = 0.6
  self.backTimeAfterShot = 1
  self.CamUpWhenUpgrShotFX(self.ObjOwner._Entity)
end

function BoltGunHeater:ParticletoGun(mode)
  if mode == 1 then
    local action = {
      {
        "L:p.WFX1 = BindFX(p._Entity,'SHIceBarrierSpawn',0.1,'joint1',-0.5, 0.2, -0.1,nil,nil,nil,0, 0, 0)"
      },
      {
        "L:ENTITY.EnableGunPass(p._Entity,true)"
      },
      {"Wait:3"},
      {
        "L:PARTICLE.Die( p.WFX1 )"
      }
    }
    AddAction(action, self)
  elseif mode == 2 then
    local action = {
      {
        "L:p._ALight = BindLight(p._Entity,'PhantomFireball_Lvl02_PhantomBossFinal_Light.CLight','|joint9|joint6', 0,1.2,1.9 )"
      },
      {"Wait:1"},
      {
        "L:ENTITY.Release( p._ALight._Entity )"
      }
    }
    AddAction(action, self)
  elseif mode == 3 then
    local action = {
      {
        "L:p.WFXb = BindFX(p._Entity,'Ai_Gas',0.07,'|joint9|joint6',-0.25, -0.7, 0,nil,nil,nil,1, 0, 2.5)"
      },
      {
        "L:p.WFXc = BindFX(p._Entity,'Ai_Gas',0.07,'|joint9|joint6',0.15, -0.7, 0,nil,nil,nil,1, 0, 0.5)"
      },
      {
        "L:p.WFXd = BindFX(p._Entity,'Ai_Gas',0.07,'|joint9|joint6',-0.25, -0.7, 0.3,nil,nil,nil,1, 0, 2.5)"
      },
      {
        "L:p.WFXe = BindFX(p._Entity,'Ai_Gas',0.07,'|joint9|joint6',0.15, -0.7, 0.3,nil,nil,nil,1, 0, 0.5)"
      },
      {
        "L:p.WFXf = BindFX(p._Entity,'Ai_Gas',0.07,'|joint9|joint6',-0.25, -0.7, -0.3,nil,nil,nil,1, 0, 2.5)"
      },
      {
        "L:p.WFXg = BindFX(p._Entity,'Ai_Gas',0.07,'|joint9|joint6',0.15, -0.7, -0.3,nil,nil,nil,1, 0, 0.5)"
      },
      {"Wait:2"},
      {
        "L:PARTICLE.Die( p.WFXb )"
      },
      {
        "L:PARTICLE.Die( p.WFXc )"
      },
      {
        "L:PARTICLE.Die( p.WFXd )"
      },
      {
        "L:PARTICLE.Die( p.WFXe )"
      },
      {
        "L:PARTICLE.Die( p.WFXf )"
      },
      {
        "L:PARTICLE.Die( p.WFXg )"
      }
    }
    AddAction(action, self)
  elseif mode == 4 then
    local action = {
      {
        "L:p.WFXa = BindFX(p._Entity,'SHIceBarrierSpawn',0.1,'joint1',-0.5, 0.2, -0.1,nil,nil,nil,0, 0, 0)"
      },
      {
        "L:p._WLight = BindLight(p._Entity,'PhantomFireball_Lvl02_PhantomBossFinal_Light.CLight','|joint9|joint6', 0,1.2,1.9 )"
      },
      {
        "L:ENTITY.EnableGunPass(p._Entity,true)"
      },
      {"Wait:2.5"},
      {
        "L:PARTICLE.Die( p.WFXa )"
      },
      {
        "L:ENTITY.Release( p._WLight._Entity )"
      }
    }
    AddAction(action, self)
  end
end
