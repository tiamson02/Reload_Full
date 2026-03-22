o.OnInitTemplate = CItem.StdOnInitTemplate

function Chair_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
