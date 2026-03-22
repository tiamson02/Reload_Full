o.OnInitTemplate = CItem.StdOnInitTemplate

function tesla_generator_5:OnCreateEntity()
ENTITY.EnableNetworkSynchronization(self._Entity)
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed)
	if self.IfEffect then
	i = self.Scale
	self.Destroy.EffectScale = i * 3.3 * 0.5
	BindFX(self._Entity,"generator_blue", 1.5*3.3*i , nil, -5.1*3.3*i,5.3*3.3*i,-0.93*3.3*i)
--	BindLight(self._Entity,"BlueBlinkLight.CLight",nil,-22*i,10*i,0,nil,nil,nil,i * 3.3 * 12,i * 3.3 *3,false)
	end
end


