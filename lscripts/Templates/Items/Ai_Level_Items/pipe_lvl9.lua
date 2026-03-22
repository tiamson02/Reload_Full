o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMeshNonConvex)
	end

end