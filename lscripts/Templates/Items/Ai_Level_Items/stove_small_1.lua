o.OnInitTemplate = CItem.StdOnInitTemplate

function stove_small_1:OnCreateEntity()
	if self.Pinned then
    self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
end

