o.OnInitTemplate = CItem.StdOnInitTemplate

function steel_box01_medium:OnCreateEntity()
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
end
