o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
	if self.IfEffect then
	i = self.Scale *3.3
	--self.Destroy.EffectScale = i * 5 * 1.6
	BindFX(self._Entity,"swieczkagreen", 0.6*i , nil, 0,3.1*i,0)
	end
end
