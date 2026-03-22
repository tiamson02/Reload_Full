--============================================================================
function Ai_ROE_Sign_Teleport_Viol:OnCreateEntity()
	MDL.SetAnim(self._Entity,"idle",true,0.5)
	MDL.SetTexture(self._Entity, "Ai_ROE_Easter_egg_add", "Ai_ROE_Easter_egg_add_viol")
	self:BindSound("Atmosphere/SW2_Content/Roe_Sign_ambient_loop",5,15,true)
end
--============================================================================
function Ai_ROE_Sign_Teleport_Viol:RestoreFromSave()
	MDL.SetAnim(self._Entity,"idle",true,0.5)
	MDL.SetTexture(self._Entity, "Ai_ROE_Easter_egg_add", "Ai_ROE_Easter_egg_add_viol")
end
--============================================================================
function Ai_ROE_Sign_Teleport_Viol:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end