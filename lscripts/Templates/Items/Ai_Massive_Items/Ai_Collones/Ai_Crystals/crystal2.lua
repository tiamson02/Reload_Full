o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMeshNonConvex)
	end
    if self.IfEffect then
	i = self.Scale
	Game:Print(' rob sie chamie')
	self.Destroy.EffectScale = i * 3.3 * 0.8
	BindFX(self._Entity,"crystalfx", 1*3.3*i , nil, 0*3.3*i,1*3.3*i,0*3.3*i)  --pozycja, 1/skala ,  skala
	BindFX(self._Entity,"crystalfx", 1.1*3.3*i , nil, 0*3.3*i,-1*3.3*i,0*3.3*i)
	end
end
