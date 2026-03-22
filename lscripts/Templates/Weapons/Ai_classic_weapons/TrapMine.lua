-------------------------------------------------------------------------------
function TrapMine:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"TrapMine.CItem")
---------------------------------------
	self:PO_Create(BodyTypes.FromMesh,6,ECollisionGroups.Noncolliding)
---------------------------------------
    ENTITY.EnableCollisions(self._Entity)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.PO_EnableGravity(self._Entity, true)		-- при значении false мина будет лететь прямо
    self._time = 0
    self._lPos = Vector:New(self.Pos)    
    self:Client_OnCreateEntity(self._Entity)
    ENTITY.PO_SetMissile(self._Entity)
end
-------------------------------------------------------------------------------
function TrapMine:Client_OnCreateEntity(entity)
    BindSoundToEntity(entity,"Weapons/DriverElectro/shuricane-onfly-loop",3,18,true,nil,nil,nil,nil,0.1)   
    BindTrailToEntity(entity,"trail_Zombie",0,0,0,0)
    BindFX(entity,"Ai_TrapMine_FX",0.4,-1,0,0,0,0.35,0.35,0.35) 
end
-------------------------------------------------------------------------------
function TrapMine:OnInitTemplate()
    self:ReplaceFunction("_Synchronize","Synchronize")
    self:ReplaceFunction("Synchronize","nil")
end
--============================================================================
function TrapMine:OnPrecache()
	Cache:PrecacheParticleFX("explo_shuriken")
	Cache:PrecacheParticleFX("spark_shuriken")        
    Cache:PrecacheTrail("trail_shuriken")
end
--============================================================================
function TrapMine:Tick(delta)    
    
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

        Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.TrapMine,self.ExplosionDamage,factorY,disableShock,self.ExplosionBloomColor)            

        GObjects:ToKill(self)
        self.HitFX(self._Entity,0)        
    end    
    self._ox,self._oy,self._oz = x,y,z
end
--============================================================================
function TrapMine:OnCollision(x,y,z,nx,ny,nz,e,he)

    ENTITY.SetPosition(self._Entity,x,y,z)
    
    -- instant damage
    local obj = EntityToObject[e]        
    if obj and not obj._ToKill and not obj._died and obj.OnDamage then 
        --Game:Print("*** INSTANT_DAMAGE: "..obj._Name.." ["..self.Damage.."]")
        obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.Shuriken,x,y,z,nx,ny,nz,he)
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

--------------------------------------------------
        ENTITY.SetTimeToDie(self._Entity,5)
        self._ExplodeTimer = 4
        self._binded = true
--------------------------------------------------
	local sm = Templates["MiniGunRL.CWeapon"]:GetSubClass()
-------------------------------------------------------------------------------
	local Pdist = Dist3D(x,y,z,Player._groundx, Player._groundy, Player._groundz) 

	for i,v in Actors do
		local dist = Dist3D(x,y,z,v.Pos.X,v.Pos.Y,v.Pos.Z)

		if Pdist < sm.TrapMineExplosionRange then
        		self._ExplodeTimer = 3
        		ENTITY.SetTimeToDie(self._Entity,4)

		elseif dist < sm.TrapMineExplosionRange and not v._died then
        		self._ExplodeTimer = 0.5
        		ENTITY.SetTimeToDie(self._Entity,1)
		end
	end
-------------------------------------------------------------------------------
    ENTITY.PO_Remove(self._Entity)
    
    -- bind
    local joint = MDL.GetJointFromHavokBody(e,he)
    PlayLogicSound("RICOCHET",x,y,z,8,16,Player)

    -- hit PO
    WORLD.HitPhysicObject(he,x,y,z,dx*300,dy*300,dz*300)
    
    -- fx
    ENTITY.EnableCollisions(self._Entity, false)
    self.HitFX(self._Entity,etype)
    
    ENTITY.ComputeChildMatrix(self._Entity,e,joint)
    ENTITY.RegisterChild(e,self._Entity,true,joint)
end
--=================================================================================================
function TrapMine:HitFX(se,etype)

	se = ENTITY.GetPtrByIndex(se)
	if se then
		local x,y,z = ENTITY.GetWorldPosition(se)
----------------------------------------------------------------------------------------------
    	if Game._EarthQuakeProc then		-- Трясение камеры во время взрыва и при столкновении
        Game._EarthQuakeProc:Add(x,y,z, 8, 100, 1, 0, false) -- Сила, Дистанция, Трясение камеры по бокам, Трясение камеры вверх\вниз
    		end
-----------------------------------------------------------------------------------------------
		if etype == 0 then
			AddPFX("explo_transformator1", 0.4 ,Vector:New(x,y,z))
			if Cfg.SpecialEffects then AddPFX("explo_trans2", 0.4 ,Vector:New(x,y,z)) end
			local t = Templates["MiniGunRL.CWeapon"]
			t:Snd3D("TrapMine_Explosion",x,y,z)   
			t:Snd3D("TrapMine_Explosion_Alt",x,y,z)
			return
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],62,65,100, 3, 12, 15, 0.05,0.2,0.2"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
		end
	       
		ENTITY.UnregisterAllChildren(se, ETypes.Trail)
		ENTITY.KillAllChildren(se, ETypes.Sound)

		if etype == 1 then
			AddPFX("spark_shuriken", 0.2 ,Vector:New(x,y,z))
        		SOUND.Play3D("weapons/machinegun/TrapMine/TrapMine_Default",x,y,z,20,50)
			SOUND.Play3D("weapons/machinegun/TrapMine/TrapMine_Timer",x,y,z,20,50)
		else
			AddPFX("spark_shuriken", 0.2 ,Vector:New(x,y,z))
    			PlaySound3D('weapons/machinegun/TrapMine/TrapMine_Body_'..math.random(1,6),x,y,z,12,36,false)
		end    
	end
end
Network:RegisterMethod("TrapMine.HitFX", NCallOn.AllClients, NMode.Unreliable, "eb") 
----------------------------------------------------------------------------------------------