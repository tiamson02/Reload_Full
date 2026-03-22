o.OnInitTemplate = CItem.StdOnInitTemplate
--=========================================================================
function o:OnCreateEntity()
	if self.Create_PO then
		self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
			else
		self:PO_Create(BodyTypes.FromMesh, nil, ECollisionGroups.Noncolliding)
	end
end