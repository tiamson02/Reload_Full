o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Fixed)
end
--=========================================================================
function o:RestoreFromSave() 
	MESH.SetDefaultMaterial(self._Entity,"defaultNTUatest2sided")
end