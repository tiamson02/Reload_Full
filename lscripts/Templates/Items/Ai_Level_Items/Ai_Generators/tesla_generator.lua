o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil,ECollisionGroups.Fixed )
	if self.IfEffect then
	i = self.Scale
	self.Destroy.EffectScale = i * 5 * 0.3
	BindFX(self._Entity,"generator_blue", 1*5*i , nil, -3.85*5*i,3.58*5*i,-1.8*5*i)
--	BindLight(self._Entity,"BlueBlinkLight.CLight",nil,-20*i,20*i,0,nil,nil,nil,i * 3.3 * 12,i * 3.3 *3,false)
	end
end