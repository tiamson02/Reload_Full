o.OnInitTemplate = CItem.StdOnInitTemplate

function bridge_wooden_short:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed )
end
