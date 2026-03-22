o._supressorTime = 0
o._shotNr = 0
o._zoom = 0
o._curFOV = Cfg.FOV
o._destFOV = Cfg.FOV
o._zoomdelay = 0
o._DontHideWeaponInZoom = true

function RifleFlameThrower:OnReleaseEntity()
  self:OnChangeWeapon()
  if self._sndLoop then
    SOUND2D.Delete(self._sndLoop)
  end
  self._sndLoop = nil
  if self._sndZoom then
    SOUND2D.Delete(self._sndZoom)
  end
  WORLD.UseSwitchZones(true)
end

function RifleFlameThrower:OnSelectWeapon()
  if self.Holdfiremode == true then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  self.Breakanim = false
end

function RifleFlameThrower:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function RifleFlameThrower:ReleaseSupressor()
  local profile = Game:GetProfile()
  if profile.WeaponUpg_RTF_QCB then
    Game.UpgradeRTF = true
    self:EnableFX(0)
  end
end

function RifleFlameThrower:OnCreateEntity(entity)
  self._sndLoop = SOUND2D.Create(self:GetSndInfo("flame_loop", true))
  self._sndZoom = SOUND2D.Create(self:GetSndInfo("zoom_loop", true), false, true)
  self:ReloadTextures()
  self._lastfirestart = 0
  if Game.UpgradeRTF then
    Game.UpgradeRTF = false
  end
  if Game.RTFRapid then
    Game.RTFRapid = false
  end
end

function RifleFlameThrower:OnPrecache()
  CloneTemplate("RifleFlameThrower.CWeapon"):LoadHUDData()
  Cache:PrecacheParticleFX("RFT_smallflame")
  Cache:PrecacheParticleFX("RFT_flame")
  Cache:PrecacheParticleFX("RFT_flameWarp")
  Cache:PrecacheParticleFX("RifleHitWall")
  Cache:PrecacheItem("Kamyk.CItem")
  Cache:PrecacheItem("Rifle_shell.CItem")
  Cache:PrecacheDecal("bullethole")
  Cache:PrecacheItem("FlameThrowerGas.CItem")
  Cache:PrecacheSounds("impacts/barrel-wood-fire-loop")
end

function RifleFlameThrower:ParticletoGun(mode, waittime)
  if mode == 0 then
    local action = {
      {
        "L:p.WFX1 = BindFX(p._Entity,'RFT_flame',0.25,'joint17',0,0,0,nil,nil,nil,0,1.57,0)"
      },
      {
        "L:p.WFX2 = BindFX(p._Entity,'RFT_flameWarp',0.25,'joint17',0,0,0,nil,nil,nil,0,1.57,0)"
      },
      {
        "L:p._WLight = BindLight(p._Entity,'ActorBurn.CLight','joint17', 0,1.2,1.9 )"
      },
      {
        "L:SOUND2D.SetLoopCount(p._sndLoop,0)"
      },
      {
        "L:SOUND2D.Play(p._sndLoop)"
      },
      {
        "Wait:" .. waittime
      },
      {
        "L:PARTICLE.Die( p.WFX1 )"
      },
      {
        "L:PARTICLE.Die( p.WFX2 )"
      },
      {
        "L:ENTITY.Release( p._WLight._Entity )"
      },
      {
        "L:SOUND2D.Stop(p._sndLoop)"
      }
    }
    AddAction(action, self)
  elseif mode == 1 and Cfg.ViewWeaponModel then
    local action = {
      {
        "L:p.WFXb = BindFX(p._Entity,'Ai_Gas',0.07,'joint17',0.2, -0.0, 0,nil,nil,nil,1, 0, 0)"
      },
      {
        "L:p.WFXc = BindFX(p._Entity,'Ai_Gas',0.07,'joint17',-0.15, -0.0, 0,nil,nil,nil,1, 0, 2.5)"
      },
      {
        "L:p.WFXd = BindFX(p._Entity,'Ai_Gas',0.07,'joint17',0.2, -0.1, -0.2,nil,nil,nil,1, 0, 0)"
      },
      {
        "L:p.WFXe = BindFX(p._Entity,'Ai_Gas',0.07,'joint17',-0.15, -0.1, -0.2,nil,nil,nil,1, 0, 2.5)"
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
      }
    }
    AddAction(action, self)
  end
