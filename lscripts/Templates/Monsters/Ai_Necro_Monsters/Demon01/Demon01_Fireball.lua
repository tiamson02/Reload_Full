--============================================================================
function Demon01_Fireball:OnPrecache()
    Cache:PrecacheParticleFX(self.fx)
end
--============================================================================
function Demon01_Fireball:OnCreateEntity()
    local pfx = AddPFX(self.fx,self.fxscale)
    ENTITY.RegisterChild(self._Entity,pfx)
    ENTITY.EnableDraw(self._Entity,false)
	self:PO_Create(BodyTypes.Simple,0.2,ECollisionGroups.Noncolliding)
	ENTITY.PO_EnableGravity(self._Entity,false)
	self.timer = 3
	self:BindSound("actor/samurai/samurai-fireball",4,28,false)			
end
--============================================================================
function Demon01_Fireball:OnUpdate()
	if self.timer then
		self.timer = self.timer - 1
		if self.timer < 0 then
			self.timer = nil
			ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.HCGNormalNCWithSelf)
			ENTITY.EnableCollisions(self._Entity, true)
		end 
	end
end
--============================================================================
function Demon01_Fireball:OnCollision(x,y,z,nx,ny,nz,e)
	if e then
		local obj = EntityToObject[e]
		if obj then
			if obj.OnDamage then
				obj:OnDamage(self.damage, self.ObjOwner)
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],252,172,90, 3, 12, 6, 0.05,0.2,0.2"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
---------------------------------------------------------------------------
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 8, g.ExplosionCamDistance, 1.5, 1.5, false)
    end
    -- special FX
    SOUND.Play3D("weapons/grenadelauncher/weapon_grenade_explode",x,y,z,30,200)          
    AddPFX("Ai_GrenadeWarp",0.7,Vector:New(x,y,z))
    AddPFX("explo_dragonfireball",1.0,Vector:New(x,y,z))
---------------------------------------------------------------------------
                PlaySound3D("actor/samurai/samurai-fireball-hit",x,y,z)
			end
		else
            PlaySound3D("actor/nun/nun-charm-shoot",x,y,z,25,70)
            ENTITY.PO_Enable(self._Entity, false)
            if self.ObjOwner then
				WORLD.Explosion2(x,y,z, 0.01, 6, self.ObjOwner._Entity, AttackTypes.Fireball, 0)
			else
				WORLD.Explosion2(x,y,z, 0.01, 6, nil, AttackTypes.Fireball, 0)
			end
		end
	end
	GObjects:ToKill(self)
end
