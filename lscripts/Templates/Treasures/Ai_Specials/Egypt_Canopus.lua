--===============================================================================
function Egypt_Canopus:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Noncolliding)
end
--===============================================================================
function Egypt_Canopus:OnTake(player)

	AddAction({
		{"Snd2D:'Atmosphere/SW2_Content/sw_collect_quest_item_'..math.random(1,6)"},
	}) 

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Egypt_Canopus")
    else
		return true
    end
	player:PickupFX("gold")
end