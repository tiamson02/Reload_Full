--============================================================================
function ShadowFireball_burn:OnPrecache()
    Cache:PrecacheParticleFX(self.burninFX)
    Cache:PrecacheParticleFX(self.FXwhileFlying)
    Cache:PrecacheDecal(self.Decal)
end
--============================================================================
function ShadowFireball_burn:CreateFireLight()
    local obj = CloneTemplate("lampka_Light.CLight")
    obj.Pos:Set(self.Pos.X,self.Pos.Y,self.Pos.Z)
    obj:Apply()
    self._bindedLight = obj
end
--============================================================================
function ShadowFireball_burn:OnCreateEntity()
	
	self:PO_Create(BodyTypes.Simple,0.2,ECollisionGroups.Particles)
	ENTITY.EnableCollisions(self._Entity, true)
	ENTITY.RemoveFromIntersectionSolver(self._Entity)
	    
   	local angle = math.random(0,360)
	local x = math.sin(angle) + math.cos(angle)
	local z = math.cos(angle) - math.sin(angle)
	local y = math.random(50,60)* 0.01
	local force = FRand(7, 15) * FRand(8, 15)
	
	--Game:Print("PO HItx "..self.Pos.X)
	ENTITY.PO_Hit(self._Entity,self.Pos.X,self.Pos.Y,self.Pos.Z,x * force,y * force,z * force)
	ENTITY.EnableDraw(self._Entity,false)
    
	    self.pfx = AddPFX(self.FXwhileFlying, self.whileFlyingSize)

    ENTITY.RegisterChild(self._Entity,self.pfx)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    self.OnDamage = nil

    self:CreateFireLight()
end
--============================================================================
function ShadowFireball_burn:OnUpdate()

-- light update
    if self._bindedLight then
            self._bindedLight:OnUpdate()
	end
end
--============================================================================
function ShadowFireball_burn:OnCollision(x,y,z,nx,ny,nz,e)
    ENTITY.Release(self.pfx)
    self.pfx = nil
    local pfx = AddPFX(self.burninFX,FRand(0.4, 0.7))

	if self.Decal then
        local v = Vector:New(ENTITY.GetVelocity(self._Entity))
        v:Normalize()
    
        local b,d,x,y,z,nx,ny,nz,he,e = WORLD.LineTraceFixedGeom(x-v.X,y-v.Y,z-v.Z,x+v.X,y+v.Y,z+v.Z)
        if b and e then
            ENTITY.SpawnDecal(e,self.Decal,x,y,z,0,1,0)
        end
    end

	ENTITY.RegisterChild(self._Entity,pfx)
	ENTITY.PO_Enable(self._Entity, false)
	ENTITY.SetVelocity(self._Entity, 0,0,0)
		self.Pos.X = x
		self.Pos.Y = y
		self.Pos.Z = z
end
--============================================================================
function ShadowFireball_burn:OnRelease()
		if self._bindedLight then
		       	ENTITY.Release( self._bindedLight._Entity )
			self._bindedLight = nil
		end
end
--============================================================================
