-------------------------------------------------------------------------------
function ElectroPlasma:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"ElectroPlasma.CItem")
    if Game.GMode == GModes.SingleGame then
        self:PO_Create(BodyTypes.Sphere,0.15,ECollisionGroups.Missile)    
    else
        self:PO_Create(BodyTypes.Sphere,0.05,ECollisionGroups.Missile)    
    end
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)    
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    self:Client_OnCreateEntity(self._Entity)
    --    ENTITY.PO_EnableGravity(self._Entity,false)
    ENTITY.EnableCollisions(self._Entity,true,0.3,0)
    ENTITY.PO_SetGrenade(self._Entity)    
    ENTITY.PO_SetMissile(self._Entity, MPProjectileTypes.Grenade )
    ENTITY.EnableDraw(self._Entity,false)
end
--============================================================================
function ElectroPlasma:Client_OnCreateEntity(entity)
    BindSoundToEntity(entity,"Atmosphere/Electro/Loop/Ambient_Machine_Energy_Cell",15,20,true,nil,nil,nil,nil,0.1)  
    local x,y,z = ENTITY.GetPosition(entity)
    local smokefx = AddPFX("FX_pain_elektro_Shoki",0.4,Vector:New(x,y,z))
    ENTITY.RegisterChild(entity,smokefx)
    PARTICLE.SetParentOffset(smokefx,0,-0.15,0)
end
--============================================================================
function ElectroPlasma:Client_OnCreatePO(entity,po)
    ENTITY.EnableCollisions(entity,true,0.3,0.3)
    ENTITY.PO_SetGrenade(entity)
    ENTITY.PO_SetCollisionGroup(entity, ECollisionGroups.ClientGrenade)
end
--============================================================================
function ElectroPlasma:OnPrecache()
    	Cache:PrecacheParticleFX("FX_pain_elektro_Shoki")
    	Cache:PrecacheParticleFX("explo_golema")
	Cache:PrecacheItem("Trail_Electro.CItem")
end
--============================================================================
function ElectroPlasma:Client_OnCollision(x,y,z)
    PlaySound3D("Atmosphere/Electro/Sparks/Panel_Spark_0"..math.random(1,2),x,y,z,15,30)
end             
--============================================================================
function ElectroPlasma:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then self:Explode() end
end
--============================================================================
function ElectroPlasma:Explode()    
    local x,y,z = ENTITY.GetPosition(self._Entity)   
    ENTITY.EnableCollisions(self._Entity,false)
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)

    Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.Plasma,self.Damage,factorY,disableShock,self.ExplosionBloomColor)

    self.Client_Explosion(self._Entity,x,y,z)    
    GObjects:ToKill(self)
end
--============================================================================
function ElectroPlasma:OnCollision(x,y,z,nx,ny,nz,e)
        
    if Game.GMode == GModes.MultiplayerClient then return end
    
    if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then 
		self:InDeathZone(x,y,z,"wat")
		return
    end
    
    local obj = EntityToObject[e]

    if obj and (self._collided or obj._Name ~= self.ObjOwner._Name) and not obj.NoGrenadeCollision then
        if obj and not obj._ToKill --[[and not obj._died--]] and obj.OnDamage then 

            obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.Plasma)
            obj._GotInstantExplosion = Game.Counter
        end
        self:Explode()    
    else
        self:Client_OnCollision(x,y,z)
        self._collided = true
    end    
end
-------------------------------------------------------------------------------
function ElectroPlasma:Client_Explosion(entity,x,y,z)
    ENTITY.EnableDraw(entity,false) 
    
    --local x,y,z = ENTITY.GetPosition(entity)
    ENTITY.PO_Enable(entity,false)
    --Game:Print("Explosion: "..s..", "..i..", "..f)
    
    -- special FX
    SOUND.Play3D("Atmosphere/Electro/ExplosionElectrical01",x,y,z,30,200)
    SOUND.Play3D("Atmosphere/Electro/electro-shock04",x,y,z,30,200)
	AddPFX("explo_golema",1,Vector:New(x,y,z))


    if Game.GMode == GModes.SingleGame then 
        -- physical parts
        local n = math.random(1,3) -- how many (min,max)
        for i = 1, n do
            local ke = AddItem("Trail_Electro.CItem",0.5,Vector:New(x,y+0.5+i/10,z),
			false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            local vx = FRand(-27,37) -- velocity x
            local vy = FRand(22,34)  -- velocity y
            local vz = FRand(-27,37) -- velocity z
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(0.5,1)) -- lifetime (min,max)
        end
    end
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],90,172,250, 3, 7, 3, 0.05,0.2,0.2"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
    if Game._EarthQuakeProc then
        local g = Templates["ElectroPlasma.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, 150, 0.1, 0.15, false)
    end
end
-------------------------------------------------------------------------------
Network:RegisterMethod("ElectroPlasma.Client_Explosion", NCallOn.AllClients, NMode.Reliable, "efff")
-------------------------------------------------------------------------------