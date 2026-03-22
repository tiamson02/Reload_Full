o._r_Target = nil
o._AfraidTimer = 0.0
o._StopTimer = 0.0
o._InRange = false
o._BehindeTime = 0.0

o._Tar = {
X=0,
Y=0,
Z=0,
}
o._IsLooking = false
--=========================================================
function Rat:OnInitTemplate()
  self:SetAIBrain()
  self._BehindeTime = self._AIBrain._currentTime
end
--=========================================================
function Rat:OnApply()
end
--=========================================================
function Rat:CustomUpdate()

	if self.IsBoss then
		if not self._died then
			Game.MegaBossHealth = self.Health
		end
	end
	
  local actor = self
  
  if self._BehindeTime+self.BehindDelay <= self._AIBrain._currentTime then
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    local v = Vector:New(x-actor.Pos.X,y-actor.Pos.Y,z-actor.Pos.Z)
    v:Normalize()
    
    local angle = (v.X*Player.ForwardVector.X)+(v.Y*Player.ForwardVector.Y)+(v.Z*Player.ForwardVector.Z)
    local c = 0.0
    if angle >= -0.5 or Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)>=actor.DestroyRange then
        GObjects:ToKill(actor)
        return
    end
    self._BehindeTime = self._AIBrain._currentTime
  end
end
--=========================================================
function Rat:CustomOnDamage(he,x,y,z,obj, damage, type,nx,ny,nz)
end
--=========================================================
function Rat:OnCreateEntity()
  --self._AIBrain._currentAreaAiState = "RatIdle"
  
  -- losowy szczur
  
  self.WalkSpeed = self.WalkSpeed+FRand(-0.1,0.3)
  self.RunSpeed = self.RunSpeed + FRand(-2,2)
  self.Scale = self.Scale +FRand(-0.5,0.5)
  self.HungryDelay = self.HungryDelay + FRand(-1.0,1.0)
  self.BehindDelay = self.BehindDelay + FRand(self.BehindDelay*3)
end
--=========================================================
function Rat:CustomOnDeath()
self:PlaySoundHitBinded("rat_death")
end
--=========================================================
function Rat:DisableHits()
  self._disableHits = false
end
--=========================================================
o._CustomAiStates = {}
o._CustomAiStates.RatIdle = {
  name = "RatIdle",
  lastTimeAmbientSound = 0,
  lastAmbient = -100,  
}
--=========================================================
function o._CustomAiStates.RatIdle:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
	if not actor._isWalking then
		actor:SetIdle()
	end
	self.delay = nil
	self.GuardStill = aiParams.GuardStill
	self.timeChangeStillToFalse = nil
	self.OLDonlyWPmove = false
	self.OLDdoNotUseWP = true
	if not brain._walkArea then
		actor.onlyWPmove = aiParams.useOnlyWaypointsWhenGuard
	else
	end
	self.walked = false
	self.newDestinationX = nil
