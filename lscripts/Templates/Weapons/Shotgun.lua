if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and (Cfg.WeaponSkin_Shotgun == "Redux" or Cfg.WeaponSkin_Shotgun == "ReduxBlack") then
  o.Model = "ASGREDUX"
else
  o.Model = "asg"
end
if Game:GetProfile().AllowWS_FreezerMode and Cfg.WeaponMode_Freezer == "IceBall" then
  o.Template = "IceBall.CItem"
elseif Game:GetProfile().AllowWS_FreezerMode and Cfg.WeaponMode_Freezer == "IceRound" then
  o.Template = "IceRound.CItem"
else
  o.Template = "IceBullet.CItem"
end

function Shotgun:WeaponRespect(playanim)
  if playanim == "respect" then
    Wanim = "respect"
  elseif playanim == "upgrade" then
    Wanim = "respectUpgrade"
  end
  self._ActionState = "respect"
  self:ForceAnim(Wanim, false)
  self.Breakanim = true
end

function Shotgun:OnCreateEntity()
  self:ReloadTextures()
  self._lastfirestart = 0
  if Game.UpgradeShotgun then
    Game.UpgradeShotgun = false
  end
end

function Shotgun:OnSelectWeapon()
  if self.Holdfiremode == true then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  self.Breakanim = false
end

function Shotgun:OnChangeWeapon()
end

function Shotgun:OnPrecache()
  CloneTemplate("Shotgun.CWeapon"):LoadHUDData()
  Cache:PrecacheParticleFX("Ai_Shotgun_FX")
  Cache:PrecacheParticleFX("Ai_Shotgun_FX_2")
  Cache:PrecacheParticleFX("FX_shotgunmp")
  Cache:PrecacheParticleFX("shotgunHitWater")
  Cache:PrecacheParticleFX("shotgunHitWall")
  Cache:PrecacheParticleFX("Ai_Devastator_shot")
  Cache:PrecacheItem("Shotgun_shell.CItem")
  Cache:PrecacheItem("sgKamyk.CItem")
  Cache:PrecacheItem("self.Template")
  Cache:PrecacheDecal("bullethole")
end

function Shotgun:SetSkin()
  if Game:GetProfile().AllowWS_ShotgunSkin and Cfg.WeaponSkin_Shotgun == "Black" then
    MATERIAL.Replace("models/asg/asgelem1c", "models/asg/asgelem1c_black")
    MATERIAL.Replace("models/asg/asgfreezerc", "models/asg/asgfreezerc_black")
    MATERIAL.Replace("models/asg/asgkorpusc", "models/asg/asgkorpusc_black")
    MATERIAL.Replace("models/asg/asgprzodc", "models/asg/asgprzodc_black")
  elseif Game:GetProfile().AllowWS_ShotgunSkin and Cfg.WeaponSkin_Shotgun == "Original" then
    MATERIAL.Replace("models/asg/asgelem1c", "models/asg/asgelem1c")
    MATERIAL.Replace("models/asg/asgfreezerc", "models/asg/asgfreezerc")
    MATERIAL.Replace("models/asg/asgkorpusc", "models/asg/asgkorpusc")
    MATERIAL.Replace("models/asg/asglufyc", "models/asg/asglufyc")
    MATERIAL.Replace("models/asg/asgprzodc", "models/asg/asgprzodc")
  end
  if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and Cfg.WeaponSkin_Shotgun == "Redux" then
    MATERIAL.Replace("models/ASGREDUX/ASG_Remake_Color_1", "models/ASGREDUX/ASG_Remake_Color_1")
  elseif Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and Cfg.WeaponSkin_Shotgun == "ReduxBlack" then
    MATERIAL.Replace("models/ASGREDUX/ASG_Remake_Color_1", "models/ASGREDUX/ASG_Remake_Color_1_black")
  end
end

function Shotgun:ReloadTextures()
  if not self._Entity then
    return
  end
  self:SetSkin()
  MDL.EnableNormalMaps(self._Entity, Cfg.WeaponNormalMap)
