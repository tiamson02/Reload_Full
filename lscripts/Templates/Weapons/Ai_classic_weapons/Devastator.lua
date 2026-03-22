if Game:GetProfile().AllowWS_RailgunMode and Cfg.WeaponMode_Railgun == "FireRail" then
  o.Template = "Railgun.CItem"
  o.TemplateShell = "Rail_fire_shell.CItem"
else
  o.Template = "Railgun_Ultra.CItem"
  o.TemplateShell = "Rail_shell.CItem"
end

function Devastator:OnCreateEntity()
  self:ReloadTextures()
  self._lastfirestart = 0
end

function Devastator:OnPrecache()
  CloneTemplate("Devastator.CWeapon"):LoadHUDData()
  Cache:PrecacheItem("hainKamyk.CItem")
  Cache:PrecacheItem("ExplosiveShells.CItem")
  Cache:PrecacheItem("Devastator_shell.CItem")
  Cache:PrecacheDecal("bullethole")
  if Game:GetProfile().AllowWS_RailgunMode and Cfg.WeaponMode_Railgun == "FireRail" then
    Cache:PrecacheItem("Railgun.CItem")
    Cache:PrecacheItem("Rail_fire_shell.CItem")
  else
    Cache:PrecacheItem("Railgun_Ultra.CItem")
    Cache:PrecacheItem("Rail_shell.CItem")
  end
end

function Devastator:OnSelectWeapon()
  self.Breakanim = false
  if self.Holdfiremode == true then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
end

function Devastator:OnChangeWeapon()
end

function Devastator:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function Devastator:SetSkin()
  if Game:GetProfile().AllowWS_Devastator and Cfg.WeaponSkin_Devastator == "Classic" then
    MATERIAL.Replace("models/DRG/elements1C", "models/DRG/elements1C_classic")
    MATERIAL.Replace("models/DRG/elements1_s", "models/DRG/elements1_s")
    MATERIAL.Replace("models/DRG/elements1R_s", "models/DRG/elements1R_s_classic")
    MATERIAL.Replace("models/DRG/elements2_2", "models/DRG/elements2_2_classic")
    MATERIAL.Replace("models/DRG/elements2c", "models/DRG/elements2c_classic")
    MATERIAL.Replace("models/DRG/elements2R_2", "models/DRG/elements2R_2_classic")
    MATERIAL.Replace("models/DRG/oczko1", "models/DRG/oczko1_classic")
    MATERIAL.Replace("models/DRG/oczkoC", "models/DRG/oczkoC_classic")
  elseif Game:GetProfile().AllowWS_Devastator and Cfg.WeaponSkin_Devastator == "Old" then
    MATERIAL.Replace("models/DRG/elements1C", "models/DRG/elements1C_af")
    MATERIAL.Replace("models/DRG/elements1_s", "models/DRG/elements1_s_af")
    MATERIAL.Replace("models/DRG/elements1R_s", "models/DRG/elements1R_s_af")
    MATERIAL.Replace("models/DRG/elements2_2", "models/DRG/elements2_2_af")
    MATERIAL.Replace("models/DRG/elements2c", "models/DRG/elements2c_af")
    MATERIAL.Replace("models/DRG/elements2R_2", "models/DRG/elements2R_2_af")
    MATERIAL.Replace("models/DRG/oczko1", "models/DRG/oczko1_af")
    MATERIAL.Replace("models/DRG/oczkoC", "models/DRG/oczkoC_af")
  else
    MATERIAL.Replace("models/DRG/elements1C", "models/DRG/elements1C")
    MATERIAL.Replace("models/DRG/elements1_s", "models/DRG/elements1_s")
    MATERIAL.Replace("models/DRG/elements1R_s", "models/DRG/elements1R_s")
    MATERIAL.Replace("models/DRG/elements2_2", "models/DRG/elements2_2")
    MATERIAL.Replace("models/DRG/elements2c", "models/DRG/elements2c")
    MATERIAL.Replace("models/DRG/elements2R_2", "models/DRG/elements2R_2")
    MATERIAL.Replace("models/DRG/oczko1", "models/DRG/oczko1")
    MATERIAL.Replace("models/DRG/oczkoC", "models/DRG/oczkoC")
  end
