o.OnInitTemplate = CItem.StdOnInitTemplate

function floor_star_shaped:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil,ECollisionGroups.Fixed )
end
