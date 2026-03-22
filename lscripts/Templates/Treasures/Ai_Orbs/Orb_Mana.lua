--============================================================================
function o:OnCreateEntity()
	if not self._DropPos then
	    self:DropOut()  	
	else
  	    self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Particles)
	end

	ENTITY.EnableDraw(self._Entity,false)
end
--============================================================================
function o:OnTake(player)	
    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Orb_Mana")
    self.TakeFX(player._Entity, self.Points ) 
end
--============================================================================
--============================================================================
function o:TakeFX(pe , v )
    local           player = EntityToObject[pe]   
    if player.Health < 105 then
        player.Health = player.Health + (v * Game.MultiPlayHPCrit)
    end
end
Network:RegisterMethod("Orb_Mana.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")