end

function RifleFlameThrower:MuzzleFlashFX(mode)
  if not self._LightName or getfenv()[self._LightName] == nil then
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local light = light
    if mode == 1 then
      light = AddAction({
        {
          "Light:a[1],a[2],a[3],200,210,150, 5, 8, 1, 0,0.05,0.05"
        }
      }, nil, nil, x + fv.X * 1.5, y + 1.5, z + fv.Z * 1.5)
      self:MuzzleFlash("joint17", 0, 0, 0, 0.5, "particles/rm", FRand(0, 6.28))
    elseif mode == 2 then
      light = AddAction({
        {
          "Light:a[1],a[2],a[3],252,172,90, 4, 8, 3, 0.5,0.005,0.5"
        }
      }, nil, nil, x + fv.X * 1.5, y + 1.5, z + fv.Z * 1.5)
    end
    self._LightName = light._Name
  end
end

function RifleFlameThrower:EnableFX(mode)
  if self._oldmode == mode then
    return
  end
  ENTITY.Release(self._fxStart)
  PARTICLE.Die(self._fxEnd)
  PARTICLE.Die(self._fxEnd2)
  self._fxStart = nil
  self._fxEnd = nil
  self._fxEnd2 = nil
  if self._Light and self._Light._Entity then
    ENTITY.Release(self._Light._Entity)
  end
  if mode == 1 and Cfg.ViewWeaponModel then
    self._fxStart = BindFX(self._Entity, "RFT_smallflame", 0.08, "joint17", 0, 0, 0)
    ENTITY.EnableGunPass(self._fxStart, true)
  end
  if mode == 2 then
    local scale = 1
    if self.ObjOwner.HasWeaponModifier then
      scale = 1.25
    end
    self._fxStart = BindFX(self._Entity, "RFT_smallflame", 0.08 * scale, "joint17", 0, 0, 0)
    self._fxEnd = BindFX(self._Entity, "RFT_flame", 0.25 * scale, "joint17", 0, 0, 0, nil, nil, nil, 0, 1.57, 0)
    self._fxEnd2 = BindFX(self._Entity, "RFT_flameWarp", 0.25 * scale, "joint17", 0, 0, 0, nil, nil, nil, 0, 1.57, 0)
    self._Light = BindLight(self._Entity, "ActorBurn.CLight", "joint17", 0, 1.2, 1.9)
  end
  self._oldmode = mode
end

function RifleFlameThrower:OnChangeWeapon()
  SOUND2D.Stop(self._sndLoop)
  self:EnableFX(0)
  self._supressorTime = 0
  self._zoom = 0
  self._curFOV = Cfg.FOV
  self._destFOV = Cfg.FOV
  Hud.NoCrosshair = nil
  R3D.SetCameraFOV(Cfg.FOV)
  MOUSE.SetSensitivity(Cfg.MouseSensitivity)
  SOUND2D.Stop(self._sndZoom)
  WORLD.UseSwitchZones(true)
end

function RifleFlameThrower:ReloadTextures()
  if not self._Entity then
    return
  end
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function RifleFlameThrower:LoadHUDData()
  self._matFbalonIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_flamebalon", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcomboIcon = MATERIAL.Create("HUD/hud_multi/Main/eskulap", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matZoom = MATERIAL.Create("HUD/zoom_rtf", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
end

