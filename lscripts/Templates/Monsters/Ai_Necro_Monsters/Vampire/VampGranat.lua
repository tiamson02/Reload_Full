o._AlertNotofySpeed = 0.5
--===============================================================================
function VampGranat:OnPrecache()
	Cache:PrecacheParticleFX("Hellbound_Vampgranat")
	Cache:PrecacheParticleFX("Ai_Vamp_Elite_granata_FX")
	Cache:PrecacheItem("KamykWybuch_red.CItem")
end
--===============================================================================
function VampGranat:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Noncolliding)
	ENTITY.SetAngularVelocity(self._Entity, -3, 0, 0)
	self.timer = 15
	ENTITY.PO_SetMovedByExplosions(self._Entity, false)    

	local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity)
        local _Fire = AddPFX("Hellbound_Vampgranat",0.5,Vector:New(self.Pos.X, self.Pos.Y , self.Pos.Z))
        ENTITY.RegisterChild(self._Entity, _Fire)

end
--===============================================================================
function VampGranat:OnUpdate()

	if self.timer then
		self.timer = self.timer - 1
		if self.timer < 0 then
			self.timer = nil	
			ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.HCGNormalNCWithSelf)
            ENTITY.EnableCollisions(self._Entity,true) --,0.3,0.01)
		end
	end

    self.Timeout = self.Timeout - 1    

    if self.Timeout <= 0 then 
	    self:Explode() 
	end

end
--===============================================================================
function o:Explode()
	local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity) 
    ENTITY.EnableCollisions(self._Entity,false) -- disable next callbacks        
    ENTITY.PO_Enable(self._Entity,false)
    PlayLogicSound("EXPLOSION",x,y,z,15,30)

	if self.ObjOwner then
		Explosion(x,y - 0.5,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner._Entity,AttackTypes.Grenade,self.Damage)    
	else
		Explosion(x,y - 0.5,z,self.ExplosionStrength,self.ExplosionRange,nil,AttackTypes.Grenade,self.Damage)    
	end
   
    self:Client_Explosion(self._Entity)    
    GObjects:ToKill(self)
end
--===============================================================================
-------------------------------------------------------------------------------
function o:OnCollision(x,y,z,nx,ny,nz,e,h_me,h_other,vx,vy,vz,vl,velocity_me, velocity_other)
    self:Client_GrenadeCollision(self._Entity, vl)
end
-------------------------------------------------------------------------------
function o:Client_GrenadeCollision(entity, vl)
    local x,y,z = ENTITY.GetPosition(entity)    
    local snd = PlaySound3D('actor/soldier/s_grenade-bounce'..math.random(1,2),x,y,z,15,20)
    local volume = 100

    if vl < 14 then
		if vl < 4 then
			vl = 4
		end
		volume = (vl - 4) * 10
		if volume < 5 then
			volume = 5
		end
    end
    --Game:Print(vl.." "..volume)
    SOUND3D.SetVolume(snd, volume)

    local time = INP.GetTime()
    local force = false
    -- alert actos in range
    -- 
    if not self._lastAlertTime then
        self._lastAlertTime = time
        force = true
    end
            
    if time - self._lastAlertTime > self._AlertNotofySpeed or force then  
        
        self._lastAlertTime = time
    end
        

end
--===============================================================================
-------------------------------------------------------------------------------
function VampGranat:Client_Explosion(entity)
    
	local x,y,z = ENTITY.GetPosition(entity)   
    ENTITY.PO_Enable(entity,false)
    
	SOUND.Play3D("weapons/MG0815/EnergyBall_Explode",x,y,z,35)
	SOUND.Play3D("Atmosphere/Explosions/Explode04",x,y,z,35)
	SOUND.Play3D("Atmosphere/Electro/electro-shock0"..math.random(3,4),x,y,z,35)
    
    local itemTemplate = Templates["VampGranat.CItem"]
    
    local effecScaleScale = 1
    if itemTemplate._EffectMultiplier then
        effecScaleScale = effecScaleScale * itemTemplate._EffectMultiplier
    end
    

    AddPFX("Ai_Vamp_Elite_granata_FX",1.3 * effecScaleScale,Vector:New(x,y,z))            
    
    -- physical parts
    local n = math.random(3, 10) -- how many (min,max)
    local scales = {0.4, 0.6}
    for i = 1, n do
        local scale = scales[math.random(1,2)]
        local ke = AddItem("Trail_Vamp_Elite_granata.CItem",scale,Vector:New(x,y+0.0+i/10,z))
        local vx = FRand(-25,25) -- velocity x
        local vy = FRand(15,35)  -- velocity y
        local vz = FRand(-25,25) -- velocity z
        ENTITY.SetVelocity(ke,vx,vy,vz)
        ENTITY.SetTimeToDie(ke,FRand(1,2)) -- lifetime (min,max)
    end
    
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],250,100,55, 3, 12, 5, 0.05,0.3,0.2"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
---------------------------------------------------------------------------
    if Game._EarthQuakeProc then
        local g = Templates["Grenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 8, g.ExplosionCamDistance, 1.5, 1.5, false)
    end        
---------------------------------------------------------------------------
end
