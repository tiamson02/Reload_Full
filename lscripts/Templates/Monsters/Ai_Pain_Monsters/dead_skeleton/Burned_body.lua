--====================================================================================
function Burned_body:OnApply()
    MDL.SetRagdollLinearDamping(self._Entity,0.5)
    MDL.SetRagdollAngularDamping(self._Entity,0.5)
    self:EnableRagdoll(true)
    self._enabledRD = true
    self._died = true
    self._deathTimer = 230
end
--====================================================================================
function Burned_body:OnCreateEntity()

		if self.s_SubClass.GibEmitters then
			for i,v in self.s_SubClass.GibEmitters do
				local gibFX = v[2]
				if self._forceGibFX then
					gibFX = self._forceGibFX
				end
				self:BindFX("RFT_burn",0.08,v[1], nil,nil,nil, v[3])
			end
		end
end
--====================================================================================