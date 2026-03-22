--============================================================================
function o:OnCreateEntity()
	if not self._DropPos then
	    self:DropOut()  	
	else
		self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Particles)
	end

	ENTITY.EnableDraw(self._Entity,false)		-- הוכאוע ןנוהלוע םוגטהטלûל
end
--============================================================================
function o:OnTake(player)
	AddAction({
				{"EarthQuake:2,2,0.2,0.2"}, 
				{"HealSheild"},
				{"Wait:1"}, 
				{"Customfade:240,205,130,1,80"}, 
				{"AddPlayerHP:1"},
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Customfade:240,205,130,1,80"}, 
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Customfade:240,205,130,1,80"}, 
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Wait:0.5"},
				{"AddPlayerHP:1"},
				{"Customfade:240,205,130,1,80"}, 
	})
    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Circle_Health")
    self.TakeFX(player._Entity, self.Value ) 
end
--============================================================================
function o:TakeFX(pe , v )
    local           player = EntityToObject[pe]  
    if player.Health < 240 then
        player.Health = player.Health + v
    end
end
Network:RegisterMethod("Circle_Health.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")