CActor = {
  _notIsWalkingTimerAmount = 3,
  CollisionDetect = 0.4,
  Model = "raven",
  Scale = 1,
  _checkRadius = 0.2,
  AIenabled = true,
  enableAIin = nil,
  _DontCheckFloors = false,
  _slowed = false,
  SlowTimer = 0,
  SlowMod = 1,
  Health = 100,
  onlyWPmove = false,
  walkArea = nil,
  WalkSpeed = 1,
  RunSpeed = 1,
  RotateSpeed = 10,
  CreatePO = false,
  throwHeart = false,
  NeverRun = false,
  NeverWalk = false,
  NeverMove = false,
  DeathTimer = 100,
  shadow = 0,
  smoothFly = 1,
  _randomizedParams = {
    WalkSpeed = nil,
    FlySpeed = nil,
    RunSpeed = nil,
    RotateSpeed = nil
  },
  _SoundDirectory = "",
  _CurAnimIndex = 0,
  _CurAnimLength = 0,
  _CurAnimTime = 0,
  _LastAnimTime = -1,
  _Path = nil,
  _Class = "CActor",
  angle = 0,
  _angleDest = 0,
  _distToAngle = 0,
  _angleVel = 0,
  _lastVel = 0,
  _lastAngle = 0,
  _rotatingWithAnim = nil,
  _isWalking = nil,
  _Point = Vector:New(0, 0, 0),
  _Speed = 0.2,
  _displacement = nil,
  _lastCantMoveTime = -100,
  _lastlastCantMoveTime = -100,
  _destx = nil,
  _desty = nil,
  _destz = nil,
  _forceMove = nil,
  _shouldMove = 0,
  _butMove = 0,
  _distStart = 0,
  _distToEnd = 0,
  _runAltAnim = nil,
  _lastPitch = nil,
  Pos = Vector:New(0, 0, 0),
  _groundx = 0,
  _groundy = 0,
  _groundz = 0,
  Animation = "idle",
  _isAnimating = nil,
  _noAnimTimer = 1,
  _Droped = false,
  _AIBrain = nil,
  _lastEventCheck = 1,
  _died = nil,
  _notIsWalkingTimer = nil,
  _lastDamageTime = -100,
  _hitDelay = false,
  _state = "IDLE",
  _angleAttackX = 0,
  _angleAttackY = 0,
  _NonCollidableWithOtherRagDolls = false,
  _OrygHealth = -1,
  doNotUseWP = false,
  state = nil,
  _disableHits = nil,
  _disableDeathSounds = nil,
  _lastHitAnim = nil,
  _forceWalkAnim = nil,
  _sndHitId = nil,
  _sndStoppableID_CBinded = nil,
  _sndStoppableID_CBindedName = nil,
  _enabledRD = false,
  _raggDollPrecomputedCollData = {},
  _lastBlood = 0,
  _lastD = 0,
  s_SubClass = {
    SoundsDefinitions = {}
  },
  IsBoss = false,
  OtherMeshes = {},
  DeadAnimChance = 0,
  deathtype = "normal",
  _dlocked = false,
  _BodyPartsDamage = {},
  _BodyPartsDestroyed = {},
  ArmorReactFactor = 1.25
}
Inherit(CActor, CObject)

function CActor:RestoreFromSave()
  if self._AIBrain then
    for i, o in self._AIBrain._goals, nil do
      if AiStates[o.name] then
        InheritFunctionsAndStatics(o, AiStates[o.name])
      elseif self._CustomAiStates and self._CustomAiStates[o.name] then
        InheritFunctionsAndStatics(o, self._CustomAiStates[o.name])
      else
        DoFile(path .. "Classes/Ai/" .. o.name .. ".state")
        if not AiStates[o.name] then
          MsgBox(self._Name .. " rfs%ERROR: no goal " .. o.name)
        else
          InheritFunctionsAndStatics(o, AiStates[o.name])
        end
      end
    end
  end
  if self.s_SubClass.xchgTextures then
    for i, v in self.s_SubClass.xchgTextures, nil do
      MDL.SetTexture(self._Entity, v[1], v[2])
    end
  end
  self._CurAnimLength = MDL.GetAnimLength(self._Entity, self._CurAnimIndex)
end

function CActor:Delete()
  if self.CustomDelete then
    self:CustomDelete()
  end
  if self._objWaterImpactMain then
    ENTITY.UnregisterChild(self._Entity, self._objWaterImpactMain._Entity)
    GObjects:ToKill(self._objWaterImpactMain)
    self._objWaterImpactMain = nil
  end
  if self._proc then
    if debugMarek then
      Game:Print(self._Name .. " _proc was not killed!")
      Game.freezeUpdate = true
    end
    GObjects:ToKill(self._proc)
    self._proc = nil
  end
  if self._trail then
    if debugMarek then
      Game:Print(self._Name .. " trail was not killed!")
      Game.freezeUpdate = true
    end
    ENTITY.Release(self._trail)
    self._trail = nil
  end
  if self._trails then
    for i, v in self._trails, nil do
      ENTITY.Release(v)
    end
  end
  if self._shotLight then
    self._shotLight:Delete()
    self._shotLight = nil
  end
  if self._procBind then
    ENTITY.Release(self._procBind._targetEntity)
    self._procBind = nil
  end
  PATH.Release(self._Path)
  ENTITY.Release(self._Entity)
  self._Entity = nil
  self._Path = nil
end

function CActor:PreUpdate()
  local aiParams = self.AiParams
  if aiParams then
    local br = self._AIBrain
    if debugMarek and Game.freezeUpdate then
      return
    end
    if not self._died and br and br.PreUpdate and self.AIenabled and not self._hitDelay then
      br:PreUpdate()
    end
  end
end

function CActor:Update()
  local aiParams = self.AiParams
  if aiParams then
    local br = self._AIBrain
    if debug then
      if Game.freezeUpdate and not self._animStopped then
        self._animStopped = MDL.GetAnimTimeScale(self._Entity, self._CurAnimIndex)
        MDL.SetAnimTimeScale(self._Entity, self._CurAnimIndex, 0)
      end
      if not Game.freezeUpdate and self._animStopped then
        MDL.SetAnimTimeScale(self._Entity, self._CurAnimIndex, self._animStopped)
        self._animStopped = nil
      end
      if Game.freezeUpdate then
        return
      end
    end
    local brUpd = false
    if self.enableAIin then
      self.enableAIin = self.enableAIin - 1
      if 0 > self.enableAIin then
        self.AIenabled = true
        self.enableAIin = nil
        ENTITY.PO_SetFlying(self._Entity, false)
      end
    end
    if not self._died and br and br.OnUpdate then
      if not self._hitDelay then
        if self.AIenabled then
          br:OnUpdate()
          brUpd = true
          if not self._isWalking then
            if self._notIsWalkingTimer then
              self._notIsWalkingTimer = self._notIsWalkingTimer - 1
              if 0 >= self._notIsWalkingTimer then
                self._notIsWalkingTimer = nil
                if self.Animation == "walk" or self.Animation == "run" or self.Animation == self._forceWalkAnim or self.Animation == self._runAltAnim then
                  self:SetIdle()
                end
              end
            end
          else
            self._notIsWalkingTimer = nil
          end
          if not self._isAnimating then
            self._noAnimTimer = self._noAnimTimer + 1
            if self._noAnimTimer > 2 then
              if self.disableNoAnimDetection then
                self._state = "NOANIM"
                self._noAnimTimer = 0
              else
                self:SetIdle()
              end
            end
          else
            self._noAnimTimer = 0
          end
        end
      else
        if 0 < self._hitDelay then
          self._hitDelay = self._hitDelay - 1
          if 0 >= self._hitDelay then
            self._hitDelay = nil
          end
        end
        if not self._isAnimating or self.Animation ~= self._lastHitAnim then
          self._hitDelay = nil
        end
      end
    end
    if not brUpd then
      self._angleAttackX = 0
      self._angleAttackY = 0
    end
    if not self._died then
      local animSpeed = MDL.GetAnimTimeScale(self._Entity, self._CurAnimIndex)
      if 0 < animSpeed and self.Animation and self._isAnimating and self._AnimationEvents then
        local i = self._lastEventCheck
        local curAnimTime = self._CurAnimTime
        while self._AnimationEvents[i] do
          local ev = self._AnimationEvents[i]
          if curAnimTime < ev[1] or self._died then
            break
          end
          if curAnimTime >= ev[1] and ev[2] then
            self[ev[2]](self, ev[3], ev[4], ev[5], ev[6], ev[7], ev[8], ev[9])
          end
          i = i + 1
        end
        self._lastEventCheck = i
      end
    end
    if self._died then
      self:OnDeathUpdate()
    elseif self.CustomUpdate then
      self:CustomUpdate()
    end
  end
  if self.TimeToDelete then
    if 0 < self.TimeToDelete then
      self.TimeToDelete = self.TimeToDelete - 1
    else
      GObjects:ToKill(self)
    end
  end
end

function CActor:WeaponFire(par3, par4, par5)
  self._AIBrain:WeaponFire(par3, par4, par5)
end

function CActor:damage(par3, par4, damageSound, secondr)
  local br = self._AIBrain
  if br and br.r_closestEnemy then
    local aiParams = self.AiParams
    local dist = Dist3D(self._groundx, self._groundy, self._groundz, br.r_closestEnemy._groundx, br.r_closestEnemy._groundy, br.r_closestEnemy._groundz)
    local angleAttack = math.atan2(br.r_closestEnemy._groundx - self._groundx, br.r_closestEnemy._groundz - self._groundz)
    local aDist = AngDist(self.angle, angleAttack)
    local angleRange = aiParams.attackRangeAngle
    angleRange = angleRange or 120
    local weaponRange = aiParams.weaponRange
    weaponRange = weaponRange or aiParams.attackRange
    if secondr then
      weaponRange = aiParams.secondattackRange
    end
    if dist <= weaponRange and math.abs(aDist) < angleRange * math.pi / 180 then
      if damageSound then
        PlaySound2D(damageSound)
      elseif self.s_SubClass.SoundsDefinitions.damage then
        self:PlayRandomSound2D("damage")
      end
      if br.r_closestEnemy.OnDamage then
        local x, y, z = br.r_closestEnemy.Pos.X + FRand(-0.5, 0.5), br.r_closestEnemy.Pos.Y + FRand(-0.5, 0.5), br.r_closestEnemy.Pos.Z + FRand(-0.5, 0.5)
        local v = Vector:New(FRand(-1, 1), FRand(0, 1), FRand(-1, 1))
        v:Normalize()
        local nx, ny, nz = v.X, v.Y, v.Z
        if br.r_closestEnemy._Class == "CActor" then
          local j = br.r_closestEnemy:GetAnyJoint()
          x, y, z = MDL.GetJointPos(br.r_closestEnemy._Entity, j)
        end
        if secondr then
          br.r_closestEnemy:OnDamage(aiParams.weapon2Damage, self, AttackTypes.AIClose, x, y, z, nx, ny, nz)
        else
          br.r_closestEnemy:OnDamage(aiParams.weaponDamage, self, AttackTypes.AIClose, x, y, z, nx, ny, nz)
        end
      end
      if par3 and par4 then
        local v = Vector:New(br.r_closestEnemy._groundx - self._groundx, 0, br.r_closestEnemy._groundz - self._groundz)
        v:Normalize()
        v.X = v.X * FRand(0.9, 1.1)
        v.Y = FRand(0.9, 1.1)
        v.Z = v.Z * FRand(0.9, 1.1)
        if br.r_closestEnemy._Class == "CPlayer" then
          ENTITY.PO_SetPlayerFlying(e_other, 0.3)
          ENTITY.SetVelocity(br.r_closestEnemy._Entity, v.X * par3, v.Y * par4, v.Z * par3)
        end
      end
      br._lastHitTime = br._currentTime
    else
      br._lastMissedTime = br._currentTime
    end
  end
end

function CActor:damagetoJoint(par3, par4, damageSound, attackJoint)
  local br = self._AIBrain
  if br and br.r_closestEnemy then
    local aiParams = self.AiParams
    local dist
    if attackJoint then
      local x, y, z = self:GetJointPos(attackJoint)
      dist = Dist3D(x, y, z, br.r_closestEnemy._groundx, br.r_closestEnemy._groundy, br.r_closestEnemy._groundz)
    else
      dist = Dist3D(self._groundx, self._groundy, self._groundz, br.r_closestEnemy._groundx, br.r_closestEnemy._groundy, br.r_closestEnemy._groundz)
    end
    local angleAttack = math.atan2(br.r_closestEnemy._groundx - self._groundx, br.r_closestEnemy._groundz - self._groundz)
    local aDist = AngDist(self.angle, angleAttack)
    local angleRange = aiParams.attackRangeAngle
    angleRange = angleRange or 120
    local weaponRange = aiParams.weaponRange
    weaponRange = weaponRange or aiParams.attackRange
    if dist <= weaponRange and math.abs(aDist) < angleRange * math.pi / 180 then
      if damageSound then
        if br.r_closestEnemy == Player then
          PlaySound2D(self._SoundDirectory .. damageSound)
        else
          self:PlaySound(self._SoundDirectory .. damageSound)
        end
      elseif self.s_SubClass.SoundsDefinitions.damage then
        if br.r_closestEnemy == Player then
          self:PlayRandomSound2D("damage")
        else
          self:PlaySound("damage")
        end
      end
      if br.r_closestEnemy.OnDamage then
        local x, y, z = br.r_closestEnemy.Pos.X + FRand(-0.5, 0.5), br.r_closestEnemy.Pos.Y + FRand(-0.5, 0.5), br.r_closestEnemy.Pos.Z + FRand(-0.5, 0.5)
        local v = Vector:New(FRand(-1, 1), FRand(0, 1), FRand(-1, 1))
        v:Normalize()
        local nx, ny, nz = v.X, v.Y, v.Z
        if br.r_closestEnemy._Class == "CActor" then
          local j = br.r_closestEnemy:GetAnyJoint()
          x, y, z = MDL.GetJointPos(br.r_closestEnemy._Entity, j)
        end
        if br.r_closestEnemy == Player then
          br.r_closestEnemy:OnDamage(aiParams.weaponDamage, self, AttackTypes.AIClose, x, y, z, nx, ny, nz)
        end
      end
      if par3 and par4 then
        local v = Vector:New(br.r_closestEnemy._groundx - self._groundx, 0, br.r_closestEnemy._groundz - self._groundz)
        v:Normalize()
        v.X = v.X * FRand(0.9, 1.1)
        v.Y = FRand(0.9, 1.1)
        v.Z = v.Z * FRand(0.9, 1.1)
        if br.r_closestEnemy._Class == "CPlayer" then
          ENTITY.PO_SetPlayerFlying(e_other, 0.3)
          ENTITY.SetVelocity(br.r_closestEnemy._Entity, v.X * par3, v.Y * par4, v.Z * par3)
        end
      end
      br._lastHitTime = br._currentTime
    else
      br._lastMissedTime = br._currentTime
    end
  end
end

function CActor:OnClone(old)
  if old == CActor then
    self.Pos = OppositeToCamera()
  else
    self.Pos.X = old.Pos.X - 0.5
    self.Pos.Z = old.Pos.Z - 0.5
  end
  self._Entity = nil
  self._Path = nil
  local x, y, z = CAM.GetAng()
  self.angle = -x * 3.14 / 180
  self._angleDest = self.angle
  self._lastAngle = self.angle
end

function CActor:Apply(old)
  if not old or old.Model ~= self.Model or old.Scale ~= self.Scale then
    ENTITY.Release(self._Entity)
    self._Entity = ENTITY.Create(ETypes.Model, self.Model, self._Name .. ":Script", self.Scale * 0.1)
    WORLD.AddEntity(self._Entity, not self.Visible)
    EntityToObject[self._Entity] = self
    if self._AIBrain then
      ENTITY.EnableNetworkSynchronization(self._Entity)
    end
    if self.CreatePO then
      self:PO_Create()
      self._SphereSize = ENTITY.PO_GetMaxSphereRay(self._Entity)
      ENTITY.EnableDeathZoneTest(self._Entity, true)
    else
      self._SphereSize = 0.8
    end
    self._checkRadius = 0.5 * self._SphereSize
    if self.Synchronize then
      self:Synchronize()
    end
    if self._Synchronize then
      self:_Synchronize()
    end
    if self.s_SubClass.bindFX then
      for i, v in self.s_SubClass.bindFX, nil do
        if self.s_SubClass.bindFXkeepScale then
          self:BindFX(v[1], v[2] * self.Scale * self.s_SubClass.bindFXkeepScale, v[3], v[4], v[5], v[6])
        else
          self:BindFX(v[1], v[2], v[3], v[4], v[5], v[6])
        end
      end
    end
    local t = self.s_SubClass.Trails
    if t then
      self._trails = {}
      for i, v in t, nil do
        local e = ENTITY.Create(ETypes.Trail, v.name, "trailName")
        ENTITY.AttachTrailToBones(self._Entity, e, unpack(v.joints))
        WORLD.AddEntity(e)
        table.insert(self._trails, e)
      end
    end
    local l = self.s_SubClass.BindLight
    if l then
      local obj = CloneTemplate(l.template)
      obj.Pos:Set(0, 0, 0)
      obj:Apply()
      ENTITY.RegisterChild(self._Entity, obj._Entity, true, MDL.GetJointIndex(self._Entity, l.joint))
    end
    if self.s_SubClass.LightDefinitions then
      local xx = {
        self.s_SubClass.LightDefinitions
      }
      if type(self.s_SubClass.LightDefinitions[1]) == "table" then
        xx = self.s_SubClass.LightDefinitions
      end
      self._bindedLights = {}
      for i, v in xx, nil do
        local obj = CreateLightFromTemplate(v, self)
        table.insert(self._bindedLights, obj)
      end
    end
    if self.waterImpJoint and not self._objWaterImpactMain then
      local e = self._Entity
      local j = MDL.GetJointIndex(e, self.waterImpJoint)
      local x, y, z = MDL.GetJointPos(e, j)
      local ke, obj = AddItem("StoneX.CItem", nil, Vector:New(x, y, z), true)
      obj.ObjOwner = self
      ENTITY.ComputeChildMatrix(ke, e, j)
      ENTITY.RegisterChild(e, ke, true, j)
      obj.speedUp = 0
      obj.speedDown = 0
      obj._no = 3
      obj.impAmplitude = self.waterImpAmplitude
      obj._amp = obj.impAmplitude
      obj.impPeriod = self.waterImpPeriod
      obj.impRange = self.waterImpRange
      obj.impSpeed = self.waterImpSpeed
      self._objWaterImpactMain = obj
    end
    if self.s_SubClass.xchgTextures then
      for i, v in self.s_SubClass.xchgTextures, nil do
        MDL.SetTexture(self._Entity, v[1], v[2])
      end
    end
    self._AnimEVENTS = {}
    if self.s_SubClass.Animations then
      for i, v in self.s_SubClass.Animations, nil do
        self._AnimEVENTS[i] = {}
        if v[3] then
          for ii, vv in v[3], nil do
            table.insert(self._AnimEVENTS[i], vv)
          end
        end
      end
    end
    if self.s_SubClass.SoundsDefinitionsBindings then
      for i, v in self.s_SubClass.SoundsDefinitionsBindings, nil do
        if table.getn(v) ~= 0 then
          if self._AnimEVENTS[i] then
            for ii, vv in v, nil do
              table.insert(self._AnimEVENTS[i], vv)
            end
          else
            Game:Print(self._Name .. " SoundsDefinitionsBindings nie ma " .. i)
          end
        end
      end
    end
    self:SortEvents()
    if self.OnCreateEntity then
      self:OnCreateEntity()
    end
    if self.s_SubClass.ArmorReactJoints and not self.s_SubClass.ArmorReactBleeding then
      for i, v in self.s_SubClass.ArmorReactJoints, nil do
        self.s_SubClass.notBleedingJoints[v] = {}
      end
    end
    if Game.FearCard then
      self.Health = self.Health * 0.9
    end
  end
  ENTITY.PO_Move(self._Entity, 0, 0, 0)
  MDL.CreateShadowMap(self._Entity, self.shadow)
  if self.havokInfluenceInMonsterMovement then
    ENTITY.PO_SetMonsterMovementConst(self._Entity, self.havokInfluenceInMonsterMovement, self._DontCheckFloors)
  else
    ENTITY.PO_SetMonsterMovementConst(self._Entity, havokInfluenceInMonsterMovement, self._DontCheckFloors)
  end
  ENTITY.PO_SetMovedByExplosions(self._Entity, false)
  local brain = self._AIBrain
  if brain then
    brain:OnApply()
    brain._GuardAng = ENTITY.GetOrientation(self._Entity)
    local aiParams = self.AiParams
    if aiParams.alwaysSee then
      ENTITY.PO_SetSightParams(self._Entity, 150, 150, 360)
    else
      ENTITY.PO_SetSightParams(self._Entity, aiParams.viewDistance, aiParams.viewDistance360, aiParams.viewAngle, aiParams.viewAnglePitch)
    end
    for i, v in aiParams.aiGoals, nil do
      if not brain:AddState(v) then
        Game:Print(v .. " state not found")
      end
    end
  end
  self:ApplySpecular()
  self:ApplyFresnel()
  self:ForceAnim(self.Animation, not self.AnimationLoop)
  if debugMarek and Game.freezeUpdate and self._CurAnimIndex then
    self._animStopped = MDL.GetAnimTimeScale(self._Entity, self._CurAnimIndex)
    MDL.SetAnimTimeScale(self._Entity, self._CurAnimIndex, 0)
  end
  self._groundx, self._groundy, self._groundz = ENTITY.PO_GetPawnFloorPos(self._Entity)
  self._angleDest = self.angle
  self._lastAngle = self.angle
  if Game.Difficulty == 0 and not self._HealthMax then
    if self.enableGibWhenHPBelow then
      self._enableGibWhenHPBonusHP = self.Health * 0.25
    end
    self.Health = self.Health * 0.75
  end
  self._HealthMax = self.Health
  self._HealthAfterDeath = 0
  self._SoundDirectory = "actor/" .. self.Model .. "/"
  if self.s_SubClass.SoundDir then
    self._SoundDirectory = "actor/" .. self.s_SubClass.SoundDir .. "/"
  end
  if self.OnApply then
    self:OnApply()
  end
  if Game.GMode == GModes.SingleGame then
    if Game.Difficulty == 2 and not self.IsBoss and not self.NoStrongerHealthOnHardestDifficulty then
      self.Health = self.Health * FRand(1.05, 1.2)
    elseif Game.Difficulty == 3 and not self.IsBoss and not self.NoStrongerHealthOnHardestDifficulty then
      self.Health = self.Health * FRand(1.1, 1.3)
    elseif Game.Difficulty == 4 and not self.IsBoss and not self.NoStrongerHealthOnHardestDifficulty then
      self.Health = self.Health * FRand(1, 1.15)
    end
  end
  if self.ApplySkin then
    self:ApplySkin(self)
  end
