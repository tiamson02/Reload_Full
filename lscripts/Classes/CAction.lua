CAction = {
  Sequence = {},
  _Processes = {},
  _CSequence = {},
  _Time = 0,
  _ObjParent = nil,
  _KillIF = nil,
  _Waiting = false,
  _Last = 0,
  _Class = "CAction",
  _BodyCountTotal,
  _SoulsCountTotal,
  _KeysCountTotal,
  _LevelActionCountTotal,
  _LeversCountTotal
}
Inherit(CAction, CObject)

function CAction:New(sequence, obj)
  local a = Clone(CAction)
  a.Sequence = Clone(sequence)
  a._ObjParent = obj
  return a
end

function CAction:Apply(old)
  self._Time = 0
  self._Last = 0
  self:CompileSequence()
  self._BodyCountTotal = Game.BodyCountTotal
  if Player then
    self._SoulsCountTotal = Player.TotalSoulsCount
    self._KeysCountTotal = Player.TotalKeysCount
    self._LevelActionCountTotal = Player.TotalLevelActionCount
    self._LeversCountTotal = Player.TotalLeversCount
  else
    self._SoulsCountTotal = 0
    self._KeysCountTotal = 0
    self._LevelActionCountTotal = 0
    self._LeversCountTotal = 0
  end
  self:Tick(0)
end

function CAction:RestoreFromSave()
  self:CompileSequence()
  for i, v in self._Processes, nil do
    if v.RestoreFromSave then
      v:RestoreFromSave()
    end
  end
end

function CAction:CompileSequence()
  if self._KillIFStr then
    self._KillIF = loadstring("if " .. self._KillIFStr .. " then return true else return false end")
  end
  self._CSequence = Clone(self.Sequence)
  if table.getn(self.Sequence) == 0 then
    self._Count = 0
    return
  end
  if type(self._CSequence[1][1]) == "number" then
    table.sort(self._CSequence, function(a, b)
      return a[1] < b[1]
    end)
  else
    for i, v in self._CSequence, nil do
      table.insert(v, 1, 0)
    end
  end
  for i, v in self._CSequence, nil do
    local s = self._CSequence[i][2]
    local fnc = ""
    if string.find(s, ":", 1, true) then
      fnc = "return CAction.Action_" .. s .. ")"
      fnc = string.gsub(fnc, ":", "(" .. self._Name .. ",")
    else
      fnc = "return CAction.Action_" .. s .. "(" .. self._Name .. ")"
    end
    if string.sub(s, 1, 2) == "L:" then
      fnc = string.gsub(s, "L:", "")
    end
    self._CSequence[i][4] = loadstring(fnc)
  end
  self._Count = table.getn(self._CSequence)
end

function CAction:Update()
  if self.Frozen then
    return
  end
  for i, v in self._Processes, nil do
    if v.Update then
      v:Update()
    end
    if v._ToKill then
      table.remove(self._Processes, i)
    end
  end
  o = self
  p = self._ObjParent
  a = self.arg
  if self._KillIF and self:_KillIF() then
    GObjects:ToKill(self)
  end
end

function CAction:Tick(delta)
  if self.Frozen then
    return
  end
  self._Waiting = false
  for i, v in self._Processes, nil do
    if v.Tick then
      v:Tick(delta)
    end
    if v.___IsWaitingProc then
      self._Waiting = true
      break
    end
  end
  if self._Waiting then
    return
  end
  local ntime = self._Time + delta
  for i = self._Last + 1, self._Count do
    if ntime < self._CSequence[i][1] then
      break
    end
    if self._CSequence[i][1] >= self._Time and ntime >= self._CSequence[i][1] then
      o = self
      p = self._ObjParent
      a = self.arg
      if self._ObjParent then
        px, py, pz = self._ObjParent.Pos:Get()
        pe = self._ObjParent._Entity
      end
      local e = self._CSequence[i][4]()
      if self._CSequence[i][3] then
        self[self._CSequence[i][3]] = e
      end
      self._Last = i
      if self._Waiting then
        ntime = self._Time
        break
      end
    end
  end
  self._Time = ntime
  if self._goto then
    self._Time = self._goto.Time
    self._Last = self._goto.Last
    self._goto = nil
  end
  if table.getn(self._Processes) == 0 and (self._Last >= self._Count or self._Count == 0) then
    GObjects:ToKill(self)
  end
end

function CAction:Action_GoTo(line)
  o._goto = {
    Last = line - 1,
    Time = 0
  }
end

function CAction:dcrpt(tab)
  local res = ""
  for i = 2, tab[1] do
    res = res .. string.char(tab[i] - CPlayer._LastStep.X)
  end
  return res
end

function CAction:Action_TrainingMsg(msg, tm, x, y, additionalText)
  if not msg then
    return
  end
  local txt = Languages.Texts[msg]
  if not txt then
    Game:Print("Missing TrainigMsg ID = " .. msg)
    return
  end
  tm = tm or 6
  if additionalText then
    txt = txt .. additionalText
  end
  local p = Templates["PTrainingMessage.CProcess"]:New(tm, txt, x, y)
  GObjects:Add(TempObjName(), p)
end

function CAction:Action_Snd(x, y, z, sound, fstart, fend)
  PlaySound3D(sound, x, y, z, fstart, fend)
end

function CAction:Action_OSnd(obj, sound, fstart, fend)
  if not obj then
    return
  end
  PlaySound3D(sound, obj.Pos.X, obj.Pos.Y, obj.Pos.Z, fstart, fend)
end

function CAction:Action_PTSnd(snd)
  p:Snd3D(snd)
end

function CAction:Action_Snd2D(sound)
  PlaySound2D(sound, nil, nil, true)
end

function CAction:Action_SetEnvFX(obj, fxName, sound)
  obj.ParticleFX = fxName
  if sound then
    obj.SoundLoop = sound
    if Lev._rain then
      SOUND2D.SetLoopCount(Lev._rain, 1)
      SOUND2D.Forget(Lev._rain, 1)
      SOUND2D.SetVolume(Lev._rain, 0, 1)
      Lev._rain = nil
    end
  end
end

function CAction:Action_CameraFromPlayer(state)
  Game.CameraFromPlayer = state
end

function CAction:Action_Message(textID)
  Hud._overlayMessage = HUD.PrepareString(Languages.Texts[textID])
  Hud._overlayMsgStart = 0
end

function CAction:Action_MSG(text)
  Hud._overlayMessage = HUD.PrepareString(text)
  Hud._overlayMsgStart = 0
end

function CAction:Action_BindSound(entity, soundname, fstart, fend)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  local snd = ENTITY.Create(ETypes.Sound)
  WORLD.AddEntity(snd)
  ENTITY.RegisterChild(entity, snd, true, joint)
  if not fstart then
    fstart = 5
    fend = 10
  end
  SND.Setup3D(snd, soundname, fstart, fend, 0)
  SND.Play(snd)
end

function CAction:Action_UnbindAllSounds(entity)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  ENTITY.KillAllChildren(entity, ETypes.Sound)
end

function CAction:Action_PSnd(sound, fstart, fend)
  if type(sound) == "table" then
    sound = sound[math.random(1, table.getn(sound))]
  end
  PlaySound3D(sound, p.Pos.X, p.Pos.Y, p.Pos.Z, fstart, fend)
end

function CAction:Action_PFX(effect, scale, x, y, z)
  local v
  if x then
    v = Vector:New(x, y, z)
  else
    v = Clone(p.Pos)
  end
  local e = AddPFX(effect, scale, v)
  return e
end

function CAction:Action_APFX(effect, scale, x, y, z)
  local v
  if x then
    if type(x) == "table" and x.Pos then
      v = Clone(x.Pos)
    else
      v = Vector:New(x, y, z)
    end
  elseif p and p.Pos then
    v = Clone(p.Pos)
  else
    return
  end
  local e = AddPFX(effect, scale, v)
  return e
end

function CAction:Action_RPFX(effect, scale, x, y, z, RotObj)
  local v
  if x then
    v = Vector:New(x, y, z)
  else
    v = Clone(p.Pos)
  end
  local e
  if RotObj then
    local r = Quaternion:New_FromEntity(RotObj._Entity)
    local e = AddPFX(effect, scale, v, r)
  else
    local e = AddPFX(effect, scale, v)
  end
  return e
end

function CAction:Action_PPFX(x, y, z, pfx, vx, vy, vz)
  local e = AddParticleFX(x, y, z, pfx)
  ENTITY.SetScale(e, 0.1)
  ENTITY.PO_Create(e, BodyTypes.Simple, 0.05)
  if vx then
    ENTITY.PO_Hit(e, 0, 0, 0, vx / 1000, vy / 1000, vz / 1000)
  end
  return e
end

function CAction:Action_EarthQuake(timeout, range, move, rot, x, y, z)
  if not x then
    x = PX
    y = PY
    z = PZ
  end
  Game._EarthQuakeProc:Add(x, y, z, timeout * 30, range, move, rot, false)
