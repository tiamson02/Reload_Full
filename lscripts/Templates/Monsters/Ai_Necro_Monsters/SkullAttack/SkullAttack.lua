o._Timer = 0
o.Target = nil
o.Hit = false
o._AttackTimer = 0
o._TBone = 0
o._LifeTime = 0
o._End = false
--=============================================================================
function o:OnInitTemplate()
    self:SetAIBrain()
    self.AttackDelay = self.AttackDelay+FRand(-1,1)
end
--=============================================================================
function o:OnCreateEntity()
	ENTITY.PO_EnableGravity(self._Entity,false)
--	self._flyWithAngle = true
        --self._bindedFlyLoop = self:BindSound("actor/drone/manta-fly-loop",8,28,true)
	ENTITY.EnableCollisions(self._Entity, false)
        ENTITY.PO_SetCollisionGroup(self._Entity,ECollisionGroups.Noncolliding)
        local idx1  = MDL.GetJointIndex(self._Entity,"czacha2")
        --local idx1  = MDL.GetJointIndex(self._Entity,"joint1")
        self._warpFX = BindFX(self._Entity,self.airwarpFX, 1.0, idx1,0,0,0, 0,0,0, 0,-(90*math.pi)/180,0 )
        ENTITY.RegisterChild(self._Entity,self._warpFx) 
        self._LifeTime = INP.GetTime()
		BindSoundToEntity( self._Entity ,"Atmosphere/Fire/fire_loop1",20,50,true,"czacha2",nil,nil,nil,5.0,0.0)
end
--=============================================================================
function o:CustomOnDeath()
  --GObjects:ToKill(self)
end
--=============================================================================
function o:CustomUpdate()
	if not self._End then
	  if self._LifeTime + self.LifeTime < INP.GetTime() then
		-- CZASZKA PADA
		self._End = true
		--Player.SkullNum = Player.SkullNum-1
		--GObjects:ToKill(self)
        Player.SkullNum = Player.SkullNum - 1
		self:SetAnim("death",false)
	  end
	end
end
--=============================================================================
--------------------------

o._CustomAiStates = {}

o._CustomAiStates.DemonIdle = {
	name = "DemonIdle",
	active = false,
	_wait = 0,
	_retryWalk = false,
    _lastAttackAmbient = 0,
    _flySpeedMod = 0,
}
--=============================================================================
function o._CustomAiStates.DemonIdle:OnInit(brain)
local actor = brain._Objactor
	self.a = 0
  if not actor._End then
    actor:SetAnim("idle",true)
  end
end
--=============================================================================
function o._CustomAiStates.DemonIdle:OnUpdate(brain)
  local actor = brain._Objactor
  local aiParams = actor.AiParams
  if not actor._flying and actor._End ~= true then
  
    local v = Vector:New(actor.Pos.X-Player.Pos.X,0,actor.Pos.Z-Player.Pos.Z)
    v:Normalize()
    local angle = math.rad(math.random(-45,45))
    v:Set(v.X*math.cos(angle)-v.Z*math.sin(angle),0,v.X*math.sin(angle)+v.Z*math.cos(angle))

    v:MulByFloat(2)--FRand(3,5))
    actor:FlyTo(Player.Pos.X+v.X,Player.Pos.Y+FRand(1,5),Player.Pos.Z+v.Z,false,"idle")
  end
  if actor._End == true then
    if not actor._isAnimating then
      AddPFX("sadoapple_expl",1,Vector:New(actor.Pos.X,actor.Pos.Y,actor.Pos.Z),q) 
      Player.SkullNum = Player.SkullNum-1

   self.Obj = GObjects:Add(TempObjName(),CloneTemplate("NapalmGrenade.CItem"))
    self.Obj.Pos:Set( actor.Pos.X, actor.Pos.Y , actor.Pos.Z )
    self.Obj.ObjOwner = Player
    self.Obj.ExplosionStrength = 3200
    self.Obj.Damage = 120
    self.Obj.Timeout = 1
    self.Obj:Apply()
    self.Obj:OnCollision( actor.Pos.X, actor.Pos.Y , actor.Pos.Z ,0,1,0,1,nil,nil,0,0,0)
    Explosion(actor.Pos.X, actor.Pos.Y , actor.Pos.Z,self.Obj.ExplosionStrength,8,nil,AttackTypes.LevelExplosion,self.Obj.Damage)  
    GObjects:ToKill(actor)   
    end
  end
end
--=============================================================================
function o._CustomAiStates.DemonIdle:OnRelease(brain)

end
--=============================================================================
function o._CustomAiStates.DemonIdle:Evaluate(brain)
local actor = brain._Objactor
  if actor._End == true then
    return 0.4
  end
  return 0.1
end


