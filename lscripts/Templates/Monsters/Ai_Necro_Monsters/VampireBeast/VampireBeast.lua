o._RangeAttackDelay = 0.0
o._FarAttack = false
o._Attack = false
o._Hitted = false
o._NoticeTimer = 0.0
o._WallBreaker = false
o._fxTab={}
--============================================================================================================================================
function VampireBeast:OnPrecache()

	Cache:PrecacheParticleFX("VampireBeastWB")
	Cache:PrecacheParticleFX("but")
	Cache:PrecacheParticleFX("butbig")
	Cache:PrecacheParticleFX("body_underground")
end
--============================================================================================================================================
function VampireBeast:CustomUpdate()
    if self._burnBurn==1 then
        if INP.GetTime() - self._time>7 then
            self:BurnStop()
        end
    end
	MDL.EnableNormalMaps(self._Entity,self.UseNormalMap)
end
--============================================================================================================================================
function VampireBeast:CustomOnDeath()
	self._disableRagdollAfterDeath = true
	self:FullStop()
    self:Die()
    self:PlaySound("death_voice")

	local action = 
	{
		{"Anim:p,'death1',false"},
		{"WaitForAnimTime:p,1.8"},
		{"L:p:EnableRagdoll(true,true)"},
		{"Wait:1"},
	}
	
	if self._objTakenToThrow then
		self._objTakenToThrow._disableUse = false
	end
	AddAction(action,self,"p._ToKill")
end
--============================================================================================================================================
function VampireBeast:BurnStop()

    if self._burnBurn==1 then
        self._burnBurn=0
                
        for i,v in self._fxTab do
            PARTICLE.Die(v)
            v=nil
        end
    end
end
--============================================================================================================================================
function VampireBeast:HammerFx(joint)
	local vJointPos = Vector:New( self:GetJointPos(joint) )
    
    local jIdx = MDL.GetJointIndex(self._Entity,joint)
    local rw,rx,ry,rz = MDL.GetJointRotation(self._Entity,jIdx)
    local rot = Quaternion:New(rw,rx,ry,rz)
    
    local vDir = Vector:New( rot:TransformVector(0,0,0) )
    vDir:Normalize()
    
    local x,y,z = vJointPos.X, vJointPos.Y, vJointPos.Z
    
    AddPFX('body_underground',0.7,vJointPos)
    Explosion( x,y,z, 100, 7, nil, nil, 20)	
    Game._EarthQuakeProc:Add(x,y,z, self.StompTimeOut, self.StompRange, self.CameraM, self.CameraM, 1.0)
end
--============================================================================================================================================
function VampireBeast:Die()
    Game:Print("Zdychaj brudasie! ")
	if self.HasKey then
	    
	    if self._burnBurn==0 then
	        local x,y,z=self.Pos.X,self.Pos.Y,self.Pos.Z

	        for i, v in self.s_SubClass.BurnJoints do
	            local x,y,z=self:GetJointPos(v)
	            local idx  = MDL.GetJointIndex(self._Entity,v)
	            
	            self._fxTab[i] = BindFX(self._Entity, "beast_smoke", 0.5 ,idx,0,0,0, 0,0,0, 0,0,0 )
	        end

	        self._burnBurn=1
	    end
	    Game:Print("Table size: "..table.getn(self._fxTab))
	end
end
--============================================================================================================================================
function VampireBeast:OnInitTemplate()
    self:SetAIBrain()
end
--============================================================================================================================================
function VampireBeast:OnCreateEntity()
	self._time=INP.GetTime()
	if self.HasKey then
		self.AiParams.throwItemBindToOffset = Vector:New(-0.15,0.3,0.1)
		self:TakeToThrow("key_MoleBeast.CItem","klata1|naszyjnik", true, 0,0,90) 
		if self._objTakenToThrow then
			self._objTakenToThrow._disableUse = true
		end
	end
end
--============================================================================================================================================
function VampireBeast:CustomOnDamage(he,x,y,z,obj, damage, type,nx,ny,nz)
	if math.random(100) < 25 and self.Animation ~= "attack2" then
		self._Hitted = true
	end
end
--============================================================================================================================================
function VampireBeast:SetSpeed(speed)
	self._Speed = speed
end
--============================================================================================================================================
function VampireBeast:FootFX(joint)
	local j = MDL.GetJointIndex(self._Entity, joint)
	local x,y,z = MDL.TransformPointByJoint(self._Entity, j,0,0,0)
	self:AddPFX("butbig",1,Vector:New(x,y,z))
	--function TStomp:Add(x,y,z, timeout, maxdist, cameraMoveAmount, cameraRotAmount, hitforce, fadeOut)
	Game._EarthQuakeProc:Add(x,y,z, 4, 35, 1.3, 1, 1.0,30)
