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
				{"TLight:'Generator', PX, PY+3, PZ, 0.05, 3, 0.9, true, nil, nil, nil, 25, 3"},
				{"EarthQuake:2,2,0.2,0.2"}, 
				{"FrozenSheild"},
	})	

    self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Circle_Freeze")
    self.TakeFX(player._Entity, self.Value ) 
end
--============================================================================
--============================================================================
function o:TakeFX(pe , v )
    local           player = EntityToObject[pe]  
    if player.Health < 240 then
        player.Health = player.Health + v
    end
end
Network:RegisterMethod("Circle_Freeze.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")