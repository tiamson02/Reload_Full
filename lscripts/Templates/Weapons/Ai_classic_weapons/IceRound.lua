-------------------------------------------------------------------------------
function IceRound:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"IceRound.CItem")
        
    if Game.GMode == GModes.SingleGame then 
        self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Noncolliding)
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
function IceRound:Client_OnCreateEntity(entity)
    local fx = AddPFX("FX_icebullet",1,Vector:New(0,0,0))
    ENTITY.RegisterChild(entity,fx,true)
    PARTICLE.SetParentOffset(fx,0,0,0,nil)
    local t = ENTITY.Create(ETypes.Trail,"trail_spawn","t")
    ENTITY.SetPosition(t,0,0,0)
    ENTITY.AttachTrailToBones(entity,t)
    WORLD.AddEntity(t)
end
--============================================================================
function IceRound:OnPrecache()
	Cache:PrecacheParticleFX("FX_icebullet")
    	Cache:PrecacheTrail("trail_spawn")        
end
-------------------------------------------------------------------------------
function IceRound:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then   
        self:OnCollision(self.Pos.X,self.Pos.Y,self.Pos.Z,0,0,0)
    end
end
-------------------------------------------------------------------------------
function IceRound:Tick(delta)    
    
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
function IceRound:OnCollision(x,y,z,nx,ny,nz,e)
    
    local mode = 0
    local obj = EntityToObject[e]
    local chk = true
    if obj then
        if Game.GMode == GModes.SingleGame then        
            if obj._Class == "CActor" and not obj.disableFreeze and not obj.notBleeding then
----------------
	if not obj._frozen and not Game:GetProfile().Achievement_DoubleFreeze_Enemies then 
		Game:GetProfile().AchievCounter_DoubleFreeze_Enemies_Num = Game:GetProfile().AchievCounter_DoubleFreeze_Enemies_Num + 1 
	end
----------------
                obj:Freeze()
		chk = false
            end
            if obj._Class == "CItem" then 
                 obj:DestroyMe()
             end
        else
            if obj._Class == "CPlayer" then
                mode = 1
            end            
        end
    end
  
    self.CL_OnHit(e,x,y,z,mode)
	self.IceFX(self._Entity,x,y,z,nx,ny,nz)

    if chk then GObjects:ToKill(self) end
end
-------------------------------------------------------------------------------
function IceRound:CL_OnHit(e,x,y,z,mode)
--------------------------------------------------
    AddPFX("Ai_Icewave_Hit_FX",1,Vector:New(x,y,z)) 
    AddPFX("Ai_IceBullet_OnHit_FX",1,Vector:New(x,y,z))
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
    
    PlaySound3D("impacts/bullet-body-frozen-"..math.random(1,3),x,y,z,10,25)               
end
Network:RegisterMethod("IceRound.CL_OnHit", NCallOn.AllClients, NMode.Reliable, "efffb") 
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
function IceRound:IceFX(entity,x,y,z,nx,ny,nz)

    ENTITY.EnableDraw(entity,false) 
    local vx,vy,vz = ENTITY.GetVelocity(entity)
    local b,d,dx,dy,dz,dnx,dny,dnz,he,e = WORLD.LineTrace(x,y,z,x-nx,y-ny,z-nz)        
    local r = Quaternion:New_FromNormal(nx,ny,nz)
    
    if Cfg.SpecialEffects then
        local px,py,pz = x+nx/2,y+ny/2,z+nz/2
        local n = math.random(4,7) -- количество льда (min,max)
        for i = 1, n do
            local ke = AddItem("Trail_Ice.CItem",1,Vector:New(px+FRand(-0.3,0.7),py+FRand(-0.9,0.4),pz+FRand(-0.5,0.6)),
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
Network:RegisterMethod("IceRound.IceFX", NCallOn.AllClients, NMode.Reliable, "effffff") 
-------------------------------------------------------------------------------