end
--============================================================================================================================================
function VampireBeast:Scratch(joint,side)
Game:Print("SCRACH")
	local x,y,z = self:GetJointPos(joint)
	local dist = Dist3D(x,y,z, Player._groundx, Player._groundy+2, Player._groundz)
	local angle = ENTITY.GetOrientation(self._Entity)
	if side then
		angle = angle + math.pi/2
	else
		angle = angle - math.pi/2
	end
	local v = Vector:New(math.sin(angle),0,math.cos(angle))
	v:Normalize()
	v:MulByFloat(7)
	v.Y = FRand(self.UpStrength *0.3,self.UpStrength *0.5)
	if dist <= self.ClawRange then
		Player:OnDamage(self.ClawDmg+FRand(-5,5),self,AttackTypes.AIClose,0,0,0,v.X,v.Y,v.Z)
		ENTITY.SetVelocity(Player._Entity,v.X,v.Y,v.Z)       
--		Game._EarthQuakeProc:Add(x,y,z, 5, 12, 0.18, 0.18, false)
	end
end
--============================================================================================================================================
function VampireBeast:ThrowUp()
	local x,y,z = self:GetJointPos("paluchy_end1")
	local dist = Dist3D(x,y,z, Player._groundx, Player._groundy+1, Player._groundz)
	if dist <= 5.5 then
		Player:OnDamage(self.ClawDmg+FRand(-5,5),self,AttackTypes.AIClose,0,0,0,0,1,0)
		local angle = ENTITY.GetOrientation(self._Entity)
		local v = Vector:New(math.sin(angle),0,math.cos(angle))    
		v:Normalize()
		v:MulByFloat(5.3)
		v.Y = FRand(self.UpStrength *0.9,self.UpStrength *1.1)
		ENTITY.SetVelocity(Player._Entity,v.X,v.Y,v.Z)       
		--Game._EarthQuakeProc:Add(x,y,z, 5, 12, 0.18, 0.18, false)
	end
end
--============================================================================================================================================
function VampireBeast:Stomp()
	local b = WORLD.LineTraceFixedGeom(Player.Pos.X,Player.Pos.Y,Player.Pos.Z,Player.Pos.X,Player.Pos.Y-2.5,Player.Pos.Z)
	if not b then
		local x,y,z = self:GetJointPos("paluchy3")

		y = y - 4
		Game._EarthQuakeProc:Add(x,y,z,self.StompTimeOut, self.FarAttackRange, self.CameraM, self.CameraM, 1.0)

		WORLD.Explosion2(x,y,z, self.AiParams.explosionWhenfStreng, self.AiParams.explosionWhenWalkRange, nil, AttackTypes.Step, self.AiParams.explosionWhenWalkDamage)

		AddPFX('but',0.6,Vector:New(x,y,z))
		local v = Vector:New(Player._groundx-x,Player._groundy-y,Player._groundz-z)
    
		Player:OnDamage((v:Len()/self.FarAttackRange)*self.StompDmg,self,AttackTypes.Step)
	end
end
--============================================================================================================================================
function VampireBeast:WallBreaker(joint)
	local x,y,z = self:GetJointPos(joint)
	
	AddPFX('but',1,Vector:New(x,y,z))
	AddPFX("spark_shuriken",0.3,Vector:New(x,y,z))
    
	y = y - 4
	Game._EarthQuakeProc:Add(x,y,z,self.StompTimeOut, self.FarAttackRange, self.CameraM, self.CameraM, 1.0)

	WORLD.Explosion2(x,y,z, self.AiParams.explosionWhenfStreng, self.AiParams.explosionWhenWalkRange, nil, AttackTypes.Step, self.AiParams.explosionWhenWalkDamage)    
    
	local b,dist,x1,y1,z1 = WORLD.LineTraceFixedGeom(self.Pos.X,self.Pos.Y+1,self.Pos.Z,self.Pos.X,self.Pos.Y+100,self.Pos.Z)
	if b then
		AddPFX("VampireBeastWB",1.0,Vector:New(x1,y1,z1))    
	end
end

