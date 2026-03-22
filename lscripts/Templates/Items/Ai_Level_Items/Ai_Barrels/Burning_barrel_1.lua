o.OnInitTemplate = CItem.StdOnInitTemplate

function Burning_barrel_1:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
        local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity)
        local _Fire = AddPFX("barell_firefly",1,Vector:New(self.Pos.X, self.Pos.Y , self.Pos.Z))
        ENTITY.RegisterChild(self._Entity, _Fire)
end