end

function CActor:ApplySkin(actor)
  if not actor then
    return
  end
  local actEntity = actor._Entity
  for i, v in self.OtherMeshes, nil do
    MDL.SetMeshVisibility(actEntity, i, v)
  end
end

function CActor:SortEvents()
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

function CActor:SetAIBrain()
  self._AIBrain = Clone(CAiBrain)
  self._AIBrain:OnInit(self)
  self._OrygHealth = self._Health
  if not self._randomizedParams.WalkSpeed then
    local r = 0.15
    if self.randomizeWalks then
      r = self.randomizeWalks
    end
    if self.FlySpeed then
      self._randomizedParams.FlySpeed = FRand(self.FlySpeed * (1 - r), self.FlySpeed * (1 + r))
    end
    self._randomizedParams.WalkSpeed = FRand(self.WalkSpeed * (1 - r), self.WalkSpeed * (1 + r))
    self._randomizedParams.RunSpeed = FRand(self.RunSpeed * (1 - r), self.RunSpeed * (1 + r))
    self._randomizedParams.RotateSpeed = FRand(self.RotateSpeed * (1 - r), self.RotateSpeed * (1 + r))
  end
end

function CActor:ForceAnim(anim, loop, speed, blendTime)
  self._isAnimating = false
  return self:SetAnim(anim, loop, speed, blendTime)
end

function CActor:SetAnim(anim, loop, animSpeed, blendTime)
  if self._isAnimating and anim == self.Animation and self._animLoop == loop then
    return true
  end
  if self._enabledRD then
    return false
  end
  self._noAnimTimer = 0
  self:EndTrailSword()
  if self.EndTrailSword2 then
    self:EndTrailSword2()
  end
  if self.OnSetAnim then
    self:OnSetAnim(anim)
  end
  self._CurAnimTime = 0
  self._CurAnimIndex = -1
  local blend = blendTime
  local speed = animSpeed
  if self.s_SubClass.Animations and self.s_SubClass.Animations[anim] then
    speed = speed or self.s_SubClass.Animations[anim][1]
    blend = blend or self.s_SubClass.Animations[anim][4]
  end
  blend = blend or 0.201
  speed = speed or 1
  self._HasMovingCurve = false
  self._moveWithAnimation = false
  local mcurve = 0
  if self.s_SubClass.Animations and self.s_SubClass.Animations[anim] then
    mcurve = self.s_SubClass.Animations[anim][2]
    if type(mcurve) == "boolean" then
      if mcurve == true then
        mcurve = MovingCurve.ETransZ
      else
        mcurve = 0
      end
    end
    if mcurve ~= 0 then
      self._HasMovingCurve = true
    end
    self._AnimationEvents = self._AnimEVENTS[anim]
    if self.s_SubClass.Animations[anim][5] then
      self._moveWithAnimation = true
      self._oldAngle = self.angle
    end
  end
  if self._AIBrain then
    speed = speed * FRand(0.97, 1.03)
  end
  if anim == "" then
    return false
  end
  local anm = MDL.SetAnim(self._Entity, anim, loop, speed, blend, mcurve, self._HasMovingCurveRot)
  if anm < 0 then
    return false
  end
  local lastLoop = "true"
  if not self._animLoop then
    lastLoop = "false"
  end
  local Loop = "true"
  if not loop then
    Loop = "false"
  end
  if debugAnim then
    Game:Print(self._Name .. " >Set anim: " .. anim .. " " .. ", blend " .. blend .. ", old anim " .. self.Animation .. " " .. self._LastAnimTime)
  end
  self._CurAnimIndex = anm
  self._CurAnimLength = MDL.GetAnimLength(self._Entity, anm)
  self._LastAnimTime = 0
  self:ZeroEventsTime()
  self._animLoop = loop
  self._isAnimating = true
  if self.OnStartAnim then
    self:OnStartAnim(self.Animation)
  end
  self.Animation = anim
  return true
end

function CActor:Synchronize()
  if not ENTITY.PO_Exist(self._Entity) then
    ENTITY.SetPosition(self._Entity, self.Pos.X, self.Pos.Y, self.Pos.Z)
    if self.Rot then
      self.Rot:ToEntity(self._Entity)
    else
      ENTITY.SetOrientation(self._Entity, self.angle)
    end
  else
    self.Pos.X, self.Pos.Y, self.Pos.Z = ENTITY.GetPosition(self._Entity)
    self.angle = ENTITY.GetOrientation(self._Entity)
  end
end

function CActor:ZeroEventsTime()
  self._lastEventCheck = 1
end

function CActor:KSelf()
  GObjects:ToKill(self)
end

function CActor:Tick(delta)
  if debugMarek and Game.freezeUpdate then
    ENTITY.PO_Move(self._Entity, 0, 0, 0)
    return
  end
  if self._shotLight and self._shotLightStayTime then
    self:UpdateShotLight(delta)
  end
  if MonsterAcceleration and self._walkAnimSpeed then
    if self._isWalking and not self._flying then
      self._walkAnimSpeed = self._walkAnimSpeed + delta * 1 / MonsterAcceleration * self._walkAnimSpeedMax
      if self._walkAnimSpeed > self._walkAnimSpeedMax then
        self._walkAnimSpeed = self._walkAnimSpeedMax
      end
      if self._HasMovingCurve and not self._frozen then
        self:SetAnimSpeed(self._walkAnimSpeed)
      end
    elseif self.Animation ~= "walk" and self.Animation ~= "run" and self.Animation ~= self._forceWalkAnim and self.Animation ~= self._runAltAnim then
      self._walkAnimSpeed = self._walkAnimSpeed - delta * 1 / MonsterAcceleration * self._walkAnimSpeedMax
      if self._walkAnimSpeed < 0.1 * self._walkAnimSpeedMax then
        self._walkAnimSpeed = 0.1 * self._walkAnimSpeedMax
      end
    end
  end
  if not self._enabledRD and not self._gibbed then
    self._CurAnimTime = MDL.GetAnimTime(self._Entity, self._CurAnimIndex)
    if self._isAnimating and (self._CurAnimTime < self._LastAnimTime or self._CurAnimTime == self._CurAnimLength) then
      self:ZeroEventsTime()
      if self._animationBeforeHit then
        if not self.AIenabled and not self._died then
          self:SetAnim(self._animationBeforeHit, true)
        end
        self._animationBeforeHit = nil
      end
      if self.OnFinishAnim then
        self:OnFinishAnim(self.Animation)
      end
      if not self._animLoop then
        self._isAnimating = nil
        self._state = "IDLE"
        if debugAnim then
          Game:Print(self._Name .. " koniec animacji " .. self.Animation .. " self._CurAnimTime= " .. self._CurAnimTime .. " self._LastAnimTime= " .. self._LastAnimTime .. " self._CurAnimLength = " .. self._CurAnimLength)
        end
      end
    end
  end
  if self.AiParams and not self._died then
    self._groundx, self._groundy, self._groundz = ENTITY.PO_GetPawnFloorPos(self._Entity)
    if self._rotatingWithAnim then
      self:UpdateRotateWithAnim(delta)
    else
      self._isRotating = self:IsRotating()
      if self._isRotating then
        self:UpdateRotate(delta)
      else
        self._lastVel = 0
      end
    end
    if self._isWalking and not self._enabledRD then
      if self._flying then
        self:UpdateFlying(delta)
      else
        self:UpdateWalking(delta)
      end
    elseif self._moveWithAnimation then
      self:MoveWithAnimation(delta)
    elseif self.maxWalkAcc then
      if self._v_vel and self._v_vel:Len() > 0.005 then
        self._v_vel:MulByFloat(0.8)
        local d2 = 1 / delta
        ENTITY.PO_Move(self._Entity, self._v_vel.X * d2, self._v_vel.Y * d2, self._v_vel.Z * d2)
      else
        ENTITY.PO_Move(self._Entity, 0, 0, 0)
      end
    else
      ENTITY.PO_Move(self._Entity, 0, 0, 0)
    end
    local headParams = self.s_SubClass
    if headParams.rotateHead and self.AIenabled and not self._disableRotateHead then
      self._AIBrain:RotateHead(delta)
      local joint = MDL.GetJointIndex(self._Entity, headParams.rotateHeadBone)
      if headParams.rotateHeadRight and headParams.rotateHeadLeft then
        local v = {
          0,
          self._angleAttackX,
          self._angleAttackY
        }
        if headParams.rotateHeadCoordsAdd then
          v[1] = v[1] + headParams.rotateHeadCoordsAdd.X
          v[2] = v[2] + headParams.rotateHeadCoordsAdd.Y
          v[3] = v[3] + headParams.rotateHeadCoordsAdd.Z
        end
        if 0 < self._angleAttackX then
          MDL.ApplyJointRotation(self._Entity, joint, v[headParams.rotateHeadCoords.X] * headParams.rotateHeadRight.X, v[headParams.rotateHeadCoords.Y] * headParams.rotateHeadRight.Y, v[headParams.rotateHeadCoords.Z] * headParams.rotateHeadRight.Z)
        else
          MDL.ApplyJointRotation(self._Entity, joint, v[headParams.rotateHeadCoords.X] * headParams.rotateHeadLeft.X, v[headParams.rotateHeadCoords.Y] * headParams.rotateHeadLeft.Y, v[headParams.rotateHeadCoords.Z] * headParams.rotateHeadLeft.Z)
        end
      else
        MDL.ApplyJointRotation(self._Entity, joint, -self._angleAttackX, self._angleAttackY, 0)
      end
    end
    if self.OnTick then
      self:OnTick(delta)
    end
  end
  self._LastAnimTime = self._CurAnimTime
end

function CActor:UpdateFlying(delta)
  local x, y, z = self._groundx, self._groundy, self._groundz
  local vel = Dist3D(x, y, z, self._lastgroundx, self._lastgroundy, self._lastgroundz)
  self._butMove = self._butMove + vel
  self._distStart = self._distStart + vel
  self._lastgroundx, self._lastgroundy, self._lastgroundz = x, y, z
  if self._walkMaxDist then
    self._walkTotalMove = self._walkTotalMove + vel
    if self._walkTotalMove > self._walkMaxDist then
      self:Stop()
      return
    end
  end
  local distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
  self._ActualDist = distToEnd
  if self._flyWithAngle then
    if distToEnd > self._lastDistToEnd and distToEnd < 1 or distToEnd < 0.05 or self._distStart > self._distToEnd * 3 then
      if not self._calculatedPath or Pathfinder:IsPathFinnished(self) then
        self._isWalking = nil
        self._flying = nil
        self._notIsWalkingTimer = self._notIsWalkingTimerAmount
        return
      else
        self._destx, self._desty, self._destz = Pathfinder:GetNextPoint(self)
        self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
        self._Dist = self._distToEnd
        self._distStart = 0
      end
    end
    self._lastDistToEnd = distToEnd
    self:RotateToVector(self._destx, self._desty, self._destz)
  else
    if self._distStart > self._distToEnd - 0.02 then
      if not self._calculatedPath or Pathfinder:IsPathFinnished(self) then
        if not self._disableInitialRotate then
          self:RotateTo(self._destAngle * 180 / math.pi)
        end
        self._isWalking = nil
        self._flying = nil
        self._notIsWalkingTimer = self._notIsWalkingTimerAmount
        return
      else
        self._destx, self._desty, self._destz = Pathfinder:GetNextPoint(self)
        self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
        self._Dist = self._distToEnd
        self._distStart = 0
        self._lastDistToEnd = distToEnd
      end
    end
    if Dist3D(x, y, z, self._destx, self._desty, self._destz) < 0.01 then
      if not self._calculatedPath or Pathfinder:IsPathFinnished(self) then
        self._isWalking = nil
        self._flying = nil
        self._notIsWalkingTimer = self._notIsWalkingTimerAmount
        return
      else
        self._destx, self._desty, self._destz = Pathfinder:GetNextPoint(self)
        self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
        self._Dist = self._distToEnd
        self._distStart = 0
        self._lastDistToEnd = distToEnd
      end
    end
  end
  local Step = Vector:New(self._destx - x, self._desty - y, self._destz - z)
  local mvx, mvy, mvz
  if self._flyWithAngle then
    local maxDeltaY = self.smoothFly * 180 / math.pi * delta
    Step:Normalize()
    local pitch = math.atan2(Step.Y, math.sqrt(Step.X * Step.X + Step.Z * Step.Z))
    local a = 1
    if self.flyEmulateGravityEffect and pitch < 0 then
      a = 1 - pitch / self.flyEmulateGravityEffect
    end
    if self._lastPitch then
      local deltaY = math.abs(self._lastPitch - pitch) * 180 / math.pi
      if pitch > self._lastPitch and maxDeltaY < deltaY then
        pitch = self._lastPitch + maxDeltaY * math.pi / 180
      end
      if pitch < self._lastPitch and maxDeltaY < deltaY then
        pitch = self._lastPitch - maxDeltaY * math.pi / 180
      end
    end
    self._lastPitch = pitch
    mvx, mvy, mvz = VectorRotate(1, 0, 0, 0, 0, -pitch)
    mvx, mvy, mvz = VectorRotate(mvx, mvy, mvz, 0, -self.angle + math.pi / 2, 0)
    local mul = self._Speed * delta * a
    mvx = mvx * mul
    mvy = mvy * mul
    mvz = mvz * mul
    local d = math.sqrt(mvx * mvx + mvy * mvy + mvz * mvz)
    self._shouldMove = self._shouldMove + d
  else
    local v = Vector:New(Step.X, Step.Y, Step.Z)
    v:Normalize()
    mvx = v.X * delta * self._Speed
    mvy = v.Y * delta * self._Speed
    mvz = v.Z * delta * self._Speed
    local d = math.sqrt(mvx * mvx + mvy * mvy + mvz * mvz)
    self._shouldMove = self._shouldMove + d
  end
  if not ENTITY.PO_Exist(self._Entity) then
    self.Pos.X = self.Pos.X + mvx
    self.Pos.Y = self.Pos.Y + mvy
    self.Pos.Z = self.Pos.Z + mvz
  else
    local d = 1 / delta
    ENTITY.SetVelocity(self._Entity, mvx * d, mvy * d, mvz * d)
  end
  local br = self._AIBrain
  if br and self.AIenabled and self.checkColInFlight then
    if self._lastCheck and self._lastCheck ~= br._currentTime then
      if self._lastShouldMove and self._butMove < self._shouldMove * self.checkColInFlight and self._butMove < self._lastbutMove and 0.01 < self._shouldMove then
        if br._currentTime < self._lastCantMoveTime + 2 / 30 then
          if debugMarek then
            Game:Print(self._Name .. " Obstacle -> idle")
          end
          self:Stop()
        else
        end
        self._lastCantMoveTime = br._currentTime
      end
      self._lastShouldMove = self._shouldMove
      self._lastbutMove = self._butMove
      self._shouldMove = 0
      self._butMove = 0
    end
    self._lastCheck = br._currentTime
  end
end

function CActor:MoveWithAnimation(delta)
  local mvx, mvy, mvz
  local x, y, z = MDL.GetAnimMovement(self._Entity, self._CurAnimIndex, delta)
  if self._overrideMovingCurve then
    x = x * self._overrideMovingCurve
    y = y * self._overrideMovingCurve
    z = z * self._overrideMovingCurve
  end
  if self._moveWithAnimationDoNotUpdateAngle then
    mvx = math.cos(-self._oldAngle) * x - math.sin(-self._oldAngle) * z
    mvy = 0
    mvz = math.sin(-self._oldAngle) * x + math.cos(-self._oldAngle) * z
  else
    mvx = math.cos(-self.angle) * x - math.sin(-self.angle) * z
    mvy = 0
    mvz = math.sin(-self.angle) * x + math.cos(-self.angle) * z
  end
  if not ENTITY.PO_Exist(self._Entity) then
    self.Pos.X = self.Pos.X + mvx
    self.Pos.Y = self.Pos.Y + mvy
    self.Pos.Z = self.Pos.Z + mvz
  else
    local d = 1 / delta
    ENTITY.PO_Move(self._Entity, mvx * d, mvy * d, mvz * d)
  end
end

function CActor:UpdateWalking(delta)
  if math.abs(self._distToAngle) > 60 * 3.14 / 180 and not self.disbleRotWhenStartWalk and not self._walkWithAngle then
    ENTITY.PO_Move(self._Entity, 0, 0, 0)
    return
  end
  if self._walkWithAngle and not self._isRotating and not self._panzer then
    self:SetIdle()
    return
  end
  local x, y, z = self._groundx, self._groundy, self._groundz
  local vel = Dist2D(x, z, self._lastgroundx, self._lastgroundz)
  self._butMove = self._butMove + vel
  if self._walkMaxDist then
    self._walkTotalMove = self._walkTotalMove + vel
    if self._walkTotalMove > self._walkMaxDist then
      self:SetIdle()
      return
    end
  end
  if not self._isAnimating then
    self:Stop()
    return
  end
  self._distStart = self._distStart + vel
  self._lastgroundx, self._lastgroundy, self._lastgroundz = x, y, z
  if self._forceMove then
    if self._distStart > self._distToEnd - 0.05 then
      self._isWalking = nil
      self._notIsWalkingTimer = self._notIsWalkingTimerAmount
      return
    end
  elseif self._distStart > self._distToEnd - 0.05 and not self:NextPoint() then
    self._isWalking = nil
    self._notIsWalkingTimer = self._notIsWalkingTimerAmount
    return
  end
  local l
  local Step = {}
  if self._forceMove then
    l = Dist2D(x, z, self._destx, self._destz)
    if l < 0.01 then
      self._isWalking = nil
      self._notIsWalkingTimer = self._notIsWalkingTimerAmount
      return
    end
    Step.X = self._destx - x
    Step.Y = self._desty - y
    Step.Z = self._destz - z
  else
    l = Dist2D(x, z, self._Point.X, self._Point.Z)
    if l < 0.01 then
      if not self:NextPoint() then
        self._isWalking = nil
        self._notIsWalkingTimer = self._notIsWalkingTimerAmount
      end
      return
    end
    Step.X = self._Point.X - x
    Step.Y = self._Point.Y - y
    Step.Z = self._Point.Z - z
  end
  local mvx, mvy, mvz
  if self._HasMovingCurve then
    local x, y, z = MDL.GetAnimMovement(self._Entity, self._CurAnimIndex, delta)
    local ang
    if self._walkWithAngle then
      ang = -self.angle
    else
      ang = -math.atan2(Step.X, Step.Z)
    end
    if self._moveBackward then
      x = -x
      z = -z
    end
    if self._overrideMovingCurve then
      x = x * self._overrideMovingCurve
      z = z * self._overrideMovingCurve
    end
    mvy = 0
    if not self._moveWithAnimation then
      mvx = math.cos(ang) * x - math.sin(ang) * z
      mvz = math.sin(ang) * x + math.cos(ang) * z
    else
      local angle = -self.angle
      mvx = math.cos(angle) * x - math.sin(angle) * z
      mvz = math.sin(angle) * x + math.cos(angle) * z
    end
    local d = math.sqrt(x * x + z * z)
    if Lev.AI_walkUp then
      mvy = d * Lev.AI_walkUp
    end
    if not self.doNotDampMovementIfLastStepPassesDestination and self._distStart + d > self._distToEnd + 0.2 then
      local mul = 1 - (d - (self._distToEnd - self._distStart)) / d
      mvx = mvx * mul
      mvz = mvz * mul
      d = d * mul
    end
    self._shouldMove = self._shouldMove + d
  else
    local v = Vector:New(Step.X, 0, Step.Z)
    v:Normalize()
    mvx = v.X * delta * self._Speed
    mvy = 0
    mvz = v.Z * delta * self._Speed
    local d = math.sqrt(mvx * mvx + mvz * mvz)
    if self.maxWalkAcc then
      if d > self._lastD + self.maxWalkAcc * delta then
        d = (self._lastD / delta + self.maxWalkAcc) * delta
        local v = Vector:New(mvx, mvy, mvz)
        v:Normalize()
        v:MulByFloat(d)
        mvx = v.X
        mvy = v.Y
        mvz = v.Z
      end
      self._lastD = d
      if not self._v_vel then
        self._v_vel = Vector:New(0, 0, 0)
      end
      self._v_vel.X = mvx
      self._v_vel.Y = mvy
      self._v_vel.Z = mvz
    end
    if Lev.AI_walkUp then
      mvy = d * Lev.AI_walkUp
    end
    self._shouldMove = self._shouldMove + d
  end
  if not ENTITY.PO_Exist(self._Entity) then
    self.Pos.X = self.Pos.X + mvx
    self.Pos.Y = self.Pos.Y + mvy
    self.Pos.Z = self.Pos.Z + mvz
  else
    local d = 1 / delta
    ENTITY.PO_Move(self._Entity, mvx * d, mvy * d, mvz * d)
  end
  if self._AIBrain and self.AIenabled then
    local br = self._AIBrain
    if self._lastCheck and self._lastCheck ~= br._currentTime then
      if self._lastShouldMove and self._butMove < self._lastShouldMove * self.CollisionDetect and self._butMove < self._lastbutMove and 0.01 < self._lastShouldMove then
        if br._currentTime < self._lastCantMoveTime + 2 / 30 and br._currentTime < self._lastlastCantMoveTime + 3 / 30 then
          self:Stop()
        end
        self._lastlastCantMoveTime = self._lastCantMoveTime
        self._lastCantMoveTime = br._currentTime
      end
      self._lastShouldMove = self._shouldMove
      self._lastbutMove = self._butMove
      self._shouldMove = 0
      self._butMove = 0
    end
    self._lastCheck = br._currentTime
  end
