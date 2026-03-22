o._AlertNotofySpeed = 0.5
--=======================================================
function VampZaslona:OnPrecache()
    Cache:PrecacheParticleFX("Hellbound_zaslona")
	Cache:PrecacheParticleFX("Hellbound_Vampgranat")
    Cache:PrecacheItem("KamykWybuch.CItem")
	
end
--=======================================================
function VampZaslona:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Noncolliding)
	ENTITY.SetAngularVelocity(self._Entity, -3, 0, 0)
	self.timer = 15
	ENTITY.PO_SetMovedByExplosions(self._Entity, false)    

	local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity)
        local _Fire = AddPFX("Hellbound_Vampgranat",1.0,Vector:New(self.Pos.X, self.Pos.Y , self.Pos.Z))
        ENTITY.RegisterChild(self._Entity, _Fire)
end
--=======================================================
function VampZaslona:OnUpdate()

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
--=======================================================
-------------------------------------------------------------------------------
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
--=======================================================
function o:OnCollision(x,y,z,nx,ny,nz,e,h_me,h_other,vx,vy,vz,vl,velocity_me, velocity_other)
    self:Client_GrenadeCollision(self._Entity, vl)
end
--=======================================================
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
    
        
        self._lastAlertTime = time
    end
--=======================================================
function VampZaslona:Client_Explosion(entity)
    
	local x,y,z = ENTITY.GetPosition(entity)   
    ENTITY.PO_Enable(entity,false)
    
	SOUND.Play3D("impacts/grenade-wm-explode",x,y,z,12)
    
    local itemTemplate = Templates["VampZaslona.CItem"]
    
    local effecScaleScale = 1
    if itemTemplate._EffectMultiplier then
        effecScaleScale = effecScaleScale * itemTemplate._EffectMultiplier
    end
    

    AddPFX("Hellbound_zaslona",1.3 * effecScaleScale,Vector:New(x,y,z))            
    
    
    if Game._EarthQuakeProc then
        Game._EarthQuakeProc:Add(x,y,z, 5, 12, 0.18, 0.18, false)
    end
end
