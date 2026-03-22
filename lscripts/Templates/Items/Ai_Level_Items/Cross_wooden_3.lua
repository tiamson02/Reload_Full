o.OnInitTemplate = CItem.StdOnInitTemplate

function Cross_wooden_3:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
end
