function o:OnCreateEntity()
	self._angler = 0
end
--============================================================================
function o:OnTake(player)

	if Cfg.BulletTimeDeath and Game.Difficulty > 0 and not Player.EnabledArtifacts[7] then
		AddAction({
		{"RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"},
		{"Wait:0.5"},
		{"RenderAnimatedText:1335, 26, 25, 1, 5, 0.5, 660, 0"},
		{"RenderAnimatedText:1344, 26, 26, 1, 5, 0.5, 710, 4, nil, 120,110,110"},
		{"RenderAnimatedText:1345, 26, 26, 1.5, 4.5, 0.5, 320, 9"},
			{"Wait:7"},
			{"TrainingMsg:896,10,40,450"},
				})
	end

	Player.EnabledArtifacts[7] = "Dark"
------------------------
	AddAction({{"TLight:'ExplosionLight', PX, PY+3, PZ, 0.05, 0.4, 0.5, true, nil, nil, nil, 12, 5"},
		{"Dfade"},
		{"EarthQuake:3,12,0.5,0.5"},
		{"Snd2D:'specials/IMech'"},
		{"APFX:'Ai_Dark_Matter_Boost_FX',2,PX, PY+2, PZ"}, 
                {"Snd2D:'C7L01_field_ambulance/hey'..math.random(1,14)"},
		})
------------------------
    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"VampireArtifact_1_Dark")
			CONSOLE.AddMessage(Languages.Texts[863])
    else
		return true
    end
end
--============================================================================
function o:Tick(delta)
		if not self.NoRotate then
	self._angler = self._angler + delta * 1.5
	local q = Quaternion:New_FromEuler(0,self._angler,0)
	ENTITY.SetRotationQ(self._Entity, q.W, q.X, q.Y, q.Z)
	end
end
--============================================================================
function o:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end