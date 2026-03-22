--=======================================================
function Officer:OnInitTemplate()
    self:SetAIBrain()
    self._AIBrain._lastTimeRaid = FRand(-4,0)
end
--=======================================================
function o:Dieflare()
self._daf=self:BindFX("shotgunHitWall",0.5,'gun',-0.35,-1,0)
end
--=======================================================
function o:EFL()
PARTICLE.Die(self._daf)
end
--=======================================================
function o:ThrowFlare()
	local aiParams = self.AiParams
	local idx  = MDL.GetJointIndex(self._Entity,aiParams.throwItemBindTo)

	local x,y,z = MDL.TransformPointByJoint(self._Entity, idx, aiParams.throwItemBindToOffset.X,aiParams.throwItemBindToOffset.Y, aiParams.throwItemBindToOffset.Z)
	local obj = GObjects:Add(TempObjName(),CloneTemplate(aiParams.ThrowableItem))
	obj.ObjOwner = self
	obj._joint = idx
	obj.Pos.X = x
	obj.Pos.Y = y
	obj._raid = y
	obj.Pos.Z = z
	obj:Apply()
	obj:Synchronize()
	
	local v = Vector:New(math.sin(self.angle), 0, math.cos(self.angle))
	v:Normalize()
	
	local x1,y1,z1 = x,y,z
	local x2,y2,z2 = x1 + v.X, y1 + v.Y, z1 + v.Z
	v = Vector:New(x2 - x1, y2 - y1, z2 - z1)
	v:Normalize()
	v.Y = 10
	v:MulByFloat(aiParams.flareVelUP)
	ENTITY.SetVelocity(obj._Entity,v.X,v.Y,v.Z)
end
--=======================================================
o._CustomAiStates = {}
o._CustomAiStates.callRaid = {
	name = "callRaid",
}
--=======================================================
function o._CustomAiStates.callRaid:OnInit(brain)
	local actor = brain._Objactor
	-- tutaj trace do gory nad graczem?
	--if b then
	--	return
	--end
	actor:Stop()
	self.active = true
	actor._disableHits = true
	actor:SetAnim("raca", false)

	Game.CallOfficerArtilleryNum = Game.CallOfficerArtilleryNum + 1
end
--=======================================================
function o._CustomAiStates.callRaid:OnUpdate(brain)
	local actor = brain._Objactor
	if actor.Animation ~= "raca" or not actor._isAnimating then
		self.active = false
		brain._lastTimeRaid = brain._currentTime + FRand(0,actor.AiParams.timeBetweenRaids*0.3)
	end
end
--=======================================================
function o._CustomAiStates.callRaid:OnRelease(brain)
	local actor = brain._Objactor
	actor._disableHits = false
end
--=======================================================
function o._CustomAiStates.callRaid:Evaluate(brain)
	if self.active then
		return 0.65
	end
	local actor = brain._Objactor
	if brain.r_closestEnemy and not actor._state ~= "ATTACKING" then
		if brain._lastTimeRaid + actor.AiParams.timeBetweenRaids < brain._currentTime then
			if brain._distToNearestEnemy > actor.AiParams.minDistToPlayerRaid then
				--Game:Print((brain._lastTimeRaid + actor.AiParams.timeBetweenRaids).." !!!! "..brain._currentTime)
			    return 0.7
			end
        end
	end
	return 0
end
--=======================================================