o.OnInitTemplate = CItem.StdOnInitTemplate
--=========================================================================
function o:OnCreateEntity()
	--self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
    if self.Invisible then
        ENTITY.EnableDraw(self._Entity, false)
    end
	if Editor.Enabled then
		ENTITY.SetPosition(self._Entity,self.Pos.X,self.Pos.Y-2.5,self.Pos.Z)
	end
end
--=========================================================================
function o:RestoreFromSave() 
	MESH.SetDefaultMaterial(self._Entity,"defaultNTUatest2sided")
end