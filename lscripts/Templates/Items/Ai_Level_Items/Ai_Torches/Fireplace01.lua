o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	-- ugly hack - entity change for create po
	local oldEnt = self._Entity
	if self._PhysProxyEntity and self.Pinned then
		self._Entity = self._PhysProxyEntity
	end
	
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMeshNonConvex)
	end

	-- entity restore
	self._Entity = oldEnt
end