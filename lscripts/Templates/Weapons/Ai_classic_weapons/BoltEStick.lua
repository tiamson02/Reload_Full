--============================================================================
function BoltEStick:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"BoltEStick.CItem")

    self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Noncolliding) 

    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.PO_EnableGravity(self._Entity, false)
    self._time = 0
    self._lPos = Vector:New(self.Pos)    
    ENTITY.PO_SetMissile(self._Entity)

	self:BindFX ("IceIceBaby",0.5,Vector:New(0,0,0))
	self:BindFX ("Hellbound_electrochain_short",0.5,Vector:New(0,0,0))
	self:BindFX ("Ai_Electromagnetic_Fire_FX",0.5,Vector:New(0,0,0))
end
--============================================================================
function BoltEStick:OnInitTemplate()
    self:ReplaceFunction("_Synchronize","Synchronize")
    self:ReplaceFunction("Synchronize","nil")
end
--============================================================================
function BoltEStick:OnPrecache()
	Cache:PrecacheParticleFX("IceIceBaby")
	Cache:PrecacheParticleFX("Hellbound_electrochain_short")
	Cache:PrecacheParticleFX("Ai_Electromagnetic_Fire_FX")

    Cache:PrecacheSounds("Atmosphere/Electro/Sparks/roe_shoki_wall_1")
    Cache:PrecacheSounds("Atmosphere/Electro/Sparks/roe_shoki_wall_2")
    Cache:PrecacheSounds("Atmosphere/Electro/Sparks/roe_shoki_wall_3")
    Cache:PrecacheSounds("Atmosphere/Electro/Sparks/roe_shoki_wall_4")
end
--============================================================================
function BoltEStick:Tick(delta)    
    
    self._time = self._time + delta    
    local x,y,z = ENTITY.GetWorldPosition(self._Entity)
    
    if not self._binded then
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
                    self:OnCollision(lx,ly,lz,nx,ny,nz,e,he)
                end
            end
        end
    end
-------------------------
	if not self.collisionDetect then
    		self._Enemy = self:FindAndDamageEnemy(x,y,z)
	else
		self._Enemy = nil
	end
    
    if self._Enemy then
        AddAction({{"Light:a[1],a[2],a[3],230,242,252, 5, 8, 4, 0.05,0.2,0.1"}},nil,nil,x,y+1.5,z)
	SOUND.Play3D("Atmosphere/Electro/Sparks/roe_shoki_wall_"..math.random(1,4),x,y,z,30,90)
    end
-------------------------
    self._ExplodeTimer = self._ExplodeTimer - delta
    if not ENTITY.GetPtrByIndex(self._Entity) or self._ExplodeTimer <=0 then
        if not ENTITY.GetPtrByIndex(self._Entity) and self._ox then
            x,y,z = self._ox,self._oy,self._oz
        end
        ENTITY.PO_Enable(self._Entity, false)
          
        GObjects:ToKill(self)
        self.HitFX(self._Entity,0)        
    end    
    self._ox,self._oy,self._oz = x,y,z
end
--============================================================================
function BoltEStick:OnCollision(x,y,z,nx,ny,nz,e,he)

    ENTITY.SetPosition(self._Entity,x,y,z)
    
    -- instant damage
    local obj = EntityToObject[e]        
    if obj and not obj._ToKill and not obj._died and obj.OnDamage then 

        obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.Electromagnetic,x,y,z,nx,ny,nz,he)

        if obj.bulletsFliesThru then return end
        obj._GotInstantExplosion = Game.Counter
    end

    local etype = 1
    if obj and (obj._Class == "CActor" or obj._Class == "CPlayer") then etype = 2 end

    local vx,vy,vz,l  = ENTITY.GetVelocity(self._Entity)
    local dx,dy,dz  = vx/l, vy/l, vz/l

    if obj and obj._Class == "CActor" then 
         if obj.s_SubClass.notBleedingJoints then
             local t,e1,j = PHYSICS.GetHavokBodyInfo(he)
             local jName = MDL.GetJointName(e,j)
             if not obj.s_SubClass.notBleedingJoints[jName] then	-- Болты будут заствевать в костях из таблицы notBleedingJoints актора
                     		self.HitFX(self._Entity,3)		-- add hits
                 if obj._died or obj._ToKill then 
                     if not obj.notBleeding then
                         obj:BloodFX(x,y,z,nx,ny,nz)
                     end
                     WORLD.HitPhysicObject(he,x,y,z,dx*200,dy*200,dz*200)
                 end
                 return
             end
         end
     end

        self._binded = true
    
    ENTITY.PO_Remove(self._Entity)

    self.HitFX(self._Entity,etype)

    -- bind
    local joint = MDL.GetJointFromHavokBody(e,he)  
    PlayLogicSound("RICOCHET",x,y,z,8,16,Player)

    -- hit PO
    WORLD.HitPhysicObject(he,x,y,z,dx*190,dy*190,dz*190)
    -- fx
    ENTITY.EnableCollisions(self._Entity, false)

    ENTITY.ComputeChildMatrix(self._Entity,e,joint)
    ENTITY.RegisterChild(e,self._Entity,true,joint) 

	self.collisionDetect = true
