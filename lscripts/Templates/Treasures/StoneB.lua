function StoneB:OnCreateEntity()
    self:DropOut()    
end
--============================================================================
function StoneB:OnTake(player)	
    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"StoneB")
	player:PickupFX("gold")
end
--============================================================================
function StoneB:CustomOnCollision(e,v1,v2,x,y,z) 
  self:Snd3D("collisiondetect",x,y,z) 
  return true 
end             
--============================================================================