end

function Devastator:ReloadTextures()
  if not self._Entity then
    return
  end
  self:SetSkin()
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function Devastator:LoadHUDData()
end

function Devastator:MuzzleFlashFX(mode)
  if not self._LightName or getfenv()[self._LightName] == nil then
    local light = light
    if mode == 1 then
      light = AddAction({
        {
          "Light:PX,PY+2.3,PZ,255,255,215, 5, 8 , 2, 0,0,0.2"
        }
      })
      self:MuzzleFlash("joint5", -0.9, -0.2, 0, 0.7)
      self:MuzzleFlash("joint5", -0.9, -0.2, -0.3, 0.7)
    elseif mode == 2 then
      if Game:GetProfile().AllowWS_RailgunMode and Cfg.WeaponMode_Railgun == "FireRail" then
        light = AddAction({
          {
            "Light:PX,PY+2.3,PZ,250,170,80, 5, 8 , 1.5, 0.05,0.1,0.15"
          }
        })
      else
        light = AddAction({
          {
            "Light:PX,PY+2.3,PZ,35,45,215, 5, 8 , 1.5, 0.05,0.1,0.15"
          }
        })
      end
      self:MuzzleFlash("joint5", -0.9, -0.2, 0.1, 0.7)
      self:MuzzleFlash("joint5", -0.9, -0.2, -0.3, 0.7)
      self:MuzzleFlash("joint5", -1, 0.2, 0, 0.4)
      self:MuzzleFlash("joint5", 0, 0.2, 0, 0.4)
      self:MuzzleFlash("joint5", -2, 0.2, 0, 0.4)
    end
    self._LightName = light._Name
  end
end

function Devastator:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  if not INP.IsFireSwitched() and (Game.SwitchFire[9] or not Cfg.SwitchFire[9]) and (Cfg.SwitchFire[9] or not Game.SwitchFire[9]) then
    Hud:Quad(Hud._matDevastatorIcon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matRailIcon, (1024 - 67 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.ExplosiveShell), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.ExplosiveShell)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Railgun), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Railgun)
  else
    Hud:Quad(Hud._matRailIcon, (1024 - 43 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 23 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matDevastatorIcon, (1024 - 67 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Railgun), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Railgun)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.ExplosiveShell), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.ExplosiveShell)
  end
end

function Devastator:Fire()
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.ExplosiveShell > s.Ammolimit then
    if Player then
      Player.ExplosiveFired = true
    end
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    for i = 1, 2 do
      local obj = GObjects:Add(TempObjName(), CloneTemplate("ExplosiveShells.CItem"))
      local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
      local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
      local fv = self.ObjOwner.ForwardVector
      local rv = self.ObjOwner.RightVector
      local zz = 0.25
      if i == 2 then
        zz = -zz
      end
      x = x + rv.X * zz
      z = z + rv.Z * zz
      local b = self.ObjOwner:Trace(0.2)
      if not b then
        x, y, z = x + fv.X * 1, y + fv.Y * 1, z + fv.Z * 1
      end
      obj.Pos:Set(x + fv.X * 1, y + fv.Y * 1, z + fv.Z * 1)
      obj.Rot:FromNormalZ(fv.X, fv.Y, fv.Z)
      obj:Apply()
      obj.ObjOwner = self.ObjOwner
      local speed = s.ExplosiveShellSpeed
      ENTITY.SetVelocity(obj._Entity, fv.X * speed, fv.Y * speed, fv.Z * speed)
      ENTITY.PO_EnableGravity(obj._Entity, false)
      obj.ExplosionStrength = s.ExplosiveShellExplosionStrength
      obj.ExplosionRange = s.ExplosiveShellExplosionRange
      obj.Damage = s.ExplosiveShellDamage
      if self.ObjOwner.HasQuad then
        obj.Damage = math.floor(obj.Damage * 4)
      end
      if self.ObjOwner.HasWeaponModifier then
        obj.Damage = s.ExplosiveShellDamage * 2
        obj.ExplosionRange = s.ExplosiveShellExplosionRange * 1.5
      end
    end
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 30, self.ObjOwner)
    self.FireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 1)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(2), Cfg.chatvolume, nil, true)
    end
  end