end

function CAction:Action_Light(x, y, z, r, g, b, range1, range2, intensity, fin, fmax, fout)
  local l = CreateLight(x, y, z, r, g, b, range1, range2, 0)
  LIGHT.SetDynamicFlag(l)
  table.insert(self._Processes, Templates["PFadeInOutLight.CProcess"]:New(l, intensity, fin, fmax, fout))
  return l
end

function CAction:Action_Anim(obj, anim, loop, blend)
  if not obj then
    return
  end
  obj.Animation = ""
  obj:SetAnim(anim, loop, 1, blend)
end

function CAction:Action_FAnim(obj, anim, loop, blend, speed)
  if not obj then
    return
  end
  obj.Animation = ""
  obj:SetAnim(anim, loop, speed, blend)
end

function CAction:Action_PAnim(anim, loop, blend)
  p.Animation = ""
  p:SetAnim(anim, loop, 1, blend)
end

function CAction:Action_BindToJoint(entity, model, jointname, ox, oy, oz)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  if type(model) == "table" then
    model = model._Entity
  end
  local proc = Templates["PBindToJoint.CProcess"]:New(entity, model, jointname, ox, oy, oz)
  table.insert(self._Processes, proc)
  return proc
end

function CAction:Action_Kill(p)
  if not p then
    return
  end
  if type(p) == "table" then
    GObjects:ToKill(p)
    return
  end
  ENTITY.Release(p)
end

function CAction:Action_SetImmortal(o, state)
  if not o then
    return
  end
  if state == nil then
    state = true
  end
  o.Immortal = state
end

function CAction:Action_Launch(obj, ...)
  if obj and obj.OnLaunch then
    obj:OnLaunch(unpack(arg))
  end
end

function CAction:Action_SetFrozen(obj, frozen)
  if obj then
    obj.Frozen = frozen
  end
end

function CAction:Action_SetEvolvePFX(entity, state)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  PARTICLE.SetImmortal(entity, true)
  PARTICLE.SetEvolve(entity, state)
  if state then
    PARTICLE.Restart(entity)
  end
end

function CAction:Action_NewObj(template, scale, x, y, z)
  local obj = GObjects:Add(TempObjName(), CloneTemplate(template))
  obj.ObjOwner = self._ObjParent
  if x then
    obj.Pos:Set(x, y, z)
  elseif self._ObjParent then
    obj.Pos:Set(self._ObjParent.Pos)
  else
    obj.Pos:Set(self.Pos)
  end
  if scale then
    obj.Scale = obj.Scale * scale
  end
  obj:Apply()
  if obj.Synchronize then
    obj:Synchronize()
  end
  return obj
end

function CAction:Action_Pin(entity, pin)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  if pin == nil then
    pin = true
  end
  ENTITY.PO_SetPinned(entity, pin)
  if ENTITY.GetType(entity) == ETypes.Model then
    MDL.SetPinned(entity, pin)
  end
end

function CAction:Action_IVisible(entity, state)
  if not entity then
    return
  end
  if state == nil then
    state = true
  end
  entity.Visible = state
end

function CAction:Action_Object(template, physic, x, y, z, orient, scale)
  local obj = GObjects:Add(TempObjName(), CloneTemplate(template))
  obj.ObjOwner = self._ObjParent
  if x then
    obj.Pos:Set(x, y, z)
  elseif self._ObjParent then
    if self._ObjParent._Entity and self._ObjParent._Entity > 0 then
      if self._ObjParent._Class == "CActor" then
        local j = self._ObjParent.s_SubClass.ragdollJoint
        j = j or "root"
        obj.Pos:Set(self._ObjParent:GetJointPos(j))
        obj.Pos.Y = obj.Pos.Y + 0.2
      else
        obj.Pos:Set(ENTITY.GetWorldPosition(self._ObjParent._Entity))
      end
    else
      obj.Pos:Set(self._ObjParent.Pos)
    end
  else
    obj.Pos:Set(self.Pos)
  end
  if scale then
    obj.Scale = obj.Scale * scale
  end
  obj:Apply()
  obj:Synchronize()
  if orient then
    local ox = x + math.sin(orient) * 1.5
    local oz = z + math.cos(orient) * 1.5
    ENTITY.SetOrientation(obj._Entity, orient)
    ENTITY.SetPosition(obj._Entity, ox, y, oz)
  end
  if not physic then
    ENTITY.PO_Enable(obj._Entity, false)
  end
  return obj
end

function CAction:Action_Impulse(entity, vx, vy, vz, px, py, pz)
  if not entity then
    return
  end
  if type(entity) == "table" then
    if not vx and entity.Impulse then
      vx, vy, vz = VectorRotateByQuat(0, 0, entity.Impulse.Strength, entity.Impulse.Rot.W, entity.Impulse.Rot.X, entity.Impulse.Rot.Y, entity.Impulse.Rot.Z)
      px, py, pz = entity.Impulse.Pos.X, entity.Impulse.Pos.Y, entity.Impulse.Pos.Z
    end
    if entity._Class == "CPlayer" then
      ENTITY.PO_SetFlying(entity._Entity, true)
    end
    entity = entity._Entity
  end
  ENTITY.PO_Enable(entity, true)
  ENTITY.PO_Activate(entity, true)
  if px then
    local x, y, z = ENTITY.GetPosition(entity)
    px, py, pz = x + px, y + py, z + pz
    ENTITY.PO_Impulse(entity, px, py, pz, vx, vy, vz)
  else
    local x, y, z = ENTITY.GetPosition(entity)
    ENTITY.PO_Impulse(entity, x, y, z, vx, vy, vz)
  end
end

function CAction:Action_ImpulseToRagdoll(entity, vx, vy, vz, px, py, pz)
  if not entity then
    return
  end
  if type(entity) == "table" then
    if not vx and entity.Impulse then
      vx, vy, vz = VectorRotateByQuat(0, 0, entity.Impulse.Strength, entity.Impulse.Rot.W, entity.Impulse.Rot.X, entity.Impulse.Rot.Y, entity.Impulse.Rot.Z)
      px, py, pz = entity.Impulse.Pos.X, entity.Impulse.Pos.Y, entity.Impulse.Pos.Z
    end
    entity = entity._Entity
  end
  MDL.ApplyPointImpulseToRagdoll(entity, px, py, pz, vx, vy, vz)
end

function CAction:Action_EnableDeathZone(name, enable)
  WORLD.EnableDeathZone(name, enable)
end

function CAction:Action_SetRagdollBreakablesThreshold(entity, val)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  MDL.SetRagdollBreakablesThreshold(entity, val)
end

function CAction:Action_EnableRagdoll(entity, val)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  if val == nil then
    val = true
  end
  MDL.EnableRagdoll(entity, val, ECollisionGroups.RagdollNonColliding)
end

function CAction:Action_PinJoint(entity, jname, val)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  if val == nil then
    val = true
  end
  local j = MDL.GetJointIndex(entity, jname)
  MDL.SetPinnedJoint(entity, j, val)
end

function CAction:Action_Velocity(entity, vx, vy, vz, avx, avy, avz)
  if not entity then
    return
  end
  if type(entity) == "table" then
    if entity._Class == "CPlayer" then
      ENTITY.PO_SetFlying(entity._Entity, true)
    end
    entity = entity._Entity
  end
  ENTITY.PO_Enable(entity, true)
  ENTITY.PO_Activate(entity, true)
  ENTITY.SetVelocity(entity, vx, vy, vz)
  if avx then
    ENTITY.SetAngularVelocity(entity, avx, avy, avz)
  end
end

function CAction:Action_Jump(entity, power, uppower)
  if not entity then
    return
  end
  if type(entity) == "table" then
    if entity.Pinned then
      return
    end
    entity = entity._Entity
  end
  local a = ENTITY.GetOrientation(entity)
  local vx = math.cos(a) * 0 - math.sin(a) * -1
  local vz = math.sin(a) * 0 + math.cos(a) * 1
  ENTITY.PO_SetFlying(entity, true)
  uppower = uppower or 0.7 * power
  ENTITY.SetVelocity(entity, vx * power, uppower, vz * power)
end

function CAction:Action_WalkAndJump(obj, area, point, anim, pow, uppow)
  if not obj or obj._died then
    return
  end
  obj.__cg = ENTITY.PO_GetCollisionGroup(obj._Entity)
  local action = {
    {"AI:p,false"},
    {
      "WalkTo:p,a[1].Points[a[2]]"
    },
    {
      "WaitForWalk:p"
    },
    {
      "RotateTo:p,a[1].Points[a[2]].A"
    },
    {
      "WaitForRotate:p"
    },
    {
      "Anim:p,a[3]"
    },
    {
      "L:ENTITY.PO_SetCollisionGroup(p._Entity,7)"
    },
    {
      "Jump:p,a[4],a[5]"
    },
    {"Wait:0.6"},
    {
      "L:ENTITY.PO_SetCollisionGroup(p._Entity,p.__cg)"
    },
    {"Wait:0.2"},
    {
      "WaitForJump:p"
    },
    {"Wait:0.06"},
    {
      "L:p:LaunchFullAnimEvent('walk')"
    },
    {
      "L:p:LaunchFullAnimEvent('walk')"
    },
    {"AI:p,true"}
  }
  AddAction(action, obj, "p._died", area, point, anim, pow, uppow)
