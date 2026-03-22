--============================================================================
function o:OnTake(player)

	AddAction({{"TLight:'BlueBlinkLight', PX, PY+3, PZ, 0.05, 1.5, 1, true, nil, nil, nil, 18, 6"},
		{"APFX:'Fan_Lvl09_Shield',1.5,PX, PY+2, PZ"},
		{"APFX:'Hellbound_brutal_8',1.5,PX, PY+2, PZ"},

		{"Customfade:70,20,190,4,120"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Atmosphere/Magic/alteration/ironflesh/mag_alteration_ironflesh_fire'"},
		{"Snd2D:'Atmosphere/Magic/ethereal/shout_ethereal_00'..math.random(1,3)"},
	})

	Game:GetProfile().Check_HellBound_EasterEgg = true

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Ai_Hellbound_BigCard")
    else
		return true
    end
end
--============================================================================
function o:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end