end

function CActor:IsRotating()
  self._distToAngle = AngDist(self.angle, self._angleDest)
  if self._distToAngle > 0.005 or self._distToAngle < -0.005 then
    return 1
  end
  return nil
end

function CActor:CreateGib(newModel)
  if Tweak.GlobalData.DisableGibs and not self.notBleeding and (self.Model ~= "zombieapo_v2" or not (self.Health > 0)) then
    return false
  end
  if self.GibAnim then
    ENTITY.RemoveRagdoll(self._Entity)
    ENTITY.EnableDraw(self._Entity, false, true)
    ENTITY.Release(self._Entity)
    self._Entity = gib
    EntityToObject[self._Entity] = self
  else
    local gib = MDL.MakeGib(self._Entity, ECollisionGroups.RagdollNonColliding, newModel)
    if gib then
      local bloodcol = 1
      if self._GreenBlood then
        bloodcol = 2
      elseif self._PurpleBlood then
        bloodcol = 3
      end
      local dist = Dist3D(Player.Pos.X, Player.Pos.Y, Player.Pos.Z, self.Pos.X, self.Pos.Y, self.Pos.Z)
      if dist < Hud.DistanceActivate then
        Hud:RandomizeSplats(bloodcol)
      end
      self._CurAnimIndex = 0
      self._gibbed = true
      if not forceModel then
        ENTITY.RemoveRagdoll(self._Entity)
        ENTITY.EnableDraw(self._Entity, false, true)
        ENTITY.Release(self._Entity)
        self._Entity = gib
        EntityToObject[self._Entity] = self
      end
      if self.s_SubClass.xchgTextures then
        for i, v in self.s_SubClass.xchgTextures, nil do
          MDL.SetTexture(self._Entity, v[1], v[2])
        end
      end
      local x, y, z = self:GetJointPos("root")
      if self._diedByAttackType == AttackTypes.SawBlade then
        self:SawBladeGib()
      end
      Game.NrOfGib = Game.NrOfGib + 1
      local profile = Game:GetProfile()
      if not profile.Achievement_Gibbed_Enemies then
        profile.AchievCounter_Gibbed_Enemies_Num = profile.AchievCounter_Gibbed_Enemies_Num + 1
      end
      if not self._disableGibSound then
        local s
        if self._frozen then
          if not profile.Achievement_Kill_Frozen_Enemies then
            profile.AchievCounter_Frozen_KillCount_Num = profile.AchievCounter_Frozen_KillCount_Num + 1
          end
          Game.NrOfGibFrozen = Game.NrOfGibFrozen + 1
          if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and Player.EnabledArtifacts[6] and math.random(0, 100) < Game.BulletTimeCharge[1] then
            self:EnableBulletTimeIce()
          end
          self:PlaySound("gibFrozen", nil, nil, nil, nil, x, y, z)
          self:PlaySound("gibFrozenGlass", nil, nil, nil, nil, x, y, z)
        else
          if self.customgibsound then
            self:PlaySound(self.customgibsound, nil, nil, nil, nil, x, y, z)
          else
            self:PlaySound("gib", nil, nil, nil, nil, x, y, z)
          end
          if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and Player.EnabledArtifacts[1] and math.random(0, 100) < Game.BulletTimeCharge[2] then
            if self._GreenBlood then
              self:EnableBulletTimeBlood(2)
            else
              self:EnableBulletTimeBlood(1)
            end
          end
        end
        if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and math.random(0, 100) < Game.BulletTimeCharge[3] then
          if Player.EnabledArtifacts[2] then
            self:EnableBulletTimeElectro(1)
          else
            self:EnableSimpleBulletTime()
          end
        end
        self._disableDeathSounds = true
      end
      if self.s_SubClass.gibFX then
        AddPFX(self.s_SubClass.gibFX, 0.4, Vector:New(x, y, z))
      end
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          local gibFX = v[2]
          local gibFXScale = v[4]
          gibFXScale = gibFXScale or 0.3
          if self._forceGibFX then
            gibFX = self._forceGibFX
          end
          self:BindFX(gibFX, gibFXScale, v[1], nil, nil, nil, v[3])
        end
      end
      if self.s_SubClass.gibShader then
        if self._frozen then
          if self._fstoned then
            MDL.SetMaterial(gib, "palskinned_stone")
            self:BindFX("explode_crane", 0.7)
          else
            MDL.SetMaterial(gib, "palskinned_freeze")
            self:BindFX("Ai_Kill_Ice_FX", 0.7)
          end
        elseif self._slowed then
          MDL.SetMaterial(gib, "palskinned_greened")
        else
          MDL.SetMaterial(gib, self.s_SubClass.gibShader)
        end
      end
      if self.s_Physics.Mass then
        ENTITY.PO_SetMass(gib, self.s_Physics.Mass)
      end
      if self.s_Physics.RagdollFriction then
        MDL.SetRagdollFriction(self._Entity, self.s_Physics.RagdollFriction)
      end
      if self.s_SubClass.CollidableRagdoll then
        MDL.SetRagdollCollisionGroup(self._Entity, ECollisionGroups.RagdollColliding)
      end
      if self.s_SubClass.GibExplosionStrength and self.s_SubClass.GibExplosionRange then
        if self.s_SubClass.GibExplosionDeltaY then
          y = y + self.s_SubClass.GibExplosionDeltaY
        end
        self._Ax = x
        self._Ay = y
        self._Az = z
        MDL.SetRagdollMovedByExplosions(gib, false)
        self._enableMovedByExplosions = 2
      end
      local rcoll = self.s_SubClass.RagdollCollisionsGib
      if rcoll then
        for i, v in rcoll.Bones, nil do
          local j = MDL.GetJointIndex(self._Entity, v[1])
          if 0 <= j then
            ENTITY.EnableCollisionsToRagdoll(self._Entity, j, rcoll.MinTime, rcoll.MinStren)
            self._raggDollPrecomputedCollData[j] = {
              v[2],
              v[3]
            }
          else
          end
        end
        self:ReplaceFunction("OnCollision", "StdRagdollOnCollision")
      end
      if self.CustomOnGib then
        self:CustomOnGib()
      end
      self:ApplySpecular()
      return gib
    end
  end
end

function CActor:EnableRagdoll(enable, disable_po)
  if disable_po then
    ENTITY.PO_Enable(self._Entity, false)
  end
  if enable and MDL.IsRagdoll(self._Entity) then
    return
  end
  if not enable and not MDL.IsRagdoll(self._Entity) then
    return
  end
  local cr = ECollisionGroups.RagdollNonColliding
  if self.s_SubClass.CollidableRagdoll then
    cr = ECollisionGroups.RagdollColliding
  end
  local eg = self.enableGibWhenHPBelow
  if eg and self._enableGibWhenHPBonusHP then
    eg = eg + self._enableGibWhenHPBonusHP
  end
  if eg and (eg > self.Health or self._frozen) then
    if not self:CreateGib() then
      MDL.EnableRagdoll(self._Entity, enable, cr)
    end
  else
    MDL.EnableRagdoll(self._Entity, enable, cr)
  end
  local rcoll = self.s_SubClass.RagdollCollisions
  if not self._gibbed and rcoll then
    for i, v in rcoll.Bones, nil do
      local j = MDL.GetJointIndex(self._Entity, v[1])
      if 0 <= j then
        ENTITY.EnableCollisionsToRagdoll(self._Entity, j, rcoll.MinTime, rcoll.MinStren)
        self._raggDollPrecomputedCollData[j] = {
          v[2],
          v[3]
        }
      else
      end
    end
    self:ReplaceFunction("OnCollision", "StdRagdollOnCollision")
  end
  if not self._gibbed and enable and self.s_Physics then
    local p = self.s_Physics
    if p.Mass then
      ENTITY.PO_SetMass(self._Entity, p.Mass)
    end
    if p.InertiaTensorMultiplier then
      self._inertiaTensorDelayedEnable = 15
    end
    if p.RagdollFriction then
      MDL.SetRagdollFriction(self._Entity, p.RagdollFriction)
    end
  end
  if enable then
    self._CurAnimLength = 99999
    self._enabledRD = true
  end
end

function CActor:StdRagdollOnCollision(x, y, z, nx, ny, nz, e_other, h_me, h_other, vx, vy, vz, vl, velocity_me, velocity_other)
  local j = MDL.GetJointFromHavokBody(self._Entity, h_me)
  if self.CustomOnRagdollCollision then
    self:CustomOnRagdollCollision(x, y, z, nx, ny, nz, j, velocity_me, velocity_other)
  end
  if e_other and self.RagdollCollDamage then
    local obj = EntityToObject[e_other]
    if obj and obj.OnDamage and not obj._AIBrain and velocity_me and velocity_other and velocity_other < velocity_me + 2 then
      obj:OnDamage(self.RagdollCollDamage, self)
      if obj == Player and self.s_SubClass.SoundsDefinitions.damageByRagdoll then
        self:PlayRandomSound2D("damageByRagdoll")
      else
      end
    end
  end
  if j and j ~= -1 and self._raggDollPrecomputedCollData[j] then
    local name
    if self._frozen then
      name = "frozenSplash"
    else
      name = self._raggDollPrecomputedCollData[j][1]
    end
    if name then
      self:PlaySound(name, nil, nil, nil, nil, x, y, z)
    end
    if self._raggDollPrecomputedCollData[j][2] and not self._frozen and not self.notBleeding then
      self:BloodFX(x, y, z)
    end
  end
end

function CActor:PO_Create(bodytype, bodyscale, collisionGroup)
  if not ENTITY.PO_Exist(self._Entity) then
    local phys = self.s_Physics
    if not bodytype then
      if phys then
        bodytype = phys.BodyType
        if phys.BodyScale then
          bodyscale = phys.BodyScale
        end
        if phys.Collgroup then
          collisionGroup = phys.Collgroup
        end
      else
        bodytype = BodyTypes.Fatter
      end
    end
    self:Synchronize()
    ENTITY.PO_Create(self._Entity, bodytype, bodyscale, collisionGroup)
    if phys then
      if phys.Mass then
        ENTITY.PO_SetMass(self._Entity, phys.Mass)
      end
      if phys.Friction then
        ENTITY.PO_SetFriction(self._Entity, phys.Friction)
      end
      if phys.Restitution then
        ENTITY.PO_SetRestitution(self._Entity, phys.Restitution)
      end
    end
    ENTITY.PO_SetMonsterType(self._Entity)
    if self.Pinned then
      ENTITY.PO_SetPinned(self._Entity, true)
      ENTITY.PO_Activate(self._Entity, true)
    end
  end
end

function CActor:RotateTo(ang)
  if not self._rotatingWithAnim then
    self._angleDest = math.mod(ang * math.pi / 180, math.pi * 2)
    self._isRotating = true
  end
end

function CActor:Rotate(ang)
  if not self._rotatingWithAnim then
    self._angleDest = math.mod(self.angle + ang * math.pi / 180, math.pi * 2)
    self._isRotating = true
  end
end

function CActor:RotateToVector(tx, ty, tz)
  if not self._rotatingWithAnim then
    self._angleDest = math.atan2(tx - self._groundx, tz - self._groundz)
    self._isRotating = true
  end
end

function CActor:FlyForward(dist, ang, up, animName, disableInitialRotate, maxDist)
  local xd, yd, zd = self._groundx, self._groundy, self._groundz
  if up then
    yd = yd + up
  end
  local angle = self._angleDest
  if ang then
    angle = math.mod(angle + ang * math.pi / 180, math.pi * 2)
  end
  if dist < 0 then
    angle = angle + math.pi
    dist = -dist
  end
  local v = Vector:New(math.sin(angle), 0, math.cos(angle))
  v:Normalize()
  return self:FlyTo(xd + v.X * dist, yd, zd + v.Z * dist, nil, animName, disableInitialRotate, maxDist)
end

function CActor:FlyTo(destx, desty, destz, Run, animName, disableInitialRotate, maxDist)
  local x, y, z = self._groundx, self._groundy, self._groundz
  self._disableInitialRotate = disableInitialRotate
  local d1 = Dist3D(x, y, z, destx, desty, destz)
  if d1 < 0.04 then
    return false
  end
  if self._flyWithAngle then
    self._lastDistToEnd = d1
  end
  self._walkMaxDist = maxDist
  self._walkTotalMove = 0
  if self.NeverMove then
    return true
  end
  local run = Run
  if self.NeverRun then
    run = false
  end
  if self.NeverWalk then
    run = true
  end
  self._shouldMove = 0
  self._lastShouldMove = nil
  self._lastbutMove = nil
  self._butMove = 0
  self._lastgroundx, self._lastgroundy, self._lastgroundz = self._groundx, self._groundy, self._groundz
  self._notIsWalkingTimer = nil
  self._destx = destx
  self._desty = desty
  self._destz = destz
  self._destAngle = math.atan2(destx - x, destz - z)
  self._Speed = 1
  local animSpeed = 1
  local anmim = self.s_SubClass.flyWalk
  local anm
  if type(anmim) == "table" then
    anm = anmim[math.random(1, table.getn(anmim))]
  else
    anm = anmim
  end
  if self._randomizedParams.FlySpeed then
    self._Speed = self._randomizedParams.FlySpeed
  else
    self._Speed = self._randomizedParams.WalkSpeed
  end
  if run then
    self._Speed = self._randomizedParams.RunSpeed
    anm = self.s_SubClass.flyRun
    if type(anm) == "table" then
      anm = anm[math.random(1, table.getn(anm))]
    end
  end
  if animName then
    anm = animName
  end
  if self.s_SubClass.Animations then
    if self.s_SubClass.Animations[anm] and self.s_SubClass.Animations[anm][2] then
      self._HasMovingCurve = true
      animSpeed = self.s_SubClass.Animations[anm][1] * self._Speed
    else
      animSpeed = self.s_SubClass.Animations[anm][1]
    end
  end
  self:SetAnim(anm, not self._doNotLoopWalkAnim, animSpeed)
  local usePath = false
  local pathObj = Pathfinder:CreatePath(self._customPath)
  if pathObj then
    local ret = Pathfinder:CalculatePath(pathObj, self, x, y, z, self._destx, self._desty, self._destz)
    if ret then
      self._destx, self._desty, self._destz = Pathfinder:GetNextPoint(self)
      if not disableInitialRotate then
        self:RotateToVector(self._destx, 0, self._destz)
      end
      self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
      self._Dist = self._distToEnd
      usePath = true
    else
      self._calculatedPath = nil
      usePath = false
    end
  end
  if not usePath then
    if not disableInitialRotate then
      self:RotateToVector(self._destx, 0, self._destz)
    end
    self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
    self._Dist = self._distToEnd
  end
  self._distStart = 0
  self._forceMove = true
  self._state = "WALKING"
  self._isWalking = true
  self._flying = true
  return true
end

function CActor:FlyOn(destx, desty, destz, Run, animName, disableInitialRotate, maxDist)
  local x, y, z = self._groundx, self._groundy, self._groundz
  self._disableInitialRotate = disableInitialRotate
  local d1 = Dist3D(x, y, z, destx, desty, destz)
  if d1 < 0.04 then
    return false
  end
  if self._flyWithAngle then
    self._lastDistToEnd = d1
  end
  self._walkMaxDist = maxDist
  self._walkTotalMove = 0
  if self.NeverMove then
    return true
  end
  local run = Run
  if self.NeverRun then
    run = false
  end
  if self.NeverWalk then
    run = true
  end
  self._shouldMove = 0
  self._lastShouldMove = nil
  self._lastbutMove = nil
  self._butMove = 0
  self._lastgroundx, self._lastgroundy, self._lastgroundz = self._groundx, self._groundy, self._groundz
  self._notIsWalkingTimer = nil
  self._destx = destx
  self._desty = desty
  self._destz = destz
  self._destAngle = math.atan2(destx - x, destz - z)
  self._Speed = 1
  local animSpeed = 1
  local anmim = self.s_SubClass.flyWalk
  local anm
  if type(anmim) == "table" then
    anm = anmim[math.random(1, table.getn(anmim))]
  else
    anm = anmim
  end
  if self._randomizedParams.FlySpeed then
    self._Speed = self._randomizedParams.FlySpeed
  else
    self._Speed = self._randomizedParams.WalkSpeed
  end
  if run then
    self._Speed = self._randomizedParams.RunSpeed
    anm = self.s_SubClass.flyRun
    if type(anm) == "table" then
      anm = anm[math.random(1, table.getn(anm))]
    end
  end
  if animName then
    anm = animName
  end
  if self.s_SubClass.Animations then
    if self.s_SubClass.Animations[anm] and self.s_SubClass.Animations[anm][2] then
      self._HasMovingCurve = true
      animSpeed = self.s_SubClass.Animations[anm][1] * self._Speed
    else
      animSpeed = self.s_SubClass.Animations[anm][1]
    end
  end
  self:SetAnim(anm, not self._doNotLoopWalkAnim, animSpeed)
  local usePath = false
  local pathObj = Pathfinder:CreatePath(self._customPath)
  if pathObj then
    local ret = Pathfinder:CalculatePath(pathObj, self, x, y, z, self._destx, self._desty, self._destz)
    if ret then
      self._destx, self._desty, self._destz = Pathfinder:GetNextPoint(self)
      if not disableInitialRotate then
        self:RotateToVector(self._destx, 0, self._destz)
      end
      self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
      self._Dist = self._distToEnd
      usePath = true
    else
      self._calculatedPath = nil
      usePath = false
    end
  end
  if not usePath then
    if not disableInitialRotate then
      self:RotateToVector(self._destx, 0, self._destz)
    end
    self._distToEnd = Dist3D(x, y, z, self._destx, self._desty, self._destz)
    self._Dist = self._distToEnd
  end
  self._distStart = 0
  self._forceMove = true
  self._state = "WALKING"
  self._isWalking = true
  self._flying = true
  return true
end

function CActor:WalkForward(dist, run, ang, maxDist, animName, useOnlyWP, walkWithAngle, moveBackward)
  local xd, yd, zd = self._groundx, self._groundy, self._groundz
  local angle = self._angleDest
  if ang then
    angle = math.mod(angle + ang * math.pi / 180, math.pi * 2)
  end
  if moveBackward then
    angle = angle + math.pi
  end
  local v = Vector:New(math.sin(angle), 0, math.cos(angle))
  v:Normalize()
  if self.flyingMode then
    return self:FlyTo(xd + v.X * dist, yd, zd + v.Z * dist, run)
  end
  return self:WalkTo(xd + v.X * dist, yd, zd + v.Z * dist, run, maxDist, animName, useOnlyWP, walkWithAngle, moveBackward)
end

function CActor:WalkTo(destx, desty, destz, Run, maxDist, animName, useOnlyWP, walkWithAngle, moveBackward)
  self._walkWithAngle = walkWithAngle
  self._state = "PREWALK"
  self._isWalking = nil
  if self.NeverMove then
    return true
  end
  if self.flyingMode then
    return self:FlyTo(destx, desty, destz, Run)
  end
  local x, y, z = self._groundx, self._groundy, self._groundz
  local d1 = Dist3D(x, y, z, destx, desty, destz)
  if d1 < 0.04 then
    return false
  end
  if debugMarek then
    DEBUG1, DEBUG2, DEBUG3, DEBUG4, DEBUG5, DEBUG6 = x, y, z, destx, desty, destz
  end
  self._preferWP = useOnlyWP
  if not self._Path then
    self._Path = PATH.Create()
  end
  self._walkMaxDist = maxDist
  local run = Run
  if self.NeverRun then
    run = false
  end
  if self.NeverWalk then
    run = true
  end
  self._walkTotalMove = 0
  self._shouldMove = 0
  self._lastShouldMove = nil
  self._lastbutMove = nil
  self._butMove = 0
  self._lastgroundx, self._lastgroundy, self._lastgroundz = x, y, z
  if not self.doNotUseWP then
    PATH.GetShortest(self._Path, x, y, z, destx, desty, destz, self.s_SubClass.WPminDist, self.s_SubClass.WPmaxDist)
  end
  self._destx = destx
  self._desty = desty
  self._destz = destz
  self._destAngle = math.atan2(destx - x, destz - z)
  local mode = "walk"
  if run then
    mode = "run"
  end
  self._Speed = 1
  local animSpeed = 1
  if animName then
    mode = animName
  end
  if mode == "run" and self._randomizedParams.RunSpeed then
    self._Speed = self._randomizedParams.RunSpeed
  elseif mode == "walk" and self._randomizedParams.WalkSpeed then
    self._Speed = self._randomizedParams.WalkSpeed
  end
  if self._forceWalkAnim then
    mode = self._forceWalkAnim
  end
  if self.Animation ~= mode then
    if self.s_SubClass.run and mode == "run" then
      if math.random(100) < 20 or not self.s_SubClass.Animations[mode] then
        self._runAltAnim = self.s_SubClass.run[math.random(1, table.getn(self.s_SubClass.run))]
      end
      if self._runAltAnim then
        mode = self._runAltAnim
      end
    elseif self.s_SubClass.walk and mode == "walk" then
      if math.random(100) < 20 or not self.s_SubClass.Animations[mode] then
        self._runAltAnim = self.s_SubClass.walk[math.random(1, table.getn(self.s_SubClass.walk))]
      end
      if self._runAltAnim then
        mode = self._runAltAnim
      end
    end
  end
  if self.s_SubClass.Animations[mode] then
    if self.s_SubClass.Animations[mode][2] then
      self._HasMovingCurve = true
      animSpeed = self.s_SubClass.Animations[mode][1] * self._Speed
    else
      animSpeed = self.s_SubClass.Animations[mode][1]
    end
  else
    Game:Print(self._Name .. " WALK TO, anim not found? " .. mode)
    Game.freezeUpdate = true
  end
  self._rotatingWithAnim = false
  self._moveBackward = moveBackward
  if not self.doNotUseWP and PATH.IsFinished(self._Path) == 0 then
    self._forceMove = nil
    self:NextPoint()
  else
    if self.onlyWPmove then
      return false
    end
    if not self._disableRotatingWhileWalking then
      self:RotateToVector(self._destx, 0, self._destz)
      if self._moveBackward then
        self._angleDest = self._angleDest + math.pi
      end
    end
    if self._preferWP then
      local v = Vector:New(self._destx - self._groundx, 0, self._destz - self._groundz)
      v:Normalize()
      if not self:CheckYLevel(self._destx, self._desty, self._destz) and not self:CheckYLevel(self._destx + v.X * self._checkRadius, self._desty, self._destz + v.Z * self._checkRadius) then
        self._forceMove = false
        if self._AIBrain then
          self._lastCantMoveTime = self._AIBrain._currentTime
        end
        return false
      else
      end
    end
    self._distToEnd = Dist2D(x, z, self._destx, self._destz)
    self._distStart = 0
    self._forceMove = true
  end
  if self.Animation ~= mode then
    if self._moveBackward then
      animSpeed = -animSpeed
    end
    self:SetAnim(mode, not self._doNotLoopWalkAnim, animSpeed)
    self._walkAnimSpeedMax = animSpeed
    if not self._walkAnimSpeed then
      self._walkAnimSpeed = 0.1 * self._walkAnimSpeedMax
    end
    if self._walkAnimSpeed > self._walkAnimSpeedMax then
      self._walkAnimSpeed = self._walkAnimSpeedMax
    end
  end
  self._isWalking = true
  self._notIsWalkingTimer = nil
  self._state = "WALKING"
  return true
