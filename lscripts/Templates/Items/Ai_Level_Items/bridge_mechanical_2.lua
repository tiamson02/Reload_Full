o.OnInitTemplate = CItem.StdOnInitTemplate

function bridge_mechanical_2:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed )
end
