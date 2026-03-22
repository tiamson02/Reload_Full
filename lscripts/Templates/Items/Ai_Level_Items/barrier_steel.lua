o.OnInitTemplate = CItem.StdOnInitTemplate

function barrier_steel:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
end