function RifleFlameThrower:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  Hud.NoCrosshair = nil
  if self._zoom > 0 then
    HUD.DrawQuad(self._matZoom, 0, 0, w, h)
    Hud.NoCrosshair = true
  end
  local Ricon = Hud._matRifleIcon
  if Game.RTFRapid then
    Ricon = Hud._mat_rifle_upgrd_icon
  end
  if not INP.IsFireSwitched() and (Game.SwitchFire[6] or not Cfg.SwitchFire[6]) and (Cfg.SwitchFire[6] or not Game.SwitchFire[6]) then
    Hud:Quad(Ricon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matFlameIcon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 66 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Rifle), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Rifle)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.FlameThrower), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.FlameThrower)
  else
    Hud:Quad(Hud._matFlameIcon, (1024 - 40 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Ricon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 66 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.FlameThrower), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.FlameThrower)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Rifle), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Rifle)
  end
  Hud:Quad(self._matcomboIcon, (1024 - 140 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 35 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
  Hud:Quad(self._matFbalonIcon, (1024 - 160 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * -10 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.3, false)
  Hud:DrawDigitsText((1024 - 120 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * -10 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%01d", Player.Ammo.FlameThrower / 50), -3), 0.65 * Cfg.HUDSize)
end

function RifleFlameThrower:Fire()
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.Rifle > 0 then
    self.Holdfiremode = true
    self.StartFireFX(self.ObjOwner._Entity, self.ObjOwner.Ammo.Rifle)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 1)
    self.ShotTimeOut = s.FireTimeout
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function RifleFlameThrower:OnFinishFire(oldstate)
  self.OnReloadFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.Rifle)
end

function RifleFlameThrower:StartFireFX(pe, ammo)
  local player = EntityToObject[pe]
  if not player then
    return
  end
  local t = Templates["RifleFlameThrower.CWeapon"]:GetSubClass()
  local burst = t.MinBurst
  local cw = player:GetCurWeapon()
  if player then
    player.Ammo.Rifle = ammo
    cw._ShotInterval = 0
    cw._ActionState = "Fire"
  end
  if 0 < cw._zoom or Game.RTFRapid then
    burst = 1
  end
  if Game.RTFRapid then
    cw.ShotTimeOut = t.RapidFireTimeout * burst
  else
    cw.ShotTimeOut = t.FireTimeout * burst
  end
  QuadSound(pe)
end

Network:RegisterMethod("RifleFlameThrower.StartFireFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")

function RifleFlameThrower:OnReloadFX(pe, ammo)
  local t = Templates["RifleFlameThrower.CWeapon"]
  local s = t:GetSubClass()
  local player = EntityToObject[pe]
  if player then
    player.Ammo.Rifle = ammo
    local cw = player:GetCurWeapon()
    local Rtimeout = s.ReloadTimeout
    if cw._zoom > 0 then
      if Game.RTFRapid then
        Rtimeout = Rtimeout / 2.2
      else
        Rtimeout = Rtimeout / 1.8
      end
    end
    cw.ShotTimeOut = Rtimeout
    cw._ActionState = "Idle"
    cw._fire = false
    cw._shotNr = 0
    if player == Player then
      cw:SetAnim("shot4", false)
    end
  end
end

Network:RegisterMethod("RifleFlameThrower.OnReloadFX", NCallOn.ServerAndSingleClient, NMode.Reliable, "eu")

function RifleFlameThrower:AltFire()
  local s = self:GetSubClass()
  if Game.GMode ~= GModes.SingleGame then
    self._ActionState = "Idle"
    self._altfire = false
    return
  end
  if self.ObjOwner.Ammo.FlameThrower > 0 then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    self.StartAltFireFX(self.ObjOwner._Entity, self.ObjOwner.Ammo.FlameThrower)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
    self.ShotTimeOut = s.AltFireTimeout * 4
    self._ActionState = "Idle"
    self._altfire = false
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function RifleFlameThrower:OnFinishAltFire()
  self.FinishAltFireFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.FlameThrower)
end

function RifleFlameThrower:StartAltFireFX(pe, ammo)
  local player = EntityToObject[pe]
  local t = Templates["RifleFlameThrower.CWeapon"]
  local s = t:GetSubClass()
  if player then
    local cw = player:GetCurWeapon()
    cw._lastLockedEntity = nil
    cw._lockedEntity = nil
    local x, y, z = ENTITY.PO_GetPawnHeadPos(player._Entity)
    local fv = player.ForwardVector
    player.Ammo.FlameThrower = ammo
    cw._ShotInterval = 0
    cw.ShotTimeOut = s.AltFireTimeout
    if player == Player then
      SOUND2D.SetLoopCount(cw._sndLoop, 0)
      SOUND2D.Play(cw._sndLoop)
      cw:SetAnim("flamestart")
      cw._ActionState = "AltFire"
    end
  end
  QuadSound(pe)
  t:SndEnt("flame_start", pe)
end

Network:RegisterMethod("RifleFlameThrower.StartAltFireFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")

function RifleFlameThrower:OnFinishAnim(anim)
  if anim == "flamestart" then
    self:SetAnim("flame", true)
  end
  if anim == "respect" or anim == "respectUpgrade" then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if anim == "changefiremode" or anim == "changefirespeed" then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  if anim == "ReloadAmmo_1" or anim == "ReloadAmmo_2" then
    self.NeedReload = false
    self._ActionState = "Idle"
  end
end

function RifleFlameThrower:FinishAltFireFX(pe, ammo)
  local player = EntityToObject[pe]
  if not player then
    return
  end
  player.Ammo.FlameThrower = ammo
  local cw = player:GetCurWeapon()
  cw._lockedEntity = nil
  cw._ActionState = "Idle"
  cw._altfire = false
  if player == Player then
    if not Game.UpgradeRTF then
      cw:EnableFX(1)
    else
      cw:EnableFX(0)
    end
    cw:Snd2D("flame_stop", pe)
    SOUND2D.Stop(cw._sndLoop)
  end
end

Network:RegisterMethod("RifleFlameThrower.FinishAltFireFX", NCallOn.ServerAndSingleClient, NMode.Reliable, "eu")
o.time = 0

function RifleFlameThrower:OnTick(delta)
  if not self._LASTTIME then
    self._LASTTIME = INP.GetTime()
  end
  self._DELTA = INP.GetTime() - self._LASTTIME
  local profile = Game:GetProfile()
  if profile.WeaponUpg_RTF_QCB == false then
    Game.UpgradeRTF = false
    Game.RTFRapid = false
  end
  if profile.WeaponUpg_RTF_QCB then
    MDL.SetMeshVisibility(self._Entity, "anpeq15", true)
    MDL.SetMeshVisibility(self._Entity, "Rtf_Bipods_1", true)
    MDL.SetMeshVisibility(self._Entity, "Rtf_Bipods_2", true)
  else
    MDL.SetMeshVisibility(self._Entity, "Rtf_Bipods_1", false)
    MDL.SetMeshVisibility(self._Entity, "Rtf_Bipods_2", false)
    MDL.SetMeshVisibility(self._Entity, "anpeq15", false)
    MDL.SetMeshVisibility(self._Entity, "RTF_Supressor", false)
    MDL.SetMeshVisibility(self._Entity, "RTF_Supressor_Cover", false)
  end
  if Game.UpgradeRTF then
    MDL.SetMeshVisibility(self._Entity, "RTF_Supressor", false)
    MDL.SetMeshVisibility(self._Entity, "RTF_Supressor_Cover", false)
  else
    MDL.SetMeshVisibility(self._Entity, "RTF_Supressor", true)
    MDL.SetMeshVisibility(self._Entity, "RTF_Supressor_Cover", true)
  end
  if self._supressorTime > 0 then
    self._supressorTime = self._supressorTime - delta
  else
    if self._supressorTime < 0 then
      self._supressorTime = 0
    end
    if Game.UpgradeRTF then
      MDL.SetMeshVisibility(self._Entity, "RTF_Supressor", true)
      MDL.SetMeshVisibility(self._Entity, "RTF_Supressor_Cover", true)
    else
      MDL.SetMeshVisibility(self._Entity, "RTF_Supressor", false)
      MDL.SetMeshVisibility(self._Entity, "RTF_Supressor_Cover", false)
    end
  end
  if self._zoomdelay and 0 < self._zoomdelay then
    self._zoomdelay = self._zoomdelay - delta
  end
  if profile.WeaponUpg_RTF_QCB and INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) ~= 2 and INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) ~= 2 and ENTITY.PO_IsEnabled(Player._Entity) and INP.UIAction(UIActions.Zoom) and 0 >= self._zoomdelay then
    self._zoomdelay = 0.3
    self._zoom = self._zoom + 1
    if self._zoom > 1 then
      self._zoom = 0
    end
    if self._zoom == 1 then
      self:SndEnt("zoom_in", self.ObjOwner._Entity)
      self._destFOV = 60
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
      self._destFOV = self._destFOV + 20
      if self._destFOV > 60 then
        self._destFOV = 60
      end
    end
    if INP.Key(Keys.MouseWheelForward) == 1 or INP.Action(Actions.NextWeapon) then
      self._destFOV = self._destFOV - 20
      if self._destFOV < 40 then
        self._destFOV = 40
      end
    end
  end
  MOUSE.SetSensitivity(Cfg.MouseSensitivity * (self._destFOV / Cfg.FOV))
  self._curFOV = self._curFOV + (self._destFOV - self._curFOV) * delta * 12
  R3D.SetCameraFOV(self._curFOV)
  if 60 > self._curFOV then
    WORLD.UseSwitchZones(false)
  else
    WORLD.UseSwitchZones(true)
  end
  local vol = math.abs(self._destFOV - self._curFOV) * 100
  SOUND2D.SetVolume(self._sndZoom, vol)
  if profile.WeaponUpg_RTF_QCB and not self.Holdfiremode then
    if ENTITY.PO_IsEnabled(Player._Entity) and (INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 1 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 1) then
      if self._ClickTimeOut then
        self._DoubleClick = true
      else
        self._ClickTimeOut = 0.2
      end
    end
    if self._ClickTimeOut then
      if 0 >= self._ClickTimeOut then
        self._ClickTimeOut = nil
        self:ForceAnim("changefiremode", false)
        self._ActionState = "changefiremode"
        self.Holdfiremode = true
        self._supressorTime = 0.9
        if 0 < self._zoom then
          self._zoom = 0
          Cfg.ZoomFOV = self._destFOV
          self._destFOV = Cfg.FOV
          MOUSE.SetSensitivity(Cfg.MouseSensitivity)
        end
        if Game.UpgradeRTF then
          Game.UpgradeRTF = false
        else
          Game.UpgradeRTF = true
          self:EnableFX(0)
        end
      elseif self._DoubleClick then
        self._ClickTimeOut = nil
        self:ForceAnim("changefirespeed", false)
        self._ActionState = "changefirespeed"
        self.Holdfiremode = true
        if Game.RTFRapid then
          Game.RTFRapid = false
        else
          Game.RTFRapid = true
        end
      else
        self._ClickTimeOut = self._ClickTimeOut - self._DELTA
      end
    end
  end
  if 0 < self._zoom then
    MDL.SetMeshVisibility(self._Entity, "LaserSightBeam_2sided", true)
  else
    MDL.SetMeshVisibility(self._Entity, "LaserSightBeam_2sided", false)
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
  if self.ObjOwner.Ammo.Rifle == 0 then
    self.NeedReload = true
  end
  if self.NeedReload and 0 < self.ObjOwner.Ammo.Rifle then
    self:ForceAnim("ReloadAmmo_" .. math.random(1, 2), false)
    self._ActionState = "Reload"
    self.NeedReload = false
  end
  self._DoubleClick = nil
  self._LASTTIME = INP.GetTime()
  if self.ObjOwner ~= Player then
    return
  end