end
--=========================================================
function o._CustomAiStates.RatIdle:OnUpdate(brain)
	local actor = brain._Objactor
        local aiParams = actor.AiParams
		if not actor._isWalking then
					if brain._currentTime < actor._lastCantMoveTime + 2/30  then
						local ang = math.random(45,60)
						brain._walkStepLocal = brain._walkStepLocal * 0.65
						if brain._walkStepLocal < aiParams.walkStep*0.4 then
							brain._walkStepLocal = aiParams.walkStep*0.4
						end
						if math.random(100) < 50 then
							ang = -ang
						end
						if ENTITY.PO_Exist(actor._Entity) then
							local b = actor:Trace(actor._SphereSize * FRand(1.0, 1.3), ang)
							if b then
								actor:Rotate(-ang)
							else
								actor:Rotate(ang)
							end
						end
					else
                                        
						if aiParams.guardRange > 0 and not self.newDestinationX then
							if Dist3D(actor._groundx, actor._groundy, actor._groundz, brain._GuardPos.X, actor._groundy, brain._GuardPos.Z) > aiParams.guardRange then
								local rndx = FRand(-aiParams.guardRange, aiParams.guardRange) * 0.5
								local rndz = FRand(-aiParams.guardRange, aiParams.guardRange) * 0.5
								self.newDestinationX = brain._GuardPos.X + rndx
								self.newDestinationY = actor._groundy
								self.newDestinationZ = brain._GuardPos.Z + rndz
								if aiParams.stopAfterWalkingTime and aiParams.stopAfterWalkingTime[1] and self.walked then
									
									self.GuardStill = true
									self.walked = false
									return
								end
							end
						end

						if aiParams.stopAfterWalking and FRand(0.0, 1.0) <= aiParams.stopAfterWalking and self.walked then
						else
                                                
							brain._walkStepLocal = brain._walkStepLocal * 1.1
							if brain._walkStepLocal > aiParams.walkStep then
								brain._walkStepLocal = aiParams.walkStep
							end

							if self.newDestinationX then
								actor:WalkTo(self.newDestinationX, self.newDestinationY, self.newDestinationZ)
								self.newDestinationX = nil
							else
								local maxDist
								if aiParams.guardRange > 0 then
									maxDist = aiParams.guardRange * 2.0
								end
								Patrol(actor, brain, false, true, maxDist)
							end
							self.walked = true
						end
					end
				end
end
--=========================================================
function o._CustomAiStates.RatIdle:OnRelease(brain)
	local actor = brain._Objactor
	--if actor._state == "ANIMATING" then
	--	actor:SetIdle()
	--end
	brain._rotate180AfterEndWalking = nil
	actor.onlyWPmove = self.OLDonlyWPmove
	actor.doNotUseWP = self.OLDdoNotUseWP
end
--=========================================================
function o._CustomAiStates.RatIdle:Evaluate(brain)
  return 0.01
end
--=========================================================
o._CustomAiStates.RatRun = {
  name = "RatRun",
}
--=========================================================
function o._CustomAiStates.RatRun:OnInit(brain)
  local actor = brain._Objactor
  actor._isAnimating = nil
  actor._isWalking = nil
  actor._r_Target = nil
  actor._AfraidTimer = actor._AIBrain._currentTime
  actor._InRange = false 
end
--=========================================================
function o._CustomAiStates.RatRun:OnUpdate(brain)
  local actor = brain._Objactor
      
  if not actor._isWalking then    
    local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
    angle = math.rad(math.random(-90,90))
    local v = Vector:New(math.cos(angle)*(x-actor.Pos.X)-math.sin(angle)*(z-actor.Pos.Z), y-actor.Pos.Y,math.sin(angle)*(x-actor.Pos.X)+(z-actor.Pos.Z)*math.cos(angle))
    v:Normalize()
    v:MulByFloat(-1.0)
    local v2 = Clone(v)
    v2:MulByFloat(-2.5)
    local b = WORLD.LineTraceFixedGeom(actor.Pos.X,actor.Pos.Y,actor.Pos.Z,v2.X,v2.Y,v2.Z)
    if b then
      v:MulByFloat(-1.0*FRand(10.0,15.0))
    else
      v:MulByFloat(FRand(2.0,4.0))
    end
    actor:WalkTo(actor.Pos.X+v.X,actor.Pos.Y+v.Y,actor.Pos.Z+v.Z,true)
  end
end
--=========================================================
function o._CustomAiStates.RatRun:Evaluate(brain)
  if brain._seeEnemy then
    return 0.5
  end
  return 0
end
--=========================================================
o._CustomAiStates.RatHungry = {
	name = "RatHungry",
}
--=========================================================
function o._CustomAiStates.RatHungry:OnInit(brain)
  local actor = brain._Objactor
  actor:SetAnim("idle",false)
  actor._isWalking = nil