end

function Devastator:DropShell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("Devastator_shell.CItem"))
  local j = MDL.GetJointIndex(self._Entity, "joint2")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, 1.3, 0.9, -1.3)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function Devastator:DropRailShell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate(self.TemplateShell))
  local j = MDL.GetJointIndex(self._Entity, "joint5")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, 0.2, -0.5, -0.5)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function Devastator:OnUpdate()
end

function Devastator:AltFire()
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.Railgun > 0 and not self.ObjOwner._jammed then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    for i = 1, 2 do
      local obj = GObjects:Add(TempObjName(), CloneTemplate(self.Template))
      local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
      local fv = self.ObjOwner.ForwardVector
      local rv = self.ObjOwner.RightVector
      local zz = 0.2
      local rmod = -0.05
      if i == 2 then
        zz = -zz * rmod
      end
      x = x + rv.X * zz
      z = z + rv.Z * zz
      local b = self.ObjOwner:Trace(1)
      local raildist = 2
      if not b then
        x, y, z = x + fv.X * raildist, y + fv.Y * raildist, z + fv.Z * raildist
      end
      obj.Pos:Set(x, y, z)
      local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
      obj.Rot:FromEulerZYX(-fv.Y, -orientation + 1.57, 0)
      obj:Apply()
      obj.ObjOwner = self.ObjOwner
      ENTITY.SetVelocity(obj._Entity, fv.X * s.Slugspeed, fv.Y * s.Slugspeed, fv.Z * s.Slugspeed)
      local ax, ay, az = obj.Rot:TransformVector(45, 0, 0)
      ENTITY.SetAngularVelocity(obj._Entity, ax, ay, az)
      ENTITY.PO_EnableGravity(obj._Entity, false)
    end
    local cx, cy, cz = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rot = Quaternion:New_FromNormalZ(fv.X, fv.Y, fv.Z)
    for i = 1, s.MaxTraces do
      local r = s.SlugRadius
      local sx, sy = RadiusRandom2D(r)
      local sz = s.SlugRange
      sx, sy, sz = rot:TransformVector(sx, sy, sz)
      local b, d, x, y, z, nx, ny, nz, he, e = self.ObjOwner:TraceToPoint(cx + sx, cy + sy, cz + sz)
      if b then
        local obj = EntityToObject[e]
        local damagex
        if obj and obj.IsBoss then
          damagex = s.SlugMax
        else
          damagex = s.SlugDamage
        end
        if obj and obj.OnDamage then
          obj:OnDamage(damagex, self.ObjOwner, AttackTypes.Railgun, x, y, z, nx, ny, nz, he)
        end
        if obj and obj._died and obj._gibbed and not obj.demonHitDisable then
          obj._gibbedByDemon = Vector:New(fv.X * s.AltPhysicsImpulse, fv.Y * s.AltPhysicsImpulse, fv.Z * s.AltPhysicsImpulse)
        end
        if not obj or obj and not obj.demonHitDisable then
          WORLD.HitPhysicObject(he, x, y, z, fv.X * s.AltPhysicsImpulse, fv.Y * s.AltPhysicsImpulse, fv.Z * s.AltPhysicsImpulse)
        end
      end
    end
    self._ActionState = "Idle"
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 26, self.ObjOwner)
    self.AltFireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(2), Cfg.chatvolume, nil, true)
    end
  end
end