o._CustomAiStates = {}
o._CustomAiStates.BeastAngry = {
	name = "BeastAngry",
	lastTimeAmbientSound = 0,
	lastAmbient = -100,  
}
--============================================================================================================================================
function o._CustomAiStates.BeastAngry:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
	local angle = ENTITY.GetOrientation(actor._Entity)
	local sphere = ENTITY.PO_GetMaxSphereRay(actor._Entity)    
	local short = 9999.0
	local id = -1
	local wys = 5.5
  
	for i=0,6 do 
		local v = Vector:New(math.sin(angle+(i*math.pi/4)),0,math.cos(angle+(i*math.pi/4)))
		v:MulByFloat(20)  
		local b,dist = WORLD.LineTraceFixedGeom(actor._groundx,actor._groundy+wys,actor._groundz,actor._groundx+v.X,actor._groundy+wys,actor._groundz+v.Z)
		if b then
			if short > dist then
				id = i
				short = dist
			end
		end
	end
	if id < 0 then 
		o._WallBreaker = nil
		return
	end
	local v = Vector:New(math.sin(angle+((id-1)*math.pi/4)),0,math.cos(angle+((id-1)*math.pi/4)))
	v:MulByFloat(20)  
	local b,dist = WORLD.LineTraceFixedGeom(actor._groundx,actor._groundy+wys,actor._groundz,actor._groundx+v.X,actor._groundy+wys,actor._groundz+v.Z)  
	if not b then
		actor._WallBreaker = false
		return
	end
	local bok1 = dist    
	v:Set(math.sin(angle+((id+1)*math.pi/4)),0,math.cos(angle+((id+1)*math.pi/4)))
	v:MulByFloat(20)  
	local b,dist = WORLD.LineTraceFixedGeom(actor._groundx,actor._groundy+wys,actor._groundz,actor._groundx+v.X,actor._groundy+wys,actor._groundz+v.Z)  
	if not b then
		actor._WallBreaker = false
		return
	end    
	local bok2 = dist
    
	local temp = math.sqrt(bok1^2+bok2^2)
	local way = (bok1*bok2)/temp
    
	if way > 10.0 then
		actor._WallBreaker = false
		return      
	end
    
	local CosAngle = way/short
	local SinAngle = math.sqrt(1-(CosAngle^2))
	if bok2 < bok1 then
		SinAngle = -1 * SinAngle
	end
	local EndingAngle = angle+((id)*math.pi/4)
    
    
    
	local Vec = Vector:New(math.sin(EndingAngle),0,math.cos(EndingAngle))
    --Vec:Set(CosAngle*Vec.X-SinAngle*Vec.Z,0,SinAngle*Vec.X+CosAngle*Vec.Z)
    --self.Dir = Clone(Vec)
	actor:Stop()
	actor:RotateToVector(actor._groundx+Vec.X,actor._groundy+wys,actor._groundz+Vec.Z)        
	local abc = 5.8
    
	if way < abc then
		actor:WalkForward(abc-way, true, nil, nil, "walk",false, false,true)
	else
		actor:WalkForward(way-abc, true, nil, nil, "walk",false, false,false)
	end
	self.Work = true
end
--============================================================================================================================================
function o._CustomAiStates.BeastAngry:OnUpdate(brain)
	local actor = brain._Objactor
    if  actor._isAnimating and actor.Animation == "idle"  then
			actor._WallBreaker = nil
			self.Work = false
			return    
    end
	if self.Work then
		if not actor._isAnimating then
			actor._WallBreaker = nil
			self.Work = false
			return
	    end
    
        if not actor._isWalking and not actor._isRotating then
         --[[ local x,y,z = actor:GetJointPos("paluchy_end")
          y = y + 2.5
          self.Dir:MulByFloat(7.0)
          local b,dist = WORLD.LineTraceFixedGeom(x,y,z,x+self.Dir.X,y+self.Dir.Y,z+self.Dir.Z)  
          if b then
            x,y,z = actor:GetJointPos("paluchy_end1")
            local c,dist = WORLD.LineTraceFixedGeom(x,y,z,x+self.Dir.X,y+self.Dir.Y,z+self.Dir.Z)  
            if c then]]--
            actor:SetAnim("wallbreaker",false)
		end
	end
end
--============================================================================================================================================
function o._CustomAiStates.BeastAngry:OnRelease(brain)
	local actor = brain._Objactor
end
--============================================================================================================================================
function o._CustomAiStates.BeastAngry:Evaluate(brain)
	local actor = brain._Objactor
	if actor._WallBreaker then
		return 0.3
	end
	return 0.0
end
--============================================================================================================================================
o._CustomAiStates.BeastSeeEnemy = {
	name = "BeastSeeEnemy",
	lastTimeAmbientSound = 0,
	lastAmbient = -100,  
}
--============================================================================================================================================
function o._CustomAiStates.BeastSeeEnemy:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
        o._RangeAttackDelay = brain._currentTime
        actor:Stop()
        local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
        actor:RotateToVector(x,y,z)                
        if actor._NoticeTimer+actor.NoticeSens < brain._currentTime then
        
		if math.random(100)<=25 then
			actor:SetAnim("notice",false)
			self.Notice = true
		end
		if math.random(100) <=10 then
			actor._WallBreaker = true
		end
		actor._NoticeTimer = brain._currentTime
        end
