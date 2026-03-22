o.OnInitTemplate = CItem.StdOnInitTemplate

function ammo_box_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
