function o:OnInitTemplate()
    self:SetAIBrain()
end
--=========================================================================
function o:OnCreateEntity()
	MDL.SetMaterial(self._Entity,"palskinned2sided")
end
--=========================================================================
function o:RestoreFromSave() 
	MDL.SetMaterial(self._Entity,"") 
	MDL.SetMaterial(self._Entity,"palskinned2sided")
 end