end
--==========================================================================
function BoltEStick:FindAndDamageEnemy(x,y,z,avoid)
    local enemy = nil
    local enemies = {}

        for i,o in Actors do
            if o ~= avoid and o._AIBrain and o.Health > 0 and o.OnDamage and o.Pos:Dist(x,y,z) < self.ElectoDamageDistance then
                table.insert(enemies,o)
            end
        end

    local n = table.getn(enemies)
    if n > 0 then
        enemy = enemies[math.random(1,n)]
        local ex,ey,ez = enemy:GetJointPos("root")
        enemy:OnDamage(self.ElectoDamage,self.ObjOwner,AttackTypes.Electromagnetic,ex,ey,ez)        
        if math.random(0,4) == 2 then
            AddPFX("electro_hit_wall", 0.5 ,Vector:New(x,y,z))        
            AddPFX("electro_hit",0.8,Vector:New(ex,ey,ez))
        end        
    end
    
    if enemy ~= self._lastEnemy then
        local e = 0
        if enemy then e = enemy._Entity end
        local tml = Templates["ElectroDisk.CItem"]
        tml.Client_ChangeEnemyFX(self._Entity, e)
        self._lastEnemy =  enemy
    end

    return enemy
end
-------------------------------------------------------------------------------
function BoltEStick:HitFX(se,etype)
	se = ENTITY.GetPtrByIndex(se)

	if se then
		local x,y,z = ENTITY.GetWorldPosition(se)

		if etype == 0 then
			AddPFX("explo_golema", 1 ,Vector:New(x,y,z))
			SOUND.Play3D("Atmosphere/Magic/frostbite/impactactor/mag_icicle_impactactor0"..math.random(1,3),x,y,z,20,40)
			return
		end

                       if etype ~= 3 then
                                    ENTITY.UnregisterAllChildren(se, ETypes.Trail)
                                    ENTITY.KillAllChildren(se, ETypes.Sound)
                         end

		if etype == 1 then
			AddPFX("explo_golema", 0.7 ,Vector:New(x,y,z))
			SOUND.Play3D("Atmosphere/Magic/frostbite/impactactor/mag_icicle_impactactor0"..math.random(1,3),x,y,z,20,40)
		else
			AddPFX("explo_golema", 0.5 ,Vector:New(x,y,z))
			SOUND.Play3D("Atmosphere/Magic/frostbite/impactactor/mag_icicle_impactactor0"..math.random(1,3),x,y,z,20,40)
		end    
	end
end
Network:RegisterMethod("BoltEStick.HitFX", NCallOn.AllClients, NMode.Unreliable, "eb")
--============================================================================
function BoltEStick:Render()
    if self._Enemy then 
        local x,y,z = ENTITY.GetWorldPosition(self._Entity)
        self:RenderFX(x,y,z,self._Enemy)        
    end    
end
--============================================================================
function BoltEStick:RenderFX(x,y,z,enemy)
    local t = Templates["DriverElectro.CWeapon"]
    local start = Vector:New(x,y,z)
    local ex,ey,ez
    if enemy._Class == "VectorA" then
        ex,ey,ez = enemy.X, enemy.Y, enemy.Z
    else
        ex,ey,ez = enemy:GetJointPos("root")
    end
-----------------------------------------------------------------------------------
    local pos1 = start:Copy()
    pos1:Interpolate(ex,ey,ez,FRand(0.3,0.7))
    local points = 
    {
        start,
        Vector:New(pos1.X + FRand(-1,1),pos1.Y + FRand(0.5,1.0),pos1.Z + FRand(-1,1)),
        Vector:New(ex,ey,ez),
    }
    t:DrawBezierLine(points,10,11,FRand(0.1,0.2),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
 --   t:DrawBezierLine(points,10,12,FRand(0.1,0.2),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
-----------------------------------------------------------------------------------
    local pos1 = start:Copy()
    pos1:Interpolate(ex,ey,ez,FRand(0.6,1))
    local points = 
    {
        start,
        Vector:New(pos1.X + FRand(-1,1),pos1.Y + FRand(0.5,1.0),pos1.Z + FRand(-1,1)),
        Vector:New(ex,ey,ez),
    }
    t:DrawBezierLine(points,15,15,FRand(0.08,0.15),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
 --   t:DrawBezierLine(points,15,15,FRand(0.08,0.15),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
-----------------------------------------------------------------------------------
    local pos1 = start:Copy()
    pos1:Interpolate(ex,ey,ez,FRand(0.8,1.15))
    local points = 
    {
        start,
        Vector:New(pos1.X + FRand(-1,1),pos1.Y + FRand(0.5,1.0),pos1.Z + FRand(-1,1)),
        Vector:New(ex,ey,ez),
    }
    t:DrawBezierLine(points,10,11,FRand(0.1,0.2),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
 --   t:DrawBezierLine(points,10,12,FRand(0.1,0.2),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
-----------------------------------------------------------------------------------
    local lv = start:Copy()
    lv:Sub(ex,ey,ez)
    lv:Normalize()
    ENTITY.SetPosition(self._light,ex+lv.X*0.5,ey+lv.Y*0.5+0.5,ez+lv.Z*0.5)    
    LIGHT.Setup(self._light,2,R3D.RGBA(200,200,255,255),0,0,0,FRand(1,3))
    LIGHT.SetFalloff(self._light,FRand(2,3),FRand(5,6))
end 