end
--============================================================================================================================================
function o._CustomAiStates.BeastSeeEnemy:OnUpdate(brain)
	local actor = brain._Objactor
        if self.Notice then
            if not actor._isAnimating then
                self.Notice = false
            else 
                if actor.Animation == "notice" then
                return
                end
		end
        
        end
	local back = 5.0
	if not actor._isWalking and brain._distToNearestEnemy > actor.FarAttackRange  then
		actor:WalkTo(brain.r_closestEnemy._groundx,brain.r_closestEnemy._groundy,brain.r_closestEnemy._groundz, true)
	end
	
	if brain._distToNearestEnemy <= actor.FarAttackRange then
		if brain._currentTime > actor._RangeAttackDelay+actor.FarAttackSens then
			if math.random(100) < 10 then
				actor._FarAttack = true
				actor._RangeAttackDelay = brain._currentTime
			end
		end
        end
		
	if brain._distToNearestEnemy <= actor.AttackRange then
		if not actor._FarAttack then
			actor._Attack = true
		end
	end          
end
--============================================================================================================================================
function o._CustomAiStates.BeastSeeEnemy:OnRelease(brain)
	local actor = brain._Objactor
end
--============================================================================================================================================
function o._CustomAiStates.BeastSeeEnemy:Evaluate(brain)

	local actor = brain._Objactor
	if brain._seeEnemy then
		return 0.2
	end
	return 0.0
end
--============================================================================================================================================
o._CustomAiStates.BeastFarAtak = {
  name = "BeastFarAtak",
  lastTimeAmbientSound = 0,
  lastAmbient = -100,  
}
--============================================================================================================================================
function o._CustomAiStates.BeastFarAtak:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
        actor:Stop()
        actor:SetAnim("attack2",false)
end
--============================================================================================================================================
function o._CustomAiStates.BeastFarAtak:OnUpdate(brain)
	local actor = brain._Objactor       
		
	if brain.r_closestEnemy then
		actor:RotateToVector(brain.r_closestEnemy._groundx, brain.r_closestEnemy._groundy, brain.r_closestEnemy._groundz)
	end
	if not actor._isAnimating then
	  actor._FarAttack = false
	end
end
--============================================================================================================================================
function o._CustomAiStates.BeastFarAtak:OnRelease(brain)
	local actor = brain._Objactor
end
--============================================================================================================================================
function o._CustomAiStates.BeastFarAtak:Evaluate(brain)
local actor = brain._Objactor
  if actor._FarAttack then
    return 0.3
  end
  return 0.0
end
--============================================================================================================================================
o._CustomAiStates.BeastAtak = {
  name = "BeastAtak",
  lastTimeAmbientSound = 0,
  lastAmbient = -100,  
}
--============================================================================================================================================
function o._CustomAiStates.BeastAtak:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
        actor:Stop()
        if math.random(100) < 33 then
          actor:SetAnim("attack3",false)
        else
          actor:SetAnim("attack1",false)
        end
        local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
        actor:RotateToVector(x,y,z)
end
--============================================================================================================================================
function o._CustomAiStates.BeastAtak:OnUpdate(brain)
local actor = brain._Objactor            
	if brain.r_closestEnemy then
		actor:RotateToVector(brain.r_closestEnemy._groundx, brain.r_closestEnemy._groundy, brain.r_closestEnemy._groundz)
	end
  if not actor._isAnimating then
    actor._Attack = false
  end
end
--============================================================================================================================================
function o._CustomAiStates.BeastAtak:OnRelease(brain)
	local actor = brain._Objactor
end
--============================================================================================================================================
function o._CustomAiStates.BeastAtak:Evaluate(brain)
local actor = brain._Objactor
  if actor._Attack then
    return 0.3
  end
  return 0.0
end
o._CustomAiStates.BeastHitted = {
  name = "BeastHitted",
  lastTimeAmbientSound = 0,
  lastAmbient = -100,  
}
--============================================================================================================================================
function o._CustomAiStates.BeastHitted:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
        actor:Stop()
        if math.random(100) <= 50 then
          actor:SetAnim("hit1",false)
        else 
          actor:SetAnim("hit2",false)
        end
end
--============================================================================================================================================
function o._CustomAiStates.BeastHitted:OnUpdate(brain)
local actor = brain._Objactor              
        if not actor._isAnimating then
          actor._Hitted = false
        end
end
--============================================================================================================================================
function o._CustomAiStates.BeastHitted:OnRelease(brain)
	local actor = brain._Objactor
end
--============================================================================================================================================
function o._CustomAiStates.BeastHitted:Evaluate(brain)
local actor = brain._Objactor
  if actor._Hitted then
    return 0.4
  end
  return 0.0
end