end

function RifleFlameThrower:Dropshell()
  local Tshell = "Rifle_shell.CItem"
  if Game.RTFRapid then
    Tshell = "Colt_shell.CItem"
  end
  local obj = GObjects:Add(TempObjName(), CloneTemplate(Tshell))
  local j = MDL.GetJointIndex(self._Entity, "joint16")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, 0.8, 1, -0.8)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function RifleFlameThrower:OnUpdate()
  local s = Templates["RifleFlameThrower.CWeapon"]:GetSubClass()
  self.ObjOwner.State = 6
  if self._ActionState == "Fire" then
    if self.ObjOwner.Ammo.Rifle > 0 then
      self._ShotInterval = self._ShotInterval - 1
      if 0 >= self._ShotInterval then
        Game:UpdateWeaponCounter(self)
        PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 26, self.ObjOwner)
        self:FireSFX(self.ObjOwner._Entity)
        self:HitTest()
        self:Dropshell()
        self._shotNr = self._shotNr + 1
        local Lburst = s.RifleBurst
        if 0 < self._zoom then
          Lburst = 1
        end
        if Lburst <= self._shotNr then
          if self.ObjOwner.HasWeaponModifier then
            self._shotNr = 0
          else
            self.Holdfiremode = false
            self.OnReloadFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.Rifle)
          end
        end
        if self.ObjOwner.Ammo.Rifle <= 0 then
          self.Holdfiremode = false
          self.OnReloadFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.Rifle)
        end
      end
    end
    self.ObjOwner.State = 61
    return
  end
  if self._ActionState == "AltFire" and 0 < self.ObjOwner.Ammo.FlameThrower then
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.Simon and self._lastfirestart + 50 < Game.currentTime and Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/Simon/Generic_ingame/Weapon/Simon_ingame_flamethrower_" .. math.random(1, 5), Cfg.chatvolume, nil, true)
    end
    self._ShotInterval = self._ShotInterval - 1
    if 0 >= self._ShotInterval then
      if not Game.NoAmmoLoss then
        self.ObjOwner.Ammo.FlameThrower = self.ObjOwner.Ammo.FlameThrower - 1
      end
      self._ShotInterval = s.AltFireTimeout
      if 0 >= self.ObjOwner.Ammo.FlameThrower then
        self.ObjOwner.Ammo.FlameThrower = 0
        self:OnFinishAltFire()
        self.Holdfiremode = false
      else
        self:FlameThrowerTest()
      end
    end
    self.ObjOwner.State = 62
  elseif not Game.UpgradeRTF then
    self:EnableFX(1)
  end