function Devastator:AltFireSFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["Devastator.CWeapon"]
  local s = Templates["Devastator.CWeapon"]:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    if not Game.NoAmmoLoss then
      player.Ammo.Railgun = player.Ammo.Railgun - 1
    end
    if player.Ammo.Railgun < 0 then
      player.Ammo.Railgun = 0
    end
    Game._EarthQuakeProc:Add(x, y, z, 3, 6, 0.5, 0.5, false)
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.AltFireTimeout
    cw._ActionState = "Idle"
    local animmin, animmax = 1, 4
    if math.random(100) >= 80 then
      animmin = 5
      animmax = 6
    end
    cw:ForceAnim("railshot_" .. math.random(animmin, animmax), false)
    cw:MuzzleFlashFX(2)
    cw:CamUpWhenShoot()
  end
  t:SndEnt("Railgun_ultra_shot", pe)
  t:SndEnt("rail_trail", pe)
  QuadSound(pe)
end

Network:RegisterMethod("Devastator.AltFireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function Devastator:OnClientTick(delta)
  if Game.hideweaponhand then
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", false)
  else
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", true)
  end
  if self.Breakanim and (INP.Action(Actions.Fire) or INP.Action(Actions.AltFire)) then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if not self.Holdfiremode and ENTITY.PO_IsEnabled(Player._Entity) and (INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 1 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 1) then
    self:ForceAnim("checkAmmo", false)
    self._ActionState = "checkAmmo"
    self.Holdfiremode = true
  end
  if self.ObjOwner.Ammo.ExplosiveShell < 2 then
    self.NeedReload = true
  end
  if self.NeedReload and 1 < self.ObjOwner.Ammo.ExplosiveShell then
    self:ForceAnim("Reload_" .. math.random(6), false)
    self._ActionState = "Reload"
    self.NeedReload = false
  end
end

function Devastator:FireSFX(pe, range)
  local player = EntityToObject[pe]
  local t = Templates["Devastator.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  local fx = true
  if player then
    if not WEAPON_PREDICTION and not Game.NoAmmoLoss then
      player.Ammo.ExplosiveShell = player.Ammo.ExplosiveShell - 2
    end
    local cw = player:GetCurWeapon()
    cw._ActionState = "Idle"
    cw.ShotTimeOut = s.FireTimeout
    if cw.AfterPrediction then
      fx = false
      cw.AfterPrediction = false
    end
    if fx and player == Player then
      Game._EarthQuakeProc:Add(x, y, z, 15, 4, s.ShotCamMove, s.ShotCamRotate, false)
      if Cfg.ViewWeaponModel then
        local pfx1 = AddPFX("Ai_Devastator_shot", 0.6)
        local pfx2 = AddPFX("Ai_Devastator_shot", 0.6)
        ENTITY.RegisterChild(cw._Entity, pfx1)
        ENTITY.RegisterChild(cw._Entity, pfx2)
        local joint = MDL.GetJointIndex(cw._Entity, "joint2")
        PARTICLE.SetParentOffset(pfx1, -1, 0.5, 0, j, nil, nil, nil, 0, 8, 8)
        PARTICLE.SetParentOffset(pfx2, -1, 0.5, 0, j, nil, nil, nil, 0, 8, 8)
      end
      cw:MuzzleFlashFX(1)
      if player.Ammo.ExplosiveShell > 1 then
        cw:ForceAnim("shot_" .. math.random(7), false)
      else
        cw:ForceAnim("shot_0", false)
      end
      cw:CamUpWhenShoot()
    end
  else
    local px, py, pz = BindPoint(pe, 0, 2.3, 1)
  end
  if fx then
    t:SndEnt("shot", pe)
    local globallowammo = CPlayer.s_SubClass.AmmoWarning.ExplosiveShell
    if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.ExplosiveShell then
      t:Snd2D("low_ammo")
    end
    QuadSound(pe)
  end
end

Network:RegisterMethod("Devastator.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function Devastator:OnFinishAnim(anim)
  if anim == "railshot" then
    self._NoWaitForIdle = true
  end
  if anim == "respect" then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if anim == "checkAmmo" then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  if anim == "Reload_1" or anim == "Reload_2" or anim == "Reload_3" or anim == "Reload_4" or anim == "Reload_5" or anim == "Reload_6" then
    self.NeedReload = false
    self._ActionState = "Idle"
  end
end

function Devastator:OutOfAmmoFX(entity, fire)
  Templates["Devastator.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("Devastator.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")
