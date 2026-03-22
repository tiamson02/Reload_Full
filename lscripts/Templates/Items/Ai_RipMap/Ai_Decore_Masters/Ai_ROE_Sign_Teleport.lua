--============================================================================
function Ai_ROE_Sign_Teleport:OnCreateEntity()
	MDL.SetAnim(self._Entity,"idle",true,0.5)
	self:BindSound("Atmosphere/SW2_Content/Roe_Sign_ambient_loop",5,15,true)
end
--============================================================================
function Ai_ROE_Sign_Teleport:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end