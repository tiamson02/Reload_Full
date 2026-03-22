o.OnInitTemplate = CItem.StdOnInitTemplate

function crucifix_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
end
