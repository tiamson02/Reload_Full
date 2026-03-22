function Vampire_throw_only:OnInitTemplate()
    self:SetAIBrain()
end
--====================================================================
function Vampire_throw_only:OnCreateEntity()

    self._AIBrain._lastThrowTime = FRand(0, 0.1)
	self._time=INP.GetTime()
end
