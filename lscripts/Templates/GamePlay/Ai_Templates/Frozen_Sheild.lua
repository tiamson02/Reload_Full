-------------------------------------------------------------------------------
function Frozen_Sheild:OnCreateEntity()
		PlaySound2D("items/jewelry/Frozen_Sheild_Work")  
end
--============================================================================
function Frozen_Sheild:OnPrecache()
	Cache:PrecacheParticleFX("SHIceBarrier")
end
-------------------------------------------------------------------------------
function Frozen_Sheild:Update()
end
-------------------------------------------------------------------------------
function Frozen_Sheild:Tick(delta)
    if Player then
        local x , y , z         = ENTITY.GetPosition( Player._Entity )
            ENTITY.SetPosition( self._Entity , x , y , z )
            self.Pos:Set( x , y , z )
            
            if self._Light then
                ENTITY.SetPosition( self._Light._Entity , x , y , z )
                self._Light.Pos:Set( x , y , z )            
            end
    end

    if not self._FreezTimer then
        self._FreezTimer = self.FreezEvery
    end
    
    self.LifeTime = self.LifeTime - delta
    self._FreezTimer = self._FreezTimer - delta
    
    if self._FreezTimer <= 0 then
        self._FreezTimer = FreezEvery
        self:OnFreez()
    end
    
    if self.LifeTime <= 0 then
        if self.ObjOwner then
    
            self.ObjOwner._barrier = nil
        end
        
        ENTITY.Release( self._fx )
        
        GObjects:ToKill(self)
    PlaySound2D("items/jewelry/Frozen_Sheild_Take_"..math.random(1,5))
    end
end
-------------------------------------------------------------------------------
--============================================================
function Frozen_Sheild:OnFreez()
	for i,v in Actors do
		if not v._died and not v._frozen and v._AIBrain then
			local dist = Dist3D(v._groundx,v._groundy,v._groundz,self.Pos.X,self.Pos.Y,self.Pos.Z)
				if dist < self.FreezeDistance then
					v:Freeze()
				end
		end
	end
end