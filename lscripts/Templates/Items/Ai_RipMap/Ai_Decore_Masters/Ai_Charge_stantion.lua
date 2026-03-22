--o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	self._angler = 0
	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
end
--============================================================================
function o:Tick(delta)
	if self.IsRotate then
		self._angler = self._angler + delta * self.RotateSpeed
		local q = Quaternion:New_FromEuler(0,-self._angler,0)
		ENTITY.SetRotationQ(self._Entity, q.W, q.X, q.Y, q.Z)
	end
end
--============================================================================
function o:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end