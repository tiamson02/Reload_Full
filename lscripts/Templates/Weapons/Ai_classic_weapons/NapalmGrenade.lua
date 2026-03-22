-------------------------------------------------------------------------------
function NapalmGrenade:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"NapalmGrenade.CItem")

    if Game.GMode == GModes.SingleGame then
        self:PO_Create(BodyTypes.Sphere,0.15,ECollisionGroups.Missile)    
    else
        self:PO_Create(BodyTypes.Sphere,0.05,ECollisionGroups.Missile)    
    end

    ENTITY.PO_SetMovedByExplosions(self._Entity, false)    
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    self:Client_OnCreateEntity(self._Entity)

    ENTITY.EnableCollisions(self._Entity,true,0.3,0)
    ENTITY.PO_SetGrenade(self._Entity)    
    ENTITY.PO_SetMissile(self._Entity, MPProjectileTypes.Grenade )
end
--============================================================================
function NapalmGrenade:Client_OnCreateEntity(entity)

    local x,y,z = ENTITY.GetPosition(entity)
    local smokefx = AddPFX("LCfirework",1,Vector:New(x,y,z))
    ENTITY.RegisterChild(entity,smokefx)
    PARTICLE.SetParentOffset(smokefx,0,-0.15,0)
end
--============================================================================
function NapalmGrenade:Client_OnCreatePO(entity,po)
    ENTITY.EnableCollisions(entity,true,0.3,0.3)
    ENTITY.PO_SetGrenade(entity)
    ENTITY.PO_SetCollisionGroup(entity, ECollisionGroups.ClientGrenade)
end
--============================================================================
function NapalmGrenade:OnPrecache()
	Cache:PrecacheParticleFX("firework")
	Cache:PrecacheParticleFX("phantom_fireball")
	Cache:PrecacheItem("KamykWybuch.CItem")
	Cache:PrecacheItem("NapalmGrenadeGas.CItem")
end
--============================================================================
function NapalmGrenade:Client_OnCollision(x,y,z)
    PlaySound3D('weapons/grenade-bounce',x,y,z,15,20)
end             
--============================================================================
function NapalmGrenade:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then self:Explode() end
end
--============================================================================
function NapalmGrenade:Explode()    
    local x,y,z = ENTITY.GetPosition(self._Entity)  
    ENTITY.EnableCollisions(self._Entity,false)
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)

    Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.Grenade,self.Damage)

    self.Client_Explosion(self._Entity,x,y,z)
    GObjects:ToKill(self)
    self.CL_GasFX(x,y,z)
end
--============================================================================
function NapalmGrenade:CL_GasFX(x,y,z)
    PlaySound3D("impacts/grenade-wm-explode",x,y,z,20,50)
    PlaySound3D("impacts/grenade-wm-explode1",x,y,z,20,50)
    PlaySound3D("weapons/hellgun/weapon_napalmgun_fire_loop",x,y,z,20,50)
-------------------------------------------------------------------
    AddPFX("Ai_Blast_warp",1, Vector:New(x,y,z))
    AddPFX("Ai_Explo1",0.5,Vector:New(x,y,z)) 
-------------------------------------------------------------------
    local s = Templates["HellGun.CWeapon"]:GetSubClass()
    
    for i=1, s.GrenadeWMGasAmount do       
        local obj = GObjects:Add(TempObjName(),CloneTemplate("NapalmGrenadeGas.CItem"))
        obj.Pos.X = x + 0 * 4 + FRand(-4, 4)
        obj.Pos.Y = y + 1 * 0.1 + i * 0.05
        obj.Pos.Z = z + 0 * 4 + FRand(-4, 4)     
        obj.HPDrainDistance = s.GrenadeWMGasRange
        obj.HPDrain         = s.GrenadeWMGasDamage   

        if Game.GMode == GModes.MultiplayerClient then obj.HPDrain = 1 end
        
        obj.TimeToLive      = s.GrenadeWMGasLifeTime * 40    

        if i == amount then
            obj.TimeToLive = obj.TimeToLive * 1
        else
            obj.sound = nil
            obj.TimeToLive = FRand(obj.TimeToLive * 0.5, obj.TimeToLive * 1)
			
        end
        obj:Apply()
        obj:Synchronize()
    end
end
Network:RegisterMethod("NapalmGrenade.CL_GasFX", NCallOn.ServerAndAllClients, NMode.Reliable, "ffffff")
--============================================================================
function NapalmGrenade:OnCollision(x,y,z,nx,ny,nz,e)
        
    if Game.GMode == GModes.MultiplayerClient then return end
    
    if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then 
		self:InDeathZone(x,y,z,"wat")
		return
    end
    
    local obj = EntityToObject[e]
    if obj and (self._collided or obj._Name ~= self.ObjOwner._Name) and not obj.NoGrenadeCollision then
        if obj and not obj._ToKill and obj.OnDamage then 
            obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.Grenade)
            obj._GotInstantExplosion = Game.Counter
        end
        self:Explode()    
    else
        self:Client_OnCollision(x,y,z)
        self._collided = true
    end    
end
--===========================================================================================
function NapalmGrenade:Client_Explosion(entity,x,y,z)

    ENTITY.EnableDraw(entity,false) 
    ENTITY.PO_Enable(entity,false)
-------------------------------------------------------------------------------------
    -- special FX             
   if Cfg.SpecialEffects then AddPFX("Ai_Napalm_Grenade_FX",0.8,Vector:New(x,y,z)) end
-------------------------------------------------------------------------------------
    if Game.GMode == GModes.SingleGame then 
        -- physical parts
        local n = math.random(5,8) -- how many (min,max)
        for i = 1, n do
            local ke = AddItem("VampireRocket_ExplosionStone.CItem",0.5,Vector:New(x,y+0.5+i/10,z),
				false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            local vx = FRand(-27,37) -- velocity x
            local vy = FRand(22,34)  -- velocity y
            local vz = FRand(-27,37) -- velocity z
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(1,2)) -- lifetime (min,max)
        end
    end
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],200,200,100, 3, 12, 6, 0.05,0.35,0.35"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
    if Game._EarthQuakeProc then
        local g = Templates["NapalmGrenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, 60, 1, 1, false)
    end
-------------------------------------------------------------------------------------
end
-------------------------------------------------------------------------------
Network:RegisterMethod("NapalmGrenade.Client_Explosion", NCallOn.AllClients, NMode.Reliable, "efff")
-------------------------------------------------------------------------------