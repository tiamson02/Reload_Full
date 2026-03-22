if Game:GetProfile().AllowWS_HellGunMode and Cfg.WeaponMode_HellGun == "ElectroPlasma" then
  o.Template = "ElectroPlasma.CItem"
else
  o.Template = "Plasma.CItem"
end

function HellGun:OnCreateEntity()
  self:ReloadTextures()
  self._lastfirestart = 0
end

function HellGun:OnPrecache()
  CloneTemplate("HellGun.CWeapon"):LoadHUDData()
  Cache:PrecacheItem("Plasma.CItem")
  Cache:PrecacheItem("Plasma_shell.CItem")
  Cache:PrecacheItem("PlasmaGrenade.CItem")
  Cache:PrecacheParticleFX("Ai_PlasmaRifle_FX")
end

function HellGun:MuzzleFlashFX(mode)
  if mode == 1 then
    self:MuzzleFlash("joint5", -1.4, 0.3, 0.05, 0.7, "particles/fire_blast", FRand(1, 6))
  elseif mode == 2 then
    self:MuzzleFlash("joint5", -1.5, 0.1, 0, 0.7)
    self:MuzzleFlash("joint5", -3, 0, -0.2, 1.3)
  end
end

function HellGun:OnSelectWeapon()
  self.Breakanim = false
end

function HellGun:OnChangeWeapon()
end

function HellGun:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function HellGun:OnFinishAnim(anim)
  if anim == "respect" then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if anim == "ReloadAmmo_1" or anim == "ReloadAmmo_2" then
    self.NeedReload = false
    self._ActionState = "Idle"
  end
end

function HellGun:SetSkin()
  if Game:GetProfile().AllowWS_HellGun and Cfg.WeaponSkin_HellGun == "Alpha" then
    MATERIAL.Replace("models/GRFL/GRFL_KorpusC", "models/GRFL/GRFL_KorpusC_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_Korpus_pb", "models/GRFL/GRFL_Korpus_pb_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_lufaC", "models/GRFL/GRFL_lufaC_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_lufa_pb", "models/GRFL/GRFL_lufa_pb_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_MagazC", "models/GRFL/GRFL_MagazC_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_Magaz_pb", "models/GRFL/GRFL_Magaz_pb_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_OslAC", "models/GRFL/GRFL_OslAC_pcf")
    MATERIAL.Replace("models/GRFL/GRFL_Osl_pb", "models/GRFL/GRFL_Osl_pb_pcf")
  else
    MATERIAL.Replace("models/GRFL/GRFL_KorpusC", "models/GRFL/GRFL_KorpusC")
    MATERIAL.Replace("models/GRFL/GRFL_Korpus_pb", "models/GRFL/GRFL_Korpus_pb")
    MATERIAL.Replace("models/GRFL/GRFL_lufaC", "models/GRFL/GRFL_lufaC")
    MATERIAL.Replace("models/GRFL/GRFL_lufa_pb", "models/GRFL/GRFL_lufa_pb")
    MATERIAL.Replace("models/GRFL/GRFL_MagazC", "models/GRFL/GRFL_MagazC")
    MATERIAL.Replace("models/GRFL/GRFL_Magaz_pb", "models/GRFL/GRFL_Magaz_pb")
    MATERIAL.Replace("models/GRFL/GRFL_OslAC", "models/GRFL/GRFL_OslAC")
    MATERIAL.Replace("models/GRFL/GRFL_Osl_pb", "models/GRFL/GRFL_Osl_pb")
  end
end

function HellGun:ReloadTextures()
  if not self._Entity then
    return
  end
  self:SetSkin()
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function HellGun:LoadHUDData()
end

function HellGun:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  if not INP.IsFireSwitched() and (Game.SwitchFire[8] or not Cfg.SwitchFire[8]) and (Cfg.SwitchFire[8] or not Game.SwitchFire[8]) then
    Hud:Quad(Hud._matPlasmaIcon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 23 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matNapalmIcon, (1024 - 67 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.PhantomBlades), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.PhantomBlades)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.NapalmGrenades), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.NapalmGrenades)
  else
    Hud:Quad(Hud._matNapalmIcon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 23 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matPlasmaIcon, (1024 - 67 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.NapalmGrenades), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.NapalmGrenades)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.PhantomBlades), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.PhantomBlades)
  end
end

function HellGun:Client_FirePrediction(first)
  if first and self.ObjOwner.Ammo.PhantomBlades > 0 then
    RawCallMethod(self.FireSFX, self.ObjOwner._Entity)
    self.AfterPrediction = true
    Game:Print("Fire - prediction")
  end
end

