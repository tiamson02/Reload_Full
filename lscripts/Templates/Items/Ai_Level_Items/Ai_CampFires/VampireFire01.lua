o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	-- ugly hack - entity change for create po
	local oldEnt = self._Entity

	if self.Pinned then
		self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMeshNonConvex)
	end

	-- entity restore
	self._Entity = oldEnt
end