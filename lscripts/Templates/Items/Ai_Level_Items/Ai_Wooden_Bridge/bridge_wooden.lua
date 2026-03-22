o.OnInitTemplate = CItem.StdOnInitTemplate

function bridge_wooden:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed )
end
