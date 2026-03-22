-------------------------------------------------------------------------------
function o:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"Railgun_Ultra.CItem")

    if Game.GMode == GModes.SingleGame then 
        self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Missile)
    else
        self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Particles)
    end

    ENTITY.EnableDraw(self._Entity,false)
    ENTITY.EnableCollisions(self._Entity)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    self._time = 0
    self._lPos = Vector:New(self.Pos)
    self:Client_OnCreateEntity(self._Entity)
end
--============================================================================
function o:Client_OnCreateEntity(entity)

    if Game.GMode == GModes.SingleGame then     
	BindFX(entity,"Ai_Railgun_Ultra_FX",1.2,0,0,0.7,0,0,2,0)
        ENTITY.RegisterChild(entity,e)
    end
    
    ENTITY.AttachTrailToBones(entity,e)
    WORLD.AddEntity(e)       
end
--============================================================================
function o:OnPrecache()
	Cache:PrecacheParticleFX("Ai_Railgun_Ultra_FX")
    Cache:PrecacheTrail("player_eye")        
end
-------------------------------------------------------------------------------
function o:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then   
        self:OnCollision(self.Pos.X,self.Pos.Y,self.Pos.Z,0,0,0)
    end
end
-------------------------------------------------------------------------------
function o:Tick(delta)    
    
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
function o:OnCollision(x,y,z,nx,ny,nz,e)

    local mode = 0
    local obj = EntityToObject[e]
    local chk = true
    if obj then
        if Game.GMode == GModes.SingleGame then        
            if obj._Class == "CActor" and not obj.disableFreeze and not obj.notBleeding then        
--		obj:Freeze() -- Замораживает обьект
		chk = false
            end
        else 
            if obj._Class == "CPlayer" then
                mode = 1
            end            
        end
    end


    	self.CL_OnHit(e,x,y,z,mode)
    self.WavesFX(self._Entity,x,y,z,nx,ny,nz)
    if chk then GObjects:ToKill(self) end
end
-------------------------------------------------------------------------------
function o:CL_OnHit(e,x,y,z,mode)
    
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
            local fx = AddPFX("Ai_Railgun_glow",0.5)
            ENTITY.RegisterChild(e,fx)
            PARTICLE.SetParentOffset(fx,0,0,0,"k_chest",0.8,0.8,0.8)                 
            local action = {
                {"Wait:5"},
                {"L:ENTITY.KillAllChildrenByName("..e..",'Ai_Railgun_glow')"},
            }
            AddAction(action)
        end
    end

--    PlaySound3D('weapons/Devastator/Railgun/weapon_railgun_plasma_range_'..math.random(1,2),x,y,z,12,36,false)      
end
Network:RegisterMethod("Railgun_Ultra.CL_OnHit", NCallOn.AllClients, NMode.Reliable, "efffb") 
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
function o:WavesFX(entity,x,y,z,nx,ny,nz)

    --Log("Plasma START\n")
    ENTITY.EnableDraw(entity,false)   
    local vx,vy,vz = ENTITY.GetVelocity(entity)    

    --Log("Plasma 2\n")
    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    --Log("Plasma 2.5\n")
    if b and e and not EntityToObject[e] then ENTITY.SpawnDecal(e,'decal_Mlot',dx,dy,dz,dnx,dny,dnz) end
    
    --Log("Plasma 3\n")
    SOUND.Play3D("weapons/Devastator/Railgun/weapon_railgun_plasma_hit",x,y,z,30,200)	-- звук при ударе
    
    --Log("Plasma 4\n")
    local r = Quaternion:New_FromNormal(nx,ny,nz)

    -- special FX
	AddPFX("Ai_Railgun_Ultra_Ex_FX",0.2,Vector:New(x,y,z)) 
	AddPFX("Ai_Blast_warp",1,Vector:New(x,y,z)) 
-------------------------------------------------------------------------------------------
if Cfg.SpecialEffects then
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(4,8) -- количество плазмы (min,max)
        for i = 1, n do
            local ke = AddItem("Trail_Vamp_Elite_granata.CItem",1,Vector:New(px+FRand(-0.3,0.7),py+FRand(0,0),pz+FRand(-0.5,0.6)),
                false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(-3,3.14), FRand(0,3.14)))
            vx,vy,vz  = r:TransformVector(FRand(-35,80),FRand(1,50),FRand(-35,80)) -- Радиус разлёта плазмы по сторонам и на высоту
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(1,2)) -- время жизни окончания плазмы (min,max)
            ENTITY.PO_SetPinned(ke,false)
        end
end
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],200,170,255, 3, 12, 6, 0.05,0.15,0.1"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
    if Game._EarthQuakeProc then		-- Трясение камеры при ударе
        local g = Templates["NapalmGrenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 6, 100, 0.8, 0.1, false) -- Сила, Дистанция, Трясение камеры по бокам, Трясение камеры вверх\вниз
    end
-------------------------------------------------------------------------------------------
end
Network:RegisterMethod("Railgun_Ultra.WavesFX", NCallOn.AllClients, NMode.Reliable, "effffff") 
-------------------------------------------------------------------------------