end

function CActor:SetIdle(once)
  self:Stop()
  local loop = true
  if once then
    loop = once
  end
  if debugAnim then
    Game:Print(")" .. GetCallStackInfo(2))
  end
  if not self.s_SubClass.Animations.idle or not self:SetAnim("idle", loop) then
    if self.s_SubClass.Ambients then
      local animName = self.s_SubClass.Ambients[1]
      if self.s_SubClass.Animations[animName] then
        return self:SetAnim(animName, loop)
      end
    end
    return false
  else
    return true
  end
end

function CActor:CheckYLevel(x, y, z, debug)
  if not ENTITY.PO_Exist(self._Entity) then
    return true
  end
  local b, d = WORLD.LineTraceFixedGeom(x, y + self._SphereSize * 3, z, x, y - self._SphereSize * 3, z)
  if d and d > self._SphereSize * 1.5 and d < self._SphereSize * 4.5 then
    return true
  else
    return false
  end
end

function CActor:NextPoint()
  local x, y, z = self._groundx, self._groundy, self._groundz
  if PATH.IsFinished(self._Path) == 1 then
    self._distToEnd = Dist2D(x, z, self._destx, self._destz)
    self._distStart = 0
    if not self._disableRotatingWhileWalking then
      self:RotateToVector(self._destx, 0, self._destz)
    end
    if self._moveBackward then
      self._angleDest = self._angleDest + math.pi
    end
    if self.onlyWPmove then
      self._lastCantMoveTime = self._AIBrain._currentTime
      self._isWalking = nil
      return false
    else
      if self._preferWP then
        local v = Vector:New(self._destx - self._groundx, 0, self._destz - self._groundz)
        v:Normalize()
        if not self:CheckYLevel(self._destx, self._desty, self._destz) and not self:CheckYLevel(self._destx + v.X * self._checkRadius, self._desty, self._destz + v.Z * self._checkRadius) then
          self._forceMove = false
          if self._AIBrain then
            self._lastCantMoveTime = self._AIBrain._currentTime
          end
          self._isWalking = nil
          return false
        else
        end
      end
      self._forceMove = true
    end
  else
    local dx, dy, dz = PATH.GetNextPoint(self._Path)
    local l = Dist3D(x, y, z, dx, dy, dz)
    if PATH.IsFinished(self._Path) == 1 then
      local dist = Dist3D(x, y, z, self._destx, self._desty, self._destz)
      if dist < l * 1.3 and not self.onlyWPmove then
        if not self._disableRotatingWhileWalking then
          self:RotateToVector(self._destx, 0, self._destz)
        end
        if self._moveBackward then
          self._angleDest = self._angleDest + math.pi
        end
        if not self._preferWP then
          self._forceMove = true
          self._distToEnd = dist
          self._distStart = 0
          return true
        else
          local v = Vector:New(self._destx - self._groundx, 0, self._destz - self._groundz)
          v:Normalize()
          if self:CheckYLevel(self._destx, self._desty, self._destz) and self:CheckYLevel(self._destx + v.X * self._checkRadius, self._desty, self._destz + v.Z * self._checkRadius) then
            self._forceMove = true
            self._distToEnd = dist
            self._distStart = 0
            return true
          end
        end
      end
    elseif self._displacement and math.abs(self._displacement) > 0.15 and self._AIBrain and self._AIBrain._seeEnemy then
      local dist = Dist2D(x, z, self._destx, self._destz)
      local aiParams = self.AiParams
      local v = Vector:New(z - self._destz, 0, self._destx - x)
      v:Normalize()
      local range = self._displacement
      local limit = (dist - aiParams.attackRange) * 0.5
      if limit < 0 then
        limit = 0
      end
      if limit < math.abs(range) then
        range = limit
        if 0 > self._displacement then
          range = -limit
        end
      end
      local dxx = dx + v.X * range
      local dzz = dz + v.Z * range
      local ok3 = true
      local b, d = WORLD.LineTraceFixedGeom(dx, dy + 0.5, dz, dxx, dy + 0.5, dzz)
      if b then
        if d > self._SphereSize * 2 then
          local sign = 1
          if 0 > self._displacement then
            sign = -1
          end
          dxx = dx + v.X * (d - self._SphereSize * 2) * sign
          dzz = dz + v.Z * (d - self._SphereSize * 2) * sign
          range = (d - self._SphereSize * 2) * sign
        else
          ok3 = false
        end
      end
      if ok3 then
        local ok4 = true
        local b, d = WORLD.LineTraceFixedGeom(x, y + 0.5, z, dxx, dy + 0.5, dzz)
        if b then
          ok4 = false
        else
        end
        if ok4 then
          local b, d = WORLD.LineTraceFixedGeom(dxx, dy + 0.5, dzz, self._destx, self._desty + 0.5, self._destz)
          if b then
            ok4 = false
          end
        end
        if ok4 then
          local zasieg = range + self._SphereSize
          if range < 0 then
            zasieg = range - self._SphereSize
          end
          local dxxForTest = dx + v.X * zasieg
          local dzzForTest = dz + v.Z * zasieg
          local b, d, x, y, z, nx, ny, nz, he, e = WORLD.LineTrace(dxxForTest, dy + self._SphereSize * 3, dzzForTest, dxxForTest, dy - self._SphereSize * 3, dzzForTest)
          if e then
            local obj = EntityToObject[e]
            if obj and obj._Class == "CItem" then
              d = nil
            end
          end
          if d and d > self._SphereSize * 1.5 and d < self._SphereSize * 4.5 then
            local ok2 = false
            local b, d = WORLD.LineTraceFixedGeom(dx, dy + self._SphereSize * 3, dz, x, y, z)
            local len = Dist3D(x, y, z, dx, dy + self._SphereSize * 3, dz)
            if not d or d > len * 0.9 then
              ok2 = true
            end
            if ok2 then
              dx = dxx
              dz = dzz
            else
            end
          else
          end
        end
      end
    end
    if 0.01 < l then
      self._Point:Set(dx, dy, dz)
      if not self._disableRotatingWhileWalking then
        self:RotateToVector(dx, 0, dz)
      end
      if self._moveBackward then
        self._angleDest = self._angleDest + math.pi
      end
      if debugMarek then
        self._pdebugdx2 = self._debugdx2
        self._pdebugdy2 = self._debugdy2
        self._pdebugdz2 = self._debugdz2
        self._pdebugdx3 = self._debugdx3
        self._pdebugdy3 = self._debugdy3
        self._pdebugdz3 = self._debugdz3
        self._debugdx2 = dx
        self._debugdy2 = dy
        self._debugdz2 = dz
        self._debugdx3 = x
        self._debugdy3 = y
        self._debugdz3 = z
      end
      self._distToEnd = Dist2D(dx, dz, x, z)
      self._distStart = 0
    else
      self._isWalking = nil
      return false
    end
  end
  return true
end

function CActor:Stop()
  self._state = "IDLE"
  self._isWalking = nil
  self._flying = nil
  self._lastPitch = nil
  self._notIsWalkingTimer = self._notIsWalkingTimerAmount
end

function CActor:FullStop()
  self:Stop()
  ENTITY.PO_Move(self._Entity, 0, 0, 0)
  self._angleDest = self.angle
  self._isRotating = false
  self._NEXTangleDestAnim = nil
end

function CActor:UpdateRotate(delta)
  local ad = self._distToAngle
  local rs = 0
  if self._randomizedParams.RotateSpeed then
    rs = self._randomizedParams.RotateSpeed * delta * 30 * 3.1415 / 180
  end
  local maxAcc = 0.5
  if rs > self._lastVel + maxAcc * delta then
    rs = (self._lastVel / delta + maxAcc) * delta
  end
  self._lastVel = rs
  if 0 < ad then
    if ad < rs then
      self.angle = self._angleDest
    else
      self.angle = math.mod(self.angle + rs, math.pi * 2)
    end
  else
    rs = -rs
    if ad > rs then
      self.angle = self._angleDest
    else
      self.angle = math.mod(self.angle + rs, math.pi * 2)
    end
  end
  ENTITY.SetOrientation(self._Entity, self.angle)
end

function CActor:GetJointPos(name)
  if name then
    local idx = MDL.GetJointIndex(self._Entity, name)
    if idx < 0 then
      Game:Print(self.Model .. " JOINT " .. name .. " not found")
      return ENTITY.GetWorldPosition(self._Entity)
    end
    return MDL.GetJointPos(self._Entity, idx)
  else
    Game:Print("!!!!!!! CActor:GetJointPos joint == nil")
    if debugMarek then
      Game:Print("))" .. GetCallStackInfo(2))
    end
    return ENTITY.GetWorldPosition(self._Entity)
  end
end

function CActor:OnDamage(damage, obj, type, x, y, z, nx, ny, nz, he, msg)
  local bodyPart = self:GetBodyPart(he)
  if self._BodyPartsDestroyed[bodyPart] then
    return
  end
  damage = damage or 0
  if self.Immortal then
    return
  end
  if not self._died then
    if Game.PlayerProperExplosions and IsExplosionAttackType(type) then
      damage = damage * 1.15
    end
    local profile = Game:GetProfile()
    if self.IsBoss and type == AttackTypes.Railgun and Game.MegaBossHealth ~= nil and not profile.Achievement_Useless_Railgun then
      profile.AchievCounter_RailgunAttackBosses_Num = profile.AchievCounter_RailgunAttackBosses_Num + 1
    end
    if self.Model == "voodoo" and type == AttackTypes.BulletTimeCombo and not profile.Achievement_Kill_VooDoo_Whis_Any_Artifact then
      damage = damage * 3
    end
    if Game.WeakEnemies and not self.IsBoss then
      self.Health = 1
    end
    if Game.MultiplayDamage then
      Game.DamageFactor = Game.DamageFactor + 0.1
      if Game.DamageFactor > 4 then
        Game.DamageFactor = 4
      end
    end
    if self._frozen then
      damage = self.Health * 3
    end
    if obj == Player then
      damage = damage * Game.DamageFactor * Game.MultiPlayHPCrit
      if Game.StealHealth and not self._frozen and Player.Health < 250 then
        if type == AttackTypes.Demon or type == AttackTypes.Railgun then
          return
        end
        local health_add = damage * 0.015
        Player.Health = Player.Health + string.format("%2.1f", health_add)
      end
    end
    if Game.ConfuseEnemies and obj and obj._AIBrain and obj._AIBrain._lockedEnemy == self then
      damage = damage * 4
    end
    if type == AttackTypes.CounterAttack and Game.PlayerCounterAttack then
      local i = self:GetAnyJoint(true)
      local x, y, z = MDL.GetJointPos(self._Entity, i)
      AddPFX("BodyBloodgib", 0.5, Vector:New(x, y, z))
    end
    if self.CustomOnDamage then
      local skip, dmg = self:CustomOnDamage(he, x, y, z, obj, damage, type, nx, ny, nz)
      if skip then
        if self.IsBoss or self.NoBelialAssaultInfluence then
          if type ~= AttackTypes.OutOfLevel then
            return
          end
        elseif type ~= AttackTypes.OutOfLevel and not Game.BelialAssault then
          return
        end
      end
      if dmg then
        Game:Print(self._Name .. " default damage <=> " .. damage .. " <=> nowy damage <=> " .. dmg)
        damage = dmg
      end
    end
    if Reload.ShowHowMuchDamageAnEnemyTakes then
      CONSOLE.AddMessage(damage)
    end
    if self.Actions and self.Actions.OnHit and not self.Frozen then
      self:LaunchAction(self.Actions.OnHit)
    end
    local damageModifier = self:SetDmgToBodyPart(bodyPart, damage, type)
    if damageModifier then
      damage = damage * damageModifier
    end
    local skipHit, skipRest = self:CheckDamagedBodyPart(bodyPart, type, damage)
    if skipRest then
      return
    end
    if self._disableHitWhenBurn and self._burning then
      skipHit = true
    end
    local gibdie = false
    local egi = self.enableGibWhenHPBelow
    if egi and self._enableGibWhenHPBonusHP then
      egi = egi + self._enableGibWhenHPBonusHP
    end
    if egi and (egi >= self.Health - damage or self._frozen) then
      gibdie = true
    end
    if not Cfg.DisableDeathAnimations and 0 >= self.Health - damage and self.DeadAnimChance and math.random(100) < self.DeadAnimChance and not gibdie and ENTITY.PO_IsOnFloor(self._Entity) then
      self._CustomDeathAnim = true
      self.deathtype = "deathanim"
      if self.s_SubClass.SoundsDefinitions.death and not self._disableDeathSounds then
        self:BindRandomSound("death", nil, nil, self:GetAnyJoint())
      end
      if not self.s_SubClass.Animations.death1 then
        self.s_SubClass.Animations.death1 = {1, false}
      end
      if not self.s_SubClass.Animations.death2 then
        self.s_SubClass.Animations.death2 = {1, false}
      end
      self._dyingbyattacktype = type
      self.AiParams.aiGoals = {"die"}
      self.DeathTimer = 1
      self._disableDeathSounds = true
      self.dying = true
      self.s_SubClass.Deaths = {"death2", "death1"}
      self.NoBTD_whenActordeathAnim = true
      local brain = self._AIBrain
      if brain then
        local aiParams = self.AiParams
        for i, v in aiParams.aiGoals, nil do
          if not brain:AddState(v) then
          end
        end
      end
      if not self._deathDone then
        return true
      end
    end
    self.Health = self.Health - damage
    if self._AIBrain and self.AIenabled then
      self._AIBrain._lastDamageTime = self._AIBrain._currentTime
      self._AIBrain.r_lastDamageWho = obj
    end
    if self.s_SubClass.MeshesToHideOnDeath then
      for i, v in self.s_SubClass.MeshesToHideOnDeath, nil do
        MDL.SetMeshVisibility(self._Entity, v, false)
      end
    end
    if 0 >= self.Health and self.deathtype ~= "deathanim" then
      if self.IsBoss and not Player._died and Game.GHero == GModes.Belial and Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/Belial/Chat_ingame/Kill/Belial_ingame_kill_" .. math.random(17, 24), Cfg.chatvolume, nil, true)
      end
      if self.CustomOnDeath and self:CustomOnDeath(obj) and type ~= AttackTypes.OutOfLevel then
        return
      end
      if self.s_SubClass.ArmorReactJoints and not self.s_SubClass.ArmorReactBleeding then
        for i, v in self.s_SubClass.ArmorReactJoints, nil do
          self.s_SubClass.notBleedingJoints[v] = nil
        end
      end
      if self._trail then
        ENTITY.Release(self._trail)
        self._trail = nil
      end
      self:EndTrailSword()
      if self.EndTrailSword2 then
        self:EndTrailSword2()
      end
      if self._objTakenToThrow then
        ENTITY.PO_Enable(self._objTakenToThrow._Entity, true)
        self._objTakenToThrow = nil
      end
      self:StopLastSound()
      self:StopSoundHitBinded()
      if self._proc then
        GObjects:ToKill(self._proc)
        self._proc = nil
      end
      if self._procBind then
        ENTITY.Release(self._procBind._targetEntity)
        GObjects:ToKill(self._procBind)
        self._procBind = nil
      end
      if self._fx then
        PARTICLE.Die(self._fx)
        self._fx = nil
      end
      self._sndHitId = nil
      if Game.lastchat and not Player._died and not self.NotCountable and Game.GHero == GModes.Belial and Game.lastchat + Game.chatdelay < Game.currentTime and math.random(10) < 5 then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/Belial/Chat_ingame/Kill/Belial_ingame_kill_" .. math.random(1, 9), Cfg.chatvolume, nil, true)
      elseif Game.lastchat and not Player._died and not self.NotCountable and Game.GHero == GModes.Belial and Game.lastchat + Game.chatdelay < Game.currentTime and math.random(10) < 6 then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/Belial/Chat_ingame/Kill/Belial_ingame_kill_" .. math.random(10, 16), Cfg.chatvolume, nil, true)
      end
      if Game.lastchat and not Player._died and not self.NotCountable and Game.GHero == GModes.Simon and Game.lastchat + Game.chatdelay < Game.currentTime and math.random(0, 100) < 30 then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/Simon/Generic_ingame/Demonic/Killing/Simon_ingame_kill_" .. math.random(1, 84), Cfg.chatvolume, nil, true)
      elseif Game.lastchat and not Player._died and not self.NotCountable and Game.GHero == GModes.Simon and Game.lastchat + Game.chatdelay < Game.currentTime and math.random(0, 100) < 35 then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/Simon/Generic_ingame/Human/Killing/Simon_ingame_kill_" .. math.random(1, 47), Cfg.chatvolume, nil, true)
      end
      if Game.lastchat and not Player._died and not self.NotCountable and Game.GHero == GModes.Gray and Game.lastchat + Game.chatdelay < Game.currentTime and math.random(0, 100) < 30 then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/Gray/Chat_ingame/Killing/Gray_ingame_kill_" .. math.random(1, 76), Cfg.chatvolume, nil, true)
      end
      if Game.lastchat and not Player._died and not self.NotCountable and Game.GHero == GModes.LoWang and Game.lastchat + Game.chatdelay < Game.currentTime and math.random(0, 100) < 30 then
        Game.lastchat = Game.currentTime
        PlaySound2D("Heroes/LoWang/Chat_ingame/Killing/LoWang_kill_" .. math.random(1, 115), Cfg.chatvolume, nil, true)
      end
      if not self.NotCountable and not self._died then
        Game.BodyCountTotal = Game.BodyCountTotal + 1
        if Reload.ShowAttackTypeWhenKillingAnEnemy then
          for k, v in AttackTypes, nil do
            if v == type then
              CONSOLE.AddMessage(tostring("Die to Attack type Name - " .. k .. " - Type = '" .. type .. "'"))
            end
            if v == type and type == 4 then
              CONSOLE.AddMessage(tostring("Register OutOfLevel Attacktype when monster Die. Name - " .. self._Name), R3D.RGB(250, 30, 30))
            end
          end
        end
        self:SetAchievCounters(type)
        if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and math.random(0, 100) < Game.BulletTimeCharge[4] then
          if Player.EnabledArtifacts[2] then
            if not gibdie and (type ~= AttackTypes.TarotElectroExplosion or type ~= AttackTypes.CounterAttack) then
              self:EnableBulletTimeElectro(math.random(1, 2))
            end
          else
            self:EnableSimpleBulletTime()
          end
        end
        if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and Player.EnabledArtifacts[3] and math.random(0, 100) < Game.BulletTimeCharge[5] and (type == AttackTypes.Electro or type == AttackTypes.Plasma or type == AttackTypes.HeaterBomb or type == AttackTypes.TrapMine or type == AttackTypes.PainkillerRay or not type == AttackTypes.BulletTimeCombo) then
          self:EnableBulletTimeBlast(1)
        end
        if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and Player.EnabledArtifacts[4] and math.random(0, 100) < Game.BulletTimeCharge[6] and (type == AttackTypes.Stake or type == AttackTypes.BoltStick or type == AttackTypes.Arrow or type == AttackTypes.Painkiller) then
          self:EnableBulletTimeStake(x, y, z)
        end
        if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and Player.EnabledArtifacts[5] and math.random(0, 100) < Game.BulletTimeCharge[7] then
          if type == AttackTypes.Rocket or type == AttackTypes.Fire or type == AttackTypes.Grenade or type == AttackTypes.GrenadeCombo or type == AttackTypes.FlameThrower then
            self:EnableBulletTimeFire(math.random(1, 2))
          elseif type == AttackTypes.PlasmaGrenade or type == AttackTypes.PlasmaFire then
            self:EnableBulletTimeFire(3)
          end
        end
        if Cfg.BulletTimeDeath and 0 < Game.Difficulty and not Player._died and Player.EnabledArtifacts[7] and math.random(0, 100) < Game.BulletTimeCharge[8] and (type == AttackTypes.Demon or type == AttackTypes.Railgun) then
          self:EnableBulletTimeDark()
        end
        for i, v in Actors, nil do
          if v.Model == "preacher" and v.AiParams.immortalBodiesCounter and 0 <= v.AiParams.immortalBodiesCounter then
            v:SomeoneDied(self)
          end
        end
        if Game.IsDemon then
          Game.KilledInDemonMode = Game.KilledInDemonMode + 1
        end
      end
      self._died = true
      self._diedByAttackType = type
      if self._pfxWhenFrozen then
        for i, v in self._pfxWhenFrozen, nil do
          PARTICLE.Die(v)
        end
        self._pfxWhenFrozen = nil
      end
      self._deathTimer = self.DeathTimer
      if 10 < self._deathTimer then
        self._deathTimer = self._deathTimer * FRand(1, 1.2)
      end
      if not self._ToKill and not self.dying and not self._disableRagdollAfterDeath then
        self:Stop()
        self:EnableRagdoll(true, true)
        if self.s_SubClass.SoundsDefinitions.death and self.deathtype == "normal" and not self._disableDeathSounds then
          self:BindRandomSound("death", nil, nil, self:GetAnyJoint())
        end
      end
      if type == AttackTypes.Electro or type == AttackTypes.Plasma or type == AttackTypes.TarotElectroExplosion then
        self:Electrize()
      end
      self.Health = 0
      if self.CustomOnDeathAfterRagdoll then
        self:CustomOnDeathAfterRagdoll()
      end
      if Game.ExplodeEnemies and not self.IsBoss then
        AddPFX("HellBlade_red_flash", 0.8, Vector:New(self.Pos:Get()))
        WORLD.Explosion2(self.Pos.X, self.Pos.Y, self.Pos.Z, 500, 8, nil, AttackTypes.LevelExplosion, 100)
        PlaySound3D("Atmosphere/SW2_content/Collect_Spirit_0" .. math.random(1, 3), self.Pos.X, self.Pos.Y, self.Pos.Z, 25)
        AddAction({
          {
            "Light:a[1],a[2],a[3],150,0,150, 3, 12, 2, 0.05,0.3,0.2"
          }
        }, nil, nil, self.Pos.X, self.Pos.Y + 1.5, self.Pos.Z)
      end
    else
      if Tweak.MonsterCanAttackAnotherMonsterChance and not self.disableFreeze and self._AIBrain then
        if debugMarek and obj and not obj.Health then
          Game.freezeUpdate = true
          Game:Print(obj._Name .. " OBIEKT BEZ HEALT")
        end
        if obj and not Game.ConfuseEnemies and obj._Class == "CActor" and obj.Health and 0 < obj.Health and obj._AIBrain and not obj.disableFreeze and not obj.NotCountable and obj.AIenabled and self._AIBrain and not self._AIBrain._confuseEnemy and obj ~= self then
          local dist = Dist3D(self._groundx, self._groundy, self._groundz, obj._groundx, obj._groundy, obj._groundz)
          if (not self.forceMonsterCanAttackAnotherMonsterChance or self.forceMonsterCanAttackAnotherMonsterChance and FRand(0, 1) < self.forceMonsterCanAttackAnotherMonsterChance) and FRand(0, 1) < Tweak.MonsterCanAttackAnotherMonsterChance then
            local brain = self._AIBrain
            brain._confuseEnemyTimer = 30
            brain._confuseEnemy = obj
            brain._forceUpdateVisibility = true
            brain._enemyLastSeenPoint.X = obj._groundx
            brain._enemyLastSeenPoint.Y = obj._groundy
            brain._enemyLastSeenPoint.Z = obj._groundz
            self:Stop()
          end
        end
      end
      if self._AIBrain then
        self._state = "HIT"
        if obj then
          self._AIBrain._lastHitByEnemyPos = obj.Pos
        elseif x and y and z then
          self._AIBrain._lastHitByEnemyPos = Vector:New(x, y, z)
        end
        self._AIBrain._lastHitByEnemyType = type
        self._AIBrain._lastHitByEnemyTime = self._AIBrain._currentTime
        self._AIBrain._lastHitAmount = damage
      end
      local cantDo = self._hitDelay
      if self._hitDelay then
        if 0 >= self._hitDelay then
          cantDo = false
        end
      else
        self._lastHitAnim = nil
      end
      if self.s_SubClass.HitActions then
        local v = self.s_SubClass.HitActions[self.Animation]
        if v and not self._enabledRD then
          if self._CurAnimTime > v[1] and self._CurAnimTime < v[2] then
            AddAction(v[3], self)
          else
            cantDo = false
          end
        else
          cantDo = false
        end
      end
      if not cantDo and not self.dying then
        if self.s_SubClass.SoundsDefinitions.hurt and (not self._hitDelaySND or self._hitDelaySND and self._hitDelaySND + math.random(8, 12) < Game.currentTime) then
          self:PlaySoundHit("hurt")
          self._hitDelaySND = Game.currentTime
        end
        if self.CustomOnHit then
          self:CustomOnHit(damage)
        end
        if self.s_SubClass.Hits and not self._disableHits and type ~= AttackTypes.CounterAttack then
          local animName
          animName = self.s_SubClass.Hits[math.random(1, table.getn(self.s_SubClass.Hits))]
          if not self.AIenabled and self._isAnimating then
            self._animationBeforeHit = self.Animation
          end
          if self:ForceAnim(animName, false) then
            self._lastHitAnim = animName
            self._hitDelay = self.minimumTimeBetweenHitAnimation
            if not self._hitDelay then
              self._hitDelay = 4
            end
            if self.AIenabled then
              self:Stop()
            else
              self._hitDelay = 99999
            end
          end
        end
      end
    end
  else
    if type and not self._gibbed then
      self._HealthAfterDeath = self._HealthAfterDeath - damage
      self:SetDmgToBodyPart(bodyPart, damage, type)
      local skipHit, skipRest = self:CheckDamagedBodyPart(bodyPart, type, damage)
      if self.enableGibWhenHPBelow and (type == AttackTypes.Explosion or type == AttackTypes.Rocket or type == AttackTypes.Grenade or type == AttackTypes.GrenadeCombo or type == AttackTypes.PainkillerRotor) and self._HealthAfterDeath < self.enableGibWhenHPBelow then
        self:CreateGib()
        if self._gibbed then
          local i = self:GetAnyJoint(true)
          local x, y, z = MDL.GetJointPos(self._Entity, i)
          local b = WORLD.LineTraceFixedGeom(x, y, z, x, y - 1.5, z)
          if not b then
            local treasures = {
              "RingR",
              "RingG",
              "RingB",
              "VampireGem_Health",
              "VampireGem_Mana",
              "VampireGem_Stamina",
              "VampireGem_Green",
              "Circle_Health",
              "Circle_Freeze"
            }
            local name = treasures[math.random(1, 9)]
            local obj2 = GObjects:Add(TempObjName(), CloneTemplate(name .. ".CItem"))
            obj2.Pos.X = x + FRand(-0.2, 0.2)
            obj2.Pos.Y = y
            obj2.Pos.Z = z + FRand(-0.2, 0.2)
            obj2.Rot:FromEuler(FRand(-3.14, 3.14), FRand(-3.14, 3.14), FRand(-3.14, 3.14))
            obj2:Apply()
            obj2:Synchronize()
          end
        end
      end
    else
    end
  end
  if x and not self.notBleeding then
    if he and self.s_SubClass.notBleedingJoints then
      local t, e, j = PHYSICS.GetHavokBodyInfo(he)
      local jName = MDL.GetJointName(e, j)
      if self.s_SubClass.notBleedingJoints[jName] then
        return
      else
      end
    end
    if self._lastBlood + 2 < Game.currentTime then
      if msg == "EXPLOSION" then
        x = self.Pos.X
        y = self.Pos.Y
        z = self.Pos.Z
      end
      self._lastBlood = Game.currentTime
      self:BloodFX(x, y, z, nx, ny, nz)
    end
  end
