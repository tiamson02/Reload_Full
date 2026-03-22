o.OnInitTemplate = CItem.StdOnInitTemplate

function tesla_generator_6:OnCreateEntity()
	ENTITY.EnableNetworkSynchronization(self._Entity)
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed)

	if self.IfEffect then
	i = self.Scale
	self.Destroy.EffectScale = i * 3.3 * 0.5
	BindFX(self._Entity,"generator_blue", 1.5*3.3*i , nil, 0.07*3.3*i,3.9*3.3*i,0.7*3.3*i)  --pozycja, 1/skala ,  skala
	BindFX(self._Entity,"generator_blue", 1.5*3.3*i , nil, 0.07*3.3*i,3.8*3.3*i,-1.6*3.3*i)
	--BindLight(self._Entity,"BlueBlinkLight.CLight",nil,0,35,0,nil,nil,nil,20,1.4,false)
	end
end