end
--=========================================================
function o._CustomAiStates.RatHungry:OnUpdate(brain)
  local actor = brain._Objactor
  if not actor._isWalking then
    if actor._r_Target then
      local id = 0
      local mini = actor.AiParams.viewDistance
      local idx  = nil
      local x,y,z = nil
      
      local i = 1
    
      while MDL.GetJointName(actor._r_Target._Entity,i)~="<none>" do
        if MDL.GetJointName(actor._r_Target._Entity,i)~="gun" then
          local temp = 0.0
          idx  = MDL.GetJointIndex(actor._r_Target._Entity,MDL.GetJointName(actor._r_Target._Entity,i))
          x,y,z = MDL.GetJointPos(actor._r_Target._Entity, idx,false)
          temp = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
            if mini >= temp then
              mini = temp
              id = idx
            end
        end
        i=i+1
      end
      
      x,y,z = MDL.GetJointPos(actor._r_Target._Entity, id,false)
      actor._Tar.X,actor._Tar.Y,actor._Tar.Z = x,y,z
      actor:WalkTo(x,y,z)  
    end
  end
end
--=========================================================
function o._CustomAiStates.RatHungry:Evaluate(brain)
    local actor = brain._Objactor
    if actor._r_Target then
        if (actor._r_Target._deathTimer and actor._r_Target._deathTimer<=30) or not ENTITY.Exist(actor._r_Target._Entity) then
            actor._r_Target = false
            actor._InRange = false
        end
    end
    
    if actor._r_Target then 
        return 0.2 
    end
  
    if not actor._isWalking and actor._IsLooking then
  
        if actor._AfraidTimer+actor.HungryDelay < actor._AIBrain._currentTime then
        
            local objs = WORLD.GetEntityList(4,actor.AiParams.viewDistance, actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
            
            for i,v in objs do
                
                local act = GObjects:FindActorByModel(i)  
                  
                if act then           
                    if act.Health <= 0 or act._ResFinished then          
                        actor._r_Target = act
                        return 0.2
                    end
                    actor._AfraidTimer = actor._AIBrain._currentTime
                end 
            end
        end
    end
  return 0.0
end
--=========================================================
o._CustomAiStates.RatEating = {
  name = "RatEating",
}
--=========================================================
function o._CustomAiStates.RatEating:OnInit(brain)
  local actor = brain._Objactor
  actor:SetAnim("eat",false)
  actor._isWalking = nil
end
--=========================================================
function o._CustomAiStates.RatEating:OnUpdate(brain)
  local actor = brain._Objactor
  if not actor._isAnimating then
    actor:SetAnim("eat",false)
  end
end
--=========================================================
function o._CustomAiStates.RatEating:Evaluate(brain)
  local actor = brain._Objactor
  if actor._r_Target and actor._Tar.X and actor._Tar.Y and actor._Tar.Z then
    local dist = Dist3D(actor._Tar.X,actor._Tar.Y,actor._Tar.Z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
    if dist <= 0.35 then
      return 0.4
    end
  end
  return 0.0
end
--=========================================================
o._CustomAiStates.RatStop = {
  name = "RatStop",
}
--=========================================================
function o._CustomAiStates.RatStop:OnInit(brain)
  local actor = brain._Objactor
  actor:SetAnim("idle",false)
  actor:Stop()
  self.InGoal = true
  actor._IsLooking = true
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    
    if Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z) >= actor.DestroyRange then
      GObjects:ToKill(actor)
      return
    end  
end
--=========================================================
function o._CustomAiStates.RatStop:OnRelease(brain)
  local actor = brain._Objactor
  actor._IsLooking = false
end
--=========================================================
function o._CustomAiStates.RatStop:Evaluate(brain)
  local actor = brain._Objactor
  if actor._StopTimer + actor.StopDelay < actor._AIBrain._currentTime then  
    if actor._AIBrain._currentGoal then
      if self.InGoal then
        if actor._isAnimating then
          return 0.5
        else 
          self.InGoal = false
          return 0.0
        end
      else
        if math.random(100) <= actor.StopChance and actor.Animation~= "idle" then          
          return 0.5
        end    
      end
    end
    actor._StopTimer = actor._AIBrain._currentTime
  end  
  return 0.0
end