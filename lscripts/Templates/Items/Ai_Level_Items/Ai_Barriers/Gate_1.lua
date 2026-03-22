o.OnInitTemplate = CItem.StdOnInitTemplate

function Gate_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
