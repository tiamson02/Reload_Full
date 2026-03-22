o._WidthTrace = 0.15	
o._TimeEnableTrace = 0.03
o._TimeLive = 0.1
o._Texture = "particles/trail_bullet"
o._TraceLen = 30
--==============================================================================================================
function W_BulletFire:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"W_BulletFire.CItem")
	
    self:PO_Create(BodyTypes.Sphere,0.001,ECollisionGroups.Particles)
	
    ENTITY.EnableCollisions(self._Entity,true,0,0)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    ENTITY.PO_EnableGravity(self._Entity,false)
	
    self._time = 0
    self._lPos = Vector:New(self.Pos)
    self._StartPos = Vector:New(self.Pos)
	
    ENTITY.PO_SetMissile(self._Entity)
end
--==============================================================================================================
function W_BulletFire:OnPrecache()        
    Cache:PrecacheTrail("trail_bullet")        
end
--==============================================================================================================
function W_BulletFire:Render(delta)

    local vx,vy,vz,vl = ENTITY.GetVelocity(self._Entity)  
	
	if self._time > self._TimeEnableTrace then
		R3D.DrawSprite1DOF(self.Pos.X,self.Pos.Y,self.Pos.Z,self.Pos.X-vx/self._TraceLen,self.Pos.Y-vy/self._TraceLen,self.Pos.Z-vz/self._TraceLen,self._WidthTrace,R3D.RGB(255,255,255),self._Texture)
		R3D.DrawSprite1DOF(self.Pos.X,self.Pos.Y,self.Pos.Z,self.Pos.X-vx/self._TraceLen,self.Pos.Y-vy/self._TraceLen,self.Pos.Z-vz/self._TraceLen,self._WidthTrace,R3D.RGB(255,255,255),self._Texture)
	end
end
--==============================================================================================================
function W_BulletFire:Tick(delta)    

    self._time = self._time + delta    
    
    local x,y,z = ENTITY.GetPosition(self._Entity)
    local vx,vy,vz,vl = ENTITY.GetVelocity(self._Entity)    
    
   -- ENTITY.RemoveFromIntersectionSolver(self.ObjOwner._Entity)
    ENTITY.RemoveFromIntersectionSolver(self._Entity)    
	
    local b,d,lx,ly,lz,nx,ny,nz,he,e = WORLD.LineTrace(self._lPos.X,self._lPos.Y,self._lPos.Z,x,y,z)            

 --   ENTITY.AddToIntersectionSolver(self.ObjOwner._Entity)
    ENTITY.AddToIntersectionSolver(self._Entity)
    
    self._lPos:Set(x,y,z)

    if b then 
            local cg = ENTITY.PO_GetCollisionGroup(e)
            if not CheckStartGlass(he,lx,ly,lz,0.3,vx,vy,vz) and cg~=7 and cg~=8 then
                self:OnCollision(lx,ly,lz,nx,ny,nz,e)
            end
    end    
	 
	if self._time > self._TimeLive then 
		GObjects:ToKill(self)
	end
end
--==============================================================================================================
function W_BulletFire:OnCollision(x,y,z,nx,ny,nz,e,vx,vy,vz)
    if not vx then
        vx,vy,vz = ENTITY.GetVelocity(self._Entity)
    end

    ENTITY.EnableCollisions(self._Entity,false) -- disable next callbacks    
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)
    GObjects:ToKill(self)
end