end

function Shotgun:LoadHUDData()
  self._matcomboIcon = MATERIAL.Create("HUD/hud_multi/Main/eskulap", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
end

function Shotgun:MuzzleFlashFX()
  if not self._LightName or getfenv()[self._LightName] == nil then
    local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local a = AddAction({
      {
        "Light:a[1],a[2],a[3],200,200,150, 5, 8 , 1, 0,0.1,0.05"
      }
    }, nil, nil, x + fv.X * 2.5, y + 1, z + fv.Z * 2.5)
    self._LightName = a._Name
    self:MuzzleFlash("joint2", -4, -1.3, -1.4, 1.3)
    self:MuzzleFlash("joint2", -4, -1.3, -2, 1.3)
  end
end

function Shotgun:DrawHUD(delta)
  local w, h = R3D.ScreenSize()
  local gray = R3D.RGB(120, 120, 70)
  local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)
  local SGicon = Hud._matshotgunIcon
  if Game.UpgradeShotgun then
    SGicon = Hud._mat_shotgunupgrdicon
  end
  if not INP.IsFireSwitched() and (Game.SwitchFire[2] or not Cfg.SwitchFire[2]) and (Cfg.SwitchFire[2] or not Game.SwitchFire[2]) then
    Hud:Quad(SGicon, (1024 - 45 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(Hud._matFreezerIcon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 66 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Shotgun), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Shotgun)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.IceBullets), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.IceBullets)
  else
    Hud:Quad(Hud._matFreezerIcon, (1024 - 45 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:Quad(SGicon, (1024 - 70 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 66 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    Hud:DrawDigitsText((1024 - 102 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 21 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.IceBullets), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.IceBullets)
    Hud:DrawDigitsText((1024 - 130 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 67 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Shotgun), -3), 0.9 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Shotgun)
  end
  Hud:Quad(self._matcomboIcon, (1024 - 140 * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 35 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
end

function Shotgun:Fire()
  local s = self:GetSubClass()
  local ammolimit
  if Game.UpgradeShotgun then
    ammolimit = s.Ammolimit
  else
    ammolimit = 0
  end
  if ammolimit < self.ObjOwner.Ammo.Shotgun then
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 15, 35, self.ObjOwner)
    Game:UpdateWeaponCounter(self)
    self.Holdfiremode = true
    Game.DoubleSSGCounter = 0
    local cx, cy, cz = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
    local fv = self.ObjOwner.ForwardVector
    local rot = Quaternion:New_FromNormalZ(fv.X, fv.Y, fv.Z)
    local hobj = {}
    local pelletmode
    if Game.UpgradeShotgun then
      pelletmode = s.HowManyPelletsUpgr
    else
      pelletmode = s.HowManyPellets
    end
    for i = 1, pelletmode do
      local r = s.FireRadius
      if Game.UpgradeShotgun then
        r = r - 0.5
      end
      if self.ObjOwner.HasWeaponModifier then
        r = s.FireRadius / 4
      end
      local sx, sy = RadiusRandom2D(r)
      local sz = s.FireRange
      if self.ObjOwner.HasWeaponModifier then
        sz = sz * 1.5
      end
      sx, sy, sz = rot:TransformVector(sx, sy, sz)
      local b, d, x, y, z, nx, ny, nz, he, e = self.ObjOwner:TraceToPoint(cx + sx, cy + sy, cz + sz)
      if b then
        local monster = false
        local obj = EntityToObject[e]
        local a = 1 - Dist3D(x, y, z, cx, cy, cz) / s.FireRange
        local damage = s.PelletDamage
        if Game.UpgradeShotgun then
          damage = math.floor(damage * 1.5)
        end
        if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and (Cfg.WeaponSkin_Shotgun == "Redux" or Cfg.WeaponSkin_Shotgun == "ReduxBlack") then
          damage = math.floor(damage * 1.25)
        end
        if self.ObjOwner.HasQuad then
          damage = math.floor(damage * 4)
        end
        if obj then
          if obj.ShotgunCheckAllPellets then
            obj:OnDamage(damage, self.ObjOwner, AttackTypes.Shotgun, x, y, z, nx, ny, nz, he)
          else
            if not hobj[obj._Name] then
              hobj[obj._Name] = {
                obj = obj,
                damage = 0,
                x = x,
                y = y,
                z = z,
                nx = nx,
                ny = ny,
                nz = nz,
                he = he
              }
            end
            hobj[obj._Name].damage = hobj[obj._Name].damage + damage
          end
          if obj._Class == "CActor" or obj._Class == "CPlayer" then
            local ib = s.EnemyThrowBack
            local iu = s.EnemyThrowUp
            if Game.UpgradeShotgun then
              ib = ib * 1.5
            end
            ENTITY.PO_AccumulateRotation(e, x, y, z, fv.X * ib * a, (fv.Y * ib + iu) * a, fv.Z * ib * a)
            if not (obj.NeverMove or obj._disableHits) or damage >= obj.Health then
              ENTITY.PO_Hit(e, x, y, z, fv.X * ib * a, (fv.Y * ib + iu) * a, fv.Z * ib * a)
              if obj._Class == "CPlayer" then
                ENTITY.PO_SetPlayerShocked(e)
              end
            end
            if CanBurning(obj) then
              monster = true
            end
          end
        end
        if not monster then
          self:HitWallSFX(e, x, y, z, nx, ny, nz, fv.X, fv.Y, fv.Z)
          CheckStartGlass(he, x, y, z, 0.2, fv.X * 50, fv.Y * 50, fv.Z * 50)
        end
        if not obj or obj and not obj.demonHitDisable then
          WORLD.HitPhysicObject(he, x, y, z, fv.X * s.PhysicsImpulse * a, fv.Y * s.PhysicsImpulse * a, fv.Z * s.PhysicsImpulse * a)
        end
      end
    end
    for i, o in hobj, nil do
      if o.obj.OnDamage then
        o.obj:OnDamage(o.damage, self.ObjOwner, AttackTypes.Shotgun, o.x, o.y, o.z, o.nx, o.ny, o.nz, o.he)
      end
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
end

function Shotgun:FireSFX(pe, range)
  local player = EntityToObject[pe]
  local t = Templates["Shotgun.CWeapon"]
  local s = t:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    local w = player:GetCurWeapon()
    if not Game.NoAmmoLoss then
      if Game.UpgradeShotgun then
        player.Ammo.Shotgun = player.Ammo.Shotgun - 2
      else
        player.Ammo.Shotgun = player.Ammo.Shotgun - 1
      end
    end
    local weapondelay = s.FireTimeout
    if Game.UpgradeShotgun then
      weapondelay = s.UpgrFireTimeout
    end
    w.ShotTimeOut = weapondelay
    w._ActionState = "Idle"
    w:CamUpWhenShoot()
    if Game.UpgradeShotgun then
      w:ForceAnim("Upgrshot_" .. math.random(1, 5), false)
    else
      w:ForceAnim("shot_" .. math.random(1, 3), false)
    end
    if player == Player then
      if Cfg.ViewWeaponModel then
        local pfx1 = AddPFX("Ai_Shotgun_FX", 0.6)
        local pfx2 = AddPFX("Ai_Shotgun_FX_2", 0.8)
        local pfx3 = AddPFX("Ai_Devastator_shot", 0.6)
        ENTITY.RegisterChild(w._Entity, pfx1)
        ENTITY.RegisterChild(w._Entity, pfx2)
        ENTITY.RegisterChild(w._Entity, pfx3)
        local joint = MDL.GetJointIndex(w._Entity, "joint2")
        PARTICLE.SetParentOffset(pfx1, -0.3, -0.07, -0.15, joint, nil, nil, nil, 0, 0, -math.pi / 2)
        PARTICLE.SetParentOffset(pfx2, -1.5, -0.6, -0.24, joint, nil, nil, nil, 0, 0, -math.pi / 2)
        PARTICLE.SetParentOffset(pfx3, 0, 0, 0, joint, nil, nil, nil, 2, 1.5, -math.pi / 2)
      end
      w:MuzzleFlashFX()
      if not Game.UpgradeShotgun then
        w:DropShell()
      end
    end
  end
  Game._EarthQuakeProc:Add(x, y, z, 4.5, 3, s.ShotCamMove, s.ShotCamRotate, false)
  if Game.UpgradeShotgun then
    if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and (Cfg.WeaponSkin_Shotgun == "Redux" or Cfg.WeaponSkin_Shotgun == "ReduxBlack") then
      t:SndEnt("Redux_Upgrade_shot", pe)
      t:SndEnt("Upgrade_shot", pe)
    else
      t:SndEnt("Upgrade_shot", pe)
      t:SndEnt("Upgrade_shot_add", pe)
    end
  elseif Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and (Cfg.WeaponSkin_Shotgun == "Redux" or Cfg.WeaponSkin_Shotgun == "ReduxBlack") then
    t:SndEnt("Upgrade_shot", pe)
    t:SndEnt("Shotgun_Redux_pump_forward", pe)
  else
    t:SndEnt("shot", pe)
  end
  local globallowammo = CPlayer.s_SubClass.AmmoWarning.Shotgun
  if Cfg.WarninglowAmmo and globallowammo > Player.Ammo.Shotgun then
    t:Snd2D("low_ammo")
  end
  QuadSound(pe)
end

Network:RegisterMethod("Shotgun.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eb")

function Shotgun:OnFinishFire()
end

function Shotgun:OnFinishAnim(anim)
  if anim == "changefiremode" then
    self.Holdfiremode = false
    self._ActionState = "Idle"
  end
  if anim == "respect" or anim == "respectUpgrade" then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
  if anim == "ReloadAmmo" then
    self.NeedReload = false
    self._ActionState = "Idle"
  end
end

function Shotgun:DropShell()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("Shotgun_shell.CItem"))
  local j = MDL.GetJointIndex(self._Entity, "joint2")
  local x, y, z, rw, rx, ry, rz = MDL.TransformPointByJoint(self._Entity, j, -1.2, -1.3, -1.4)
  local fv = self.ObjOwner.ForwardVector
  obj.Pos:Set(x, y, z)
  obj:Apply()
end

function Shotgun:OnUpdate()
  if Game:GetProfile().WeaponUpg_ASG_Reinforced then
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", true)
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_off", false)
  else
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", false)
    MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_off", true)
  end
  if self.Breakanim and (INP.Action(Actions.Fire) or INP.Action(Actions.AltFire)) then
    self._ActionState = "Idle"
    self.Breakanim = false
  end
end

function Shotgun:AltFire()
  local s = self:GetSubClass()
  if self.ObjOwner.Ammo.IceBullets > 0 and not self.ObjOwner._jammed then
    self.Holdfiremode = true
    Game:UpdateWeaponCounter(self)
    for i = 1, 2 do
      local obj = GObjects:Add(TempObjName(), CloneTemplate(self.Template))
      local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
      local fv = self.ObjOwner.ForwardVector
      local rv = self.ObjOwner.RightVector
      local zz = 0.3
      local rmod = -0.05
      if i == 2 then
        zz = -zz * rmod
      end
      x = x + rv.X * zz
      z = z + rv.Z * zz
      local b = self.ObjOwner:Trace(1)
      local icebldist = 0.8
      if not b then
        x, y, z = x + fv.X * icebldist, y + fv.Y * icebldist - 0.3, z + fv.Z * icebldist
      end
      obj.Pos:Set(x, y, z)
      local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
      obj.Rot:FromEulerZYX(-fv.Y, -orientation + 1.57, 0)
      obj:Apply()
      obj.ObjOwner = self.ObjOwner
      local speed = s.IceBulletSpeed
      if Game:GetProfile().AllowWS_FreezerMode and Cfg.WeaponMode_Freezer == "IceBall" or Game:GetProfile().AllowWS_FreezerMode and Cfg.WeaponMode_Freezer == "IceRound" then
        speed = speed * 1.2
      end
      ENTITY.SetVelocity(obj._Entity, fv.X * speed, fv.Y * speed, fv.Z * speed)
      local ax, ay, az = obj.Rot:TransformVector(0, 120, 0)
      ENTITY.SetAngularVelocity(obj._Entity, ax, ay, az)
      ENTITY.PO_EnableGravity(obj._Entity, false)
    end
    PlayLogicSound("FIRE", self.ObjOwner.Pos.X, self.ObjOwner.Pos.Y, self.ObjOwner.Pos.Z, 12, 26, self.ObjOwner)
    self.AltFireSFX(self.ObjOwner._Entity)
  else
    self.OutOfAmmoFX(self.ObjOwner._Entity, 2)
    self.ShotTimeOut = 2
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and self._lastfirestart < Game.currentTime and Game.lastchat + Game.chatdelay < Game.currentTime then
      Game.lastchat = Game.currentTime
      PlaySound2D("Heroes/LoWang/Chat_ingame/I_Need/LoWang_need_Ammo_" .. math.random(1, 2), Cfg.chatvolume, nil, true)
    end
  end
end

function Shotgun:OnClientTick(delta)
  local profile = Game:GetProfile()
  if profile.WeaponUpg_ASG_Reinforced == false then
    Game.UpgradeShotgun = false
  end
  if profile.WeaponUpg_ASG_Reinforced and not self.Holdfiremode and ENTITY.PO_IsEnabled(Player._Entity) and (INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 1 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 1) then
    self:ForceAnim("changefiremode", false)
    self._ActionState = "changefiremode"
    self.Holdfiremode = true
    if Game.UpgradeShotgun then
      Game.UpgradeShotgun = false
    else
      Game.UpgradeShotgun = true
    end
  end
  if Game.hideweaponhand then
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", false)
  else
    MDL.SetMeshVisibility(self._Entity, "BelialHand_2sided", true)
  end
  if self.ObjOwner.Ammo.Shotgun == 0 then
    self.NeedReload = true
  end
  if self.NeedReload and self.ObjOwner.Ammo.Shotgun > 0 then
    self:ForceAnim("ReloadAmmo", false)
    self._ActionState = "Reload"
    self.NeedReload = false
  end
end

function Shotgun:AltFireSFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["Shotgun.CWeapon"]
  local s = Templates["Shotgun.CWeapon"]:GetSubClass()
  local x, y, z = ENTITY.GetPosition(pe)
  if player then
    local minusammo = 1
    if Game:GetProfile().AllowWS_FreezerMode and Cfg.WeaponMode_Freezer == "IceBall" then
      minusammo = 2
    end
    if not Game.NoAmmoLoss then
      player.Ammo.IceBullets = player.Ammo.IceBullets - minusammo
    end
    if player.Ammo.IceBullets < 0 then
      player.Ammo.IceBullets = 0
    end
    local cw = player:GetCurWeapon()
    cw.ShotTimeOut = s.AltFireTimeout
    cw._ActionState = "Idle"
    cw:ForceAnim("iceshot", false)
  end
  t:SndEnt("freezer_shot", pe)
  QuadSound(pe)
end

Network:RegisterMethod("Shotgun.AltFireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "e")

function Shotgun:HitWallSFX(entity, x, y, z, nx, ny, nz, fx, fy, fz)
  local px, py, pz = x - fx, y - fy, z - fz
  local t = Templates["Shotgun.CWeapon"]
  if ENTITY.IsWater(entity) then
    if math.random(1, 5) == 1 then
      AddPFX("shotgunHitWater", 0.3, Vector:New(px, py, pz), Quaternion:New_FromNormal(nx, ny, nz))
      t:Snd3D("hit_water", x, y, z)
    end
    return
  end
  if entity then
    ENTITY.SpawnDecal(entity, "bullethole", x, y, z, nx, ny, nz)
  end
  local t = Templates["Shotgun.CWeapon"]
  local r = Quaternion:New_FromNormal(nx, ny, nz)
  AddPFX("shotgunHitWall", 0.25, Vector:New(px, py, pz), r)
  if Game.GMode == GModes.SingleGame and math.random(0, 1) == 0 then
    local vx, vy, vz = r:TransformVector(FRand(-12, 12), FRand(12, 25), FRand(-12, 12))
    local sizes = {
      0.3,
      0.5,
      0.8
    }
    local ke = AddItem("sgKamyk.CItem", sizes[math.random(1, 3)], Vector:New(px + FRand(-0.1, 0.1), py + FRand(-0.1, 0.1), pz + FRand(-0.1, 0.1)), false, Quaternion:New_FromNormal(-vx, -vy, -vz))
    ENTITY.SetVelocity(ke, vx, vy, vz)
    ENTITY.SetTimeToDie(ke, FRand(1, 2))
  end
end

function Shotgun:FirePelletsFX(pe, fx, fy, fz, modified)
  local t = Templates["Shotgun.CWeapon"]
  local s = t:GetSubClass()
  local rot = Quaternion:New_FromNormalZ(fx, fy, fz)
  local hw = s.HowManyPellets
  if Cfg.LowQualityMultiplayerSFX then
    hw = math.floor(hw / 3)
  end
  for i = 1, hw do
    local r = s.FireRadius
    if modified == true or modified == 1 then
      r = s.FireRadius / 4
    end
    local sx, sy = RadiusRandom2D(r)
    local sz = s.FireRange
    sx, sy, sz = rot:TransformVector(sx, sy, sz)
    local cx, cy, cz = ENTITY.PO_GetPawnHeadPos(pe)
    local b, d, x, y, z, nx, ny, nz, he, e = TraceFromPlayerToPoint(pe, cx + sx, cy + sy, cz + sz)
    if ENTITY.IsFixedMesh(e) then
      t:HitWallSFX(e, x, y, z, nx, ny, nz, fx, fy, fz)
    end
  end
end

function Shotgun:RenderTracers()
  local s = self:GetSubClass()
  local obj = GObjects:Add(TempObjName(), CloneTemplate("W_BulletFire.CItem"))
  obj._TimeLive = 0.2
  local x, y, z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
  local fv = self.ObjOwner.ForwardVector
  local rv = self.ObjOwner.RightVector
  y = y - 0.4 + Player._CamDisplacement
  local zz = 0.3
  local rmod = -0.13
  x = x - rv.X * rmod * zz
  y = y - rv.Y * rmod * zz
  z = z - rv.Z * rmod * zz
  local b = self.ObjOwner:Trace(1)
  if not b then
    x, y, z = x + fv.X * 1, y + fv.Y * 1, z + fv.Z * 1
  end
  obj.Pos:Set(x, y, z)
  local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)
  obj.Rot:FromEulerZYX(-fv.Y, -orientation + 1.57, 0)
  obj:Apply()
  obj.ObjOwner = self.ObjOwner
  local ax, ay, az = obj.Rot:TransformVector(0, 60, 60)
  ENTITY.SetAngularVelocity(obj._Entity, ax, ay, az)
  ENTITY.PO_EnableGravity(obj._Entity, false)
  ENTITY.SetVelocity(obj._Entity, fv.X * s.TracerSpeed + FRand(s.TracerMinRange, s.TracerMaxRange), fv.Y * s.TracerSpeed + FRand(s.TracerMinRange, s.TracerMaxRange), fv.Z * s.TracerSpeed + FRand(s.TracerMinRange, s.TracerMaxRange))
end

function Shotgun:OutOfAmmoFX(entity, fire)
  Templates["Shotgun.CWeapon"]:SndEnt("out_of_ammo", entity)
end

Network:RegisterMethod("Shotgun.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb")
