o._stakeTime = 0

function StakeGunGL:OnCreateEntity()
  self:ReloadTextures()
  self._lastfirestart = 0
  if Game.UpgradeStakeGun then
    Game.UpgradeStakeGun = false
  end
end

function StakeGunGL:OnPrecache()
  CloneTemplate("StakeGunGL.CWeapon"):LoadHUDData()
  Cache:PrecacheItem("Stake.CItem")
  Cache:PrecacheItem("Grenade.CItem")
  Cache:PrecacheItem("KamykWybuch.CItem")
  Cache:PrecacheItem("FlameThrowerGas.CItem")
  Cache:PrecacheTrail("trail_kolek")
  Cache:PrecacheTrail("trail_kolek_combo")
  Cache:PrecacheParticleFX("grenademodif")
  Cache:PrecacheParticleFX("Ai_SoulGrenade_Explo_FX")
end

function StakeGunGL:OnChangeWeapon()
  self._stakeTime = 0
end

function StakeGunGL:OnSelectWeapon()
  if self.Holdfiremode == true then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  self.Breakanim = false
end

function StakeGunGL:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
    MDL.SetMeshVisibility(self._Entity, "KolekShape", false)
    self._stakeTime = 3.5
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function o:MuzzleFlashFX()
  if not self._LightName or getfenv()[self._LightName] == nil then
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local a = AddAction({
      {
        "Light:a[1],a[2],a[3],200,200,150, 5, 8 , 1, 0,0.05,0.05"
      }
    }, nil, nil, x + fv.X * 1.5, y + 1.5, z + fv.Z * 1.5)
    self._LightName = a._Name
    self:MuzzleFlash("joint36", 0, 0, 0.03, 0.7, "particles/rm", FRand(0, 6.28))
  end
end

function StakeGunGL:SetSkin()
  if Game:GetProfile().AllowWS_StakeGun and Cfg.WeaponSkin_StakeGun == "Rust" then
    MATERIAL.Replace("models/kgr/kgr_PinMechanism_c", "models/kgr/kgr_PinMechanism_c_rust")
    MATERIAL.Replace("models/kgr/kgrboczki_c", "models/kgr/kgrboczki_c_rust")
    MATERIAL.Replace("models/kgr/kgrkorpus_c", "models/kgr/kgrkorpus_c_rust")
    MATERIAL.Replace("models/kgr/kgrlicznik_c", "models/kgr/kgrlicznik_c_rust")
    MATERIAL.Replace("models/kgr/kgrlufa_c", "models/kgr/kgrlufa_c_rust")
    MATERIAL.Replace("models/kgr/kgrnakladak_c", "models/kgr/kgrnakladak_c_rust")
    MATERIAL.Replace("models/kgr/kgrprowadnica_c", "models/kgr/kgrprowadnica_c_rust")
    MATERIAL.Replace("models/kgr/kgrrolki_c", "models/kgr/kgrrolki_c_rust")
    MATERIAL.Replace("models/kgr/kgrrury_c", "models/kgr/kgrrury_c_rust")
    MATERIAL.Replace("models/kgr/kgrsznurki_c", "models/kgr/kgrsznurki_c_rust")
    MATERIAL.Replace("models/kgr/kgrszyna_c", "models/kgr/kgrszyna_c_rust")
    MATERIAL.Replace("models/kgr/kgrwajhy_c", "models/kgr/kgrwajhy_c_rust")
    MATERIAL.Replace("models/kgr/Stake_c", "models/kgr/Stake_c_rust")
  else
    MATERIAL.Replace("models/kgr/kgr_PinMechanism_c", "models/kgr/kgr_PinMechanism_c")
    MATERIAL.Replace("models/kgr/kgrboczki_c", "models/kgr/kgrboczki_c")
    MATERIAL.Replace("models/kgr/kgrkorpus_c", "models/kgr/kgrkorpus_c")
    MATERIAL.Replace("models/kgr/kgrlicznik_c", "models/kgr/kgrlicznik_c")
    MATERIAL.Replace("models/kgr/kgrlufa_c", "models/kgr/kgrlufa_c")
    MATERIAL.Replace("models/kgr/kgrnakladak_c", "models/kgr/kgrnakladak_c")
    MATERIAL.Replace("models/kgr/kgrprowadnica_c", "models/kgr/kgrprowadnica_c")
    MATERIAL.Replace("models/kgr/kgrrolki_c", "models/kgr/kgrrolki_c")
    MATERIAL.Replace("models/kgr/kgrrury_c", "models/kgr/kgrrury_c")
    MATERIAL.Replace("models/kgr/kgrsznurki_c", "models/kgr/kgrsznurki_c")
    MATERIAL.Replace("models/kgr/kgrszyna_c", "models/kgr/kgrszyna_c")
    MATERIAL.Replace("models/kgr/kgrwajhy_c", "models/kgr/kgrwajhy_c")
    MATERIAL.Replace("models/kgr/Stake_c", "models/kgr/Stake_c")
  end
end

