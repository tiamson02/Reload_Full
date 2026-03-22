-- =======================================================================================
function FlameChain:OnInitTemplate()
end
-- =======================================================================================
function FlameChain:Update()
end
-- =======================================================================================
function FlameChain:OnCreateEntity()    
    
    
    self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Noncolliding)    
    
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
	local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity)
        --local _Fire = AddPFX("Hellbound_FlameChain",0.5,Vector:New(self.Pos.X, self.Pos.Y , self.Pos.Z))
        --ENTITY.RegisterChild(self._Entity, _Fire)
    ENTITY.PO_EnableGravity(self._Entity,false)

   -- BindTrailToEntity(self._Entity,"trailghost")
    ENTITY.PO_SetMissile(self._Entity )
end
--============================================================================
function FlameChain:OnPrecache()
end
-- =======================================================================================
function FlameChain:Tick(delta)

	if not self._lastFire then
		self._lastFire = self.TimeBetweenDropFire
	end
	
	self._lastFire = self._lastFire - delta 
	
	if self._lastFire <= 0 then
		local obj = GObjects:Add(TempObjName(),CloneTemplate("FlameChainGroundFire.CItem"))
		obj.ObjOwner = self.ObjOwner
		obj.Pos.X = self.Pos.X
		obj.Pos.Y = self.Pos.Y
		obj.Pos.Z = self.Pos.Z

		obj.TimeToLive = FRand(obj.TimeToLive * 0.8, obj.TimeToLive * 1.2)			

		obj:Apply()
		obj:Synchronize()
		
		self._lastFire = self.TimeBetweenDropFire		
	end
	

    if not self._r_Target or not self._r_Target.Pos then
            local actors = WORLD.GetEntityList( ETypes.Model, 100, Player.Pos.X , Player.Pos.Y , Player.Pos.Z )
            
            local dist,d
            
            for i,v in actors do
                local obj = EntityToObject[i]
                if obj and not obj.Immortal and obj.AIenabled == true and obj._AIBrain and not obj.BTDChainStopInContact and obj.Health > 0  then
                
                    d = obj.Pos.X * obj.Pos.X + obj.Pos.Y * obj.Pos.Y + obj.Pos.Z * obj.Pos.Z
                    
                    if not dist then
                        dist = d 
                    end
                    
                    if d <= dist then
                        self._r_Target = obj
                        dist = d
                    end
                    
                end
            end             
    end

    local x,y,z = self._r_Target.Pos:Get()
    
    local dir = Vector:New(x- self.Pos.X ,y-self.Pos.Y ,z-self.Pos.Z )
    dir:Normalize()
    dir:MulByFloat( self.Speed )
    ENTITY.SetVelocity(self._Entity,dir.X,dir.Y,dir.Z)
    
    local d = Dist3D(x,y,z,self.Pos.X,self.Pos.Y,self.Pos.Z)
    
    if d < 0.1 or ( self._LastDist and self._LastDist <= d ) then
    
   --     self._r_Target.BTDChainStopInContact = true
       
        AddAction( self.HitAction , self._r_Target)        

        local target
    
        if self._Level > 0 then
            self._Level = self._Level - 1
    
            local actors = WORLD.GetEntityList( ETypes.Model, 100, Player.Pos.X , Player.Pos.Y , Player.Pos.Z )
            
          
            
            for i,v in actors do
                local obj = EntityToObject[i]
                if obj and obj._Class == "CActor" and not obj.Immortal and obj._AIBrain and not obj.BTDChainStopInContact and obj.Health > 0 then
                    target = obj
                end
            end         
        end
        
        if target then            
            local obj = GObjects:Add( TempObjName() , CloneTemplate( "FlameChain.CItem" ) )
                
            obj.Pos:Set( self.Pos:Get() )
                
            obj._r_Target = target
            obj._Level = self._Level
                
            obj:Apply()
        else
            local actors = WORLD.GetEntityList( ETypes.Model, 100, Player.Pos.X , Player.Pos.Y , Player.Pos.Z )
    
            for i,v in actors do
                local obj = EntityToObject[i]
                
      --          if obj and obj.BTDChainStopInContact then obj.BTDChainStopInContact = nil end
            end             
            
        end
    
        GObjects:ToKill(self)
    end

    self._LastDist = d    
   
end