-------------------------------------------------------------------------------
function Rocket:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"Rocket.CItem")

        self:PO_Create(BodyTypes.Sphere,0.001,ECollisionGroups.Particles)    
 
    ENTITY.EnableCollisions(self._Entity,true,0,0)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    self._time = 0
    self._lPos = Vector:New(self.Pos)
    self._StartPos = Vector:New(self.Pos)
    ENTITY.PO_SetMissile(self._Entity)
    self:Client_OnCreateEntity(self._Entity)
	self._altFX = false
end
--============================================================================
function Rocket:Client_OnCreateEntity(entity)
    if Game.GMode == GModes.SingleGame then     
        local smokefx = AddPFX("RocketSmoke",2)
        ENTITY.RegisterChild(entity,smokefx)
    end
    
--    local e = ENTITY.Create(ETypes.Trail,"trail_zombie","trailName")
 --   ENTITY.AttachTrailToBones(entity,e)
 --   WORLD.AddEntity(e)    
    BindSoundToEntity(entity,"weapons/machinegun/rl-flyingnoise-loop",3,18,true,nil,nil,nil,nil,0.3,0.4)     
end
--============================================================================
function Rocket:Client_OnCreatePO(entity,po)
    if Game.GMode == GModes.MultiplayerClient then 
        ENTITY.PO_SetCollisionGroup(entity, ECollisionGroups.Noncolliding)			
    end
end
--============================================================================
function Rocket:OnPrecache()
	Cache:PrecacheParticleFX("Ai_Blast_warp")
	Cache:PrecacheParticleFX("Ai_Rocket_SpecialFX")
	Cache:PrecacheItem("KamykWybuchRakieta.CItem")     
	Cache:PrecacheDecal("rockethole")         
    Cache:PrecacheTrail("trail_grenade")        
end
-------------------------------------------------------------------------------
function Rocket:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then   
        self:OnCollision(self.Pos.X,self.Pos.Y,self.Pos.Z,0,-1,0)
    end
end
-------------------------------------------------------------------------------
function Rocket:Tick(delta)    
    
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
function Rocket:OnCollision(x,y,z,nx,ny,nz,e,h_me,h_other,vx,vy,vz,vl)
    --MsgBox("Rocket:OnCollision:"..x.." "..y.." "..z)   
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

    local obj = EntityToObject[e]

    if self.ObjOwner.HasQuad then
        self.ExplosionStrength = self.ExplosionStrength * 1.2
    end
	
    -- instant damage
    local obj = EntityToObject[e]
    if obj and not obj._ToKill and obj.OnDamage then

        obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.Rocket,x,y,z)

        if obj.bulletsFliesThru then

            return
        end
        obj._GotInstantExplosion = Game.Counter
    end

	if self._altFX then
		AddPFX("Ai_Explo_Charged_Rocket",1,Vector:New(x,y+1,z))
	else
		AddPFX("Ai_Rocket_SpecialFX",1,Vector:New(x,y,z))
	end

    ENTITY.EnableCollisions(self._Entity,false) -- disable next callbacks    
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)

    Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.Rocket,self.Damage,1,disableShock,color)

    self.ExplosionFX(self._Entity,x,y,z,nx,ny,nz)

    Game.GRCounter = 0

    GObjects:ToKill(self)
end
-------------------------------------------------------------------------------
function Rocket:ExplosionFX(entity,x,y,z,nx,ny,nz)

    ENTITY.EnableDraw(entity,false)  
    local vx,vy,vz = ENTITY.GetVelocity(entity)    

    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    if b and e and not EntityToObject[e] then ENTITY.SpawnDecal(e,'rockethole',dx,dy,dz,dnx,dny,dnz) end
    
    SOUND.Play3D("weapons/machinegun/rocket_hit",x,y,z,30,200)
    
    local r = Quaternion:New_FromNormal(nx,ny,nz)

    -- special FX

		AddPFX("Ai_Explo",1,Vector:New(x,y,z))

    if Game.GMode == GModes.SingleGame then 
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(7,9) -- how many (min,max)
        for i = 1, n do
            local ke = AddItem("KamykWybuchRakieta.CItem",0.6,Vector:New(px+FRand(-0.2,0.2),py+FRand(-0.2,0.2),pz+FRand(-0.2,0.2)),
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
    AddAction({{"Light:a[1],a[2],a[3],252,172,90, 3, 12, 6, 0.05,0.2,0.2"}},nil,nil,x,y+1.5,z)
-------------------------------------------------------------------------------------- 
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, 100, 0.5, 0.5, false)
    end
end
Network:RegisterMethod("Rocket.ExplosionFX", NCallOn.AllClients, NMode.Reliable, "effffff") 
-------------------------------------------------------------------------------