end

function CActor:Electrize()
  if self._enabledRD and not self._gibbed and not self.notBleeding then
    if self._ragdollShockTime then
      if self._ragdollShockTime < 0 then
        self._shakeStr = nil
        self._ragdollShockTime = 30
        self._shakeJoint = self:GetAnyJoint()
      end
    else
      local t = Templates["DriverElectro.CWeapon"].s_SubClass
      local i = self:GetAnyJoint()
      if 0 <= i and not MDL.IsPinned(self._Entity) then
        MDL.SetRagdollLinearDamping(self._Entity, 2)
        MDL.SetRagdollAngularDamping(self._Entity, 2)
        local x, y, z = MDL.GetVelocitiesFromJoint(self._Entity, i)
        if not z then
          return
        end
        self._shakeJoint = i
        self._ragdollShockTime = t.ragdollShockTime * 30
        if self._diedByAttackType == AttackTypes.Plasma then
          self._ragdollShockTime = 3 * 30
        end
        local x1, y1, z1 = MDL.GetJointPos(self._Entity, i)
        local v = Vector:New(x1 - PX, y1 - PY, z1 - PZ)
        v:Normalize()
        local rnd2 = t.impulseAfterDeathY
        local rnd1 = v.X * t.impulseAfterDeathXZ
        local rnd3 = v.Z * t.impulseAfterDeathXZ
        MDL.ApplyVelocitiesToJoint(self._Entity, i, rnd1 + x, rnd2 + y, rnd3 + z)
      end
    end
  end
end

function CActor:ThrowHeart()
  if Game.Difficulty > 2 then
    return
  end
  if self.throwHeart then
    local obj
    if self.throwHeart == "red" then
      obj = GObjects:Add(TempObjName(), CloneTemplate("Energyred.CItem"))
    elseif self.throwHeart == "blue" then
      obj = GObjects:Add(TempObjName(), CloneTemplate("Energyblue.CItem"))
    elseif self.throwHeart == "fire" then
      obj = GObjects:Add(TempObjName(), CloneTemplate("Energyfire.CItem"))
    elseif self.throwHeart == "electro" then
      obj = GObjects:Add(TempObjName(), CloneTemplate("Energyelectro.CItem"))
    else
      obj = GObjects:Add(TempObjName(), CloneTemplate("Energy.CItem"))
    end
    local j = self.s_SubClass.ragdollJoint
    j = j or "root"
    if self.deathtype ~= "normal" then
      obj.Pos:Set(self._groundx, self._groundy + 1, self._groundz)
    else
      obj.Pos:Set(self:GetJointPos(j))
      obj.Pos.Y = obj.Pos.Y + 0.9
    end
    obj:Apply()
  end
end

function CActor:OnDeathUpdate()
  if self.CustomOnDeathUpdate then
    self:CustomOnDeathUpdate()
  end
  if not self._gibbed and self._ragdollShockTime then
    self._ragdollShockTime = self._ragdollShockTime - 1
    if self._ragdollShockTime > 0 then
      if self.s_SubClass.DeathJoints then
        local t = self.s_SubClass.DeathJoints
        local t2 = Templates["DriverElectro.CWeapon"].s_SubClass
        if not self._shakeStr then
          self._shakeStr = 0.01
          self._shakeStrUp = true
          self._electroFX = self:BindFX(t2.ragdoll_fx, t2.ragdoll_fxscale, self._shakeJoint)
          self._electroSound = self:BindSound(t2.ragdoll_sound, 8, 20, true, self._shakeJoint)
        elseif self._shakeStrUp then
          self._shakeStr = self._shakeStr + 0.05
          if self._shakeStr > 0.04 then
            self._shakeStrUp = false
          end
        else
          self._shakeStr = self._shakeStr - 0.05
          if self._shakeStr < -0.04 then
            self._shakeStrUp = true
            if math.random(100) < 50 then
              self._shakeJoint = self:GetAnyJoint()
            else
              local i = MDL.GetJointIndex(self._Entity, "k_szyja")
              if 0 <= i then
                self._shakeJoint = i
              end
            end
          end
        end
        local i = self._shakeJoint
        local stren = t2.ragdollShockStren
        local rnd1 = FRand(-0.01, 0.01) * stren
        local rnd3 = FRand(-0.01, 0.01) * stren
        local rnd2 = FRand(-0.05, 0.05) * stren
        local rnd2 = self._shakeStr * t2.ragdollShockStren
        if rnd2 < 0 then
          rnd2 = rnd2 * 2
        end
        local x, y, z = MDL.GetVelocitiesFromJoint(self._Entity, i)
        MDL.ApplyVelocitiesToJoint(self._Entity, i, rnd1 + x, rnd2 + y, rnd3 + z)
      end
    else
      if self._electroFX then
        PARTICLE.Die(self._electroFX)
        self._electroFX = nil
      end
      if self._electroSound then
        ENTITY.Release(self._electroSound)
        self._electroSound = nil
      end
    end
  end
  if self._enableMovedByExplosions then
    self._enableMovedByExplosions = self._enableMovedByExplosions - 1
    if 0 >= self._enableMovedByExplosions then
      local x, y, z = self._Ax, self._Ay, self._Az
      MDL.SetRagdollMovedByExplosions(self._Entity, true)
      local st = self.s_SubClass.GibExplosionStrength
      if self._forceGibExplosionStrength then
        st = self._forceGibExplosionStrength
      end
      if (self._diedByAttackType == AttackTypes.Demon or self._diedByAttackType == AttackTypes.Railgun) and self._gibbedByDemon then
        MDL.ApplyVelocitiesToAllJoints(self._Entity, self._gibbedByDemon.X * 0.1, self._gibbedByDemon.Y * 0.1, self._gibbedByDemon.Z * 0.1)
      else
        MDL.RagdollSelfExplosion(self._Entity, x, y, z, st * FRand(0.2, 0.25), self.s_SubClass.GibExplosionRange)
      end
      self._enableMovedByExplosions = nil
      self._Ax, self._Ay, self._Az = nil, nil, nil
    end
  end
  if 0 < self._deathTimer then
    self._deathTimer = self._deathTimer - 1
    if self._inertiaTensorDelayedEnable then
      self._inertiaTensorDelayedEnable = self._inertiaTensorDelayedEnable - 1
      if 0 > self._inertiaTensorDelayedEnable then
        if not self._gibbed and self._enabledRD then
          local p = self.s_Physics
          if p.InertiaTensorMultiplier then
            ENTITY.PO_ScaleInertiaTensor(self._Entity, p.InertiaTensorMultiplier)
          end
        end
        self._inertiaTensorDelayedEnable = nil
      end
    end
  else
    self._AIBrain = nil
    if self ~= Player then
      self:ThrowHeart()
    end
    if self._procBind then
      ENTITY.Release(self._procBind._targetEntity)
      self._procBind = nil
    end
    self:ExplodeBody()
    GObjects:ToKill(self, true)
    local blend = self.deathBlendTime
    blend = blend or 0.25
    if Cfg.Shadows == 1 and Lev.RTCubeMap then
      ENTITY.EnableDraw(self._Entity, false, false)
    end
    ENTITY.SetTimeToDie(self._Entity, blend)
  end
  if self._Droped == false then
    if self.Drops then
      self._Droped = true
      for i, v in self.Drops, nil do
        self:DropItem(v, nil, i)
      end
    elseif self.s_SubClass.Drops then
      self._Droped = true
      for i, v in self.s_SubClass.Drops, nil do
        self:DropItem(v, nil, i)
      end
    end
  end
end

function CActor:ExplodeBody()
  local tdj = self.s_SubClass.DeathJoints
  if tdj then
    local size = self._SphereSize * 0.4
    for i = 1, table.getn(tdj) do
      local x, y, z = self:GetJointPos(tdj[i])
      if self.AiParams.madonnaFX and not self._gibbed then
        local obj = GObjects:Add(TempObjName(), CloneTemplate("Raven_EscapeAfterCreate.CActor"))
        obj.Pos.X = x
        obj.Pos.Y = y
        obj.Pos.Z = z
        obj.angle = self.angle
        obj._angleDest = self._angleDest
        obj:Apply()
        if obj.TimeToLive then
          obj.TimeToLive = FRand(obj.TimeToLive * 0.9, obj.TimeToLive * 1.1)
        end
        obj:Synchronize()
      else
        self:AddPFX("BodyExplosion", size, Vector:New(x, y, z))
      end
    end
    if self.AiParams.madonnaFX then
      self:AddPFX("but", self._SphereSize * 0.6, Vector:New(self:GetJointPos("root")))
      if self.s_SubClass.SoundsDefinitions.OnDisapear then
        self:PlaySound("OnDisapear")
      end
    else
      PlaySound3D("specials/monster_body_explosion", self.Pos.X, self.Pos.Y, self.Pos.Z, 8)
    end
  end
end

function CActor:ApplySpecular(other)
  if not self.s_SubClass then
    return
  end
  MDL.ResetMaterialSpecular(self._Entity)
  local stab
  if other then
    stab = other
  else
    stab = self.s_SubClass.Specular
  end
  if stab then
    local i, o = next(stab, nil)
    while i do
      MDL.SetMaterialSpecular(self._Entity, i, o[1], o[2], o[3], o[4])
      i, o = next(stab, i)
    end
  end
end

function CActor:ApplyFresnel(other)
  if not self.s_SubClass then
    return
  end
  local stab
  if other then
    stab = other
  else
    stab = self.s_SubClass.RefractFresnel
  end
  if stab then
    local i, o = next(stab, nil)
    while i do
      MDL.SetMaterialRefractFresnel(self._Entity, i, o.Refract, o.Fresnel, o.ReflTint.R, o.ReflTint.G, o.ReflTint.B, o.RefrTint.R, o.RefrTint.G, o.RefrTint.B)
      i, o = next(stab, i)
    end
  end
end

function CActor:Trace(length, ang, fixed)
  local cx, cy, cz = self._groundx, self._groundy + self._SphereSize * 2.1, self._groundz
  local angle = self.angle
  if ang then
    angle = angle + ang * math.pi / 180
  end
  local v = Vector:New(math.sin(angle), 0, math.cos(angle))
  v:Normalize()
  local fx = v.X * length + cx
  local fy = v.Y * length + cy
  local fz = v.Z * length + cz
  if debugMarek then
    DEBUGcx, DEBUGcy, DEBUGcz, DEBUGfx, DEBUGfy, DEBUGfz = cx, cy, cz, fx, fy, fz
  end
  local b, d, x, y, z, nx, ny, nz, he, e
  if fixed then
    b, d, x, y, z, nx, ny, nz, he, e = WORLD.LineTraceFixedGeom(cx, cy, cz, fx, fy, fz)
  else
    ENTITY.RemoveRagdollFromIntersectionSolver(self._Entity)
    b, d, x, y, z, nx, ny, nz, he, e = WORLD.LineTrace(cx, cy, cz, fx, fy, fz)
    ENTITY.AddRagdollToIntersectionSolver(self._Entity)
  end
  return b, d, e
end

function CActor:GetNearestActorDist(px, py, pz)
  local distance = -1
  for i, v in Actors, nil do
    if v ~= self then
      local x, y, z = v.Pos:Get()
      local dist = Dist2D(x, z, px, pz)
      if distance > dist or distance < 0 then
        distance = dist
      end
    end
  end
  return distance
end

function CActor:BindFX(name, scale, joint, ox, oy, oz, rotateWithJoint, rx, ry, rz)
  local pfx
  if self.s_SubClass.ParticlesDefinitions then
    fx = self.s_SubClass.ParticlesDefinitions[name]
    if fx then
      pfx = self:AddPFX(fx.pfx, fx.scale)
      ENTITY.RegisterChild(self._Entity, pfx)
      if fx.joint then
        joint = fx.joint
      end
      local rotateWithJoint = false
      if fx.rotateWithJoint then
        rotateWithJoint = true
      end
      if not rz then
        rx = 0
        ry = 0
        rz = math.pi / 2
      end
      if fx.rotateWithJointOffset then
        rx = fx.rotateWithJointOffset.X
        ry = fx.rotateWithJointOffset.Y
        rz = fx.rotateWithJointOffset.Z
      end
      if rotateWithJoint then
        PARTICLE.SetParentOffset(pfx, fx.offset.X, fx.offset.Y, fx.offset.Z, joint, nil, nil, nil, rx, ry, rz)
      else
        PARTICLE.SetParentOffset(pfx, fx.offset.X, fx.offset.Y, fx.offset.Z, joint)
      end
      return pfx
    end
  end
  pfx = self:AddPFX(name, scale)
  if pfx then
    ENTITY.RegisterChild(self._Entity, pfx)
    if rotateWithJoint then
      if rz == nil then
        PARTICLE.SetParentOffset(pfx, 0, 0, 0, joint, nil, nil, nil, 0, 0, math.pi / 2 * rotateWithJoint)
      else
        PARTICLE.SetParentOffset(pfx, ox, oy, oz, joint, nil, nil, nil, rx, ry, rz)
      end
    else
      PARTICLE.SetParentOffset(pfx, ox, oy, oz, joint)
    end
  end
  return pfx
end

function CActor:BindTrail(name, ...)
  local e = ENTITY.Create(ETypes.Trail, name, "trailName")
  ENTITY.AttachTrailToBones(self._Entity, e, unpack(arg))
  WORLD.AddEntity(e)
  return e
end

function CActor:AddPFX(effect, scale, pos, rot, norm)
  if self.disablePFX then
    return
  end
  if self.s_SubClass.ParticlesDefinitions then
    local ef = self.s_SubClass.ParticlesDefinitions[effect]
    if ef then
      effect = ef.pfx
      if ef.scale then
        scale = ef.scale
      end
      if ef.joint then
        pos = Vector:New(self:GetJointPos(ef.joint))
      end
    end
  end
  return AddPFX(effect, scale, pos, rot, norm)
end