end

function RifleFlameThrower:FlameThrowerTest()
  local s = Templates["RifleFlameThrower.CWeapon"]:GetSubClass()
  local fv = self.ObjOwner.ForwardVector
  local cx, cy, cz = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
  local rot = Quaternion:New_FromNormalZ(fv.X, fv.Y, fv.Z)
  local b, d, tx, ty, tz, nx, ny, nz, he, e
  local scale = 1
  if self.ObjOwner.HasWeaponModifier then
    scale = 1.25
  end
  for i, o in s.FlameRangePoints, nil do
    local sx, sy, sz = rot:TransformVector(o[1] * scale, o[2] * scale, o[3] * scale)
    b, d, tx, ty, tz, nx, ny, nz, he, e = self.ObjOwner:TraceToPoint(cx + sx, cy + sy, cz + sz)
    if b then
      break
    end
  end
  if b and e then
    local damage = s.FlameDamage
    local obj = EntityToObject[e]
    if obj then
      if obj.OnDamage then
        obj:OnDamage(damage, self.ObjOwner, AttackTypes.FlameThrower, x, y, z, nx, ny, nz, he)
      end
      FlamerObject(obj)
    else
      for i = 1, 1 do
        local ob = GObjects:Add(TempObjName(), CloneTemplate("FlameThrowerGas.CItem"))
        ob.Pos.X = tx - fv.X
        ob.Pos.Y = ty - fv.Y
        ob.Pos.Z = tz - fv.Z
        ob.sound = "impacts/barrel-wood-fire-loop"
        ob.TimeToLive = FRand(ob.TimeToLive * 0.8, ob.TimeToLive * 1.2)
        ob:Apply()
        ob:Synchronize()
        ENTITY.SetVelocity(ob._Entity, fv.X * 10, fv.Y * 10, fv.Z * 10)
      end
    end
  end
