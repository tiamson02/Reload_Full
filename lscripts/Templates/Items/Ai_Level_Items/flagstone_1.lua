o.OnInitTemplate = CItem.StdOnInitTemplate

function flagstone_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