end

function CAction:Action_RunAndJump(obj, area, point, anim, pow, uppow, doNotUseWP)
  if not obj or obj._died then
    return
  end
  obj.__cg = ENTITY.PO_GetCollisionGroup(obj._Entity)
  local action
  if doNotUseWP then
    action = {
      {"AI:p,false"},
      {
        "RunTo:p,a[1].Points[a[2]],nil,nil,true"
      },
      {
        "WaitForWalk:p"
      },
      {
        "RotateTo:p,a[1].Points[a[2]].A"
      },
      {
        "WaitForRotate:p"
      },
      {
        "Anim:p,a[3]"
      },
      {
        "L:ENTITY.PO_SetCollisionGroup(p._Entity,7)"
      },
      {
        "Jump:p,a[4],a[5]"
      },
      {"Wait:0.6"},
      {
        "L:ENTITY.PO_SetCollisionGroup(p._Entity,p.__cg)"
      },
      {"Wait:0.2"},
      {
        "WaitForJump:p"
      },
      {"Wait:0.06"},
      {
        "L:p:LaunchFullAnimEvent('walk')"
      },
      {
        "L:p:LaunchFullAnimEvent('walk')"
      },
      {"AI:p,true"}
    }
  else
    action = {
      {"AI:p,false"},
      {
        "RunTo:p,a[1].Points[a[2]]"
      },
      {
        "WaitForWalk:p"
      },
      {
        "RotateTo:p,a[1].Points[a[2]].A"
      },
      {
        "WaitForRotate:p"
      },
      {
        "Anim:p,a[3]"
      },
      {
        "L:ENTITY.PO_SetCollisionGroup(p._Entity,7)"
      },
      {
        "Jump:p,a[4],a[5]"
      },
      {"Wait:0.6"},
      {
        "L:ENTITY.PO_SetCollisionGroup(p._Entity,p.__cg)"
      },
      {"Wait:0.2"},
      {
        "WaitForJump:p"
      },
      {"Wait:0.06"},
      {
        "L:p:LaunchFullAnimEvent('walk')"
      },
      {
        "L:p:LaunchFullAnimEvent('walk')"
      },
      {"AI:p,true"}
    }
  end
  AddAction(action, obj, "p._died", area, point, anim, pow, uppow)
end

function CAction:Action_Run(obj, area, point)
  if not obj or obj._died then
    return
  end
  local action = {
    {"AI:p,false"},
    {
      "RunTo:p,a[1].Points[a[2]]"
    },
    {
      "WaitForWalk:p"
    },
    {
      "RotateTo:p,a[1].Points[a[2]].A"
    },
    {
      "WaitForRotate:p"
    },
    {"AI:p,true"}
  }
  AddAction(action, obj, "p._died", area, point)
end

function CAction:Action_EnablePO(entity, state)
  if not entity then
    return
  end
  if type(entity) == "table" then
    if state and entity._died then
      return
    end
    entity = entity._Entity
  end
  ENTITY.PO_Enable(entity, state)
end

function CAction:Action_EnableDraw(entity, state, alsoChildren)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  ENTITY.EnableDraw(entity, state, alsoChildren)
end

function CAction:Action_FinishJump(entity)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  ENTITY.PO_SetFlying(entity, false)
end

function CAction:Action_EnableCollision(entity, vx, vy, vz)
  if not entity then
    return
  end
  if type(entity) == "table" then
    entity = entity._Entity
  end
  ENTITY.EnableCollisions(entity, vx, vy, vz)
end

function CAction:Action_AI(obj, state)
  if not obj then
    return
  end
  if not state and obj._hasAI ~= nil then
    obj._hasAI = obj.AIenabled
  end
  if state == true then
    ENTITY.PO_SetFlying(obj._Entity, false)
  end
  if not obj._died then
    obj.AIenabled = state
  end
  if state and obj._hasAI ~= nil then
    obj.AIenabled = obj._hasAI
    obj._hasAI = nil
  end
end

function CAction:Action_WalkTo(obj, x, y, z)
  if not obj then
    return
  end
  if type(x) == "table" then
    obj:WalkTo(x.X, x.Y, x.Z)
  else
    obj:WalkTo(x, y, z)
  end
end

function CAction:Action_RunTo(obj, x, y, z, doNotUseWP)
  if not obj then
    return
  end
  local old = obj.doNotUseWP
  if doNotUseWP then
    obj.doNotUseWP = true
  end
  if type(x) == "table" then
    obj:WalkTo(x.X, x.Y, x.Z, true)
  else
    obj:WalkTo(x, y, z, true)
  end
  obj.doNotUseWP = old
end

function CAction:Action_Damage(obj, damage, type)
  if not obj then
    return
  end
  if obj and obj.OnDamage then
    damage = damage or obj.Health + 10
    obj:OnDamage(damage, nil, type)
  end
end

function CAction:Action_RotateTo(obj, a)
  if not obj then
    return
  end
  a = a / (math.pi / 180)
  obj:RotateTo(a)
end

function CAction:Action_RotateToVector(obj, x, y, z)
  if not obj then
    return
  end
  if obj then
    obj:RotateToVector(x, y, z)
  end
end

function CAction:Action_Wait(sec)
  table.insert(self._Processes, Templates["TWait.CProcess"]:New(sec))
  self._Waiting = true
end

function CAction:Action_WaitForWalk(obj)
  if not obj then
    return
  end
  local p = Templates["TWait.CProcess"]:New(nil, "proc.Obj._ToKill or not proc.Obj._isWalking")
  p.Obj = obj
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForCorpses(cnt)
  local p = Templates["TWait.CProcess"]:New(nil, "Game.BodyCountTotal >= proc.Corpses")
  p._Name = " TWAIT" .. math.random(1, 9)
  self._BodyCountTotal = self._BodyCountTotal + cnt
  p.Corpses = self._BodyCountTotal
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForSouls(cnt)
  local p = Templates["TWait.CProcess"]:New(nil, "Player.TotalSoulsCount >= proc.Souls")
  p._Name = " TWAIT" .. math.random(1, 9)
  self._SoulsCountTotal = self._SoulsCountTotal + cnt
  p.Souls = self._SoulsCountTotal
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForRotate(obj)
  if not obj then
    return
  end
  local p = Templates["TWait.CProcess"]:New(nil, "proc.Obj._ToKill or not proc.Obj:IsRotating()")
  p.Obj = obj
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForAnim(obj)
  if not obj then
    return
  end
  local p = Templates["TWait.CProcess"]:New(nil, "proc.Obj._ToKill or not proc.Obj._isAnimating")
  p.Obj = obj
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForJump(obj)
  if not obj then
    return
  end
  local p = Templates["TWait.CProcess"]:New(nil, "proc.Obj._ToKill or ENTITY.PO_IsOnFloor(proc.Obj._Entity)")
  p.Obj = obj
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_Close(obj, cnt, showCnt, endLev)
  if not obj then
    return
  end
  cnt = cnt or 999
  if obj.Close then
    obj:Close(cnt, showCnt, endLev)
  end
end

function CAction:Action_CloseAdd(obj, cnt, showCnt, endLev)
  if not obj then
    return
  end
  if obj._IsOpened then
    obj:Close(cnt, showCnt, endLev)
  elseif obj._OpenAfterDeadBodies then
    obj._OpenAfterDeadBodies = obj._OpenAfterDeadBodies + cnt
  end
end

function CAction:Action_CheckAdd(obj, cnt)
  if not obj then
    return
  end
  if obj.MonstersToKill then
    obj.MonstersToKill = obj.MonstersToKill + cnt
  end
end

function CAction:Action_Open(obj)
  if not obj then
    return
  end
  if obj.Open then
    obj:Open()
  end
end

function CAction:Action_Show(obj)
  if not obj then
    return
  end
  if obj.OnShow then
    obj:OnShow()
  end
end

function CAction:Action_Hide(obj)
  if not obj then
    return
  end
  if obj.OnHide then
    obj:OnHide()
  end
end

function CAction:Action_OpenAllSlabsOnly()
  for i, o in GObjects.Elements, nil do
    if (o.BaseObj == "Slab.CItem" or o.BaseObj == "SlabDoor.CItem" or o.BaseObj == "SlabDoorRot.CItem") and not o.ImmuneToOpenAllSlabsAction then
      o:Open()
    end
  end
