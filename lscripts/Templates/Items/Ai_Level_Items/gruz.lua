o.OnInitTemplate = CItem.StdOnInitTemplate

function gruz:OnCreateEntity()
	self:PO_Create( BodyTypes.FromMesh, nil, ECollisionGroups.Fixed)
	--self._burning = true
end
