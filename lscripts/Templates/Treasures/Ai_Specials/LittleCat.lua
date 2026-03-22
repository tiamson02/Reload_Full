--===============================================================================
function LittleCat:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Noncolliding)
end
--===============================================================================
function LittleCat:OnTake(player)

            player.USPFound = player.USPFound + 1

	AddAction({
				{"RenderAnimatedImage:\"HUD/Hud_multi/Specials/Hud_cat_ico\", 0.15, 1, 0, 0.4,3,0.5, 2,2, -7, 40"},
				{"RenderAnimatedText:"..Player.USPFound..", 25, 40, 0.3, 3, 0.7, 85, 0, nil, 255, 255, 255, true"},
				{"Snd2D:'Atmosphere/SW2_Content/sw_collect_quest_item_'..math.random(1,5)"},
	}) 

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"LittleCat")
    else
		return true
    end
end