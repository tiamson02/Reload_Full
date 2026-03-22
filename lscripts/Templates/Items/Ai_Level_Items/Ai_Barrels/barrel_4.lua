o.OnInitTemplate = CItem.StdOnInitTemplate
--===================================================================================
function o:OnCreateEntity()

	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end

end