function CActor:BloodFX(x, y, z, nx, ny, nz)
  if self._DustBlood then
    if nx then
      self:AddPFX("bones_explode", 0.3, Vector:New(x, y, z), Quaternion:New_FromNormal(nx, ny, nz))
    end
  else
    local n = math.random(1, 2)
    for i = 1, n do
      if self._GreenBlood then
        local ke = AddItem("GBlood.CItem", 0.1, Vector:New(x, y, z), true)
      elseif self._PurpleBlood then
        local ke = AddItem("PBlood.CItem", 0.1, Vector:New(x, y, z), true)
      else
        local ke = AddItem("Blood.CItem", 0.1, Vector:New(x, y, z), true)
      end
      local vx = FRand(-3, 3)
      local vy = FRand(3, 4)
      local vz = FRand(-3, 3)
      ENTITY.SetVelocity(ke, vx, vy, vz)
    end
    if nx then
      if Tweak.GlobalData.GermanVersion then
        self:AddPFX("BodyBlood_green", 0.3, Vector:New(x, y, z), Quaternion:New_FromNormal(nx, ny, nz))
        self:AddPFX("BodyBlood_german", 0.3, Vector:New(x, y, z), Quaternion:New_FromNormal(nx, ny, nz))
      elseif self._GreenBlood then
        self:AddPFX("BodyBlood_green", 0.3, Vector:New(x, y, z), Quaternion:New_FromNormal(nx, ny, nz))
      elseif self._PurpleBlood then
        self:AddPFX("BodyBlood_purple", 0.3, Vector:New(x, y, z), Quaternion:New_FromNormal(nx, ny, nz))
      else
        self:AddPFX("bloodnew_splat3", 0.5, Vector:New(x, y, z), Quaternion:New_FromNormal(nx, ny, nz))
      end
    end
  end
end

function CActor:InDeathZone(x, y, z, zone)
  if string.find(zone, "wat", 1, true) then
    AddObject("FX_splash.CActor", 1.5, Vector:New(x, y, z), nil, true)
    self:PlaySound("waterSplash", nil, nil, nil, nil, x, y, z)
  end
  ENTITY.RemoveFromIntersectionSolver(self._Entity)
  local b, d, dx, dy, dz, nx, ny, nz, he, e = WORLD.LineTrace(x, y + 5, z, x, y - 5, z)
  if debugMarek then
    Game:Print(self._Name .. " out of level")
  end
  if not self._died and not self.IgnoreDeathZone then
    self.Immortal = nil
    self.NoBTD_whenActordeath = true
    self.Health = 1
    self:OnDamage(99999, nil, AttackTypes.OutOfLevel)
    GObjects:ToKill(self)
  elseif self._deathTimer and 1 < self._deathTimer then
    self._deathTimer = 1
  end
end

function CActor:PlayRandomSound2D(tableR, noRandomize)
  local name
  if type(tableR) == "table" then
    name = tableR[math.random(1, table.getn(tableR))]
  else
    local s = self.s_SubClass.SoundsDefinitions[tableR]
    if s and s.samples then
      name = s.samples[math.random(1, table.getn(s.samples))]
      if s.disablePitch then
        noRandomize = s.disablePitch
      end
    end
  end
  if name ~= "" then
    local res = string.find(name, "$/")
    local sndDir
    if res then
      name = string.gsub(name, "$/", "")
      sndDir = ""
    else
      sndDir = self._SoundDirectory
    end
    PlaySound2D(sndDir .. name, nil, nil, noRandomize)
  end
end

function CActor:BindRandomSound(tableR, dist1, dist2, bjoint, doNotAutodelete, loop, disablePitch)
  local name = tableR
  local dist_1 = dist1
  local dist_2 = dist2
  local joint = bjoint
  if type(tableR) == "table" then
    name = tableR[math.random(1, table.getn(tableR))]
  elseif self.s_SubClass.SoundsDefinitions then
    local sndDef = self.s_SubClass.SoundsDefinitions[tableR]
    if sndDef then
      if sndDef.playChance and FRand(0, 1) > sndDef.playChance then
        return
      end
      name = sndDef.samples[math.random(1, table.getn(sndDef.samples))]
      if sndDef.dist1 then
        dist_1 = sndDef.dist1
      end
      if sndDef.dist2 then
        dist_2 = sndDef.dist2
      end
      if sndDef.joint then
        joint = sndDef.joint
      end
      if sndDef.disablePitch then
        disablePitch = true
      end
      if sndDef.loop then
        loop = true
      end
    end
  end
  if name ~= "" then
    local res = string.find(name, "$/")
    local sndDir
    if res then
      name = string.gsub(name, "$/", "")
      sndDir = ""
    else
      sndDir = self._SoundDirectory
    end
    local snd, idx = self:BindSound(self._SoundDirectory .. name, dist_1, dist_2, loop, joint, nil, nil, nil, doNotAutodelete, disablePitch)
    return snd, idx
  end
end

function CActor:GetClosestJoint(x, y, z, targetEntity)
  local brain = self._AIBrain
  local dist = 9999
  local x1, y1, z1 = 0, 0, 0
  local j = -1
  local allJoints = {
    "r_l_bark",
    "r_p_bark",
    "k_szyja",
    "root"
  }
  for i, v in allJoints, nil do
    local idx = MDL.GetJointIndex(targetEntity, v)
    local x2, y2, z2 = MDL.GetJointPos(targetEntity, idx)
    local d = Dist3D(x, y, z, x2, y2, z2)
    if dist > d then
      dist = d
      j = idx
      x1 = x2
      y1 = y2
      z1 = z2
    end
  end
  return j, x1, y1, z1
end

function CActor:PlaySoundAndStopLast(name, dist1, dist2, noRandomize)
  if SOUND3D.IsPlaying(self._sndHitId) then
    SOUND3D.SetVolume(self._sndHitId, 0, 0.2)
  end
  self._sndHitId = self:PlaySound(name, dist1, dist2, nil, noRandomize)
  self._sndHitName = name
  return self._sndHitId
end

function CActor:PlaySoundHit(name, par4, par5)
  if self:IsPlayingLastSound() and self._sndHitName == name then
    return
  end
  self._sndHitId = self:PlaySoundAndStopLast(name, par4, par5)
  self._sndHitName = name
  return self._sndHitId
end

function CActor:PlaySoundHitIfNotPlayingLast(name, par4, par5)
  if self:IsPlayingLastSound() then
    return
  end
  self._sndHitId = self:PlaySoundAndStopLast(name, par4, par5)
  self._sndHitName = name
  return self._sndHitId
end

function CActor:IsPlayingLastSound()
  if SOUND3D.IsPlaying(self._sndHitId) then
    return true
  end
  return false
end

function CActor:StopLastSound(idLUA)
  if idLUA then
    if self._sndHitId == idLUA then
      if SOUND3D.IsPlaying(self._sndHitId) then
        SOUND3D.SetVolume(self._sndHitId, 0, 0.2)
      end
      return true
    else
      return false
    end
  else
    if SOUND3D.IsPlaying(self._sndHitId) then
      SOUND3D.SetVolume(self._sndHitId, 0, 0.2)
    end
    return true
  end
  return false
end

function CActor:PlaySoundHitBinded(name, d1, d2, joint, loop)
  if self._sndStoppableID_CBinded and SND.IsPlaying(self._sndStoppableID_CBinded) then
    local e = ENTITY.GetPtrByIndex(self._sndStoppableID_CBinded)
    if e then
      if self._sndStoppableID_CBindedName == name then
        return
      end
      ENTITY.Release(e)
    end
  end
  snd, self._sndStoppableID_CBinded = self:BindRandomSound(name, d1, d2, joint, nil, loop)
  self._sndStoppableID_CBindedName = name
  return snd
end

function CActor:StopSoundHitBinded()
  if self._sndStoppableID_CBinded and SND.IsPlaying(self._sndStoppableID_CBinded) then
    local e = ENTITY.GetPtrByIndex(self._sndStoppableID_CBinded)
    if e then
      ENTITY.Release(e)
    end
    self._sndStoppableID_CBinded = nil
    self._sndStoppableID_CBindedName = nil
  end
end

function CActor:FootFX(joint, forceSize)
  local j = MDL.GetJointIndex(self._Entity, joint)
  local x, y, z = MDL.TransformPointByJoint(self._Entity, j, 0, 0, 0)
  local size = 0.1
  if forceSize then
    size = forceSize
  end
  self:AddPFX("but", size, Vector:New(x, y, z))
end

function CActor:LaunchFullAnimEvent(anim)
  if not self.s_SubClass.Animations[anim] then
    return
  end
  local animevent = self.s_SubClass.Animations[anim][3]
  for i, ev in animevent, nil do
    self[ev[2]](self, ev[3], ev[4], ev[5])
  end
end

function CActor:StopMovement()
  if self._proc then
    self._proc:Stop()
  end
end

function CActor:StartMovement()
  if self._proc then
    self._proc:Start()
  end
end

function CActor:TakeToThrow()
  local aiParams = self.AiParams
  local obj = GObjects:Add(TempObjName(), CloneTemplate(aiParams.ThrowableItem))
  obj.ObjOwner = self
  obj:Apply()
  if obj.Synchronize then
    obj:Synchronize()
  end
  ENTITY.PO_Enable(obj._Entity, false)
  if self._objTakenToThrow then
    Game:Print(self._Name .. " ERROR!!!: self._objTakenToThrow already exists")
    GObjects:ToKill(self._objTakenToThrow)
    Game.freezeUpdate = true
  end
  self._objTakenToThrow = obj
  local brain = self._AIBrain
  self:RotateToVector(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z)
  if aiParams.throwItemBindToOffset then
    self._proc = AddObject(Templates["PBindToJoint.CProcess"]:New(obj._Entity, self._Entity, aiParams.throwItemBindTo, aiParams.throwItemBindToOffset.X, aiParams.throwItemBindToOffset.Y, aiParams.throwItemBindToOffset.Z))
  else
    self._proc = AddObject(Templates["PBindToJoint.CProcess"]:New(obj._Entity, self._Entity, aiParams.throwItemBindTo, 0, 0, 0))
  end
  if aiParams.hideMesh then
    MDL.SetMeshVisibility(self._Entity, aiParams.hideMesh, false)
  end
end

function CActor:ThrowImmid(angle, straight, joint, angleDiff, jointOffsetX, jointOffsetY, jointOffsetZ)
  local aiParams = self.AiParams
  local j = joint
  j = j or aiParams.throwItemBindTo
  local idx = MDL.GetJointIndex(self._Entity, j)
  local x, y, z
  if aiParams.throwItemBindToOffset then
    x, y, z = MDL.TransformPointByJoint(self._Entity, idx, aiParams.throwItemBindToOffset.X, aiParams.throwItemBindToOffset.Y, aiParams.throwItemBindToOffset.Z)
  elseif jointOffsetZ then
    x, y, z = MDL.TransformPointByJoint(self._Entity, idx, jointOffsetX, jointOffsetY, jointOffsetZ)
  else
    x, y, z = MDL.TransformPointByJoint(self._Entity, idx, 0, 0, 0)
  end
  local obj, e
  local obj = GObjects:Add(TempObjName(), CloneTemplate(aiParams.ThrowableItem))
  if self.GetThrowItemRotation then
    obj.Rot = self:GetThrowItemRotation()
  end
  obj.ObjOwner = self
  obj._joint = idx
  obj.Pos.X = x
  obj.Pos.Y = y
  obj.Pos.Z = z
  obj:Apply()
  obj:Synchronize()
  self._objTakenToThrow = obj
  self:ThrowTaken(angle, straight, angleDiff)
  if aiParams.hideMesh then
    MDL.SetMeshVisibility(self._Entity, aiParams.hideMesh, false)
  end
end

function CActor:DisablehitAttack(state)
  self._disableHits = state
end

function CActor:AIenabledState(state)
  self.AIenabled = state
end

function CActor:ThrowTaken(forceYaw, straight, angleDiff)
  local aiParams = self.AiParams
  local angle = self.angle
  local x1, y1, z1
  if self._proc then
    GObjects:ToKill(self._proc)
    if self._objTakenToThrow then
      if self._throwModeRagdoll then
        x1, y1, z1 = self:GetJointPos(aiParams.throwItemBindTo)
      else
        x1, y1, z1 = ENTITY.GetPosition(self._objTakenToThrow._Entity)
      end
    else
      Game:Print("ERROR #1 in cactor:throwtaken " .. self._Name)
      x1, y1, z1 = self._groundx, self._groundy + 1.4, self._groundz
    end
    self._proc = nil
  elseif self._objTakenToThrow then
    if self._objTakenToThrow.Model then
      x1, y1, z1 = MDL.GetJointPos(self._objTakenToThrow._Entity, 0)
    else
      x1, y1, z1 = ENTITY.GetPosition(self._objTakenToThrow._Entity)
    end
  end
  if self._objTakenToThrow then
    local entity = self._objTakenToThrow._Entity
    local brain = self._AIBrain
    local targetDeltaY = 1.2
    if aiParams.throwDeltaY then
      targetDeltaY = aiParams.throwDeltaY
    end
    local x2, y2, z2 = brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y + targetDeltaY, brain._enemyLastSeenPoint.Z
    if brain.r_closestEnemy then
      x2, y2, z2 = brain.r_closestEnemy._groundx, brain.r_closestEnemy._groundy + targetDeltaY, brain.r_closestEnemy._groundz
    end
    ENTITY.PO_Enable(entity, true)
    local maxAngleDiff = 30
    if aiParams.throwMaxAngleYawDiff then
      maxAngleDiff = aiParams.throwMaxAngleYawDiff
    elseif aiParams.weapon and aiParams.weapon.maxYaw then
      maxAngleDiff = aiParams.weapon.maxYaw
    end
    maxAngleDiff = maxAngleDiff * math.pi / 180
    local maxAngleDiffPitch = 30
    if aiParams.throwMaxAnglePitchDiff then
      maxAngleDiffPitch = aiParams.throwMaxAnglePitchDiff
    elseif aiParams.weapon and aiParams.weapon.maxPitch then
      maxAngleDiffPitch = aiParams.weapon.maxPitch
    end
    maxAngleDiffPitch = maxAngleDiffPitch * math.pi / 180
    self._objTakenToThrow._enabled = true
    local pitch, x, y, z
    local v = Vector:New(x2 - x1, y2 - y1, z2 - z1)
    v:Normalize()
    if straight then
      local recalc = false
      local angleToPlayer = math.atan2(v.X, v.Z)
      local aDist = AngDist(angle, angleToPlayer)
      if maxAngleDiff < math.abs(aDist) then
        if 0 < aDist then
          recalc = true
          angle = angle + maxAngleDiff
        else
          recalc = true
          angle = angle - maxAngleDiff
        end
      else
        angle = angleToPlayer
      end
      if angleDiff then
        recalc = true
        angle = angle + angleDiff * math.pi / 180
      end
      pitch = math.atan2(y1 - y2, math.sqrt((x1 - x2) * (x1 - x2) + (z1 - z2) * (z1 - z2)))
      if maxAngleDiff < pitch then
        recalc = true
        pitch = maxAngleDiff
      end
      if pitch < -maxAngleDiff then
        recalc = true
        pitch = -maxAngleDiff
      end
      if recalc then
        v.X, v.Y, v.Z = VectorRotate(1, 0, 0, 0, 0, pitch)
        v.X, v.Y, v.Z = VectorRotate(v.X, v.Y, v.Z, 0, -angle + math.pi / 2, 0)
      end
      v:MulByFloat(aiParams.throwVelocity)
      if aiParams.throwAngularVelocitySpeed then
        local vx = -math.sin(angle)
        local vz = math.cos(angle)
        local speed = -aiParams.throwAngularVelocitySpeed * FRand(0.8, 1.2)
        ENTITY.SetAngularVelocity(entity, vz * speed, 0, vx * speed)
      end
      ENTITY.SetVelocity(entity, v.X, v.Y, v.Z)
    else
      local maxAngleDiffPitch = 45
      if aiParams.throwMaxAnglePitchDiff then
        maxAngleDiffPitch = aiParams.throwMaxAnglePitchDiff
      end
      maxAngleDiffPitch = maxAngleDiffPitch * math.pi / 180
      local distToTarget = Dist2D(x2, z2, x1, z1)
      if distToTarget < 4 then
        distToTarget = 4
      end
      if not forceYaw then
        local angleToPlayer = math.atan2(v.X, v.Z)
        local aDist = AngDist(angle, angleToPlayer)
        if maxAngleDiff < math.abs(aDist) then
          if 0 < aDist then
            angle = angle + maxAngleDiff
          else
            angle = angle - maxAngleDiff
          end
          v = Vector:New(math.sin(angle), 0, math.cos(angle))
          v:Normalize()
        end
        angle = math.atan2(v.Z, v.X)
      else
        angle = forceYaw
      end
      if angleDiff then
        angle = angle + angleDiff * math.pi / 180
      end
      if not aiParams.throwAngle and aiParams.throwVelocity then
        x, y, z = CalcThrowVectorGivenVelocity(distToTarget - aiParams.throwDistMinus, aiParams.throwVelocity, angle, brain._enemyLastSeenPoint.Y + 1.2 - y1, maxAngleDiffPitch)
      else
        x, y, z = CalcThrowVectorGivenAngle(distToTarget - aiParams.throwDistMinus, aiParams.throwAngle, angle, brain._enemyLastSeenPoint.Y + 1.2 - y1)
      end
      if aiParams.throwVelOnly then
        x, y, z = CalcThrowVectorGivenVelocity(distToTarget - aiParams.throwDistMinus, aiParams.throwVelocity, angle, brain._enemyLastSeenPoint.Y + 1.2 - y1, maxAngleDiffPitch)
      end
      if self._throwModeRagdoll then
        MDL.SetPinnedJoint(entity, brain._JointH, false)
        MDL.ApplyVelocitiesToJointLinked(entity, brain._JointH, x, y, z, FRand(0, 8), FRand(0, 8), FRand(0, 8))
      else
        if aiParams.throwAngularVelocitySpeed then
          local vx = -math.sin(angle)
          local vz = math.cos(angle)
          local speed = -aiParams.throwAngularVelocitySpeed * FRand(0.8, 1.2)
          ENTITY.SetAngularVelocity(entity, vx * speed, 0, vz * speed)
        end
        if self._getVelOnly then
          self._getVelOnly.X = x
          self._getVelOnly.Y = y
          self._getVelOnly.Z = z
        else
          ENTITY.SetVelocity(entity, x, y, z)
        end
      end
    end
    if self.OnThrow then
      self:OnThrow(v.X, v.Y, v.Z, angle, pitch)
    end
    if aiParams.escapeAfterThrowTime and 0 < aiParams.escapeAfterThrowTime then
      brain.escape = FRand(aiParams.escapeAfterThrowTime * 0.8, aiParams.escapeAfterThrowTime * 1.3)
    end
  else
    Game:Print(self._Name .. " ERROR: ThrowTaken() no obj")
    Game.freezeUpdate = true
  end
  self._objTakenToThrow = nil
  return angle
end

function CActor:SetAnimSpeed(par1)
  MDL.SetAnimTimeScale(self._Entity, self._CurAnimIndex, par1)
end

function CActor:RotateToVectorWithAnim(tx, ty, tz)
  local angle = math.atan2(tx - self._groundx, tz - self._groundz)
  return self:RotateToWithAnim(angle * 180 / math.pi)
end

function CActor:RotateWithAnim(angle)
  if self._rotatingWithAnim then
    self._NEXTangleDestAnim = angle
    return true
  end
  self._NEXTangleDestAnim = nil
  self:FullStop()
  local a = AngDist(self.angle, self.angle + angle * math.pi / 180)
  local max = math.pi * 30 / 180
  if not self.s_SubClass.rotate45R then
    max = math.pi * 70 / 180
  end
  if max <= math.abs(a) then
    self._angleDestAnim = a
    self._rotatingWithAnim = true
    self._animRotName = nil
    self._isRotating = true
    return true
  else
    return false
  end
end

function CActor:RotateToWithAnim(angle)
  if self._rotatingWithAnim then
    self._NEXTangleDestAnim = angle
    return true
  end
  self._NEXTangleDestAnim = nil
  self:FullStop()
  local a = AngDist(self.angle, angle * math.pi / 180)
  local max = math.pi * 30 / 180
  if not self.s_SubClass.rotate45R then
    max = math.pi * 70 / 180
  end
  if max <= math.abs(a) then
    self._angleDestAnim = a
    self._rotatingWithAnim = true
    self._isRotating = true
    self._animRotName = nil
    return true
  else
    return false
  end
end

function CActor:UpdateRotateWithAnim(delta)
  if not self._isAnimating or self.Animation ~= self._animRotName then
    if self._NEXTangleDestAnim then
      self._angleDestAnim = AngDist(self.angle, self._NEXTangleDestAnim * math.pi / 180)
      self._NEXTangleDestAnim = nil
    end
    if math.abs(self._angleDestAnim) < 30 * math.pi / 180 then
      self._animRotName = nil
      self._isRotating = false
      self._rotatingWithAnim = false
      self._angleDest = self.angle
      return
    else
      if math.abs(self._angleDestAnim) >= 70 * math.pi / 180 and self.s_SubClass.rotate90R then
        self._rotateWithAnimgStepAngle = math.pi / 2
        if self._angleDestAnim < 0 then
          self._animRotName = self.s_SubClass.rotate90R
        else
          self._animRotName = self.s_SubClass.rotate90L
        end
      else
        self._rotateWithAnimgStepAngle = math.pi / 4
        if self._angleDestAnim < 0 then
          self._animRotName = self.s_SubClass.rotate45R
        else
          self._animRotName = self.s_SubClass.rotate45L
        end
      end
      self._HasMovingCurveRot = "ROOOT"
      if self._animRotName then
        self:SetAnim(self._animRotName, false)
      else
        self._animRotName = nil
        self._isRotating = false
        self._rotatingWithAnim = false
        self._angleDest = self.angle
        return
      end
      self._HasMovingCurveRot = nil
    end
    if self._angleDestAnim < 0 then
      self._angleDestAnim = self._angleDestAnim + self._rotateWithAnimgStepAngle
    else
      self._angleDestAnim = self._angleDestAnim - self._rotateWithAnimgStepAngle
    end
    self._angleDest = self.angle
  else
    local add = self._rotateWithAnimgStepAngle * self._CurAnimTime / self._CurAnimLength
    if self.Animation == self.s_SubClass.rotate90R or self.Animation == self.s_SubClass.rotate45R then
      self.angle = self._angleDest - add
    else
      self.angle = self._angleDest + add
    end
    self.angle = math.mod(self.angle, math.pi * 2)
    ENTITY.SetOrientation(self._Entity, self.angle)
  end
end

function CActor:StopFlying()
  if self.AIenabled then
    ENTITY.PO_SetFlying(self._Entity, false)
  end
