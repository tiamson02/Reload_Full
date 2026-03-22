--====================================================================================
function After_death_skeleton:OnApply()
    MDL.SetRagdollLinearDamping(self._Entity,0.5)
    MDL.SetRagdollAngularDamping(self._Entity,0.5)
    self:EnableRagdoll(true)
    self._enabledRD = true
    self._died = true
    self._deathTimer = 111
end
--====================================================================================
function After_death_skeleton:OnCreateEntity()

		if self.s_SubClass.GibEmitters then
			for i,v in self.s_SubClass.GibEmitters do
				local gibFX = v[2]
				if self._forceGibFX then
					gibFX = self._forceGibFX
				end
				self:BindFX("CAboss_ScorpionTank_Smoke03",0.4,v[1], nil,nil,nil, v[3])
			end
		end
end