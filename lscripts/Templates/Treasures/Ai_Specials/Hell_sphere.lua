--============================================================================
function o:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--============================================================================
function o:OnCreateEntity()

	if self.PlayStartSound then PlaySound2D("Specials/Spawn_Hell_sphere_"..math.random(1,3)) end
end
--============================================================================
function o:OnTake(player)

	AddAction({{"TLight:'fire_Light', PX, PY+3, PZ, 0.05, 0.5, 0.5, true, nil, nil, nil, 18, 6"},
		{"APFX:'helldemon_redFX2',1.5,PX, PY+2, PZ"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Specials/Take_Hell_sphere_'..math.random(1,3)"},
	})

	 if self.CountLevelAction then Player.TotalLevelActionCount = Player.TotalLevelActionCount + 1 end

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Hell_sphere")
    else
		return true
    end
end