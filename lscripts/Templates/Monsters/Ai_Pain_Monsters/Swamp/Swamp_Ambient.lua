--================================================================================================================
function Swamp_Ambient:OnCreateEntity()
	self._lastPlayedDamage = 0
	self._bindedPos = {}
	self._addSome = 0
	self._currentWaterImapct = 0
	self._currentCircle = 0
	self._objONWaterImpact = {}

	self._currentWaterImpact = 0
	self._waterImpact = {}

	self._oldRagdollColGroup = MDL.GetRagdollCollisionGroup(self._Entity)
	MDL.SetRagdollCollisionGroup(self._Entity, ECollisionGroups.Noncolliding)

	self:PO_Create(BodyTypes.Simple,nil, ECollisionGroups.Noncolliding)
			Game.MegaBossHealth = nil
			Game.MegaBossHealthMax = nil
			Game._BossCompassIcon = {nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil}
	--self:ABeffectON()
end 