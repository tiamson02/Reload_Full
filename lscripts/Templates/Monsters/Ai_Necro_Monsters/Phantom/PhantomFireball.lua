--====================================================================================
function PhantomFireball:OnPrecache()
    Cache:PrecacheParticleFX(self.fx)
end
--====================================================================================
function PhantomFireball:OnCreateEntity()
    local pfx = AddPFX(self.fx, self.fxScale )
    ENTITY.RegisterChild(self._Entity,pfx)
    ENTITY.EnableDraw(self._Entity,false)

    self:PO_Create(BodyTypes.Simple,0.2,ECollisionGroups.Noncolliding)
    ENTITY.PO_EnableGravity(self._Entity,false)
    self.timer = 7    
    self.TimeToLive = self.ObjOwner.FireballDeathTimer
    --self:BindSound("actor/samurai/samurai-fireball",4,28,false)			
end
--====================================================================================
function PhantomFireball:OnUpdate()  
	if self.timer then
		self.timer = self.timer - 1
		if self.timer < 0 then
			self.timer = nil
			ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.HCGNormalNCWithSelf)
			ENTITY.EnableCollisions(self._Entity, true)
		end 
	end        
end
--====================================================================================
function PhantomFireball:OnCollision(x,y,z,nx,ny,nz,e)
	if e then
		local obj = EntityToObject[e]
		if obj then
			if obj.OnDamage then
				obj:OnDamage(self.damage, self.ObjOwner)
                --PlaySound3D("actor/samurai/samurai-fireball-hit",x,y,z)
			end
		else
            --PlaySound3D("actor/nun/nun-charm-shoot",x,y,z,25,70)
            ENTITY.PO_Enable(self._Entity, false)

            if self.ObjOwner then
			Explosion(x,y,z, self.ExplosionStrength, self.DamageRange, self.ObjOwner._Entity, AttackTypes.Fireball, self.damage,0, false)
		else
			Explosion(x,y,z, 0.01, self.DamageRange, nil, AttackTypes.Fireball, self.damage,0,false)
		end
		end
	end	
    
    self:ExplosionFX(self._Entity,x,y,z,nx,ny,nz)
    
	GObjects:ToKill(self)        
end
--====================================================================================
function PhantomFireball:ExplosionFX(entity,x,y,z,nx,ny,nz)

    --local x,y,z = ENTITY.GetPosition(entity)   
    local vx,vy,vz = ENTITY.GetVelocity(entity)    

    -- sound
    SOUND.Play3D("weapons/machinegun/rocket_hit",x,y,z,30,200)

    AddPFX("phantom_explo", 2.6, Vector:New(x,y,z) )
    AddPFX("phantom_teleport", 1.2, Vector:New(x,y,z) )

    -- light
    local lx,ly,lz = x+nx*2,y+ny*2,z+nz*2
    local obj = EntityToObject[entity]
    if obj then
        obj:DestroyLightEffect(obj.DestroyLight,lx,ly+1.5,lz)
    end
--------------------
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, 100, 0.5, 0.5, false)
    end
--------------------
end