o._CustomAiStates.DemonHunt = {
	name = "DemonHunt",
	active = false,
	_wait = 0,
	_retryWalk = false,
    _lastAttackAmbient = 0,
    _flySpeedMod = 0,
}
--=============================================================================
function o._CustomAiStates.DemonHunt:OnInit(brain)
local actor = brain._Objactor
end
--=============================================================================
function o._CustomAiStates.DemonHunt:OnUpdate(brain)
  local actor = brain._Objactor
  local aiParams = actor.AiParams
    
  if actor.Target.Health <= 0 then
    actor.Target = nil
    return
  end    
    
  if actor._AttackTimer+actor.AttackDelay < INP.GetTime() then
    if Dist3D(actor.Target.Pos.X,actor.Target.Pos.Y,actor.Target.Pos.Z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)<4.0 then
        actor.Hit = true
      actor._AttackTimer = INP.GetTime()
    end 
  end
  
  if 0 < 3.0 then
  if not actor._flying then
      local v = Vector:New(actor.Pos.X-actor.Target.Pos.X,0,actor.Pos.Z-actor.Target.Pos.Z)
      v:Normalize()
      local angle = math.rad(math.random(-90,90))
      v:Set(v.X*math.cos(angle)-v.Z*math.sin(angle),0,v.X*math.sin(angle)+v.Z*math.cos(angle))
      v:MulByFloat(2)
      actor:FlyTo(actor.Target.Pos.X+v.X,actor.Target.Pos.Y+FRand(1,5),actor.Target.Pos.Z+v.Z,false)
    end
  else
    if math.random(100) < 10 then 
    actor:FlyTo(actor.Target.Pos.X+FRand(-actor.Rand,actor.Rand),actor.Target.Pos.Y+FRand(0,actor.Rand),actor.Target.Pos.Z+FRand(-actor.Rand,actor.Rand),false,"attack")
    actor._Speed = 10.0
    end
  end
end
--=============================================================================
function o._CustomAiStates.DemonHunt:OnRelease(brain)
end
--=============================================================================
function o._CustomAiStates.DemonHunt:Evaluate(brain)
local actor = brain._Objactor
  if actor.Target~=nil then
    return 0.2
  end
    if actor._Timer + actor.SearchTimer < INP.GetTime() then
      for i,v in Actors do
        if v.Model ~= "skullAttack" and v ~= Player and v.Health > 0 and v.AIenabled == true and not v.Imortal then
          if Dist3D(v.Pos.X,v.Pos.Y,v.Pos.Z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z) < actor.Range then
            local b = WORLD.LineTraceFixedGeom(v.Pos.X,v.Pos.Y,v.Pos.Z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
            if not b then
              actor.Target=v
              return 0.2
            end
          end
        end
      end
      actor._Timer = INP.GetTime()
    end
  return 0.0
end
--=============================================================================
o._CustomAiStates.DemonAtak = {
	name = "DemonAtak",
	active = false,
	_wait = 0,
	_retryWalk = false,
    _lastAttackAmbient = 0,
    _flySpeedMod = 0,
}
--=============================================================================
function o._CustomAiStates.DemonAtak:OnInit(brain)
  local actor = brain._Objactor
  actor:Stop()
      local id = 0
      local mini = 999
      local x,y,z = nil
      local i = 1
      while MDL.GetJointName(actor.Target._Entity,i)~="<none>" and i <= 10 do
        if MDL.GetJointName(actor.Target._Entity,i)~="gun" then
          local temp = 0.0
          x,y,z = MDL.GetJointPos(actor.Target._Entity, i,false)
          temp = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
            if mini >= temp then
              mini = temp
              actor.id = i
            end
        end
        i=i+1
      end
      
      self.x,self.y,self.z = MDL.GetJointPos(actor.Target._Entity, actor.id,false)
      
      self.Bv = Vector:New(actor.Pos.X-self.x , actor.Pos.Y-self.y , actor.Pos.Z-self.z)
      self.Bv:Normalize()
      
      self.vec = Vector:New(actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
  
      self.y = self.y -1
      if self.y < actor.Target._groundy then
        self.y = self.y + 1
      end
      --if actor.Target._isWalking then
        --actor:FlyTo(self.x+self.vec.X,self.y,self.z+self.vec.Z)
      --else 
        actor:FlyTo(self.x,self.y,self.z,false,"attack")
      --end
      actor._Speed = 10.0
end
--=============================================================================
function o._CustomAiStates.DemonAtak:OnUpdate(brain) 
  local actor = brain._Objactor
    self.vec = Vector:New(actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
    self.x,self.y,self.z = MDL.GetJointPos(actor.Target._Entity, actor.id,false)
    local dir = Vector:New( self.x - self.vec.X , self.y - self.vec.Y , self.z - self.vec.Z )
	
	dir:Normalize()
    actor:FlyTo( self.x + dir.X, self.y + dir.Y , self.z + dir.Z ,false,"attack")  

    if Dist3D(  self.vec.X , self.vec.Y , self.vec.Z , self.x,self.y,self.z ) < 1.0 then
    
    local b,d,x,y,z,nx,ny,nz,e = WORLD.LineTrace( self.vec.X , self.vec.Y , self.vec.Z , self.x,self.y,self.z  )
        --
        
        actor.Target:OnDamage(actor.Dmg,actor,AttackTypes.BulletTimeCombo,actor.Pos.X,actor.Pos.Y,actor.Pos.Z,0)
        
        if b then
        if ny <0 then
            ny = ny*-1
        end
        
        local q = Quaternion:New_FromNormal(self.Bv:Get())
        local blood = AddPFX("BodyBlood",1,Vector:New(x,y,z),q) 
        local boom = AddPFX("skullshot",0.5,Vector:New(x,y,z),q)         
        actor.Hit = false
        end
    end
end
--=============================================================================
function o._CustomAiStates.DemonAtak:OnRelease(brain)

end
--=============================================================================
function o._CustomAiStates.DemonAtak:Evaluate(brain)
	local actor = brain._Objactor
	if actor.Hit==true and actor.Target then
		if actor.Target.Health >0 then
		return 0.3
		end
	end
  return 0.0
end
