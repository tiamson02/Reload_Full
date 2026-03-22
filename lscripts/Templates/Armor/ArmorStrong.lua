--============================================================================
function ArmorStrong:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--============================================================================
function ArmorStrong:OnCreateEntity()
    ENTITY.SetSynchroString(self._Entity,"ArmorStrong.CItem") 
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)
    self:Client_OnCreateEntity(self._Entity)
end
--============================================================================
function ArmorStrong:Client_OnCreateEntity(entity)
	if Game.GMode ~= GModes.SingleGame then
		ENTITY.SetAmbient(entity, true, self.Ambient.R,self.Ambient.G,self.Ambient.B)
	end
end
--============================================================================
function ArmorStrong:OnTake(player)    
    if player.Armor * player.ArmorRescueFactor >= self.ArmorAdd * self.RescueFactor then return true end
    self.TakeFX(player._Entity,self.ArmorType)
    player.ArmorFound = player.ArmorFound + 1
end
--============================================================================
function ArmorStrong:TakeFX(pe,atype)
    local player = EntityToObject[pe]    
    
    local t = Templates["ArmorWeak.CItem"]
    if atype == ArmorTypes.Medium then t = Templates["ArmorMedium.CItem"]  end
    if atype == ArmorTypes.Strong then t = Templates["ArmorStrong.CItem"]  end
    if atype == ArmorTypes.Vampire then t = Templates["ArmorVampire.CItem"]  end
    if atype == ArmorTypes.Necro then t = Templates["ArmorNecro.CItem"]  end

	local rftcard = 0
	if Game.HelishArmor then rftcard = 0.12 end

    if player then        
        player.ArmorType = atype
        player.Armor = t.ArmorAdd
        player.ArmorRescueFactor = t.RescueFactor + rftcard
        if player == Player then player:PickupFX() end
    end

    t:SndEnt("pickup",pe)
    t:SndEnt("ironflesh",pe)
end
Network:RegisterMethod("ArmorStrong.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eb")
--============================================================================