end

function CActor:SetVel()
  if self.AIenabled and self._vdest and self._vdest.Z then
    ENTITY.PO_SetFlying(self._Entity, true)
    ENTITY.SetVelocity(self._Entity, self._vdest.X, self._vdest.Y, self._vdest.Z)
  end
end

function CActor:BindTrailSword(name, joint1, joint2, joint3)
  if self._trailSword then
    Game:Print(self._Name .. "  bylu JUZ TRAIL")
    ENTITY.Release(self._trailSword)
  end
  self._trailSword = self:BindTrail(name, joint1, joint2, joint3)
end

function CActor:EndTrailSword()
  if self._trailSword then
    ENTITY.Release(self._trailSword)
    self._trailSword = nil
  end
end

function CActor:SlowObject(obj, SlowMod)
  if self.NoSlowed then
    return
  end
  if not obj._slowed then
    obj._slowed = true
    obj._speeded = true
    obj.SlowMod = SlowMod
    AddObject(Templates["SlowedObject.CProcess"]:New(self), nil, nil, nil, true)
    if self.CustomOnSlow then
      self:CustomOnSlow()
      return
    end
  end
end

function CActor:Freeze()
  if self._frozen then
    return
  end
  if self.disableFreeze then
    return
  end
  local s = Templates["Shotgun.CWeapon"]:GetSubClass()
  local ftime = s.FrozenTime
  if Player.HasWeaponModifier then
    ftime = ftime * 2
  end
  AddObject(Templates["FrozenObject.CProcess"]:New(self, ftime, s.FrozenFadeInTime, s.FrozenFadeOutTime), nil, nil, nil, true)
  if self.CustomOnFreeze then
    self:CustomOnFreeze()
    return
  end
end

function CActor:FleshToStone()
  if self._frozen then
    return
  end
  if self.disableFreeze then
    return
  end
  local s = Templates["Shotgun.CWeapon"]:GetSubClass()
  local ftime = s.FrozenTime
  if Player.HasWeaponModifier then
    ftime = ftime * 2
  end
  AddObject(Templates["FleshToStone.CProcess"]:New(self, ftime, s.FrozenFadeInTime, s.FrozenFadeOutTime), nil, nil, nil, true)
  if self.CustomOnFreeze then
    self:CustomOnFreeze()
    return
  end
end

function CActor:GetAnyJoint()
  local j = MDL.GetJointIndex(self._Entity, "root", true)
  if j < 0 then
    local t = {
      "k_ogo",
      "k_zebra",
      "k_head"
    }
    for i, v in t, nil do
      j = MDL.GetJointIndex(self._Entity, v, true)
      if 0 <= j then
        break
      end
    end
  end
  if j < 0 then
    j = MDL.GetJointIndex(self._Entity, "root")
    if j < 0 then
      Game:Print(self._Name .. " ERROR: get anyjoint false, no ROOT")
    end
  end
  return j
end

function CalcThrowVectorGivenVelocity(distance, velocity, angleXZ, deltaY, maxPitch)
  local gravity = Tweak.GlobalData.Gravity
  local pitch
  if not deltaY then
    pitch = gravity * distance / (2 * velocity * velocity)
  else
    pitch = deltaY / distance + gravity * distance / (2 * velocity * velocity)
  end
  if maxPitch < pitch then
    pitch = maxPitch
  end
  if pitch < -maxPitch then
    pitch = -maxPitch
  end
  local x, y, z = VectorRotate(1, 0, 0, 0, 0, -pitch)
  x, y, z = VectorRotate(x, y, z, 0, angleXZ, 0)
  x = x * velocity
  y = y * velocity
  z = z * velocity
  return x, y, z, pitch
end

function CalcThrowVectorGivenAngle(distance, angle, angleXZ, deltaY)
  local gravity = Tweak.GlobalData.Gravity
  local temp
  local a = angle * math.pi / 180
  if not deltaY then
    temp = distance * gravity / math.sin(2 * a)
  else
    temp = distance * distance * gravity / ((distance * math.tan(a) - deltaY) * 2 * math.cos(a) * math.cos(a))
  end
  local force = 8
  if 0 < temp then
    force = math.sqrt(temp)
  else
    Game:Print("ERROR: force < 0 actor cant throw at desired target, with that angle1")
    temp = distance * gravity / math.sin(2 * a)
    if 0 < temp then
      force = math.sqrt(temp)
    else
      Game:Print("ERROR: force < 0 actor cant throw at desired target, with that angle2")
    end
  end
  local x, y, z = VectorRotate(1, 0, 0, 0, 0, -a)
  x, y, z = VectorRotate(x, y, z, 0, angleXZ, 0)
  x = x * force
  y = y * force
  z = z * force
  return x, y, z, force
end

function CActor:Sika_krew(joint, forceSize, ax, ay)
  local j = MDL.GetJointIndex(self._Entity, joint)
  local x, y, z = MDL.TransformPointByJoint(self._Entity, j, 0, 0, 0)
  local rot = Quaternion:New(MDL.GetJointRotation(self._Entity, j))
  local xr, yr, zr = rot:TransformVector(1, 0, 0)
  local xu, yu, zu = rot:TransformVector(0, 1, 0)
  rot:RotateByAngleAxis(ax * math.pi / 180, xr, yr, zr)
  rot:RotateByAngleAxis(ay * math.pi / 180, xu, yu, zu)
  local size = 0.1
  if forceSize then
    size = forceSize
  end
  if not Tweak.GlobalData.GermanVersion then
    self:AddPFX("BodyBlood", 0.2, Vector:New(x, y, z), rot)
  else
    self:AddPFX("BodyBlood_german", 0.2, Vector:New(x, y, z), rot)
  end
  local n = math.random(1, 2)
  for i = 1, n do
    local ke = AddItem("Blood.CItem", 0.1, Vector:New(x, y, z), true)
    local vx = xu * 5
    local vy = yu * 5
    local vz = zu * 5
    ENTITY.SetVelocity(ke, vx, vy, vz)
  end
end

function CActor:DropItem(id, force, typeNum)
  if not id or not self.s_SubClass.Drops and not self.Drops then
    return
  end
  local Drop = id
  if type(id) == "number" then
    local d = self.s_SubClass.Drops
    if self.Drops then
      d = self.Drops
    end
    Drop = d[id]
  end
  if not Drop then
    return
  end
  if type(Drop) ~= "table" then
    return
  end
  if not Drop.item then
    return
  end
  if Lev.DisableDropItems then
    for i, v in Lev.DisableDropItems, nil do
      if Drop.item == v then
        return
      end
    end
  end
  local chanse = 1
  if Drop.chanse then
    chanse = Drop.chanse
  end
  if Drop.meshToHide then
    for i, v in Drop.meshToHide, nil do
      MDL.SetMeshVisibility(self._Entity, v, false)
    end
  end
  if not force and chanse >= math.random(100) then
    return
  end
  local idx = -1
  if Drop.fromJoint then
    idx = MDL.GetJointIndex(self._Entity, Drop.fromJoint)
  else
    idx = MDL.GetJointIndex(self._Entity, "root")
    if idx == -1 then
      idx = MDL.GetJointIndex(self._Entity, "ROOOT")
    end
    if idx == -1 then
      return
    end
  end
  local name = Drop.item
  local num = 1
  if Drop.number then
    num = math.random(Drop.number[1], Drop.number[2])
  end
  local shift_up = 0.4
  if Drop.shift_up then
    shift_up = Drop.shift_up
  end
  for i = 1, num do
    local DropedItem = GObjects:Add(TempObjName(), CloneTemplate(name .. ".CItem"))
    local killafter = 10
    if Drop.KillAfter then
      killafter = Drop.KillAfter
    end
    if 0 < killafter then
      DropedItem:AddTimer("KillDrop", killafter)
    end
    local x, y, z = MDL.GetJointPos(self._Entity, idx)
    local pos_y = y + (i - 1) * shift_up + 0.2
    local pos_x = x
    local pos_z = z
    if typeNum then
      if math.random(0, 1) == 0 then
        pos_x = pos_x + 0.2 * typeNum
      else
        pos_x = pos_x - 0.2 * typeNum
      end
      if math.random(0, 1) == 0 then
        pos_z = pos_z + 0.2 * typeNum
      else
        pos_z = pos_z - 0.2 * typeNum
      end
    end
    DropedItem._DropPos = Vector:New(pos_x, pos_y, pos_z)
    DropedItem.Rot:Set(MDL.GetJointRotation(self._Entity, idx))
    DropedItem.OnDamage = nil
    DropedItem:AddTimer("ApplyDrop", FRand(0.05, 0.15) * i)
  end
  if force then
    Drop.chanse = 100
  end
end

function CActor:LightFX(name, joint, d)
  local r, g, b, range, intensity, fIn, fStay, fOut
  if self.s_SubClass.LightTemplates and self.s_SubClass.LightTemplates[name] then
    local lp = self.s_SubClass.LightTemplates[name]
    name = lp[1]
    r, g, b = lp[2], lp[3], lp[4]
    range, intensity = lp[5], lp[6]
    fIn, fStay, fOut = lp[7], lp[8], lp[9]
  end
  if name and fIn and fStay and fOut then
    local x, y, z
    if joint then
      d = d or 0
      local j = MDL.GetJointIndex(self._Entity, joint)
      x, y, z = MDL.TransformPointByJoint(self._Entity, j, 0, 0, 0)
      local rot = Quaternion:New(MDL.GetJointRotation(self._Entity, j))
      local xr, yr, zr = rot:TransformVector(0, 0, 1)
      x = x + xr * d
      y = y + yr * d
      z = z + zr * d
      if self.BindShotLightToJoint then
        x = 0
        y = 0
        z = 0
      end
    else
      x, y, z = self.Pos.X, self.Pos.Y, self.Pos.Z
    end
    if fIn == 0 and fOut == 0 then
      self:ActivateShotLight(name, x, y, z, fStay, r, g, b, range, intensity, joint)
    else
      AddAction({
        {
          "TLight:a[1],a[2],a[3],a[4], a[5], a[6], a[7], nil, a[8], a[9], a[10],a[11],a[12]"
        }
      }, nil, nil, name, x, y, z, fIn, fStay, fOut, r, g, b, range, intensity)
    end
  end
end

function CActor:ActivateShotLight(tmpl, x, y, z, fstay, r, g, b, range, intensity, joint)
  if self._shotLightStayTime then
    return
  end
  if not self._shotLight then
    self._shotLight = CloneTemplate(tmpl .. ".CLight")
    local obj = self._shotLight
    if r and g and b then
      obj.Color:Set(r, g, b)
    end
    if range then
      obj.Range = range
    end
    if intensity then
      obj.Intensity = intensity
    end
    obj.Pos:Set(x, y, z)
    obj:Apply()
    if joint and self.BindShotLightToJoint then
      local j = MDL.GetJointIndex(self._Entity, joint)
      x, y, z = MDL.TransformPointByJoint(self._Entity, j, 0, 0, 0)
      ENTITY.RegisterChild(self._Entity, obj._Entity, true, j)
    end
  end
  ENTITY.SetPosition(self._shotLight._Entity, x, y, z)
  ENTITY.EnableDraw(self._shotLight._Entity, true, true)
  self._shotLightStayTime = fstay
end

function CActor:UpdateShotLight(delta)
  if self._shotLightStayTime then
    self._shotLightStayTime = self._shotLightStayTime - delta
    if self._shotLightStayTime <= 0 then
      ENTITY.EnableDraw(self._shotLight._Entity, false, true)
      self._shotLightStayTime = nil
    end
  end
end

function CActor:DropTaken()
  if self._proc then
    GObjects:ToKill(self._proc)
    if self._objTakenToThrow then
      ENTITY.PO_Enable(self._objTakenToThrow._Entity, true)
      ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.Normal)
      ENTITY.EnableCollisions(self._Entity, true)
      self._objTakenToThrow = nil
    end
    self._proc = nil
  end
end

function CActor:GetBodyPart(he)
  local s = self.s_SubClass.BodyParts
  if s then
    local t, e, j = PHYSICS.GetHavokBodyInfo(he)
    local jName = MDL.GetJointName(e, j)
    if s.Head and table.getn(s.Head) > 0 then
      for i, v in s.Head, nil do
        if jName == v then
          return BodyParts.Head
        end
      end
    end
    if s.Torso and 0 < table.getn(s.Torso) then
      for i, v in s.Torso, nil do
        if jName == v then
          return BodyParts.Torso
        end
      end
    end
    if s.LeftArm and 0 < table.getn(s.LeftArm) then
      for i, v in s.LeftArm, nil do
        if jName == v then
          return BodyParts.LeftArm
        end
      end
    end
    if s.RightArm and 0 < table.getn(s.RightArm) then
      for i, v in s.RightArm, nil do
        if jName == v then
          return BodyParts.RightArm
        end
      end
    end
    if s.LeftLeg and 0 < table.getn(s.LeftLeg) then
      for i, v in s.LeftLeg, nil do
        if jName == v then
          return BodyParts.LeftLeg
        end
      end
    end
    if s.RightLeg and 0 < table.getn(s.RightLeg) then
      for i, v in s.RightLeg, nil do
        if jName == v then
          return BodyParts.RightLeg
        end
      end
    end
    if s.Cap and 0 < table.getn(s.Cap) then
      for i, v in s.Cap, nil do
        if jName == v then
          return BodyParts.Cap
        end
      end
    end
  end
end

function CActor:SetDmgToBodyPart(part, dmg, attackType)
  local s = self.s_SubClass
  if not part or not s then
    return
  end
  if self.NoBodyPartsDamageGlobal then
    return
  end
  if attackType and s.NoDamageToBodyPartsAttacks then
    for i, v in s.NoDamageToBodyPartsAttacks, nil do
      local list = v[2]
      if list and (v[1] == part or v[1] == BodyParts.AllParts) then
        for j, k in list, nil do
          if attackType == k then
            return
          end
        end
      end
    end
  end
  if not self._BodyPartsDamage[part] then
    self._BodyPartsDamage[part] = dmg
  else
    self._BodyPartsDamage[part] = self._BodyPartsDamage[part] + dmg
  end
  if s.BodyPartsDamage then
    for i, v in s.BodyPartsDamage, nil do
      if v[1] == part then
        return v[2]
      end
    end
  end
end

function CActor:GetBodyPartDmg(part)
  if not part then
    return 0
  end
  if not self._BodyPartsDamage[part] then
    return 0
  else
    return self._BodyPartsDamage[part]
  end
end

function CActor:CheckDamagedBodyPart(part, type, dmg)
  if Tweak.GlobalData.GermanVersion then
    return
  end
  if self.DisableGibBodyParts then
    return
  end
  local s = self.s_SubClass
  local skipActions = false
  if not s.GibBodyPartsAI or Tweak.GlobalData.DisableGibs then
    return
  end
  if not part and IsExplosionAttackType(type) and self.Health - dmg < 0 then
    local bp = {}
    for i, v in s.GibBodyPartsAI, nil do
      table.insert(bp, v[1])
    end
    if 0 < table.getn(bp) then
      part = GetRndElement(bp)
      self:SetDmgToBodyPart(part, dmg)
      skipActions = true
    end
  end
  if not part then
    return
  end
  for i, v in s.GibBodyPartsAI, nil do
    if not self._BodyPartsDestroyed[part] and v[1] == part then
      if v[4] and not self._died and self._BodyPartsDamage[part] then
        self._BodyPartsDamage[part] = 0
      end
      if self:GetBodyPartDmg(part) >= v[2] then
        self._disableResurrect = true
        self._BodyPartsDestroyed[part] = true
        if v[7] then
          for j, k in v[7], nil do
            MDL.SetMeshVisibility(self._Entity, k, false)
          end
        end
        if v[6] then
          local idx = MDL.GetJointIndex(self._Entity, v[6][3])
          local qRot = Quaternion:New(MDL.GetJointRotation(self._Entity, idx))
          AddPFX(v[6][1], v[6][2], Vector:New(self:GetJointPos(v[6][3])), qRot)
        end
        if v[5] then
          local DropedItem = GObjects:Add(TempObjName(), CloneTemplate(v[5][1] .. ".CItem"))
          local idx = MDL.GetJointIndex(self._Entity, v[5][2])
          DropedItem:AddTimer("KillItem", 2)
          local x, y, z = MDL.GetJointPos(self._Entity, idx)
          local vx, vy, vz, ax, ay, az = ENTITY.GetVelocity(self._Entity)
          DropedItem.Pos:Set(x, y + 0.2, z)
          DropedItem.Rot:Set(MDL.GetJointRotation(self._Entity, idx))
          DropedItem:Apply()
          ENTITY.RemoveFromIntersectionSolver(DropedItem._Entity)
          ENTITY.SetVelocity(DropedItem._Entity, FRand(-2, 2), FRand(3, 3), FRand(-2, 2))
          ENTITY.PO_SetCollisionGroup(DropedItem._Entity, ECollisionGroups.Particles)
          PlaySound2D("actor/gibs/BodyParts/BodyPartGib_" .. math.random(1, 6), nil, nil, true)
          if not IsExplosionAttackType(type) and self._BodyPartsDestroyed[BodyParts.Head] and not self._died then
            Game.NrOfHeadshot = Game.NrOfHeadshot + 1
          end
          local profile = Game:GetProfile()
          if not profile.Achievement_HeadShot_Master and not IsExplosionAttackType(type) and self._BodyPartsDestroyed[BodyParts.Head] and not self._died then
            profile.AchievCounter_HeadShot_Master_Num = profile.AchievCounter_HeadShot_Master_Num + 1
          end
          local cwt = Player.Weapons[6]
          if not profile.Achievement_TacticalRifle and cwt and 0 < cwt._zoom and type == AttackTypes.Rifle and self._BodyPartsDestroyed[BodyParts.Head] and not self._died then
            profile.AchievCounter_TacticalRifle_Num = profile.AchievCounter_TacticalRifle_Num + 1
          end
          if v[5][3] then
            DropedItem:OnDamage(999)
          end
        end
        if not skipActions and not self._died and v[8] then
          AddAction(v[8], self, "p._died")
        elseif v[8] and v[4] and self._died then
          AddAction(v[8], self)
        end
        if not self._died and v[9] then
          self._customCloseAttackAnims = v[9]
        end
        if not self._died and v[10] then
          self._customHungerAnims = v[9]
        end
        if self.AiParams and self.AiParams.throwAmmo then
          self.AiParams.throwAmmo = 0
        end
        if self._objTakenToThrow then
          ENTITY.PO_Enable(self._objTakenToThrow._Entity, true)
          self._objTakenToThrow = nil
        end
        if not self._died and not v[8] and (part == BodyParts.LeftLeg or part == BodyParts.RightLeg) and not self._crawlMode and self.Health - dmg > 0 then
          self:InitBackFromRagdoll(type, dmg)
          local br = self._AIBrain
          br._goals = {}
          br._getToCrawl = true
          br:AddState("idle")
          br:AddState("RagdollToCrawl")
          return true, true
        end
        return true
      end
    end
  end
end

function CActor:InitBackFromRagdoll(attackType, dmg, crawl)
  if self.Immortal then
    return
  end
  if not self.AiParams then
    return
  end
  if self.AiParams and not self.AiParams.GetUpFromRagdoll then
    return
  end
  if self._AIBrain and self._AIBrain._getUpStarted then
    return
  end
  if dmg and self.Health - dmg <= 0 then
    return
  end
  self:SetIdle()
  self._IsStuned = false
  local vv = Vector:New(self:GetJointPos("ROOOT"))
  self._vv2 = Vector:New(self:GetJointPos("root"))
  self._vv2:Sub(vv.X, vv.Y, vv.Z)
  self:EnableRagdoll(true, true, attackType)
  self._disableHits = true
  if dmg then
    self.Health = self.Health - dmg
    self._hitDamage = dmg
  end
end

function CActor:ChangeState(name)
  self._state = name
end

function CActor:EnableSimpleBulletTime()
  if not self.NoBTD_whenActordeath and not self.NoBTD_whenActordeathAnim and not self.IsBoss then
    AddAction({
      {
        "BulletTime:1.1"
      },
      {
        "AddPlayerHP:1"
      },
      {
        "Customfade:30,30,150,3,40"
      },
      {
        "TLight:'BlueBlinkLight', PX, PY+3, PZ, 0.1, 0.1, 0.1, true, nil, nil, nil, 12, 5"
      },
      {
        "ComboCounter"
      },
      {
        "Snd2D:'specials/accents/accent_'..math.random(1,15)"
      },
      {"Wait:1.25"},
      {
        "ShowHint:\"ShowHint_BullettimeFirst\",892,15,40,410"
      }
    })
    AddPFX("Ai_Vamp_rocket_EX_Warp", 1, Vector:New(self.Pos:Get()))
  end
end

function CActor:EnableBulletTimeIce()
  if not self.NoBTD_whenActordeath and not self.IsBoss then
    AddAction({
      {
        "BulletTime:1.1"
      },
      {
        "AddPlayerHP:1"
      },
      {
        "Customfade:140,170,255,4,70"
      },
      {
        "TLight:'Generator', PX, PY+3, PZ, 0.3, 0.3, 0.5, true, nil, nil, nil, 12, 5"
      },
      {
        "Snd2D:'specials/accents/accent_'..math.random(1,15)"
      },
      {
        "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
      },
      {
        "EarthQuake:1,12,0.5,0.5"
      },
      {
        "ComboCounter"
      },
      {
        "FreezeInChance:65"
      }
    })
    Reload:Colorize(0)
    AddPFX("Ai_GrenadeWarp", 1, Vector:New(self.Pos:Get()))
    AddPFX("Ai_Hellbound_FX", 1, Vector:New(self.Pos:Get()))
    AddPFX("Hellbound_brutal_" .. math.random(2, 9), 1, Vector:New(self.Pos:Get()))
    if self.s_SubClass.GibEmitters then
      for i, v in self.s_SubClass.GibEmitters, nil do
        self:BindFX("ice_cool", 0.5, v[1], nil, nil, nil, v[3])
      end
    end
  end