function HellGun:Fire(prevstate)
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.PhantomBlades > 0 and not self.ObjOwner._jammed then
    if Player then
      Player.ExplosiveFired = true
    end
    Game:UpdateWeaponCounter(self)
    local obj = GObjects:Add(TempObjName(), CloneTemplate(self.Template))
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rv = self.ObjOwner.RightVector
    y = y - 0.2 + Player._CamDisplacement
    local rmod = -0.2
    x = x - rv.X * rmod
    y = y - rv.Y * rmod
    z = z - rv.Z * rmod
    local b = self.ObjOwner:Trace(0.2)
    if not b then
      x, y, z = x + fv.X * 1, y + fv.Y * 1, z + fv.Z * 1
    end
    obj.Pos:Set(x, y, z)
    obj.Rot:FromEulerZYX(1.57 - fv.Y, -orientation + 1.5, 0)
    obj:Apply()
    obj.ObjOwner = self.ObjOwner
    local speed = s.PlasmaSpeed
    if self.ObjOwner.HasWeaponModifier then
      speed = speed * 2
    end
    ENTITY.SetVelocity(obj._Entity, fv.X * speed + FRand(s.PlasmaSpreadingUp, s.PlasmaSpreadingDown), fv.Y * speed + FRand(s.PlasmaSpreadingUp, s.PlasmaSpreadingDown), fv.Z * speed + FRand(s.PlasmaSpreadingUp, s.PlasmaSpreadingDown))
    ENTITY.PO_EnableGravity(obj._Entity, false)
    obj.ExplosionStrength = s.PlasmaExplosionStrength
    obj.ExplosionRange = s.PlasmaExplosionRange
    obj.Damage = s.PlasmaDamage
    if self.ObjOwner.HasQuad then
      obj.Damage = math.floor(obj.Damage * 4)
    end
    if Game:GetProfile().AllowWS_HellGunMode and Cfg.WeaponMode_HellGun == "ElectroPlasma" then
      obj.Damage = obj.Damage * 1.5
    end
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 30, self.ObjOwner)
    self.FireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 1)
    self.ShotTimeOut = s.FireTimeout
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function HellGun:FireSFX(pe, prediction)
  local player = EntityToObject[pe]
  local t = Templates["HellGun.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not WEAPON_PREDICTION and not Game.NoAmmoLoss then
      player.Ammo.PhantomBlades = player.Ammo.PhantomBlades - 1
    end
    local cw = player:GetCurWeapon()
    cw._ActionState = "Idle"
    cw.ShotTimeOut = s.FireTimeout
    if cw.AfterPrediction then
      cw.AfterPrediction = false
    end
    Game._EarthQuakeProc:Add(x, y, z, 15, 4, s.ShotCamMove, s.ShotCamRotate, false)
    cw:MuzzleFlashFX(1)
    cw:ForceAnim("shot" .. math.random(2, 7), false)
    if Cfg.SpecialEffects then
      cw:Dropshell()
    end
    cw:CamUpWhenShoot()
  end
  local globallowammo = CPlayer.s_SubClass.AmmoWarning.PhantomBlades
  if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.PhantomBlades then
    t:Snd2D("low_ammo")
  else
    t:SndEnt("Plasma_shot", pe)
  end
  t:SndEnt("PLPlasma_shot", pe)
  QuadSound(pe)
end

Network:RegisterMethod("HellGun.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function HellGun:OnReloadFX(pe, ammo)
  local t = Templates["HellGun.CWeapon"]
  local s = t:GetSubClass()
  local player = EntityToObject[pe]
  if player then
    player.Ammo.PhantomBlades = ammo
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.ReloadTimeout
    cw._ActionState = "Idle"
    cw._fire = false
    cw._shotNr = 0
    if player.Ammo.PhantomBlades > 0 and Cfg.ViewWeaponModel then
      local fx1 = AddPFX("Ai_Hellgun_Smoke_FX", 1)
      local fx2 = AddPFX("Ai_Shotgun_FX_2", 0.5)
      ENTITY.RegisterChild(cw._Entity, fx1)
      ENTITY.RegisterChild(cw._Entity, fx2)
      local joint = MDL.GetJointIndex(cw._Entity, "joint5")
      PARTICLE.SetParentOffset(fx1, -2, 0.1, -0.2, joint, nil, nil, nil, 0, 0, -math.pi / 2)
      PARTICLE.SetParentOffset(fx2, -2, 0.1, -0.1, joint, nil, nil, nil, 0, 0, -math.pi / 2)
    end
    if player == Player then
      cw:SetAnim("shot1", false)
    end
    t:SndEnt("Plasma_Reload", pe)
    if player.Ammo.PhantomBlades == 0 then
    else
      t:SndEnt("Plasma_shot_Alt", pe)
    end
  end
end

Network:RegisterMethod("HellGun.OnReloadFX", NCallOn.ServerAndSingleClient, NMode.Reliable, "eu")

function HellGun:OnFinishFire(oldstate)
  self.OnReloadFX(self.ObjOwner.ClientID, self.ObjOwner._Entity, self.ObjOwner.Ammo.PhantomBlades)
end

function HellGun:Dropshell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("Plasma_shell.CItem"))
  local j = MDL.GetJointIndex(self._Entity, "joint3")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, -1.2, -0.6, -1.2)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function HellGun:OnClientTick(delta)
  if Game.hideweaponhand then
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", false)
  else
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", true)
  end
  if self.Breakanim and (INP.Action(Actions.Fire) or INP.Action(Actions.AltFire)) then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if self.ObjOwner.Ammo.PhantomBlades == 0 then
    self.NeedReload = true
  end
  if self.NeedReload and self.ObjOwner.Ammo.PhantomBlades > 0 then
    self:ForceAnim("ReloadAmmo_" .. math.random(1, 2), false)
    self._ActionState = "Reload"
    self.NeedReload = false
  end
