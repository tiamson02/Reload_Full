o.OnInitTemplate = CItem.StdOnInitTemplate

function wooden_box_1_unpin:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end

