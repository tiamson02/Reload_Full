-------------------------------------------------------------------------------
function Heal_Sheild:OnCreateEntity()
		PlaySound2D("items/jewelry/Heal_Sheild_Work")  
end
--============================================================================
function Heal_Sheild:OnPrecache()
end
-------------------------------------------------------------------------------
function Heal_Sheild:Update()
end
-------------------------------------------------------------------------------
function Heal_Sheild:Tick(delta)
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