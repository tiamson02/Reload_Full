o.OnInitTemplate = CItem.StdOnInitTemplate

function Stone_Large_v1:OnCreateEntity()
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
end
