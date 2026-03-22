o.OnInitTemplate = CItem.StdOnInitTemplate
--=========================================================================
function o:OnCreateEntity()
	if self.Create_PO then
		self:PO_Create(BodyTypes.FromMesh)
			else
		self:PO_Create(BodyTypes.FromMesh, nil, ECollisionGroups.Noncolliding)
	end
end
