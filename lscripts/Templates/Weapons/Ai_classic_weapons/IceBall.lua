-------------------------------------------------------------------------------
function IceBall:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"IceBall.CItem")
        
    if Game.GMode == GModes.SingleGame then 
        self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Missile)
    else
        self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Particles)
    end
    ENTITY.PO_EnableGravity(self._Entity,true)
    ENTITY.EnableDraw(self._Entity,false)
    ENTITY.EnableCollisions(self._Entity)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    self._time = 0
    self._lPos = Vector:New(self.Pos)
    self:Client_OnCreateEntity(self._Entity)
end
--============================================================================
function IceBall:Client_OnCreateEntity(entity)
    local fx = AddPFX("Ai_GolemFrozen_FX2",0.5,Vector:New(0,0,0))
    ENTITY.RegisterChild(entity,fx,true)
    PARTICLE.SetParentOffset(fx,0,0,0,nil)
  --  local t = ENTITY.Create(ETypes.Trail,"trail_spawn","t")
    ENTITY.SetPosition(t,0,0,0)
    ENTITY.AttachTrailToBones(entity,t)
    WORLD.AddEntity(t)
end
--============================================================================
function IceBall:OnPrecache()
	Cache:PrecacheParticleFX("FX_icebullet")
    	Cache:PrecacheTrail("trail_spawn")        
end
-------------------------------------------------------------------------------
function IceBall:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then   
        self:OnCollision(self.Pos.X,self.Pos.Y,self.Pos.Z,0,0,0)
    end
end
-------------------------------------------------------------------------------
function IceBall:Tick(delta)    
    
    self._time = self._time + delta     
    local x,y,z = ENTITY.GetPosition(self._Entity)
    local vx,vy,vz,vl = ENTITY.GetVelocity(self._Entity)    
    
    ENTITY.RemoveFromIntersectionSolver(self.ObjOwner._Entity)
    ENTITY.RemoveFromIntersectionSolver(self._Entity)    
    local b,d,lx,ly,lz,nx,ny,nz,he,e = WORLD.LineTrace(self._lPos.X,self._lPos.Y,self._lPos.Z,x,y,z)            
    ENTITY.AddToIntersectionSolver(self.ObjOwner._Entity)
    ENTITY.AddToIntersectionSolver(self._Entity)
    
    if b then self:OnCollision(lx,ly,lz,nx,ny,nz,e) end    
    self._lPos:Set(x,y,z)
end
-------------------------------------------------------------------------------
function IceBall:OnCollision(x,y,z,nx,ny,nz,e)
    
    local mode = 0
    local obj = EntityToObject[e]
    if obj then
        if Game.GMode == GModes.SingleGame then        
            if obj._Class == "CActor" and not obj.disableFreeze and not obj.notBleeding then
----------------
	if not obj._frozen and not Game:GetProfile().Achievement_DoubleFreeze_Enemies then 
		Game:GetProfile().AchievCounter_DoubleFreeze_Enemies_Num = Game:GetProfile().AchievCounter_DoubleFreeze_Enemies_Num + 1 
	end
----------------
                obj:Freeze()
            end
        else
            if obj._Class == "CPlayer" then
                mode = 1
            end            
        end
    end
  
    self.CL_OnHit(e,x,y,z,mode)
	self.IceFX(self._Entity,x,y,z,nx,ny,nz)

    GObjects:ToKill(self)
end
-------------------------------------------------------------------------------
function IceBall:CL_OnHit(e,x,y,z,mode)
--------------------------------------------------
    if Cfg.SpecialEffects then AddPFX("phantom_teleport",1.2,Vector:New(x,y+1,z)) end
    AddPFX("Ai_IceBullet_OnHit_FX",1.2,Vector:New(x,y+1,z))
--------------------------------------------------
    if mode == 1 then
        local obj = EntityToObject[e]
        if obj then 
            local action = {
                {"L:p.FrozenArmor = true"},
                {"Wait:5"},
                {"L:p.FrozenArmor = false"},
            }
            AddAction(action,obj,"p._died")                                
        end
        
        if not obj or obj ~= Player then
            local fx = AddPFX("bones_glow",0.5)
            ENTITY.RegisterChild(e,fx)
            PARTICLE.SetParentOffset(fx,0,0,0,"k_chest",0.8,0.8,0.8)                 
            local action = {
                {"Wait:5"},
                {"L:ENTITY.KillAllChildrenByName("..e..",'bones_glow')"},
            }
            AddAction(action)
        end
    end
    
    PlaySound3D("impacts/bullet-glass1",x,y,z,10,25)               
end
Network:RegisterMethod("IceBall.CL_OnHit", NCallOn.AllClients, NMode.Reliable, "efffb") 
-------------------------------------------------------------------------------
function o:IceFX(entity,x,y,z,nx,ny,nz)

-------------------------------------------------------	-- Заморозка накрывает во время взрыва
	for i,v in Actors do
                if not v._died and v.Health > 0 then
                    local a,b,c = ENTITY.GetWorldPosition(v._Entity)
                    local dist = Dist3D(x,y,z,a,b,c)
                    if dist < 7 then					-- Range
			v:Freeze()					-- Freeze Update
                    end
                end
        end
-------------------------------------------------------		
    SOUND.Play3D("weapons/grenadelauncher/weapon_grenade_explode",x,y,z,15,45)
    SOUND.Play3D("Atmosphere/Glass/Glass_Small",x,y,z,15,45)
    SOUND.Play3D("impacts/gib_frozen8",x,y,z,15,45)
	PlaySound3D("weapons/Hellgun/PlasmaGrenade/Weapon_plasmaGrenade_explo_alt",x,y,z,20,50)

    ENTITY.EnableDraw(entity,false) 
    local vx,vy,vz = ENTITY.GetVelocity(entity)
    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    local r = Quaternion:New_FromNormal(nx,ny,nz)
    
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],52,72,230, 3, 12, 6, 0.05,0.2,0.5"}},nil,nil,x,y+1.5,z)
-------------------------------------------------------------------------------------- 
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 8, 125, 0.5, 0.5, false)
    end

    if Cfg.SpecialEffects then
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(2,4) -- количество льда (min,max)
        for i = 1, n do
            local ke = AddItem("Trail_Iceball.CItem",1,Vector:New(px+FRand(-0.3,0.7),py+FRand(-0.9,0.4),pz+FRand(-0.5,0.6)),
                false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            vx,vy,vz  = r:TransformVector(FRand(-30,80),FRand(25,50),FRand(-30,80)) -- Радиус разлёта льда по сторонам и на высоту
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(1,2)) -- время жизни окончания льда (min,max)
            ENTITY.PO_SetPinned(ke,false)
        end
    end

    -- light
    local lx,ly,lz = x+nx*2,y+ny*2,z+nz*2
end
Network:RegisterMethod("IceBall.IceFX", NCallOn.AllClients, NMode.Reliable, "effffff") 
-------------------------------------------------------------------------------