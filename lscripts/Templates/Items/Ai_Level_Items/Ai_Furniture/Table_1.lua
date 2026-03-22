o.OnInitTemplate = CItem.StdOnInitTemplate

function Table_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
