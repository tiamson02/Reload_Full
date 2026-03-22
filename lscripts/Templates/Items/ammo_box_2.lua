--o.OnInitTemplate = CItem.StdOnInitTemplate

function ammo_box_2:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