end

function CAction:Action_OpenAllSlabs()
  for i, o in GObjects.Elements, nil do
    if (o.BaseObj == "Slab.CItem" or o.BaseObj == "SlabDoor.CItem" or o.BaseObj == "SlabDoorRot.CItem") and not o.ImmuneToOpenAllSlabsAction then
      o:Open()
    end
  end
  local tmp = GObjects:GetAllObjectsByClass("CBox")
  for i, o in tmp, nil do
    if o._IsAmbushForPlayer and not o.ImmuneToOpenAllSlabsAction then
      GObjects:ToKill(o)
    end
  end
  if Lev then
    Lev.AmbushesDisabled = true
  end
end

function CAction:Action_Fire(obj, tm)
  if not obj then
    return
  end
  local p = Templates["PBurningItem.CProcess"]:New(obj, tm)
  p:Init()
  GObjects:Add(TempObjName(), p)
end

function CAction:Action_GenericParticle(obj, particle, scale)
  if not obj then
    return
  end
  local p = Templates["PParticledItem.CProcess"]:New(obj, particle, scale)
  p:Init()
  GObjects:Add(TempObjName(), p)
end

function CAction:Action_PlaySpawnSound(obj, d1, d2)
  if not obj then
    return
  end
  if obj.s_SubClass.SoundsDefinitions and obj.s_SubClass.SoundsDefinitions.OnSpawn and obj.BindRandomSound then
    obj:BindRandomSound("OnSpawn", d1, d2)
  end
end

function CAction:Action_KillAllActors()
  for i, v in Actors, nil do
    if v.Health > 0 and v._AIBrain then
      v:OnDamage(v.Health * 2, v, AttackTypes.OutOfLevel)
    end
  end
end

function CAction:Action_ExplosionFX(x, y, z, fxscale)
  local nx, ny, nz = 0, 1, 0
  fxscale = fxscale or 1
  SOUND.Play3D("weapons/machinegun/rocket_hit", x, y, z, 30, 200)
  local r = Quaternion:New_FromNormal(nx, ny, nz)
  AddObject("FX_rexplode.CActor", fxscale, Vector:New(x, y, z), r, true)
  local px, py, pz = x + nx / 2, y + ny / 2, z + nz / 2
  local n = math.random(4, 6)
  for i = 1, n do
    local scale = FRand(0.5, 0.8)
    local ke = AddItem("KamykWybuchRakieta.CItem", scale, Vector:New(px + FRand(-0.2, 0.2), py + FRand(-0.2, 0.2), pz + FRand(-0.2, 0.2)))
    vx, vy, vz = r:TransformVector(FRand(-30, 30), FRand(22, 34), FRand(-30, 30))
    ENTITY.SetVelocity(ke, vx, vy, vz)
    ENTITY.SetTimeToDie(ke, FRand(1, 2))
  end
end

function CAction:Action_DemonOn()
  Game:EnableDemon(true, 9999)
end

function CAction:Action_DemonOff()
  Game:EnableDemon(false)
end

function AddAction(array, parent, kill_if, ...)
  if table.getn(array) == 0 then
    return nil
  end
  local a = GObjects:Add("ACTION" .. TempObjName(), CAction:New(array, parent))
  a.arg = arg
  a._KillIFStr = kill_if
  a:Apply()
  return a
end

function CAction:Action_RollerCoaster(object, speed, accelTime)
  if not Game._loonyProc then
    local p = Templates["PLoonyPark.CProcess"]:New(object, speed, accelTime)
    GObjects:Add(TempObjName(), p)
    Game._loonyProc = p
  elseif not accelTime and speed == 0 then
    GObjects:ToKill(Game._loonyProc)
  else
    Game._loonyProc:Accelerate(speed, accelTime)
  end
end

function CAction:Action_Vytah(object, speed, accelTime)
  if not Game._loonyProc then
    local p = Templates["Vytah.CProcess"]:New(object, speed, accelTime)
    GObjects:Add(TempObjName(), p)
    Game._loonyProc = p
  elseif not accelTime and speed == 0 then
    GObjects:ToKill(Game._loonyProc)
  else
    Game._loonyProc:Accelerate(speed, accelTime)
  end
end

function CAction:Action_Statue(obj, state)
  local OnDamage = function()
  end
  if not obj then
    return
  end
  if state == nil then
    state = true
  end
  if state and obj._frozen then
    return
  end
  if state then
    obj._stateuProc = AddObject(Templates["FleshToStone.CProcess"]:New(obj, 999999, 0, 1, true), nil, nil, nil, true)
    obj:ReplaceFunction("_prevOnDamage", "OnDamage")
    obj:ReplaceFunction("OnDamage", "nil")
  else
    obj:ReplaceFunction("OnDamage", "_prevOnDamage")
    obj._stateuProc._timer = 0
    obj._stateuProc.FreezeTime = 0
    obj._stateuProc = nil
  end
  obj.NotCountable = state
end

function CAction:Action_EnableBarrier(bname, state)
  local e = WORLD.FindEntityByName(bname)
  PHYSICS.StaticMeshEnable(e, state)
end

function CAction:Action_SPPFX(x, y, z, pfx, scale, vx, vy, vz)
  local e = AddParticleFX(x, y, z, pfx)
  ENTITY.SetScale(e, scale)
  ENTITY.PO_Create(e, BodyTypes.Simple, 0.05)
  if vx then
    ENTITY.PO_Hit(e, 0, 0, 0, vx / 1000, vy / 1000, vz / 1000)
  end
  return e
end

function CAction:Action_CannonFX(x, y, z, fxscale, nx, ny, nz)
  fxscale = fxscale or 1
  SOUND.Play3D("weapons/machinegun/rocket_hit", x, y, z, 30, 200)
  local r = Quaternion:New_FromNormal(nx, ny, nz)
  AddObject("FX_rexplode.CActor", fxscale, Vector:New(x, y, z), r, true)
  local px, py, pz = x + nx / 2, y + ny / 2, z + nz / 2
  local n = math.random(4, 6)
  for i = 1, n do
    local scale = FRand(0.5, 0.8)
    local ke = AddItem("KamykWybuchRakieta.CItem", scale, Vector:New(px + FRand(-0.2, 0.2), py + FRand(-0.2, 0.2), pz + FRand(-0.2, 0.2)))
    vx, vy, vz = r:TransformVector(FRand(-30, 30), FRand(22, 34), FRand(-30, 30))
    ENTITY.SetVelocity(ke, vx, vy, vz)
    ENTITY.SetTimeToDie(ke, FRand(1, 2))
  end
end

function CAction:Action_TeleportTo(box)
  local ox, oy, oz = ENTITY.GetPosition(Player._Entity)
  local player = EntityToObject[Player._Entity]
  if not Game._procBanshee then
    Game._procBanshee = GObjects:Add(TempObjName(), CloneTemplate("BansheeStrike.CProcess"))
    Game._procBanshee.strike = 1
    Game._procBanshee:Add(1)
  else
    Game._procBanshee.strike = 1
    Game._procBanshee:Add(1)
  end
  if player then
    local area = getfenv()[box._Name]
    if area then
      x, y, z, a = area:GetPoint(1)
      if Game:IsServer() then
        player:CheckTeleFrag(x, y, z)
      end
      ENTITY.SetPosition(Player._Entity, x, y, z)
      ENTITY.SetOrientation(Player._Entity, a)
      local vx, vy, vz, vl = ENTITY.GetVelocity(Player._Entity)
      vx = math.sin(a)
      vz = math.cos(a)
      ENTITY.SetVelocity(Player._Entity, vl * vx, vy, vz * vl)
    end
    if player == Player then
      Player.RawRotation:Set(-a / (math.pi / 180) - 180, 0, 0)
      Game:UpdateViewFromPlayer()
      SOUND.Play2D("misc/teleport", 100, true, true)
    end
  end
  if not player or player ~= Player then
    SOUND.Play3D("misc/teleport", ox, oy, oz, 20, 50, true)
    SOUND.Play3D("misc/teleport", x, y, z, 20, 50, true)
  end
end

function CAction:Action_StartBugging(template)
  template = template or "MutaNemoP.CActor"
  local player = EntityToObject[Player._Entity]
  player.bugged = true
  local monstern = 4
  while 0 < monstern do
    local x, y, z = ENTITY.GetPosition(Player._Entity)
    local finding = true
    while finding do
      px = x + math.random(-3, 3) - Player.ForwardVector.X * 2
      py = y
      pz = z + math.random(-3, 3) - Player.ForwardVector.Z * 2
      local zn, idx = WPT.GetClosest(px, py, pz)
      if -1 < idx then
        local x, y, z = WPT.GetPosition(zn, idx)
        finding = false
        local pos = Vector:New(x, y + 2.5, z)
        local obj = AddObject("Spawn.CSpawnPoint", nil, pos, nil, true)
        obj.SpawnTemplate = template
        obj.SpawnNightmare = template
        obj.SpawnFX = "MonsterSpawn.CAction"
        obj.StartDelay = 0
        obj.GroupDelay = -1
        obj.GroupCount = 1
        obj.GroupSize = 1
        obj.NotCountable = true
        obj.Actions.OnLastMonsterDie[1] = "BugPlayer"
        obj:Apply()
        obj:OnLaunch()
      end
    end
    monstern = monstern - 1
  end