end

function RifleFlameThrower:HitTest()
  local s = Templates["RifleFlameThrower.CWeapon"]:GetSubClass()
  local b, d, x, y, z, nx, ny, nz, he, e = self.ObjOwner:Trace(s.RifleRange)
  if b and e then
    local fv = self.ObjOwner.ForwardVector
    if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then
      Templates["MiniGunRL.CWeapon"]:HitWaterSFX(x, y, z, nx, ny, nz, fv.X, fv.Y, fv.Z, e)
    else
      local damage = s.RifleDamage
      if Game.RTFRapid then
        damage = damage / 1.3
      end
      if self._zoom > 0 then
        damage = math.floor(damage * 2.5)
      end
      if self.ObjOwner.HasWeaponModifier then
        damage = math.floor(damage * 2)
      end
      if self.ObjOwner.HasQuad then
        damage = math.floor(damage * 4)
      end
      local obj = EntityToObject[e]
      if obj and 0 < damage and obj.OnDamage then
        obj:OnDamage(damage, self.ObjOwner, AttackTypes.Rifle, x, y, z, nx, ny, nz, he)
      end
      if obj and (obj._Class == "CActor" or obj._Class == "CPlayer") then
        local ib = s.EnemyThrowBack
        local iu = s.EnemyThrowUp
        if self.ObjOwner.HasWeaponModifier then
          ib = ib * 1.5
        end
        if not (obj.NeverMove or obj._disableHits) or damage >= obj.Health then
          ENTITY.PO_Hit(e, x, y, z, fv.X * ib, fv.Y * ib + iu, fv.Z * ib)
        end
        WORLD.HitPhysicObject(he, x, y, z, fv.X * 150, fv.Y * 150, fv.Z * 150)
        if not CanBurning(obj) then
          self:HitWallSFX(e, x, y, z, nx, ny, nz)
        end
      else
        WORLD.HitPhysicObject(he, x, y, z, fv.X * 150, fv.Y * 150, fv.Z * 150)
        if Game.GMode == GModes.SingleGame then
          self:HitWallSFX(e, x, y, z, nx, ny, nz)
        end
      end
      CheckStartGlass(he, x, y, z, 0.1, fv.X * 50, fv.Y * 50, fv.Z * 50)
    end
    if self.ObjOwner.HasWeaponModifier or self._zoom > 0 then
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

