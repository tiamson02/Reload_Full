o.OnInitTemplate = CItem.StdOnInitTemplate

function Chair_2:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
