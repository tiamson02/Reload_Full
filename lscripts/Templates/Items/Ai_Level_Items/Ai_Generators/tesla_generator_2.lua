o.OnInitTemplate = CItem.StdOnInitTemplate

function tesla_generator_2:OnCreateEntity()
ENTITY.EnableNetworkSynchronization(self._Entity)
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed)
	if self.IfEffect then
	i = self.Scale
	self.Destroy.EffectScale = i * 7 * 0.3
	BindFX(self._Entity,"generator_blue", 1.5*3.3*i , nil, 4.0*3.3*i,5.6*3.3*i,-2.4*3.3*i)
--	BindLight(self._Entity,"BlueBlinkLight.CLight",nil,20*i,16*i,-10*i,nil,nil,nil,i * 3.3 * 12,i * 3.3 *3,false)
	end
end


