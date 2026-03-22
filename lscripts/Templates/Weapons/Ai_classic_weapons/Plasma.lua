-------------------------------------------------------------------------------
function Plasma:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"Plasma.CItem")

        self:PO_Create(BodyTypes.Sphere,0.001,ECollisionGroups.Particles)    

    ENTITY.EnableCollisions(self._Entity,true,0,0)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    ENTITY.PO_EnableGravity(self._Entity,false)
    self._time = 0
    self._lPos = Vector:New(self.Pos)
    self._StartPos = Vector:New(self.Pos)
    ENTITY.PO_SetMissile(self._Entity)
    self:Client_OnCreateEntity(self._Entity)
end
--============================================================================
function Plasma:Client_OnCreateEntity(entity)
    if Game.GMode == GModes.SingleGame then     
	BindFX(entity,"Ai_PlasmaRifle_FX",0.5,-1,0,1.5,0,0.35,0.35,0.35)

        ENTITY.RegisterChild(entity,smokefx)
    end
    
    ENTITY.AttachTrailToBones(entity,e)
    WORLD.AddEntity(e)       
end
--============================================================================
function Plasma:Client_OnCreatePO(entity,po)
    if Game.GMode == GModes.MultiplayerClient then 
        ENTITY.PO_SetCollisionGroup(entity, ECollisionGroups.Noncolliding)			
    end
end
--============================================================================
function Plasma:OnPrecache()
	Cache:PrecacheParticleFX("Ai_PlasmaRifle_FX")
	Cache:PrecacheParticleFX("Ai_PlasmaRifle_Hit_FX")
	Cache:PrecacheParticleFX("Ai_PlasmaRifle_Hit_FX_Warp")
	Cache:PrecacheDecal("rockethole")                
end
-------------------------------------------------------------------------------
function Plasma:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then   
        self:OnCollision(self.Pos.X,self.Pos.Y,self.Pos.Z,0,-1,0)
    end
end
-------------------------------------------------------------------------------
function Plasma:Tick(delta)    
    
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
function Plasma:OnCollision(x,y,z,nx,ny,nz,e,h_me,h_other,vx,vy,vz,vl)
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
    if obj and not obj._ToKill and obj.OnDamage then 
        obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.Plasma,x,y,z)
        if obj.bulletsFliesThru then
            return
        end
        obj._GotInstantExplosion = Game.Counter
    end

    ENTITY.EnableCollisions(self._Entity,false) -- disable next callbacks    
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)

	Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.Plasma,self.Damage,1,disableShock,self.ExplosionBloomColor)

    self.ExplosionFX(self._Entity,x,y,z,nx,ny,nz)
    GObjects:ToKill(self)
end
-------------------------------------------------------------------------------
--================================================================================
function Plasma:ExplosionFX(entity,x,y,z,nx,ny,nz)

    ENTITY.EnableDraw(entity,false)   
    local vx,vy,vz = ENTITY.GetVelocity(entity)    


    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    if b and e and not EntityToObject[e] then ENTITY.SpawnDecal(e,'rockethole',dx,dy,dz,dnx,dny,dnz) end
    
    PlaySound3D('weapons/hellgun/PlasmaRifle/Weapon_PlasmaRifle_hit_'..math.random(1,3),x,y,z,12,36,false) 
    
    local r = Quaternion:New_FromNormal(nx,ny,nz)

    -- special FX
	AddPFX("Ai_PlasmaRifle_Hit_FX",1,Vector:New(x,y,z))
	AddPFX("Ai_PlasmaRifle_Hit_FX_Warp",1,Vector:New(x,y,z))

    if Game.GMode == GModes.SingleGame then 
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(3,6) -- количество плазмы (min,max)
        for i = 1, n do
            local ke = AddItem("Plasma_trail.CItem",1,Vector:New(px+FRand(-0.3,0.7),py+FRand(-0.9,0.4),pz+FRand(-0.5,0.6)),
                false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            vx,vy,vz  = r:TransformVector(FRand(-30,80),FRand(25,50),FRand(-30,80)) -- Радиус разлёта плазмы по сторонам и на высоту
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(0.1,1)) -- время жизни окончания плазмы (min,max)
            ENTITY.PO_SetPinned(ke,false)
        end
    end
    local lx,ly,lz = x+nx*2,y+ny*2,z+nz*2
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],200,120,255, 3, 3, 6, 0.05,0.2,0.2"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
end
Network:RegisterMethod("Plasma.ExplosionFX", NCallOn.AllClients, NMode.Reliable, "effffff") 
-------------------------------------------------------------------------------