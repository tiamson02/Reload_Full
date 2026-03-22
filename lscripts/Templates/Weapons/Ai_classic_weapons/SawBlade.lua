-------------------------------------------------------------------------------
function SawBlade:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"SawBlade.CItem")

    self:PO_Create(BodyTypes.SphereSweep,0.001,ECollisionGroups.Noncolliding) 
    --ENTITY.EnableCollisions(self._Entity)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.PO_EnableGravity(self._Entity, true)
    self._time = 0
    self._lPos = Vector:New(self.Pos)    
    self:Client_OnCreateEntity(self._Entity)
    ENTITY.PO_SetMissile(self._Entity)
end
-------------------------------------------------------------------------------
function SawBlade:Client_OnCreateEntity(entity)
    BindSoundToEntity(entity,"Weapons/DriverElectro/shuricane-onfly-loop",3,18,true,nil,nil,nil,nil,0.1)   
 --   BindTrailToEntity(entity,"trail_shuriken",-1,0,0,0)
end
-------------------------------------------------------------------------------
function SawBlade:OnInitTemplate()
    self:ReplaceFunction("_Synchronize","Synchronize")
    self:ReplaceFunction("Synchronize","nil")
end
--============================================================================
function SawBlade:OnPrecache()
	Cache:PrecacheParticleFX("explo_shuriken")
	Cache:PrecacheParticleFX("spark_shuriken")        
    Cache:PrecacheTrail("trail_shuriken")
end
-------------------------------------------------------------------------------
function SawBlade:Tick(delta)    
    
    self._time = self._time + delta    
    local x,y,z = ENTITY.GetWorldPosition(self._Entity)
    
    if not self._binded then
        local vx,vy,vz,vl = ENTITY.GetVelocity(self._Entity)    
        
        ENTITY.RemoveFromIntersectionSolver(self.ObjOwner._Entity)
        ENTITY.RemoveFromIntersectionSolver(self._Entity)    
        local b,d,lx,ly,lz,nx,ny,nz,he,e = WORLD.LineTrace(self._lPos.X,self._lPos.Y,self._lPos.Z,x,y,z)            
        --Game:Print(self._lPos.X..","..self._lPos.Y..","..self._lPos.Z..","..x..","..y..","..z)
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
    
    self._ExplodeTimer = self._ExplodeTimer - delta
    if not ENTITY.GetPtrByIndex(self._Entity) or self._ExplodeTimer <=0 then
        if not ENTITY.GetPtrByIndex(self._Entity) and self._ox then
            x,y,z = self._ox,self._oy,self._oz
        end
        ENTITY.PO_Enable(self._Entity, false)
        Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.SawBlade,self.ExplosionDamage,factorY,true)            
        GObjects:ToKill(self)
        self.HitFX(self._Entity,0)        
    end    
    self._ox,self._oy,self._oz = x,y,z
end
-------------------------------------------------------------------------------
function SawBlade:OnCollision(x,y,z,nx,ny,nz,e,he)

    ENTITY.SetPosition(self._Entity,x,y,z)
    
    -- instant damage
    local obj = EntityToObject[e]        
    if obj and not obj._ToKill and not obj._died and obj.OnDamage then 
        --Game:Print("*** INSTANT_DAMAGE: "..obj._Name.." ["..self.Damage.."]")
        obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.SawBlade,x,y,z,nx,ny,nz,he)
        if obj.bulletsFliesThru then
			--Game:Print("fly through")
            return
        end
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
             if not obj.s_SubClass.notBleedingJoints[jName] then	-- Пилы будут заствевать только в костях из таблицы notBleedingJoints актора
                     		self.HitFX(self._Entity,3)	-- add hits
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

    if not self.ObjOwner.HasWeaponModifier then    
        GObjects:ToKill(self,true)
        ENTITY.SetTimeToDie(self._Entity,3)        
        if Game.GMode ~= GModes.SingleGame and etype == 2 then
            ENTITY.SetTimeToDie(self._Entity,0.6)        
        else
            ENTITY.SetTimeToDie(self._Entity,6)        
        end
        self._ExplodeTimer = 1
    else
        self._binded = true
    end
    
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
end
-------------------------------------------------------------------------------
function SawBlade:HitFX(se,etype)
	se = ENTITY.GetPtrByIndex(se)

	if se then
		local x,y,z = ENTITY.GetWorldPosition(se)

		if etype == 0 then
			AddPFX("explo_shuriken", 0.4 ,Vector:New(x,y,z))
			local t = Templates["DriverElectro.CWeapon"]
			t:Snd3D("shuriken_explosion",x,y,z)        
			return
		end
	       
                       if etype ~= 3 then
                                    ENTITY.UnregisterAllChildren(se, ETypes.Trail)
                                    ENTITY.KillAllChildren(se, ETypes.Sound)
                         end

		if etype == 1 then
			AddPFX("spark_shuriken", 0.2 ,Vector:New(x,y,z))
			SOUND.Play3D("impacts/SawBlade-wall_mono"..math.random(1,2),x,y,z,20,40)
		else
			AddPFX("BodyBloodgib", 0.2 ,Vector:New(x,y,z))
			AddPFX("bloodnew_splat3", 0.7 ,Vector:New(x,y,z))
			SOUND.Play3D("impacts/SawBlade-body-mono"..math.random(1,3),x,y,z,20,40)
		end    
	end
end
Network:RegisterMethod("SawBlade.HitFX", NCallOn.AllClients, NMode.Unreliable, "eb") 