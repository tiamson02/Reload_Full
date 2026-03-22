--===========================================================================
function PlasmaGrenadeFlare:OnPrecache()
    Cache:PrecacheParticleFX(self.burninFX)
    Cache:PrecacheDecal(self.Decal)    
end
--===========================================================================
function PlasmaGrenadeFlare:OnCreateEntity()
	
	ENTITY.SetSynchroString( self._Entity, "PlasmaGrenadeFlare.CItem" )
	ENTITY.EnableNetworkSynchronization( self._Entity, true, false )	

	self:PO_Create(BodyTypes.Simple,0.2,ECollisionGroups.Particles)
	ENTITY.EnableCollisions(self._Entity, true)
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.EnableDraw(self._Entity,false)    
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    self.OnDamage = nil    
	
	ENTITY.PO_SetGrenade( self._Entity )
	ENTITY.PO_SetMissile( self._Entity, MPProjectileTypes.Grenade )
end
--===========================================================================
function PlasmaGrenadeFlare:OnUpdate()
    if math.random(100) < 50 then
        if self.HPDrain >  0 then
            for i,o in Actors do
                if not o._died and o.Health > 0 and not o._burning and not o.NotCountable then
                    local x,y,z = ENTITY.GetWorldPosition(o._Entity)
                    local dist = Dist3D(x,y,z,self.Pos.X, self.Pos.Y, self.Pos.Z)
                    if dist < self.HPDrainDistance then
                        if CanBurning(o) then
                            local p = Templates["PlasmaBurningObject.CProcess"]:New(o) 
                            p:Init()
                            GObjects:Add(TempObjName(),p)
                        end  
                    end
                end
            end
            if math.random(100) < 30 then
                for i,o in Game.Players do
                    if not o._died and o.Health > 0 then
                        local x,y,z = ENTITY.GetPosition(o._Entity)
                        local dist = Dist3D(x,y,z,self.Pos.X, self.Pos.Y, self.Pos.Z)
                        if dist < self.HPDrainDistance then
                            o:OnDamage(FRand(self.HPDrain * 0.8, self.HPDrain * 1.2), self.ObjOwner, AttackTypes.PlasmaFire)
                        end
                    end
                end
            end
        end
    end
end
--===========================================================================
function PlasmaGrenadeFlare:CreateFireLight()
    if FRand(0,1) < 0.8 then return end
	
	if not self._bindedLight then
		local l = self.s_SubClass.Light
    
		local obj = CloneTemplate("PlasmaGrenade_Light.CLight")
		obj.Pos:Set(self.Pos.X,self.Pos.Y,self.Pos.Z)
		obj:Apply()
		self._bindedLight = obj
	end
end
--===========================================================================
function PlasmaGrenadeFlare:OnCollision(x,y,z,nx,ny,nz,e_other,h_me,h_other,vx,vy,vz)
    --Game:Print("vx:"..vx.." vy:"..vy.." vz:"..vz)
    local pfx = AddPFX(self.burninFX,FRand(self.FlamesScaleMin, self.FlamesScaleMax),Vector:New(0,0,0)) -- ,Quaternion:New_FromNormalZ(-nx,-ny,-nz)
-------------------------
    local pfxW = AddPFX(self.burninFXWarp,FRand(self.FlamesScaleMin, self.FlamesScaleMax),Vector:New(0,0,0)) -- ,Quaternion:New_FromNormalZ(-nx,-ny,-nz)	
-------------------------
    ENTITY.RegisterChild(self._Entity,pfx)
    ENTITY.RegisterChild(self._Entity,pfxW)	-- Special Warp FX
	
    self:CreateFireLight()
	self.Pos.X = x
	self.Pos.Y = y
	self.Pos.Z = z

	if self.Decal then
        local v = Vector:New(vx,vy,vz)
        v:Normalize()    
        local b,d,x,y,z,nx,ny,nz,he,e = WORLD.LineTraceFixedGeom(x-v.X,y-v.Y,z-v.Z,x+v.X,y+v.Y,z+v.Z)
        if b and e then
            ENTITY.SpawnDecal(e,self.Decal,x,y,z,nx,ny,nz)
        end
    end

    ENTITY.PO_Enable(self._Entity, false)
	if self.sound and not self._soundSample then
		self._soundSample = SOUND3D.Create(self.sound)
		SOUND3D.SetPosition(self._soundSample,self.Pos.X,self.Pos.Y,self.Pos.Z)    
		SOUND3D.SetHearingDistance(self._soundSample,14,42)
		SOUND3D.SetLoopCount(self._soundSample,0)  
		SOUND3D.Play(self._soundSample)
	end
end
--===========================================================================
function PlasmaGrenadeFlare:Client_OnCollision( x, y, z, nx,ny,nz,e_other,h_me,h_other,vx,vy,vz)	
	self.FlamesScaleMin = 0.3
	self.FlamesScaleMax = 0.4
	self.sound = "impacts/barrel-wood-fire-loop"	
	self:OnCollision( x, y, z, nx, ny, nz, e_other, h_me, h_other, vx, vy, vz )	
end
--===========================================================================
function PlasmaGrenadeFlare:OnRelease()
	if self._soundSample then
		SOUND3D.Stop(self._soundSample)
		self._soundSample = nil
	end
		
	if self._bindedLight then
		ENTITY.Release( self._bindedLight._Entity )
		self._bindedLight = nil
	end				
end
--===========================================================================
function PlasmaGrenadeFlare:Client_OnCreateEntity( entity )
	self._Entity = entity
	EntityToObject[ self._Entity ] = self
end
--===========================================================================
function PlasmaGrenadeFlare:Client_OnDeleteEntity( entity )
	local objectCache = EntityToObject[ self._Entity ]
	if objectCache then
		objectCache:OnRelease()
	end
end
--===========================================================================