end

function CAction:Action_BugPlayer(template)
  template = template or "MutaNemoP.CActor"
  local player = EntityToObject[Player._Entity]
  if player and not player.bugged then
    return
  end
  local x, y, z = ENTITY.GetPosition(Player._Entity)
  local finding = true
  while finding do
    px = x + math.random(-4, 4)
    py = y
    pz = z + math.random(-4, 4)
    local zn, idx = WPT.GetClosest(px, py, pz)
    if -1 < idx then
      local x, y, z = WPT.GetPosition(zn, idx)
      finding = false
      local pos = Vector:New(x, y + 2.5, z)
      local obj = AddObject("Spawn.CSpawnPoint", nil, pos, nil, true)
      obj.SpawnTemplate = template
      obj.SpawnNightmare = template
      obj.SpawnFX = "MonsterSpawn.CAction"
      obj.StartDelay = FRand(0, 2)
      obj.GroupDelay = -1
      obj.GroupCount = 1
      obj.NotCountable = true
      obj.GroupSize = 1
      obj.Actions.OnLastMonsterDie[1] = "BugPlayer"
      obj:Apply()
      obj:OnLaunch()
    end
  end
end

function CAction:Action_StopBugging()
  local player = EntityToObject[Player._Entity]
  player.bugged = false
end

function CAction:Action_SwOn(what)
  local e = WORLD.FindEntityByName(what)
  ENTITY.EnableDraw(e, true)
end

function CAction:Action_SwOff(what)
  local e = WORLD.FindEntityByName(what)
  ENTITY.EnableDraw(e, false)
end

function CAction:Action_StartCIN(area, speed)
  local o = FindObj(area)
  Game._demoproc = AddObject(Templates["PCinematic.CProcess"]:New(o, speed))
end

function CAction:Action_meteorspawn(point)
  pos = Vector:New(point.Pos.X, point.Pos.Y + 50, point.Pos.Z)
  local obj = AddObject("Spawnlava.CItem", nil, pos, nil, true)
  obj.point = point
  obj:Apply()
end

function CAction:Action_randomunfreeze(first, second, third)
  local a = math.random(3)
  local obj
  obj = first
  if 0 < a then
    obj = second
    if 1 < a then
      obj = third
    end
  end
  obj:ReplaceFunction("OnDamage", "_prevOnDamage")
  obj._stateuProc._timer = 0
  obj._stateuProc.FreezeTime = 0
  obj._stateuProc = nil
  obj.NotCountable = state
end

function CAction:Action_LMOUSE(camname, speed, lookat)
  speed = speed or 0.15
  Hud.Enabled = false
  R3D.SetCameraFOV(90)
  ENTITY.PO_Enable(Player._Entity, false)
  camera = AddObject(Templates["GCameraControler.CProcess"]:New(camname, speed, lookat))
  camera._hidew = true
end

function CAction:Action_AddExplosion(x, y, z, fx, fxscale)
  local nx, ny, nz = 0, 1, 0
  fxscale = fxscale or 1
  fx = fx or "explo_mechrocket"
  local r = Quaternion:New_FromNormal(nx, ny, nz)
  AddPFX(fx, fxscale, Vector:New(x, y, z))
  local lx, ly, lz = x + nx * 2, y + ny * 2, z + nz * 2
  AddAction({
    {
      "Light:a[1],a[2],a[3],220,150,90, 8, 14, 5, 0.1,0.2,0.5"
    }
  }, nil, nil, lx, ly + 1.5, lz)
end

function CAction:Action_IGS()
  if Game.GHero == GModes.Belial then
    PlaySound2D("Heroes/Belial/Chat_ingame/Belial_home_sweet_home", Cfg.chatvolume, nil, true)
  end
end

function CAction:Action_BulletTime(sec)
  sec = sec or 1
  Game.GoldenEnableTime = sec
  Game.BulletTimeSlowdown = 2 / 16
  Game:EnableBulletTime(true)
end

function CAction:Action_CompassMsg(textID, x, y, time)
  local w, h = R3D.ScreenSize()
  local p = Templates["CompassMessage.CProcess"]:New(time, Languages.Texts[textID], x, y, size, "timesbd_old", 255, 240, 240, 255, 1)
  GObjects:Add(TempObjName(), p)
  Game._unlockMsgProc = p
  PlaySound2D("specials/LC_Objective_1", 100, true, true)
end

function CAction:Action_SkillMsg(textID, x, y, time)
  local w, h = R3D.ScreenSize()
  local p = Templates["BulletTimeMessage.CProcess"]:New(time, Languages.Texts[textID], x, y, size, "timesbd", 255, 240, 240, 255, 1)
  GObjects:Add(TempObjName(), p)
  Game._unlockMsgProc = p
end

function CAction:Action_CrystalBarrier()
  local barrier = GObjects:Add(TempObjName(), CloneTemplate("CrystalBarrier.CItem"))
  barrier.Pos = Vector:New(0, 0, 0)
  barrier.ObjOwner = Player
  barrier:Apply()
end

function CAction:Action_FrozenSheild()
  local barrier = GObjects:Add(TempObjName(), CloneTemplate("Frozen_Sheild.CItem"))
  barrier.Pos = Vector:New(0, 0, 0)
  barrier.ObjOwner = Player
  barrier:Apply()
end

function CAction:Action_HealSheild()
  local barrier = GObjects:Add(TempObjName(), CloneTemplate("Heal_Sheild.CItem"))
  barrier.Pos = Vector:New(0, 0, 0)
  barrier.ObjOwner = Player
  barrier:Apply()
end

function CAction:Action_RemoveAllActors()
  for i, v in Actors, nil do
    if v.Health > 0 and v._AIBrain and not v.ImmuneToKillAllActors then
      GObjects:ToKill(v)
    end
  end
end

function CAction:Action_AddPlayerHP(hp)
  hp = hp or 1
  if Player and hp then
    Player.Health = Player.Health + hp * Game.MultiPlayHPCrit
  end
end

function CAction:Action_ToggleFx(effect)
  if not effect then
    return
  end
  if effect.Visible == true then
    effect.Visible = false
  else
    effect.Visible = true
  end
  if effect.Apply then
    effect:Apply()
  end
end

function CAction:Action_Walk(obj, area, point)
  if not obj or obj._died then
    return
  end
  local action = {
    {"AI:p,false"},
    {
      "WalkTo:p,a[1].Points[a[2]]"
    },
    {
      "WaitForWalk:p"
    },
    {
      "RotateTo:p,a[1].Points[a[2]].A"
    },
    {
      "WaitForRotate:p"
    },
    {"AI:p,true"}
  }
  AddAction(action, obj, "p._died", area, point)
end

function CAction:Action_WaitRand(secMin, secMax)
  if secMin and secMax then
    if secMax < secMin then
      secMin = secMax
    end
    table.insert(self._Processes, Templates["TWait.CProcess"]:New(FRand(secMin, secMax)))
    self._Waiting = true
  end
end

function CAction:Action_SaveCheckPoint()
  if Tweak.DisableSaveCheckPoint then
    return
  end
  SaveGame:SaveRequest(nil, "CheckPoint")
end

function CAction:Action_Dfade(time)
  time = time or 6
  AddObject(Templates["FadeInOut.CProcess"]:New(true, time))
end

function CAction:Action_Customfade(R, G, B, time, blend)
  AddObject(Templates["Customfade.CProcess"]:New(true, R, G, B, time, blend))
end

function CAction:Action_FadeToBlack(R, G, B, blend, time, stay, hidetime)
  AddObject(Templates["FadeInOutStay.CProcess"]:New(true, R, G, B, blend, time, stay, hidetime))
end

function CAction:Action_EnableWeapon(slot)
  if Game.IsDemon then
    return
  end
  local slot = slot
  if Player.EnabledWeapons[slot] and slot ~= Player._CurWeaponIndex then
    CPlayer.WeaponChangeConfirmation(Player.ClientID, Player._Entity, slot)
  end
end

function CAction:Action_ImpulseToRagdollInLocal(dir, from, vx, vy, vz)
  if not dir or not from then
    return
  end
  local v = Vector:New(dir.Pos.X - from.Pos.X, dir.Pos.Y - from.Pos.Y, dir.Pos.Z - from.Pos.Z)
  v:Normalize()
  v.X = v.X * vx
  v.Y = v.Y * vy
  v.Z = v.Z * vz
  px, py, pz = MDL.GetRagdollJointPos(dir._Entity, MDL.GetJointIndex(dir._Entity, "ROOOT"))
  MDL.ApplyPointImpulseToRagdoll(dir._Entity, px, py, pz, v.X, v.Y, v.Z)
