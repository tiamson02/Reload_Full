function SmokeGas:OnPrecache()
    Cache:PrecacheParticleFX(self.GasFX)
end

function SmokeGas:OnCreateEntity()
--	self:PO_Create(BodyTypes.Simple,0.2,ECollisionGroups.Particles)
--	ENTITY.EnableCollisions(self._Entity, true)
--    ENTITY.RemoveFromIntersectionSolver(self._Entity)

	
    ENTITY.EnableDraw(self._Entity,false)
    
    self.pfx = AddPFX(self.GasFX, self.GasFxScale)		
	
    ENTITY.RegisterChild(self._Entity,self.pfx)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    self.OnDamage = nil    
end

function SmokeGas:OnUpdate()
    if math.random(100) < 5 then
		for i,v in Actors do		-- a itemy?
			if v.OnDamage and v.Health > 0 then
				local dist = Dist3D(v._groundx,v._groundy,v._groundz,self.Pos.X, self.Pos.Y, self.Pos.Z)
				if dist < self.HPDrainDistance then
					v:OnDamage(FRand(self.HPDrain * 0.8, self.HPDrain * 1.2), self.ObjOwner, AttackTypes.Fire, self.Pos.X, self.Pos.Y, self.Pos.Z)
				end
			end
		end
         
	if not Player.HasGasMask then                        
		if Player and Player.Health > 0 then
			local dist = Dist3D(Player._groundx,Player._groundy,Player._groundz,self.Pos.X, self.Pos.Y, self.Pos.Z)
			if dist < self.HPDrainDistance then
				Player:OnDamage(FRand(self.HPDrain * 0.8, self.HPDrain * 1.2), self.ObjOwner, AttackTypes.Fire)
--------------------------------------------------
--			AddAction({{"Customfade:0,50,0,3,80"}})
--------------------------------------------------
			end
		end
	 end

    end

end
