--===================================================================================
function o:OnCreateEntity()

	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end

end
--===================================================================================
function barrel_2:CustomOnDeath()
		local obj = GObjects:Add(TempObjName(),CloneTemplate("SmokeGas.CItem"))      
        obj.ObjOwner = self
		obj.Pos:Set(self.Pos)
        obj:Apply()
end