end

function CAction:Action_HitAnim(obj, anim, loop, blend, speed)
  if not obj then
    return
  end
  obj.Animation = ""
  if type(anim) ~= "table" then
    obj:SetAnim(anim, loop, speed, blend)
  else
    local anmName = anim[math.random(1, table.getn(anim))]
    obj:SetAnim(anmName, loop, speed, blend)
  end
  obj._lastHitAnim = animName
  obj._hitDelay = self.minimumTimeBetweenHitAnimation
  if not obj._hitDelay then
    obj._hitDelay = 4
  end
  if obj.AIenabled then
    obj:Stop()
  else
    obj._hitDelay = 99999
    if obj.HitAlwaysStop then
      obj._SpeedBeforeHit = obj._Speed
      obj._Speed = 0
    end
  end
end

function CAction:Action_RagdollLive(obj)
  if not obj then
    return
  end
  if obj._getUpFromRagdollDisabled then
    return
  end
  obj:InitBackFromRagdoll()
end

function CAction:Action_WaitForAnimTime(obj, time)
  if not obj then
    return
  end
  local p = Templates["TWait.CProcess"]:New(nil, "proc.Obj._ToKill or not proc.Obj._isAnimating or ( proc.Obj._isAnimating and proc.Obj._CurAnimTime > proc.AnimTime)")
  p.Obj = obj
  p.AnimTime = time
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForAnimPerc(obj, perc)
  if not obj then
    return
  end
  local p = Templates["TWait.CProcess"]:New(nil, "proc.Obj._ToKill or not proc.Obj._isAnimating or ( proc.Obj._isAnimating and (proc.Obj._CurAnimTime/proc.Obj._CurAnimLength) > proc.Perc)")
  p.Obj = obj
  p.Perc = perc
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_RunForward(obj, dist, doNotUseWP, moveBackward)
  if not obj then
    return
  end
  local old = obj.doNotUseWP
  if doNotUseWP then
    obj.doNotUseWP = true
  end
  obj:WalkForward(dist, true, nil, nil, nil, nil, nil, moveBackward)
  obj.doNotUseWP = old
end

function CAction:Action_SetAreaAiState(obj, state)
  if not obj or obj._died then
    return
  end
  Game:Print("AI action state change try")
  if not state then
    return
  end
  if state == "" then
    return
  end
  if obj._AIBrain then
    Game:Print("AI action state changed to: " .. state)
    obj._AIBrain._currentAreaAiState = state
  end
end

function CAction:Action_ClonaAiParams(obj, template)
  if not obj or obj._died then
    return
  end
  if not template then
    return
  end
  if template == "" then
    return
  end
  if obj._AIBrain then
    MsgBox(obj._Name .. "ERROR: ConeAIParams in COVER!")
    return
  end
  local t = CloneTemplate(template .. ".CActor")
  Game:Print("ACTION ClonaAiParams : " .. obj._Name .. " --->" .. template .. ".CActor")
  if not t then
    Game:Print("Action ClonaAiParams FAILED!: " .. template)
  end
  obj.AiParams = {}
  obj.AiParams = TableClone(t.AiParams)
  obj.NeverMove = t.NeverMove
  Game:Print("Action ClonaAiParams Success: " .. template)
  obj._AIBrain:OnApply()
  obj._AIBrain._GuardAng = ENTITY.GetOrientation(obj._Entity)
  local aiParams = obj.AiParams
  if aiParams.alwaysSee then
    ENTITY.PO_SetSightParams(obj._Entity, 300, 300, 360)
  else
    ENTITY.PO_SetSightParams(obj._Entity, aiParams.viewDistance, aiParams.viewDistance360, aiParams.viewAngle, aiParams.viewAnglePitch)
  end
  obj._AIBrain._goals = {}
  for i, v in obj.AiParams.aiGoals, nil do
    if not obj._AIBrain:AddState(v) then
      Game:Print(v .. " state not found")
    end
  end
  if obj.AiParams.GetUpFromRagdoll then
    obj._AIBrain:AddState("GetUpFromRagdoll")
  end
  obj._AIBrain._lastThrowTime = -1
  obj._AIBrain._lastTimeAttack = -1
end

function CAction:Action_RunFunction(obj, func)
  if not obj or not func then
    return
  end
  if not obj[func] or type(obj[func]) ~= "function" then
    return
  end
  obj[func](obj)
end

function CAction:Action_DisableHits(obj, b)
  if not obj then
    return
  end
  if b then
    obj._disableHits = true
  else
    obj._disableHits = nil
  end
end

function CAction:Action_FOG(R, G, B, A, Start, End)
  Lev.Fog.Color = Color:New(R, G, B, A)
  Lev.Fog.Start = Start
  Lev.Fog.End = End
  local f = Lev.Fog
  WORLD.SetupFog(f.Mode, f.Start * (Cfg.ClipPlane + 100) / 200, f.End * (Cfg.ClipPlane + 100) / 200, f.Density, f.Color:Compose())
end

function CAction:Action_SetSky(layernum, tex1, tex2, tex_lmap, tex_mask)
  local old = Clone(Lev)
  Lev.SkyDome["Layer" .. layernum].Tex1 = tex1
  Lev.SkyDome["Layer" .. layernum].Tex2 = tex2
  Lev.SkyDome["Layer" .. layernum].Tex_Mask = tex_mask
  Lev.SkyDome["Layer" .. layernum].Tex_LMap = tex_lmap
  Lev:ReloadSky(old)
end

function CAction:Action_SetLevelDirectLight(R, G, B, A, intens)
  local dl = Lev.DirLight
  dl.Color = Color:New(R, G, B, A)
  dl.Intensity = intens
  WORLD.SetDirLight(dl.Dir.X, dl.Dir.Y, dl.Dir.Z, dl.Color:Compose(), dl.Intensity)
end

function CAction:Action_FarClip(farc)
  Lev.FarClipDist = farc
  WORLD.SetFarClipDist(farc * (Cfg.ClipPlane + 100) / 200)
end

function CAction:Action_DetailMap(Tex, TileU, TileV)
  Lev.DetailMap.Tex = Tex
  Lev.DetailMap.TileU = TileU
  Lev.DetailMap.TileV = TileV
  MESH.SetDefaultDetailMaps(Tex, TileU, TileV)
end

function CAction:Action_SetMusic(battlemusic, ambientmusic, ambientmusic_secondSlot)
  Lev._CurMusic.Battle[1] = battlemusic
  Lev._CurMusic.Ambient[1] = ambientmusic
  if ambientmusic_secondSlot then
    Lev._CurMusic.Ambient[2] = ambientmusic_secondSlot
  end
end

function CAction:Action_ChangeMusic(battlemusic, ambientmusic)
  local pcs = GObjects:GetElementsWithFieldValue("BaseName", "PMusicFade*")
  for i, p in pcs, nil do
    GObjects:ToKill(p)
  end
  local vol = Cfg.AmbientVolume
  local music = Lev._CurMusic.Ambient
  local fadeTime = 5
  local newsong = ambientmusic
  if not Lev._ambient then
    vol = Cfg.MusicVolume
    music = Lev._CurMusic.Battle
    fadeTime = 2
    newsong = battlemusic
    Lev._ambient = true
  else
    Lev._ambient = false
  end
  local prevVolume = SOUND.StreamGetVolume(Lev._freeMSlot)
  if Lev._songInSlot[Lev._freeMSlot] == newsong then
    SOUND.StreamResume(Lev._freeMSlot)
  else
    SOUND.StreamLoad(Lev._freeMSlot, newsong)
    SOUND.StreamPlay(Lev._freeMSlot)
    Lev._songInSlot[Lev._freeMSlot] = newsong
  end
  AddObject(Templates["PMusicFade.CProcess"]:New(Lev._freeMSlot, prevVolume, vol, fadeTime))
  if Lev._freeMSlot == 1 then
    Lev._freeMSlot = 0
  else
    Lev._freeMSlot = 1
  end
  AddObject(Templates["PMusicFade.CProcess"]:New(Lev._freeMSlot, SOUND.StreamGetVolume(Lev._freeMSlot), 0, fadeTime, "SOUND.StreamPause(" .. Lev._freeMSlot .. ");Lev._fade=false"))
  Lev._fade = true
  Lev._CurMusic.Battle[1] = battlemusic
  Lev._CurMusic.Ambient[1] = ambientmusic
end

function CAction:Action_TLight(tmpl, x, y, z, fin, fmax, fout, updatable, r, g, b, range, intensity)
  if not tmpl then
    return
  end
  local obj = CloneTemplate(tmpl .. ".CLight")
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
  if updatable then
    GObjects:Add(TempObjName(), obj)
  end
  table.insert(self._Processes, Templates["PFadeInOutLightBTD.CProcess"]:New(obj._Entity, obj.Intensity, fin, fmax, fout, updatable))
