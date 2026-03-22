function RingR:OnTake(player)
    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"RingR")
	player:PickupFX("gold")
end