end

function HellGun:AltFire()
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.NapalmGrenades > 0 then
    if Player then
      Player.ExplosiveFired = true
    end
    Game:UpdateWeaponCounter(self)
    local obj = GObjects:Add(TempObjName(), CloneTemplate("PlasmaGrenade.CItem"))
    obj.ObjOwner = self.ObjOwner
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rv = self.ObjOwner.RightVector
    y = y - 0.2 + Player._CamDisplacement
    local rmod = -0.13
    x = x - rv.X * rmod
    y = y - rv.Y * rmod
    z = z - rv.Z * rmod
    local b = self.ObjOwner:Trace(1.3)
    if not b then
      x, y, z = x + fv.X * 1.3, y + fv.Y * 1.3, z + fv.Z * 1.3
    end
    obj.Pos:Set(x, y, z)
    obj.Rot:FromNormalY(fv.X, fv.Y, fv.Z)
    obj:Apply()
    obj.ExplosionStrength = s.GrenadeExplosionStrength
    obj.ExplosionRange = s.GrenadeExplosionRange
    obj.Damage = s.GrenadeDamage
    if self.ObjOwner.HasQuad then
      obj.Damage = math.floor(obj.Damage * 4)
    end
    obj.WMGasAmount = s.GrenadeWMGasAmount
    obj.WMGasDamage = s.GrenadeWMGasDamage
    if self.ObjOwner.HasQuad then
      obj.WMGasDamage = math.floor(obj.WMGasDamage * 4)
    end
    obj.WMGasRange = s.GrenadeWMGasRange
    obj.WMGasLifeTime = s.GrenadeWMGasLifeTime
    local pvx, pvy, pvz = ENTITY.GetVelocity(self.ObjOwner._Entity)
    pvx, pvy, pvz = pvx * math.abs(fv.X) * 0.7, pvy * math.abs(fv.Y) / 2 * 0.7, pvz * math.abs(fv.Z) * 0.7
    local gvf = s.GrenadeVelocityForward
    local gvu = s.GrenadeVelocityUp
    if self.ObjOwner.HasWeaponModifier then
      gvf = gvf * 1.5
      gvu = gvu * 0.5
    end
    ENTITY.SetVelocity(obj._Entity, fv.X * gvf + pvx, fv.Y * gvf + gvu + pvy, fv.Z * gvf + pvz)
    local a = FRand(2, 3)
    ENTITY.SetAngularVelocity(obj._Entity, fv.Z * a, 0, -fv.X * a)
    self.AltFireSFX(self.ObjOwner._Entity, obj._Entity)
    PlayLogicSound("FIRE", x, y, z, 26, 52, player)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function HellGun:AltFireSFX(pe, ge)
  local player = EntityToObject[pe]
  local t = Templates["HellGun.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not Game.NoAmmoLoss then
      player.Ammo.NapalmGrenades = player.Ammo.NapalmGrenades - 1
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.AltFireTimeout
    cw._ActionState = "Idle"
    Game._EarthQuakeProc:Add(x, y, z, 2, 4, s.ShotCamMove, s.ShotCamRotate, false)
    if player == Player then
      cw:MuzzleFlashFX(2)
      cw:ForceAnim("grshot", false)
      cw:CamUpWhenShoot()
    end
  end
  t:SndEnt("grenade_shot", pe)
  t:SndEnt("grenade_reload", pe)
  QuadSound(pe)
end

Network:RegisterMethod("HellGun.AltFireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "ee")

function HellGun:OutOfAmmoFX(entity, fire)
  Templates["HellGun.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("HellGun.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")
