--o.OnInitTemplate = CItem.StdOnInitTemplate

function Demon01_arm:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
    	local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity)
        local _Blood = AddPFX("Blooddrops_stejki",1.0,Vector:New(self.Pos.X, self.Pos.Y , self.Pos.Z))
        ENTITY.RegisterChild(self._Entity, _Blood)
end

function o:OnPrecache()
    Cache:PrecacheParticleFX("Blooddrops_stejki")
end

function o:OnUpdate()
    self.Timer = self.Timer - 1
    if self.Timer == 0 then
        GObjects:ToKill(self)
    end
end