end

function CActor:EnableBulletTimeBlood(mode)
  if not self.NoBTD_whenActordeath and not self.IsBoss then
    if mode == 1 then
      AddAction({
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:3"
        },
        {
          "Customfade:150,30,30,3,60"
        },
        {
          "TLight:'Demon01Light', PX, PY+3, PZ, 0.3, 0.3, 0.6, true, nil, nil, nil, 12, 5"
        },
        {
          "APFX:'Ai_Hellbound_Gib_FX',1,PX, PY+2, PZ"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {
          "ComboCounter"
        },
        {
          "Snd2D:{'actor/LC_Warewolf/LC_Warewolf_long1_voice','actor/LC_Warewolf/LC_Warewolf_death2_voice','actor/LC_Warewolf/LC_Warewolf_death1_voice','actor/LC_Warewolf/LC_Warewolf_charge2_voice2','actor/LC_Warewolf/LC_Warewolf_charge2_voice','specials/accents/BT_Blood_Action_1','specials/accents/BT_Blood_Action_2','specials/accents/BT_Blood_Action_3','specials/accents/BT_Blood_Action_4','specials/accents/BT_Blood_Action_5','specials/accents/BT_Blood_Action_6','specials/accents/BT_Blood_Action_7','specials/accents/BT_Blood_Action_8','specials/accents/BT_Blood_Action_9','specials/accents/BT_Blood_Action_10','specials/accents/BT_Blood_Action_11','specials/accents/BT_Blood_Action_12','specials/accents/BT_Blood_Action_13','specials/accents/BT_Blood_Action_14','specials/accents/BT_Blood_Action_15'}"
        },
        {"Wait:0.25"},
        {
          "CustomChain:'BloodChain',4"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_Hellbound_Gib_FX", 1, Vector:New(self.Pos:Get()))
      AddPFX("coyotemorph", 1, Vector:New(self.Pos:Get()))
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          self:BindFX("coyote_smoke", 0.3, v[1], nil, nil, nil, v[3])
        end
      end
    end
    if mode == 2 then
      AddAction({
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:3"
        },
        {
          "Customfade:30,160,30,3,60"
        },
        {
          "TLight:'Soul', PX, PY+3, PZ, 0.3, 0.3, 0.6, true, nil, nil, nil, 12, 5"
        },
        {
          "APFX:'Ai_Hellbound_Green_FX',1,PX, PY+2, PZ"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {
          "ComboCounter"
        },
        {
          "Snd2D:'Atmosphere/Monsters/Burnout_Group_SpawnYell_0'..math.random(1,5)"
        },
        {"Wait:0.25"},
        {
          "CustomChain:'BloodChain',4"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_Hellbound_Green_FX", 1, Vector:New(self.Pos:Get()))
      AddPFX("coyotemorph_green", 1, Vector:New(self.Pos:Get()))
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          self:BindFX("coyote_smoke_green", 0.3, v[1], nil, nil, nil, v[3])
        end
      end
    end
  end
end

function CActor:EnableBulletTimeElectro(mode)
  if not self.NoBTD_whenActordeath and not self.NoBTD_whenActordeathAnim and not self.IsBoss then
    if mode == 1 then
      AddAction({
        {
          "EnableDemonFX:true"
        },
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:1"
        },
        {
          "Customfade:30,30,150,3,40"
        },
        {
          "TLight:'FuryBrutal',PX, PY+3, PZ, 0.3, 0.3, 0.5, true, nil, nil, nil, 8, 2"
        },
        {
          "Snd2D:'specials/accents/accent_'..math.random(1,15)"
        },
        {
          "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {"Wait:0.25"},
        {
          "ComboCounter"
        },
        {
          "EnableDemonFX:false"
        },
        {
          "CustomChain:'ElectroChain',3"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_Vamp_rocket_EX_Warp", 1, Vector:New(self.Pos:Get()))
      AddPFX("Ai_Hellbound_FX", 1, Vector:New(self.Pos:Get()))
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          self:BindFX("elektropossesion", 0.2, v[1], nil, nil, nil, v[3])
          self:BindFX("Ai_BulletTime_ElectroGib_FX", 0.6, v[1], nil, nil, nil, v[3])
        end
      end
    end
    if mode == 2 then
      AddAction({
        {
          "EnableDemonFX:true"
        },
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:1"
        },
        {
          "Customfade:30,30,150,3,40"
        },
        {
          "TLight:'BlueBlinkLight', PX, PY+3, PZ, 0.3, 0.4, 0.5, true, nil, nil, nil, 12, 5"
        },
        {
          "Snd2D:'specials/accents/accent_'..math.random(1,15)"
        },
        {
          "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
        },
        {
          "APFX:'zombie_spawn',1,PX, PY+2, PZ"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {"Wait:0.15"},
        {
          "ComboCounter"
        },
        {
          "EnableDemonFX:false"
        },
        {"Wait:0.1"},
        {
          "CustomChain:'ElectroChain',5"
        },
        {
          "EnableDemonFX:true"
        },
        {
          "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
        },
        {"Wait:0.15"},
        {
          "EnableDemonFX:false"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_GrenadeWarp", 1, Vector:New(self.Pos:Get()))
      AddPFX("VampireRocket_Explosion", 1, Vector:New(self.Pos:Get()))
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          self:BindFX("elektrodeath", 0.2, v[1], nil, nil, nil, v[3])
        end
      end
    end
  end
end

function CActor:EnableBulletTimeBlast(mode)
  if not self.NoBTD_whenActordeath and not self.NoBTD_whenActordeathAnim and not self.IsBoss and mode == 1 then
    AddAction({
      {
        "BulletTime:1.1"
      },
      {
        "AddPlayerHP:1"
      },
      {
        "Customfade:170,180,80,3,50"
      },
      {
        "TLight:'GolemBoss',PX, PY+3, PZ, 0.3, 0.3, 0.5, true, nil, nil, nil, 8, 2"
      },
      {
        "Snd2D:'specials/accents/accent_'..math.random(1,15)"
      },
      {
        "APFX:'Ai_Hellbound_Dust_FX',1,PX, PY+2, PZ"
      },
      {
        "EarthQuake:1,12,0.9,0.9"
      },
      {
        "ComboCounter"
      },
      {
        "Snd2D:'Atmosphere/Glass/glass_impact_broke_'..math.random(1,14)"
      },
      {"Wait:0.25"},
      {
        "CustomChain:'BlastChain',12"
      }
    })
    Reload:Colorize(0)
    AddPFX("hammerExplosion", 1.3, Vector:New(self.Pos:Get()))
    AddPFX("Ai_Hellbound_Dust_FX", 1.1, Vector:New(self.Pos:Get()))
    if self.s_SubClass.GibEmitters then
      for i, v in self.s_SubClass.GibEmitters, nil do
        self:BindFX("L5sparkslight", 0.5, v[1], nil, nil, nil, v[3])
        self:BindFX("Frankenstein_sparks", 0.6, v[1], nil, nil, nil, v[3])
      end
    end
  end
end

function CActor:EnableBulletTimeFire(mode)
  if not self.NoBTD_whenActordeath and not self.NoBTD_whenActordeathAnim and not self.IsBoss then
    if mode == 1 then
      AddAction({
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:1"
        },
        {
          "Customfade:200,40,30,3,50"
        },
        {
          "TLight:'FuryFire',PX, PY+3, PZ, 0.3, 0.3, 0.6, true, nil, nil, nil, 12, 3"
        },
        {
          "APFX:'Ai_BulletTime_Fire_FX',1,PX, PY+2, PZ"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {
          "Snd2D:'weapons/Necro_Weapons/PlayerDragon/dragon_flamer'..math.random(1,5)"
        },
        {
          "ComboCounter"
        },
        {
          "BurnInChance:60"
        },
        {"Wait:0.25"},
        {
          "CustomChain:'FlameChain',3"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_GrenadeWarp", 1, Vector:New(self.Pos:Get()))
      AddPFX("SkavenHoleblast", 1, Vector:New(self.Pos:Get()))
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          self:BindFX("Hellbound_cactor_flame", 0.3, v[1], nil, nil, nil, v[3])
        end
      end
    end
    if mode == 2 then
      AddAction({
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:1"
        },
        {
          "Customfade:200,40,30,3,50"
        },
        {
          "TLight:'Demon02',PX, PY+3, PZ, 0.3, 0.3, 0.6, true, nil, nil, nil, 12, 3"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {
          "Snd2D:'weapons/Necro_Weapons/PlayerDragon/dragon_flamer'..math.random(1,5)"
        },
        {
          "ComboCounter"
        },
        {
          "BurnInChance:60"
        },
        {"Wait:0.25"},
        {
          "CustomChain:'FlameChain',3"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_GrenadeWarp", 1, Vector:New(self.Pos:Get()))
      AddPFX("SkavenHoleblast", 1, Vector:New(self.Pos:Get()))
      if self.s_SubClass.GibEmitters then
        for i, v in self.s_SubClass.GibEmitters, nil do
          self:BindFX("Hellbound_cactor_flame", 0.3, v[1], nil, nil, nil, v[3])
        end
      end
      if not self.IsBoss and not self.NoReincarnation and self._AIBrain._onFloor then
        ENTITY.PO_Enable(self._Entity, false)
        local obj = GObjects:Add(TempObjName(), CloneTemplate("After_death_skeleton.CActor"))
        obj.Pos.X = self.Pos.X
        obj.Pos.Y = self.Pos.Y + 0.5
        obj.Pos.Z = self.Pos.Z
        obj.angle = self.angle
        obj._angleDest = self._angleDest
        obj:Apply()
        AddPFX("Ai_BulletTime_Fire_FX", 1, Vector:New(self.Pos:Get()))
        GObjects:ToKill(self)
      end
    end
    if mode == 3 then
      AddAction({
        {
          "BulletTime:1.1"
        },
        {
          "AddPlayerHP:1"
        },
        {
          "Customfade:30,40,200,3,130"
        },
        {
          "TLight:'PlasmaGrenade_Light',PX, PY+3, PZ, 0.3, 0.3, 0.6, true, nil, nil, nil, 12, 3"
        },
        {
          "APFX:'Ai_BulletTime_Plasma_FX',1,PX, PY+2, PZ"
        },
        {
          "EarthQuake:1,12,0.5,0.5"
        },
        {
          "Snd2D:'weapons/Necro_Weapons/PlayerDragon/dragon_flamer'..math.random(1,5)"
        },
        {
          "ComboCounter"
        },
        {
          "BurnInChance:60,true"
        }
      })
      Reload:Colorize(0)
      AddPFX("Ai_GrenadeWarp", 1, Vector:New(self.Pos:Get()))
      AddPFX("SkavenHoleblast", 1, Vector:New(self.Pos:Get()))
    end
  end
end

function CActor:EnableBulletTimeStake(x, y, z)
  if not self.NoBTD_whenActordeath and not self.NoBTD_whenActordeathAnim and not self.IsBoss then
    AddAction({
      {
        "BulletTime:1.1"
      },
      {
        "AddPlayerHP:1"
      },
      {
        "Customfade:30,150,30,3,40"
      },
      {
        "TLight:'Poison', PX, PY+3, PZ, 0.3, 0.3, 0.6, true, nil, nil, nil, 12, 3"
      },
      {
        "Snd2D:'specials/accents/accent_'..math.random(1,15)"
      },
      {
        "EarthQuake:1,12,0.5,0.5"
      },
      {
        "ComboCounter"
      }
    })
    Reload:Colorize(0)
    AddPFX("Ai_Hellbound_Green_FX", 1, Vector:New(self.Pos:Get()))
    AddPFX("hostspawn", 1, Vector:New(self.Pos:Get()))
    AddPFX("nuclesud_expl", 1, Vector:New(self.Pos:Get()))
    if self.s_SubClass.GibEmitters then
      for i, v in self.s_SubClass.GibEmitters, nil do
        self:BindFX("FX_cuthead", 0.25, v[1], nil, nil, nil, v[3])
      end
    end
    for i, v in Actors, nil do
      if not v._died and 0 < v.Health and not v._slowed then
        local a, b, c = ENTITY.GetWorldPosition(v._Entity)
        local dist = Dist3D(x, y, z, a, b, c)
        if dist < 8 then
          v.SlowMod = 0.5
          v:SlowObject(v, 0.5)
          v:Update()
          v:OnDamage(0, nil, AttackTypes.Stake)
          v.Health = v.Health * 0.3
        end
      end
    end
  end
end

function CActor:EnableBulletTimeDark()
  if not self.NoBTD_whenActordeath and not self.NoBTD_whenActordeathAnim and not self.IsBoss then
    AddAction({
      {
        "BulletTime:1.1"
      },
      {
        "AddPlayerHP:3"
      },
      {
        "Customfade:5,5,5,4,230"
      },
      {
        "TLight:'ExplosionLight', PX, PY+3, PZ, 0.3, 0.4, 0.5, true, nil, nil, nil, 12, 5"
      },
      {
        "APFX:'Ai_BulletTime_Dark_FX',1,PX, PY+2, PZ"
      },
      {
        "EarthQuake:1,12,0.5,0.5"
      },
      {
        "Snd2D:'C7L01_field_ambulance/hey'..math.random(1,14)"
      },
      {"Wait:0.25"},
      {
        "ComboCounter"
      },
      {
        "CustomChain:'DarkChain',6"
      },
      {
        "SkullAttack"
      },
      {"Wait:0.25"},
      {
        "SkullAttack"
      },
      {"Wait:0.5"},
      {
        "SkullAttack"
      }
    })
    Reload:Colorize(0)
    AddPFX("Ai_Dark_Matter_Boost_FX", 1, Vector:New(self.Pos:Get()))
    AddPFX("Ai_Dark_Matter_R_FX", 1, Vector:New(self.Pos:Get()))
  end
end

function CActor:SawBladeGib()
  if not self.NoSawBlood and not self.IsBoss and self.s_SubClass.GibEmitters then
    for i, v in self.s_SubClass.GibEmitters, nil do
      self:BindFX("coyote_smoke", 0.3, v[1], nil, nil, nil, v[3])
    end
  end
end

function CActor:SetAchievCounters(type)
  local profile = Game:GetProfile()
  if not PLAYER.FloorCheck(Player._Entity) then
    Game.NrOfJumpKill = Game.NrOfJumpKill + 1
  end
  if not PLAYER.FloorCheck(Player._Entity) and not profile.Achievement_Platinum_JumperKiller then
    profile.AchievCounter_JumpKills_Num = profile.AchievCounter_JumpKills_Num + 1
  end
  if (Player.HasQuad or Player.HasWeaponModifier or Player.HasPentagram) and not profile.Achievement_Platinum_Kills_With_Powerups then
    profile.AchievCounter_Kills_With_Powerups_Num = profile.AchievCounter_Kills_With_Powerups_Num + 1
  end
  if not profile.Achievement_DemolitionMan and type == AttackTypes.Explosion then
    profile.AchievCounter_DemolitionMan_Num = profile.AchievCounter_DemolitionMan_Num + 1
  end
  if not profile.Achievement_Double_SSG_Killer then
    if type == AttackTypes.Shotgun and Game.UpgradeShotgun == true then
      Game.DoubleSSGCounter = Game.DoubleSSGCounter + 1
    end
    if Game.DoubleSSGCounter >= 2 then
      Game.DoubleSSGCounter = 0
      profile.AchievCounter_Double_SSG_KillCount_Num = profile.AchievCounter_Double_SSG_KillCount_Num + 1
    end
  end
  if not profile.Achievement_MiniGun_Queue then
    if type == AttackTypes.MiniGun then
      Game.MNGCounter = Game.MNGCounter + 1
    end
    if Game.MNGCounter >= 5 then
      Game.MNGCounter = 0
      profile.AchievCounter_MiniGun_Queue_KillCount_Num = profile.AchievCounter_MiniGun_Queue_KillCount_Num + 1
    end
  end
  if not profile.Achievement_Powerfull_Rocket_Killer then
    if type == AttackTypes.Grenade or type == AttackTypes.PlasmaGrenade or type == AttackTypes.SoulGrenade or type == AttackTypes.Rocket or type == AttackTypes.GrenadeCombo then
      Game.GRCounter = Game.GRCounter + 1
    end
    if 5 <= Game.GRCounter then
      Game.GRCounter = 0
      profile.AchievCounter_Powerfull_Rocket_Killer_Num = profile.AchievCounter_Powerfull_Rocket_Killer_Num + 1
    end
  end
  if not profile.Achievement_Kills_With_Painkiller and (type == AttackTypes.Painkiller or type == AttackTypes.PainkillerRotor or type == AttackTypes.PainkillerRay) then
    profile.AchievCounter_Painkiller_KillCount_Num = profile.AchievCounter_Painkiller_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Explosives and (type == AttackTypes.Grenade or type == AttackTypes.GrenadeCombo or type == AttackTypes.SoulGrenade or type == AttackTypes.Rocket) then
    profile.AchievCounter_Explosives_KillCount_Num = profile.AchievCounter_Explosives_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_HellGun and (type == AttackTypes.Plasma or type == AttackTypes.PlasmaGrenade or type == AttackTypes.PlasmaFire) then
    profile.AchievCounter_HellGun_KillCount_Num = profile.AchievCounter_HellGun_KillCount_Num + 1
  end
  if not profile.Achievement_Fire_and_Ice and self._frozen and (type == AttackTypes.Fire or type == AttackTypes.FlameThrower) then
    profile.AchievCounter_Fire_and_Ice_Num = profile.AchievCounter_Fire_and_Ice_Num + 1
  end
  if not profile.Achievement_Kills_With_RailGun and type == AttackTypes.Railgun then
    profile.AchievCounter_RailGun_KillCount_Num = profile.AchievCounter_RailGun_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Devastator and type == AttackTypes.ExplosiveShells then
    profile.AchievCounter_Devastator_KillCount_Num = profile.AchievCounter_Devastator_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_HeaterBombs and type == AttackTypes.HeaterBomb then
    profile.AchievCounter_HeaterBombs_KillCount_Num = profile.AchievCounter_HeaterBombs_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Electromagnetic and type == AttackTypes.Electromagnetic then
    profile.AchievCounter_Electromagnetic_KillCount_Num = profile.AchievCounter_Electromagnetic_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_BoltGun and type == AttackTypes.BoltStick then
    profile.AchievCounter_BoltGun_KillCount_Num = profile.AchievCounter_BoltGun_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_FlameThrower and type == AttackTypes.FlameThrower then
    profile.AchievCounter_FlameThrower_KillCount_Num = profile.AchievCounter_FlameThrower_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Rifle and type == AttackTypes.Rifle then
    profile.AchievCounter_Rifle_KillCount_Num = profile.AchievCounter_Rifle_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Electro and type == AttackTypes.Electro then
    profile.AchievCounter_Electro_KillCount_Num = profile.AchievCounter_Electro_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Shurikens and type == AttackTypes.Shuriken then
    profile.AchievCounter_Shurikens_KillCount_Num = profile.AchievCounter_Shurikens_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_TrapMine and type == AttackTypes.TrapMine then
    profile.AchievCounter_TrapMine_KillCount_Num = profile.AchievCounter_TrapMine_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Minigun and type == AttackTypes.MiniGun then
    profile.AchievCounter_Minigun_KillCount_Num = profile.AchievCounter_Minigun_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_SoulGrenade and type == AttackTypes.SoulGrenade then
    profile.AchievCounter_SoulGrenade_KillCount_Num = profile.AchievCounter_SoulGrenade_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Stakes and type == AttackTypes.Stake then
    profile.AchievCounter_Stakes_KillCount_Num = profile.AchievCounter_Stakes_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_StakeGunCombo and type == AttackTypes.GrenadeCombo then
    profile.AchievCounter_StakeGunCombo_KillCount_Num = profile.AchievCounter_StakeGunCombo_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_Shotgun and type == AttackTypes.Shotgun then
    profile.AchievCounter_Shotgun_KillCount_Num = profile.AchievCounter_Shotgun_KillCount_Num + 1
  end
  if not profile.Achievement_Kills_With_SSG and type == AttackTypes.Shotgun and Game.UpgradeShotgun == true then
    profile.AchievCounter_SSG_KillCount_Num = profile.AchievCounter_SSG_KillCount_Num + 1
  end
  if not profile.Achievement_Seven_Legions_Of_Demons then
    profile.AchievCounter_Seven_Legions_Of_Demons_Num = profile.AchievCounter_Seven_Legions_Of_Demons_Num + 1
  end
  if self.Model == "voodoo" and type == AttackTypes.BulletTimeCombo and not profile.Achievement_Kill_VooDoo_Whis_Any_Artifact then
    profile.Check_when_you_Kill_VooDoo_Whis_Any_Artifact = true
  end
  if self.Model == "leper_Monk" and not IsExplosionAttackType(type) and self._BodyPartsDestroyed[BodyParts.Head] and not profile.Achievement_LeperMonk_Headshot_Kill then
    profile.AchievCounter_LeperMonk_Headshots_Num = profile.AchievCounter_LeperMonk_Headshots_Num + 1
  end
  if self.Model == "cyclop" and not IsExplosionAttackType(type) and self._BodyPartsDestroyed[BodyParts.Head] and not profile.Achievement_Cyclop_Headshot_Kill then
    profile.Check_Cyclop_Headshot = true
  end
  if not profile.Achievement_Kill_BD then
    if self.Model == "BlackDemon" then
      profile.Check_when_you_kill_Black_Demon = true
    elseif self.Model == "HellKing" then
      profile.Check_when_you_kill_HellKing = true
    elseif self.Model == "TemplarBoss" then
      profile.Check_when_you_kill_TemplarBoss = true
    elseif self.Model == "WhiteDemon" then
      profile.Check_when_you_kill_WhiteDemon = true
    elseif self.Model == "gladiator4" then
      profile.Check_when_you_kill_Gladiator = true
    end
  end
  if self.Model == "vamp_cat" and type ~= AttackTypes.OutOfLevel and not profile.Check_when_you_Kill_VampMasta then
    profile.Check_when_you_Kill_VampMasta = true
  end
end
