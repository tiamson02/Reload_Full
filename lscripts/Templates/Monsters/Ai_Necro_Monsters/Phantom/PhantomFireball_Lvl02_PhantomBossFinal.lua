function PhantomFireball_Lvl02_PhantomBossFinal:OnPrecache()
    Cache:PrecacheParticleFX(self.fx)
end

function PhantomFireball_Lvl02_PhantomBossFinal:OnCreateEntity()
    local pfx = AddPFX(self.fx,0.15)
    ENTITY.RegisterChild(self._Entity,pfx)
    ENTITY.EnableDraw(self._Entity,false)

    self:PO_Create(BodyTypes.Simple,0.2,ECollisionGroups.Noncolliding)
    ENTITY.PO_EnableGravity(self._Entity,false)
    self.timer = 6    
    self.TimeToLive = self.ObjOwner.FireballDeathTimer
    --self:BindSound("actor/samurai/samurai-fireball",4,28,false)			
end

function PhantomFireball_Lvl02_PhantomBossFinal:OnUpdate()  
	if self.timer then
		self.timer = self.timer - 1
		if self.timer < 0 then
			self.timer = nil
			ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.HCGNormalNCWithSelf)
			ENTITY.EnableCollisions(self._Entity, true)
		end 
	end        
end

function PhantomFireball_Lvl02_PhantomBossFinal:OnCollision(x,y,z,nx,ny,nz,e)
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
				Explosion(x,y,z, 0.01, self.DamageRange, self.ObjOwner._Entity, AttackTypes.Fireball, 0)
			else
				Explosion(x,y,z, 0.01, self.DamageRange, nil, AttackTypes.Fireball, 0)
			end
		end
	end	
    
    self:ExplosionFX(self._Entity,x,y,z,nx,ny,nz)
    
	GObjects:ToKill(self)        
end

-------------------------------------------------------------------------------
function PhantomFireball_Lvl02_PhantomBossFinal:ExplosionFX(entity,x,y,z,nx,ny,nz)

    --local x,y,z = ENTITY.GetPosition(entity)   
    local vx,vy,vz = ENTITY.GetVelocity(entity)    

    --Log("Rocket.ExplosionFX 2\n")
    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    --Log("Rocket.ExplosionFX 2.5\n")
    if b and e and not EntityToObject[e] then ENTITY.SpawnDecal(e,'rockethole',dx,dy,dz,dnx,dny,dnz) end
    
    -- sound
    --Log("Rocket.ExplosionFX 3\n")
    SOUND.Play3D("weapons/machinegun/rocket_hit",x,y,z,30,200)
    
    --Log("Rocket.ExplosionFX 4\n")
    local r = Quaternion:New_FromNormal(nx,ny,nz)
    --AddPFX("Grenade",0.4,Vector:New(x,y,z),r)                

    AddObject("FX_PhantomFireballExplode.CActor",1,Vector:New(x,y,z),r,true) 

    
    --Log("Rocket.ExplosionFX 5\n")
    -- physical parts
    if Game.GMode == GModes.SingleGame then 
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(4,6) -- how many (min,max)
        for i = 1, n do
            local ke = AddItem("KamykWybuchRakieta.CItem",0.6,Vector:New(px+FRand(-0.2,0.2),py+FRand(-0.2,0.2),pz+FRand(-0.2,0.2)),
                false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            vx,vy,vz  = r:TransformVector(FRand(-30,30),FRand(22,34),FRand(-30,30))
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(1,2)) -- lifetime (min,max)
            --ENTITY.PO_SetPinned(ke,true)
        end
    end
    
    -- light
    local lx,ly,lz = x+nx*2,y+ny*2,z+nz*2
    local obj = EntityToObject[entity]
    if obj then
        obj:DestroyLightEffect(obj.DestroyLight,lx,ly+1.5,lz)
    end

    
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, 150, 0.5, 0.5, false)
    end

end
