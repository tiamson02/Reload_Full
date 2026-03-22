--=============================================================================================
function Demon01:OnInitTemplate()
    self:SetAIBrain()
end
--=============================================================================================
function Demon01:OnCreateEntity()
    self._AIBrain._lastThrowTime = FRand(0, 1)
    self._AIBrain._lastTeleportTime = FRand(0, 1)
 MDL.SetRagdollCollisionGroup(self._Entity, ECollisionGroups.HCGNormalBodyNCWithSelf) 
 ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.HCGNormalBodyNCWithSelf)
end
--=============================================================================================
function Demon01:OnPrecache()
	Cache:PrecacheParticleFX("Demon1_hit")
	Cache:PrecacheParticleFX("Demon1_teleport")
	Cache:PrecacheParticleFX("Demon1_teleport2")
	Cache:PrecacheParticleFX("ssburn")
	Cache:PrecacheItem("Fireball.CItem")
end
--=============================================================================================
function Demon01:CustomOnDamage(he,x,y,z,obj, damage, type,nx,ny,nz)
	if x then 
		AddPFX("Demon1_hit",0.8,Vector:New(x,y,z) )
	end
end
--=============================================================================================
function Demon01:CustomOnDeath()
			if self._objTakenToThrow then
				GObjects:ToKill(self._objTakenToThrow)
				self._objTakenToThrow = nil
			end
end
--=============================================================================================
function Demon01:CustomUpdate()
	MDL.EnableNormalMaps(self._Entity,self.UseNormalMap)
end
--=============================================================================================
-- tail rotate
o._tailJoints = {"j_ogon_3","j_ogon_4", "j_ogon_5", "j_ogon_6", "j_ogon_7", "j_ogon_8", "j_ogon_9"}
o._tailWeights = { 0.5 , 0.6, 0.8, 0.7, 0.2, 0.5, 0.3}
o._rotBackSpd = 1.5
o._accumulateRotation = 0
o._accumulateRotation = {0,0,0,0,0,0,0}
--=============================================================================================
function Demon01:OnTick(delta)
	if self:IsRotating() then
		local ad = self._distToAngle		
		
		for i,v in self._tailJoints do
			local w = self._tailWeights[i]
			
			if ad < 0 then			
				self._accumulateRotation[i] = self._accumulateRotation[i] + self._lastVel * w
				if self._accumulateRotation[i]	> math.pi/4 then
					self._accumulateRotation[i] = math.pi/4
				end
			else
				self._accumulateRotation[i] = self._accumulateRotation[i] - self._lastVel * w
				
				if self._accumulateRotation[i]	< -math.pi/4 then
					self._accumulateRotation[i] = -math.pi/4
				end			
			end
			
		end		
		
	end
	
	for i,v in self._tailJoints do
		local w = self._tailWeights[i]
		if self._accumulateRotation[i] < 0 then
			self._accumulateRotation[i] = self._accumulateRotation[i] + delta*self._rotBackSpd * w
			if self._accumulateRotation[i] >= 0 then 
				self._accumulateRotation[i] = 0
			end
		elseif self._accumulateRotation[i] > 0 then
			self._accumulateRotation[i] = self._accumulateRotation[i] - delta*self._rotBackSpd * w
			if self._accumulateRotation[i] <= 0 then 
				self._accumulateRotation[i] = 0
			end				
		else
			self._accumulateRotation[i] = 0
		end
		
		local j = MDL.GetJointIndex(self._Entity, self._tailJoints[i] )  		
		MDL.ApplyJointRotation(self._Entity, j, 0,0,-self._accumulateRotation[i] )
	end		
	
end
--=============================================================================================
function Demon01:TeleportFX()
        AddPFX(self.AiParams.teleportPFX, 1.3 ,self.Pos)		
        ENTITY.EnableDraw( self._Entity, false, true )
end
----------------------
Demon01._CustomAiStates = {}
--=============================================================================================
Demon01._CustomAiStates.teleport = {
	name = "teleport",
}
--=============================================================================================
function Demon01._CustomAiStates.teleport:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
	actor:Stop()

	actor._disableHits = true
--    self._throwed = true
	self.active = true

--	actor:RotateToVector(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z, true)
	actor:SetAnim(aiParams.teleportAnim, false)
    
    actor._lastTeleportTime = brain._currentTime
    actor._teleportEndTime = brain._currentTime + aiParams.teleportTime
    
    self._state = 0
    
--    Game:Print("TELEPORTATION BEGIN et = "..actor._teleportEndTime.." ct = "..brain._currentTime)
end
--=============================================================================================
function Demon01._CustomAiStates.teleport:OnUpdate(brain)
	local actor = brain._Objactor   
	local aiParams = actor.AiParams

    if self._state == 1 then return end
    
    if actor._teleportEndTime < brain._currentTime then
--Game:Print("TELEPORTATION END et = "..actor._teleportEndTime.." ct = "..brain._currentTime)    
            -- pojawienie sie w docelowym miejscu      
        
        local v = Vector:New(brain._enemyLastSeenPoint.X - actor.Pos.X, 0 , brain._enemyLastSeenPoint.Z - actor.Pos.Z)
        v.X = v.X * 0.9
        v.Z = v.Z * 0.9
        
        actor.Pos:Add(v.X, 0, v.Z)
        actor.Pos.Y = brain._enemyLastSeenPoint.Y + 1
--        actor:Synchronize()
        
        AddPFX(aiParams.teleportShowPFX, 1.3 ,actor.Pos)		        
        ENTITY.SetPosition(actor._Entity,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
        
        ENTITY.EnableDraw( actor._Entity, true, true )       
       
        self.active = nil
        actor._lastTeleportTime = brain._currentTime
        self._state  = 1
    end
    
end
--=============================================================================================
function Demon01._CustomAiStates.teleport:OnRelease(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams

	brain._lastTeleportTime = brain._lastTeleportTime + FRand(0,1)
	self.active = false
    actor._disableHits = nil
--    Game:Print("TELEPORTATION RELEASE ")    	
end
--=============================================================================================
function Demon01._CustomAiStates.teleport:Evaluate(brain)
	if self.active then
		return 0.69
	else
        local actor = brain._Objactor    
        
        if brain.r_closestEnemy and actor.Animation ~= "magic1 "then
		    local actor = brain._Objactor
			local aiParams = actor.AiParams
            
            if brain._lastTeleportTime + aiParams.minDelayBetweenTeleport < brain._currentTime  then
				if brain._distToNearestEnemy < aiParams.teleportRangeMax and brain._distToNearestEnemy > aiParams.tleportRangeMin then
					--if math.random(100) < (8 - brain.r_closestEnemy._velocity) * 5 then
					--Game:Print("roll "..brain._distToNearestEnemy)
					return 0.54
					--end
				end
			end
		end
	end
	return 0
end