--============================================================================
function o:OnCreateEntity()
	if not self._DropPos then
	    self:DropOut()  	
	else
 	    self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Particles)
	end
end
--============================================================================
function o:OnTake(player)	
    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"VampireGem_Stamina")
    self.TakeFX(player._Entity, self.Value ) 
end
--============================================================================
function o:TakeFX(pe , v )
    local           player = EntityToObject[pe]   
    if player.Health < 115 then
        player.Health = player.Health + (v * Game.MultiPlayHPCrit)
    end
end
Network:RegisterMethod("VampireGem_Stamina.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")
--============================================================================ 
function o:CustomOnCollision(e,v1,v2,x,y,z) 
  self:Snd3D("collisiondetect",x,y,z) 
  return true 
end             
--============================================================================