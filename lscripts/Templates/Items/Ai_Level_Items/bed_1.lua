o.OnInitTemplate = CItem.StdOnInitTemplate

function bed_1:OnCreateEntity()
ENTITY.EnableNetworkSynchronization(self._Entity)
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
end