function RifleFlameThrower:HitWallSFX(entity, x, y, z, nx, ny, nz)
  local t = Templates["RifleFlameThrower.CWeapon"]
  if entity then
    ENTITY.SpawnDecal(entity, "bullethole", x, y, z, nx, ny, nz)
  end
  local r = Quaternion:New(1, 0, 0, 0)
  local ay = math.atan2(nx, -nz) + 1.57
  r:FromEuler(0, ay, -1.57 + ny * 1.57)
  AddPFX("RifleHitWall", 0.2, Vector:New(x, y, z), r)
  if ny <= nx and nz <= nx then
    nx = nx + 0.5
    ny = ny + 0.5 * math.random(-1, 1)
    nz = nz + 0.5 * math.random(-1, 1)
  end
  if nx <= ny and ny >= nz then
    ny = ny + 0.5
    nx = nx + 0.5 * math.random(-1, 1)
    nz = nz + 0.5 * math.random(-1, 1)
  end
  if nx <= nz and ny <= nz then
    nz = nz + 0.5
    nx = nx + 0.5 * math.random(-1, 1)
    ny = ny + 0.5 * math.random(-1, 1)
  end
  local n = math.random(1, 1)
  for i = 1, n do
    local sizes = {
      0.3,
      0.5,
      0.8
    }
    local ke = AddItem("Kamyk.CItem", sizes[math.random(1, 3)], Vector:New(x + FRand(-0.2, 0.2), y + FRand(-0.2, 0.2), z + FRand(-0.2, 0.2)))
    local vx = nx * FRand(10, 15)
    local vy = ny * FRand(10, 15)
    local vz = nz * FRand(10, 15)
    ENTITY.SetVelocity(ke, vx, vy, vz)
    ENTITY.SetTimeToDie(ke, FRand(1, 2))
  end
  local obj = EntityToObject[entity]
  if obj and obj.s_SubClass and obj.s_SubClass.SoundsDefinitions and obj.s_SubClass.SoundsDefinitions.SoundHitByBullet and math.random(100) < 50 then
    obj:PlaySound("SoundHitByBullet", nil, nil, nil, nil, tx, ty, tz)
  elseif math.random(100) < 50 then
    t:Snd3D("bullet_hit_wall", x, y, z)
  end
end