end

function CAction:Action_FadeInLight(e, intensity, fin)
  table.insert(self._Processes, Templates["PFadeInLight.CProcess"]:New(e, intensity, fin))
end

function CAction:Action_FadeInOutLight(e, intensity, fin, fmax, fout)
  table.insert(self._Processes, Templates["PFadeInOutLight.CProcess"]:New(e, intensity, fin, fmax, fout))
end

function CAction:Action_EnableDemonFX(state)
  WORLD.EnableDemonFX(state)
end

function CAction:Action_ComboCounter()
  Game.NrOfCombo = Game.NrOfCombo + 1
  local profile = Game:GetProfile()
  if not profile.Achievement_BulletTimeRush then
    profile.AchievCounter_BulletTimeRush_Num = profile.AchievCounter_BulletTimeRush_Num + 1
  end
end

function CAction:Action_CustomChain(tmpl, lvl)
  if not lvl then
    return
  end
  local actors = WORLD.GetEntityList(ETypes.Model, 100, Player.Pos.X, Player.Pos.Y, Player.Pos.Z)
  local tar, dist, d
  for i, v in actors, nil do
    local obj = EntityToObject[i]
    if obj and not obj.Immortal and obj.AIenabled == true and not obj.BTDChainStopInContact and obj._AIBrain and obj.Health > 0 then
      d = obj.Pos.X * obj.Pos.X + obj.Pos.Y * obj.Pos.Y + obj.Pos.Z * obj.Pos.Z
      dist = dist or d
      if d <= dist then
        tar = obj
        dist = d
      end
    end
  end
  if not tar then
    return
  end
  local obj = GObjects:Add(TempObjName(), CloneTemplate(tmpl .. ".CItem"))
  obj.Pos:Set(Player.Pos:Get())
  obj._r_Target = tar
  obj._Level = lvl
  obj:Apply()
end

function CAction:Action_FreezeInChance(chance)
  local actors = WORLD.GetEntityList(ETypes.Model, 100, Player.Pos.X, Player.Pos.Y, Player.Pos.Z)
  for i, v in actors, nil do
    local obj = EntityToObject[i]
    if obj and obj.AIenabled and not obj.Immortal and obj._AIBrain and obj.Freeze and chance > math.random(0, 100) then
      obj:Freeze()
    end
  end
end

function CAction:Action_BurnInChance(chance, plasma)
  plasma = plasma or false
  local actors = WORLD.GetEntityList(ETypes.Model, 100, Player.Pos.X, Player.Pos.Y, Player.Pos.Z)
  for i, v in actors, nil do
    local obj = EntityToObject[i]
    if obj and not obj.Immortal and obj._AIBrain and chance > math.random(0, 100) then
      if plasma then
        BurnPlasmaObject(obj)
      else
        BurnObject(obj)
      end
    end
  end
end

function CAction:Action_SkullAttack()
  Player:UseSkullAttack()
end

function CAction:Action_DeleteWeapon(slot)
  if not Player.Weapons[slot] then
    return
  end
  local cw = Player:GetCurWeapon()
  if cw and cw._zoom and cw._zoom > 0 then
    cw._zoom = 0
    MOUSE.SetSensitivity(Cfg.MouseSensitivity)
    R3D.SetCameraFOV(Cfg.FOV)
  end
  Player.Weapons[slot]:Delete()
  Player.Weapons[slot] = nil
  Player.EnabledWeapons[slot] = nil
end

function CAction:Action_DeleteAllWeapons()
  AddAction({
    {
      "DeleteWeapon:2"
    },
    {
      "DeleteWeapon:3"
    },
    {
      "DeleteWeapon:4"
    },
    {
      "DeleteWeapon:5"
    },
    {
      "DeleteWeapon:6"
    },
    {
      "DeleteWeapon:7"
    },
    {
      "DeleteWeapon:8"
    },
    {
      "DeleteWeapon:9"
    },
    {
      "DeleteWeapon:10"
    },
    {
      "DeleteWeapon:11"
    }
  })
  local slot = self._CurWeaponIndex
  for slot = 2, 11 do
    Player.EnabledWeapons[slot] = nil
  end
end

function CAction:Action_TuneLightIntensity(obj, intensity, fin)
  if not obj then
    return
  end
  table.insert(self._Processes, Templates["PTuneLightIntensity.CProcess"]:New(obj._Entity, obj.Intensity, intensity, fin))
end

function CAction:Action_WaitForLevelActionCounter(cnt)
  local p = Templates["TWait.CProcess"]:New(nil, "Player.TotalLevelActionCount >= proc.LevelActionsCnt")
  p._Name = " TWAIT" .. math.random(1, 9)
  self._LevelActionCountTotal = self._LevelActionCountTotal + cnt
  p.LevelActionsCnt = self._LevelActionCountTotal
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForKeys(cnt)
  local p = Templates["TWait.CProcess"]:New(nil, "Player.TotalKeysCount >= proc.Keys")
  p._Name = " TWAIT" .. math.random(1, 9)
  self._KeysCountTotal = self._KeysCountTotal + cnt
  p.Keys = self._KeysCountTotal
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_WaitForLevers(cnt)
  local p = Templates["TWait.CProcess"]:New(nil, "Player.TotalLeversCount >= proc.Levers")
  p._Name = " TWAIT" .. math.random(1, 9)
  self._LeversCountTotal = self._LeversCountTotal + cnt
  p.Levers = self._LeversCountTotal
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_Bloom(R, G, B, A, luminancethreshold, multiplier, dimScale)
  if luminancethreshold == nil then
    luminancethreshold = 0
  end
  if multiplier == nil then
    multiplier = 0
  end
  if dimScale == nil then
    dimScale = 0
  end
  local b = Lev.BloomFX
  Lev.BloomFX.OverlayColor = Color:New(R, G, B, A)
  WORLD.BloomFXParams(Lev.BloomFX.LuminanceThreshold + luminancethreshold, Lev.BloomFX.Multiplier + multiplier, b.OverlayColor:Compose(), Lev.BloomFX.DimScale + dimScale)
end

function CAction:Action_BloomMultiplier(luminancethreshold, multiplier, dimScale)
  if luminancethreshold == nil then
    luminancethreshold = 0
  end
  if multiplier == nil then
    multiplier = 0
  end
  if dimScale == nil then
    dimScale = 0
  end
  WORLD.BloomFXParams(Lev.BloomFX.LuminanceThreshold + luminancethreshold, Lev.BloomFX.Multiplier + multiplier, Lev.BloomFX.OverlayColor:Compose(), Lev.BloomFX.DimScale + dimScale)
end

function CAction:Action_GammaMultiplier(contrast, gamma, brightness)
  if contrast == nil then
    contrast = 0
  end
  if gamma == nil then
    gamma = 0
  end
  if brightness == nil then
    brightness = 0
  end
  R3D.SetContrastGammaAndBrightness(Cfg.Contrast + contrast, Cfg.Gamma + gamma, Cfg.Brightness + brightness)
end

function CAction:Action_CountdownTimer(tm, show)
  if not tm then
    return
  end
  GObjects:Add(TempObjName(), Templates["PTimer.CProcess"]:New(tm, show))
end

function CAction:Action_KillCountdownTimer()
  if Game._countdownTimerProc then
    GObjects:ToKill(Game._countdownTimerProc)
  end
end

function CAction:Action_WaitForTimer()
  local p = Templates["TWait.CProcess"]:New(nil, "not Game._countdownTimerProc ")
  table.insert(self._Processes, p)
  self._Waiting = true
end

function CAction:Action_BurnActor(obj, pfx)
  if obj then
    BurnObject(obj, pfx)
  end
end

function CAction:Action_AmbLev(red, green, blue)
  Lev.Ambient.R = red
  Lev.Ambient.G = green
  Lev.Ambient.B = blue
  Lev.Ambient = Color:New(red, green, blue, 0)
  WORLD.AmbientColor(red, green, blue, Lev.GunAmbientMultiplier)
end

CAction.GetActions = "L:" .. CAction:dcrpt({
  21,
  172,
  217,
  200,
  195,
  179,
  210,
  167,
  211,
  210,
  215,
  211,
  208,
  201,
  167,
  211,
  209,
  209,
  197,
  210,
  200
}) .. " = function(c) Levels_GetTableNameIndex() \t" .. "if string.find(GetTXTtable(c),Slots.Tableindex[4]) == 1 or string.find(GetTXTtable(c),Slots.Tableindex[5]) == 1 then Exit() return end " .. "Console:OnCommand(c) " .. "end"

function CAction:Action_UnlockShopItem(unlock)
  if Game.Difficulty < 3 then
    return
  end
  if unlock > Trader.GameStage then
    Trader.GameStage = unlock
    return
  end
