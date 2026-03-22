o.OnInitTemplate = CItem.StdOnInitTemplate

function wooden_tower_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil,ECollisionGroups.Fixed )
end