function RifleFlameThrower:FireSFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["RifleFlameThrower.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  local ammocost = 1
  if self._zoom > 0 then
    ammocost = 1
  end
  if player then
    if not Game.NoAmmoLoss then
      player.Ammo.Rifle = player.Ammo.Rifle - ammocost
    end
    if 0 > player.Ammo.Rifle then
      player.Ammo.Rifle = 0
    end
    local cw = player:GetCurWeapon()
    if Game.RTFRapid then
      cw._ShotInterval = s.RapidFireTimeout
    else
      cw._ShotInterval = s.FireTimeout
    end
    if player == Player then
      if Game.RTFRapid then
        cw:SetAnim("shot1", true, 2)
      else
        cw:SetAnim("shot1", true)
      end
      cw:CamUpWhenShoot()
      if not Game.UpgradeRTF then
        cw:MuzzleFlashFX(1)
      end
      Game._EarthQuakeProc:Add(x, y, z, 2, 4, 0.1, 0.1, false)
    end
  end
  if Game.UpgradeRTF then
    if Game.RTFRapid then
      t:SndEnt("rtf_shot_supressor_r", pe)
    else
      t:SndEnt("rifle_shot_supressor", pe)
    end
  elseif Game.RTFRapid then
    t:SndEnt("rtf_rapidfire", pe)
  else
    t:SndEnt("rifle_shot", pe)
  end
  local globallowammo = CPlayer.s_SubClass.AmmoWarning.Rifle
  if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.Rifle then
    t:Snd2D("low_ammo")
  end
end

function RifleFlameThrower:OutOfAmmoFX(entity, fire)
  Templates["RifleFlameThrower.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("RifleFlameThrower.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")

function RifleFlameThrower:Render(delta)
  if Player ~= self.ObjOwner then
    return
  end
  if Game.TPP then
    return
  end
  if self._ActionState ~= "AltFire" or not (self.ObjOwner.Ammo.FlameThrower > 0) then
    return
  end
  self:EnableFX(2)
end

function RifleFlameThrower:ClientTick(delta)
end

function RifleFlameThrower:ComboCheck()
  if self._ActionState ~= "AltFire" or Game.GMode ~= GModes.SingleGame then
    return
  end
  local s = self:GetSubClass()
  if ENTITY.PO_IsActionState(self.ObjOwner._Entity, Actions.Fire) then
    if Player then
      Player.ExplosiveFired = true
    end
    Game:UpdateWeaponCounter(self)
    local s = self:GetSubClass()
    self:OnFinishAltFire()
    if self.ObjOwner.Ammo.FlameThrower < 50 then
      self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
      return
    end
    local obj = GObjects:Add(TempObjName(), CloneTemplate("NapalmGrenade.CItem"))
    obj.ObjOwner = self.ObjOwner
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rv = self.ObjOwner.RightVector
    y = y - 0.1 + Player._CamDisplacement
    local rmod = -0.15
    x = x - rv.X * rmod
    y = y - rv.Y * rmod
    z = z - rv.Z * rmod
    local b = self.ObjOwner:Trace(1.3)
    if not b then
      x, y, z = x + fv.X * 1.3, y + fv.Y * 1.3, z + fv.Z * 1.3
    end
    obj.Pos:Set(x, y, z)
    local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
    obj.Rot:FromEulerZYX(-fv.Y, -orientation + 1.57, 0)
    obj:Apply()
    obj.ExplosionStrength = s.NapalmGrenadeExplosionStrength
    obj.ExplosionRange = s.NapalmGrenadeExplosionRange
    obj.Damage = s.NapalmGrenadeDamage
    if self.ObjOwner.HasQuad then
      obj.Damage = math.floor(obj.Damage * 4)
    end
    obj.WMGasAmount = s.NapalmGrenadeWMGasAmount
    obj.WMGasDamage = s.NapalmGrenadeWMGasDamage
    if self.ObjOwner.HasQuad then
      obj.WMGasDamage = math.floor(obj.WMGasDamage * 4)
    end
    obj.WMGasRange = s.NapalmGrenadeWMGasRange
    obj.WMGasLifeTime = s.NapalmGrenadeWMGasLifeTime
    ENTITY.PO_EnableGravity(obj._Entity, false)
    ENTITY.SetVelocity(obj._Entity, fv.X * 20, fv.Y * 20, fv.Z * 20)
    local ax, ay, az = obj.Rot:TransformVector(0, 0, FRand(-20, -10))
    ENTITY.SetAngularVelocity(obj._Entity, ax, ay, az)
    self.ComboFX(self.ObjOwner._Entity)
    PlayLogicSound("FIRE", x, y, z, 26, 52, player)
  end
end

function RifleFlameThrower:ComboFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["DriverElectro.CWeapon"]
  local rf = Templates["RifleFlameThrower.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not Game.NoAmmoLoss then
      player.Ammo.FlameThrower = player.Ammo.FlameThrower - 50
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.AltFireTimeout * 53
    cw._ActionState = "Idle"
    if player == Player then
      cw:ForceAnim("ComboShot_" .. math.random(1, 2), false)
      cw:CamUpWhenShoot()
    end
  end
  QuadSound(pe)
  t:SndEnt("electrodisk_shot", pe)
  rf:SndEnt("blower_reload", pe)
  rf:SndEnt("Combo_Fire", pe)
end

Network:RegisterMethod("RifleFlameThrower.ComboFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function RifleFlameThrower:CheckHoldfiremode()
  self.Holdfiremode = false
end