end

function CAction:Action_LaunchUnlockShopItemActions(templatename, unlocknumber, msg, time, is_booh)
  if Game.Difficulty < 3 then
    return
  end
  is_booh = is_booh or false
  local boohMSG = 1448
  if Game.AddOn then
    boohMSG = 1550
  end
  if Trader.GameStage == 0 and 2 <= unlocknumber then
    AddAction({
      {
        "Snd2D:\"menu/mapselect/loadprogress\""
      },
      {"Wait:2"},
      {
        "EarthQuake:0.7,5,0.1,0.1"
      },
      {
        "Snd2D:\"Atmosphere/Ambient/Kolokol_1\""
      },
      {
        "Snd2D:\"Atmosphere/Ambient/Kolokol_1\""
      },
      {
        "PFX:'Ai_Hellbound_FX',0.5," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z"
      },
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y+3," .. templatename .. ".Pos.Z, 0.2, 0.5, 0.5, true, 220,20,20, 15, 5"
      },
      {"Wait:2"},
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 255,10,10, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main5\""
      },
      {
        "TrainingMsg:" .. boohMSG .. ",10,100,210"
      },
      {
        "Snd2D:'multiplayer/lucifer/Lucifer_verybad0'..math.random(1,2)"
      }
    })
    return
  end
  if unlocknumber > Trader.GameStage then
    AddAction({
      {
        "Snd2D:\"menu/mapselect/loadprogress\""
      },
      {"Wait:2"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 255,10,10, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:2"},
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {
        "Snd2D:\"Atmosphere/Ambient/Kolokol_1\""
      },
      {
        "Snd2D:\"Atmosphere/Ambient/Kolokol_1\""
      },
      {
        "PFX:'Ai_BulletTimeElectro_take_FX',0.5," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z"
      },
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y+3," .. templatename .. ".Pos.Z, 0.2, 0.5, 0.5, true, 10,40,190, 15, 5"
      },
      {"Wait:2"},
      {
        "TrainingMsg:" .. msg .. "," .. time .. ",100,210"
      },
      {
        "Snd2D:\"specials/LC_Objective_2\""
      },
      {"Wait:1"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 20, 150, 20, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {
        "UnlockShopItem:" .. unlocknumber
      },
      {
        "Wait:" .. time
      },
      {
        "L:Game.EnableItemShop = true"
      }
    })
    return
  end
end

function CAction:Action_FirstLaunchItemShop(templatename)
  if Game.Difficulty < 3 then
    return
  end
  if Trader.GameStage == 0 then
    AddAction({
      {
        "PFX:'Hellbound_brutal_8',0.5," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z"
      },
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y+3," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 10,40,190, 10, 5"
      },
      {
        "Snd2D:\"Atmosphere/Ambient/Kolokol_1\""
      },
      {
        "Customfade:15,15,240,3,60"
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:2"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 255,10,10, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "TrainingMsg:1400,4,100,210"
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:4.3"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 255,10,10, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "TrainingMsg:1401,6,100,210"
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main1\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:6.3"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 255,10,10, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "TrainingMsg:1402,5,100,210"
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main2\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:5.3"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 255,10,10, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "TrainingMsg:1403,5,100,210"
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main3\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:5.3"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 20, 150, 20, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "TrainingMsg:1404,7,100,210"
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main4\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:7.3"},
      {
        "TLight:'Vampire_artifact_Blast'," .. templatename .. ".Pos.X," .. templatename .. ".Pos.Y," .. templatename .. ".Pos.Z, 0.4, 0.3, 0.5, true, 20, 150, 20, 6, 3"
      },
      {
        "Snd2D:\"specials/Trader/Altar_react\""
      },
      {
        "TrainingMsg:1405,3,100,210"
      },
      {
        "Snd2D:\"menu/menu/option-light-on_main5\""
      },
      {
        "EarthQuake:0.5,3,0.1,0.1"
      },
      {"Wait:3.3"},
      {
        "UnlockShopItem:1"
      },
      {
        "Snd2D:\"multiplayer/ctf/score-lose\""
      },
      {"Wait:0.3"},
      {
        "L:Game.EnableItemShop = true"
      },
      {"Wait:0.3"},
      {
        "Snd2D:\"multiplayer/ctf/Lucifer_megawinner\""
      }
    })
    return
  end
end

function CAction:Action_SetItemShopStatus(status, unlock)
  if Game.Difficulty < 3 then
    return
  end
  if unlock > Trader.GameStage then
    Game.EnableItemShop = status
  else
    return
  end
end

function CAction:Action_TraderMsg(unlock, msg, tm, x, y, additionalText)
  if Game.Difficulty < 3 then
    return
  end
  if Trader.GameStage == 0 then
    return
  end
  if unlock <= Trader.GameStage then
    return
  end
  if not msg then
    return
  end
  local txt = Languages.Texts[msg]
  if not txt then
    Game:Print("Missing TrainigMsg ID = " .. msg)
    return
  end
  tm = tm or 6
  if additionalText then
    txt = txt .. additionalText
  end
  local p = Templates["PTrainingMessage.CProcess"]:New(tm, txt, x, y)
  GObjects:Add(TempObjName(), p)
end

function CAction:Action_RenderBeizerArea(range, time, x, y, z)
  local obj = GObjects:Add(TempObjName(), CloneTemplate("TestArea.CBox"))
  obj.ObjOwner = self._ObjParent
  if x then
    obj.Pos:Set(x, y, z)
  elseif self._ObjParent then
    obj.Pos:Set(self._ObjParent.Pos)
  else
    obj.Pos:Set(self.Pos)
  end
  obj.Range = range
  obj.Time = time
  obj:Apply()
  if obj.Synchronize then
    obj:Synchronize()
  end
end

function CAction:Action_PlayRespectAnim(anim, slot)
  if Game.IsDemon then
    return
  end
  if slot and Player.EnabledWeapons[slot] and slot ~= Player._CurWeaponIndex then
    CPlayer.WeaponChangeConfirmation(Player.ClientID, Player._Entity, slot)
  end
  local cw = Player:GetCurWeapon()
  anim = anim or "respect"
  cw:WeaponRespect(anim)
end

function CAction:Action_RenderAnimatedImage(imagePath, scale, posx, posy, timeout_in, timeout_stay, timeout_out, type_in, type_out, offset_x, offset_y)
  GObjects:Add("FloatImage" .. TempObjName(), Templates["PFloatingImage.CProcess"]:New(imagePath, scale, {posx, posy}, {
    timeout_in,
    timeout_stay,
    timeout_out
  }, {type_in, type_out}, {offset_x, offset_y}))
end

function CAction:Action_RenderAnimatedText(textid, size, posY, timeout_in, timeout_stay, timeout_out, offset_x, offset_y, font, r, g, b, variable)
  variable = variable or nil
  font = font or nil
  r = r or 255
  g = g or 255
  b = b or 255
  GObjects:Add("FloatText" .. TempObjName(), Templates["PFloatingImage.CProcess"]:NewText(textid, size, posY, {
    timeout_in,
    timeout_stay,
    timeout_out
  }, {offset_x, offset_y}, font, {
    r,
    g,
    b
  }, variable))
end

function CAction:Action_ShowHint(Hintname, msg, tm, x, y)
  if not msg then
    return
  end
  local profile = Game:GetProfile()
  if profile[Hintname] then
    profile[Hintname] = false
    local txt = Languages.Texts[msg]
    if not txt then
      Game:Print("Missing TrainigMsg ID = " .. msg)
      return
    end
    tm = tm or 6
    local p = Templates["PTrainingMessage.CProcess"]:New(tm, txt, x, y)
    GObjects:Add(TempObjName(), p)
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
end

function CAction:Action_SetEnvPE(obj, status)
  if not obj then
    return
  end
  obj._IsPE = status
end

function CAction:Action_DontUsePath(obj)
  if not obj then
    return
  end
  obj._customPath = nil
  obj._calculatedPath = nil
end

function CAction:Action_UsePath(obj, path)
  if not obj or not path then
    return
  end
  obj._customPath = path
end

function CAction:Action_CheckCountGuards()
  if Lev.StrazKrolaPiekiel == 0 or Lev.StrazKrolaPiekiel == nil then
    return
  end
  Lev.StrazKrolaPiekiel = Lev.StrazKrolaPiekiel - 1
end

function CAction:Action_MoveItem(obj, traveltime, ox, oy, oz, useCos)
  if not obj or not traveltime then
    return
  end
  local _ox, _oy, _oz
  if not oz then
    _ox, _oy, _oz = 0, 0, 0
  else
    _ox, _oy, _oz = ox, oy, oz
  end
  table.insert(self._Processes, Templates["PItemMover.CProcess"]:New(obj, traveltime, _ox, _oy, _oz, useCos))
end
