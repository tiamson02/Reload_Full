-------------------------------------------------------------------------------
function ExplosiveShells:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"ExplosiveShells.CItem")

        self:PO_Create(BodyTypes.Sphere,0.001,ECollisionGroups.Particles)    

    ENTITY.EnableCollisions(self._Entity,true,0,0)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    ENTITY.PO_EnableGravity(self._Entity,false)
    self._time = 0
    self._lPos = Vector:New(self.Pos)
    self._StartPos = Vector:New(self.Pos)
    ENTITY.PO_SetMissile(self._Entity)
end
--============================================================================
function ExplosiveShells:OnPrecache()
	Cache:PrecacheParticleFX("Ai_Blast_warp")
	Cache:PrecacheParticleFX("Ai_ExplosiveShellsFX")
	Cache:PrecacheParticleFX("Ai_GrenadeWarp")
	Cache:PrecacheParticleFX("ShadowFireball_burn")
	Cache:PrecacheItem("hainKamyk.CItem")     
	Cache:PrecacheDecal("rockethole")                
end
-------------------------------------------------------------------------------
function ExplosiveShells:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then   
        self:OnCollision(self.Pos.X,self.Pos.Y,self.Pos.Z,0,-1,0)
    end
end
-------------------------------------------------------------------------------
function ExplosiveShells:Tick(delta)    
    
    self._time = self._time + delta    
    
    local x,y,z = ENTITY.GetPosition(self._Entity)
    local vx,vy,vz,vl = ENTITY.GetVelocity(self._Entity)    
    
    ENTITY.RemoveFromIntersectionSolver(self.ObjOwner._Entity)
    ENTITY.RemoveFromIntersectionSolver(self._Entity)    
    local b,d,lx,ly,lz,nx,ny,nz,he,e = WORLD.LineTrace(self._lPos.X,self._lPos.Y,self._lPos.Z,x,y,z)            
    ENTITY.AddToIntersectionSolver(self.ObjOwner._Entity)
    ENTITY.AddToIntersectionSolver(self._Entity)
    
    self._lPos:Set(x,y,z)

    if b then 
        if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then 
            self:InDeathZone(lx,ly,lz,"wat")
        else
            local cg = ENTITY.PO_GetCollisionGroup(e)
            if not CheckStartGlass(he,lx,ly,lz,0.3,vx,vy,vz) and cg~=7 and cg~=8 then
                self:OnCollision(lx,ly,lz,nx,ny,nz,e)
            end
        end
    end    

end
-------------------------------------------------------------------------------
function ExplosiveShells:OnCollision(x,y,z,nx,ny,nz,e,h_me,h_other,vx,vy,vz,vl)   
    if not vx then
        vx,vy,vz = ENTITY.GetVelocity(self._Entity)
    end

    -- negate normal if wrong
    if vx*nx+vy*ny+vz*nz > 0 then
        nx = -nx
        ny = -ny
        nz = -nz
    end
    
    if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then 
		self:InDeathZone(x,y,z,"wat")
		return
	end
   
    if self.ObjOwner.HasQuad then
        self.ExplosionStrength = self.ExplosionStrength * 1.2
    end
	
    -- instant damage
    local obj = EntityToObject[e]
    if obj and not obj._ToKill --[[and not obj._died--]] and obj.OnDamage then 
        obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.ExplosiveShells,x,y,z)                                    
        if obj.bulletsFliesThru then
            return
        end
        obj._GotInstantExplosion = Game.Counter
    end

    ENTITY.EnableCollisions(self._Entity,false) -- disable next callbacks    
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)

    Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.ExplosiveShells,self.Damage,1,true)
    self.ExplosionFX(self._Entity,x,y,z,nx,ny,nz)

	if Cfg.SpecialEffects then
		local amount = 3
		for i=1,amount do
			local obj = GObjects:Add(TempObjName(),CloneTemplate("ShadowFireball_burn.CItem"))
			obj.ObjOwner = self.ObjOwner
			obj.Pos.X = x + 0 * 0.5 + FRand(-2.5, 2.5)
			obj.Pos.Y = y + 1 * 0.5 + i*0.05
			obj.Pos.Z = z + 0 * 0.5 + FRand(-2.5, 2.5)
		
			if i == amount then
				obj.TimeToLive = obj.TimeToLive * 1.2
			else
				obj.sound = nil
				obj.TimeToLive = FRand(obj.TimeToLive * 0.8, obj.TimeToLive * 1.2)
			end
			obj:Apply()
			obj:Synchronize()
		end
	end
    GObjects:ToKill(self)
end
-------------------------------------------------------------------------------
function ExplosiveShells:ExplosionFX(entity,x,y,z,nx,ny,nz)

    ENTITY.EnableDraw(entity,false)  
    local vx,vy,vz = ENTITY.GetVelocity(entity)    

    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    if b and e and not EntityToObject[e] then ENTITY.SpawnDecal(e,'rockethole',dx,dy,dz,dnx,dny,dnz) end
    SOUND.Play3D("weapons/machinegun/rocket_hit",x,y,z,30,200)
    local r = Quaternion:New_FromNormal(nx,ny,nz)
-------------------------------------------------------------
    -- special FX
    AddPFX("Ai_Blast_warp",0.9,Vector:New(x,y,z))
    AddPFX("Ai_ExplosiveShellsFX",0.6,Vector:New(x,y,z))  
    AddPFX("Ai_GrenadeWarp",0.7,Vector:New(x,y,z))
-------------------------------------------------------------
    if Game.GMode == GModes.SingleGame then 
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(7,9) -- how many (min,max)
        for i = 1, n do
            local ke = AddItem("hainKamyk.CItem",1,Vector:New(px+FRand(-0.2,0.2),py+FRand(-0.2,0.2),pz+FRand(-0.2,0.2)),
                false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            vx,vy,vz  = r:TransformVector(FRand(-30,30),FRand(22,34),FRand(-30,30))
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(1,2)) -- lifetime (min,max)
            --ENTITY.PO_SetPinned(ke,true)
        end
    end
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],252,172,90, 3, 6, 3, 0.05,0.1,0.2"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, g.ExplosionCamDistance, g.ExplosionCamMove, g.ExplosionCamRotate, false)
    end
--------------------------------------------------------------------------------------
end
Network:RegisterMethod("ExplosiveShells.ExplosionFX", NCallOn.AllClients, NMode.Reliable, "effffff") 
-------------------------------------------------------------------------------