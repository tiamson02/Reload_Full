o.OnInitTemplate = CItem.StdOnInitTemplate

function tesla_generator_3:OnCreateEntity()
ENTITY.EnableNetworkSynchronization(self._Entity)
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed)
	if self.IfEffect then
	i = self.Scale
	self.Destroy.EffectScale = i * 3.3 * 0.3
	BindFX(self._Entity,"generator_blue", 1.5*3.3*i , nil, -9.4*3.3*i,7.8*3.3*i,-1.6*3.3*i)
--	BindLight(self._Entity,"BlueBlinkLight.CLight",nil,-34*i,24*i,-5*i,nil,nil,nil,i * 3.3 * 12,i * 3.3 *3,false)
	--self.BaseScale = i *10
	end
end