function StakeGunGL:ReloadTextures()
  if not self._Entity then
    return
  end
  self:SetSkin()
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function StakeGunGL:LoadHUDData()
  self._matcomboIcon = MATERIAL.Create("HUD/hud_multi/Main/eskulap", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
end

function StakeGunGL:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  local gricon = Hud._matGrenadeIcon
  local grndammo = Player.Ammo.Grenades
  if Game.UpgradeStakeGun then
    gricon = Hud._matKgrUpgrIcon
    grndammo = Player.Ammo.Grenades / 2
  end
  if not INP.IsFireSwitched() and (Game.SwitchFire[3] or not Cfg.SwitchFire[3]) and (Cfg.SwitchFire[3] or not Game.SwitchFire[3]) then
    Hud:Quad(Hud._matStakeIcon, (1024 - 45 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(gricon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 70 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Stakes), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Stakes)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", grndammo), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
  else
    Hud:Quad(gricon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 24 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matStakeIcon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", grndammo), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Stakes), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Stakes)
  end
  Hud:Quad(self._matcomboIcon, (1024 - 140 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 35 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
end

function StakeGunGL:Client_FirePrediction(first)
  if first and self.ObjOwner.Ammo.Stakes > 0 then
    RawCallMethod(self.FireSFX, self.ObjOwner._Entity)
    self.AfterPrediction = true
    Game:Print("Fire - prediction")
  end
end

function StakeGunGL:DropGLShell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("grenade_40mm_emptyShell.CItem"))
  local j = MDL.GetJointIndex(self._Entity, "joint49")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, -1.2, -1.3, -1.4)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function StakeGunGL:Fire(prevstate)
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.Stakes > 0 then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    local obj = GObjects:Add(TempObjName(), CloneTemplate("Stake.CItem"))
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rv = self.ObjOwner.RightVector
    y = y - 0.2 + Player._CamDisplacement
    local rmod = -0.13
    x = x - rv.X * rmod
    y = y - rv.Y * rmod
    z = z - rv.Z * rmod
    obj._lastTraceStartPoint = Vector:New(x, y, z)
    obj.Pos:Set(x + fv.X * 1.5, y + fv.Y * 1.5, z + fv.Z * 1.5)
    obj.Rot:FromNormalZ(fv.X, fv.Y, fv.Z)
    obj.ObjOwner = self.ObjOwner
    obj:Apply()
    obj.Damage = s.StakeDamage
    if self.ObjOwner.HasQuad then
      obj.Damage = math.floor(obj.Damage * 4)
    end
    obj.BurningDamage = s.BurningStakeDamage
    if self.ObjOwner.HasQuad then
      obj.BurningDamage = math.floor(obj.BurningDamage * 4)
    end
    if self.ObjOwner.HasWeaponModifier then
      obj.BurnAfterTime = 0.05
    else
      obj.BurnAfterTime = s.BurnStakeAfterTime
    end
    obj.EnemyThrowBack = s.EnemyThrowBack
    obj.EnemyThrowUp = s.EnemyThrowUp
    local speed = s.StakeSpeed
    if self.ObjOwner.HasWeaponModifier then
      speed = speed * 1.6
    end
    ENTITY.SetVelocity(obj._Entity, fv.X * speed, fv.Y * speed, fv.Z * speed)
    ENTITY.PO_EnableGravity(obj._Entity, false)
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 24, self.ObjOwner)
    self.FireSFX(self.ObjOwner._Entity)
    return obj
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 1)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function StakeGunGL:OnFinishFire(oldstate)
end

function StakeGunGL:AltFire()
  local s = self:GetSubClass()
  local ammolimit = 0
  if Game.UpgradeStakeGun then
    ammolimit = s.Ammolimit - 1
  end
  local grammo = self.ObjOwner.Ammo.Grenades
  if ammolimit < grammo then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    if Player then
      Player.ExplosiveFired = true
    end
    local gltmpl = "Grenade.CItem"
    if Game.UpgradeStakeGun == true then
      gltmpl = "SoulGrenade.CItem"
    end
    local obj = GObjects:Add(TempObjName(), CloneTemplate(gltmpl))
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
    if Game.UpgradeStakeGun then
      obj.ExplosionRange = math.floor(obj.ExplosionRange * 1.2)
      obj.Damage = math.floor(obj.Damage * 1.4)
    end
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
    if Game.UpgradeStakeGun then
      gvf = math.floor(gvf * 2.2)
      gvu = math.floor(gvu * 1.1)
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

function StakeGunGL:OnTick(delta)
  if self._stakeTime > 0 then
    self._stakeTime = self._stakeTime - delta
  else
    if self._stakeTime < 0 then
      self._stakeTime = 0
    end
    if 0 < self.ObjOwner.Ammo.Stakes then
      MDL.SetMeshVisibility(self._Entity, "KolekShape", true)
    else
      MDL.SetMeshVisibility(self._Entity, "KolekShape", false)
    end
  end
  local profile = Game:GetProfile()
  if profile.WeaponUpg_KGR_ImprovedGL == false then
    Game.UpgradeStakeGun = false
  end
  if profile.WeaponUpg_KGR_ImprovedGL and not self.Holdfiremode and ENTITY.PO_IsEnabled(Player._Entity) and (INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 1 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 1) then
    if Game.UpgradeStakeGun == true then
      self:ForceAnim("unload_slg_gr_" .. math.random(1, 2), false)
    else
      self:ForceAnim("load_slg_gr_" .. math.random(1, 2), false)
    end
    self._ActionState = "changefiremode"
    self.Holdfiremode = true
    if Game.UpgradeStakeGun then
      Game.UpgradeStakeGun = false
    else
      Game.UpgradeStakeGun = true
    end
  end
  if profile.WeaponUpg_KGR_ImprovedGL then
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", true)
  else
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", false)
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
  if self.ObjOwner.Ammo.Stakes == 0 then
    self.NeedReload = true
  end
  if self.NeedReload and 0 < self.ObjOwner.Ammo.Stakes then
    self:ForceAnim("ReloadStake", false)
    self._ActionState = "Reload"
    self.NeedReload = false
    MDL.SetMeshVisibility(self._Entity, "KolekShape", false)
    self._stakeTime = 0.3
  end
end

function StakeGunGL:FireSFX(pe, prediction)
  local player = EntityToObject[pe]
  local t = Templates["StakeGunGL.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  local fx = true
  if player and player._Class ~= "CPlayer" then
    MsgBox("Bad player object: " .. player._Class)
  end
  if player then
    if not WEAPON_PREDICTION then
      if not Game.NoAmmoLoss then
        player.Ammo.Stakes = player.Ammo.Stakes - 1
      end
      if player.Ammo.Stakes < 0 then
        player.Ammo.Stakes = 0
      end
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.FireTimeout
    cw._ActionState = "Idle"
    if cw.AfterPrediction then
      fx = false
      cw.AfterPrediction = false
    end
    if player == Player then
      if player.Ammo.Stakes >= 1 then
        cw:ForceAnim("pinshot_" .. math.random(1, 5), false)
      else
        cw:ForceAnim("shot_endstakes", false)
      end
      MDL.SetMeshVisibility(cw._Entity, "KolekShape", false)
      cw._stakeTime = 0.8
    end
  end
  if fx then
    t:SndEnt("stake_shot", pe)
    QuadSound(pe)
  end
end

Network:RegisterMethod("StakeGunGL.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function StakeGunGL:AltFireSFX(pe, ge)
  local player = EntityToObject[pe]
  local t = Templates["StakeGunGL.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not Game.NoAmmoLoss then
      if Game.UpgradeStakeGun then
        player.Ammo.Grenades = player.Ammo.Grenades - s.Ammolimit
      else
        player.Ammo.Grenades = player.Ammo.Grenades - 1
      end
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.AltFireTimeout
    if Game.UpgradeStakeGun then
      cw.ShotTimeOut = s.UpgrFireTimeout
    end
    cw._ActionState = "Idle"
    Game._EarthQuakeProc:Add(x, y, z, 2, 4, s.ShotCamMove, s.ShotCamRotate, false)
    if player == Player then
      if Game.UpgradeStakeGun then
        cw:ForceAnim("glshot", false)
      else
        cw:ForceAnim("grshot", false)
      end
      cw:MuzzleFlashFX()
      cw:CamUpWhenShoot()
    end
    if player.HasWeaponModifier then
      local pfx = AddPFX("grenademodif", 0.2)
      ENTITY.RegisterChild(ge, pfx)
    end
  end
  if Game.UpgradeStakeGun then
    t:SndEnt("Upgr_kgr_gl_fire_" .. math.random(1, 3), pe)
    t:SndEnt("Upgr_kgr_gl_fire_addon_" .. math.random(1, 2), pe)
  else
    t:SndEnt("grenade_shot", pe)
    t:SndEnt("grenade_reload", pe)
  end
  QuadSound(pe)
  local globallowammo = CPlayer.s_SubClass.AmmoWarning.Grenades
  if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.Grenades then
    t:Snd2D("low_ammo")
  end
end

Network:RegisterMethod("StakeGunGL.AltFireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "ee")

function StakeGunGL:OnFinishAnim(anim)
  if anim == "glshot" then
    if Game.UpgradeStakeGun == true and self.ObjOwner.Ammo.Grenades <= 1 then
      self:SetAnim("unload_slg_gr_" .. math.random(1, 2), false)
      Game.UpgradeStakeGun = false
    else
      self:SetAnim("reload_slg_gr_" .. math.random(1, 3), false)
    end
  end
  if anim == "load_slg_gr_1" or anim == "load_slg_gr_2" or anim == "reload_slg_gr_1" or anim == "reload_slg_gr_2" or anim == "reload_slg_gr_3" or anim == "unload_slg_gr_1" or anim == "unload_slg_gr_2" then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  if anim == "respect" or anim == "ReloadStake" or anim == "respectUpgrade" then
    self.NeedReload = false
    self._ActionState = "Idle"
  end
end

function StakeGunGL:OutOfAmmoFX(entity, fire)
  Templates["StakeGunGL.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("StakeGunGL.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")
