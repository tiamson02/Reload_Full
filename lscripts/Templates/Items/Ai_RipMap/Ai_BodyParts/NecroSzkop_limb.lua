--o.OnInitTemplate = CItem.StdOnInitTemplate

function NecroSzkop_limb:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
    ENTITY.SetVelocity( self._Entity , 0,13,0 );
    ENTITY.SetAngularVelocity( self._Entity , 10,0 ,0 );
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