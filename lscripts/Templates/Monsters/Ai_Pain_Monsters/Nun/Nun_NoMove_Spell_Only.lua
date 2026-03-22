function Nun_NoMove_Spell_Only:OnInitTemplate()
    self:SetAIBrain()
end

function Nun_NoMove_Spell_Only:OnCreateEntity()
    self._AIBrain._lastThrowTime = -200
end
