--============================================================================
function CoinG:OnCreateEntity()
    self:DropOut()    
end
--============================================================================
function CoinG:OnTake(player)	
    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"CoinG")
	player:PickupFX("gold")
end
--============================================================================ 
function CoinG:CustomOnCollision(e,v1,v2,x,y,z) 
  self:Snd3D("collisiondetect",x,y,z) 
  return true 
end             
--============================================================================
