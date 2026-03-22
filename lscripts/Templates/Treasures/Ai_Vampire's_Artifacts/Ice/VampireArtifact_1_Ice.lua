function o:OnCreateEntity()
	self._angler = 0
end
--============================================================================
function o:OnTake(player)

	if Cfg.BulletTimeDeath and Game.Difficulty > 0 and not Player.EnabledArtifacts[6] then
		AddAction({
		{"RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"},
		{"Wait:0.5"},
		{"RenderAnimatedText:1335, 26, 25, 1, 5, 0.5, 660, 0"},
		{"RenderAnimatedText:1348, 26, 26, 1, 5, 0.5, 740, 4, nil, 120,190,230"},
		{"RenderAnimatedText:1349, 26, 26, 1.5, 4.5, 0.5, 320, 9"},
			{"Wait:7"},
			{"TrainingMsg:900,10,40,450"},
				})
	end

	Player.EnabledArtifacts[6] = "Ice"
------------------------
	AddAction({{"TLight:'Generator', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"},
		{"L:Reload:Colorize(1,0)"},
		{"Customfade:140,170,255,3,80"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Items/Artifacts/artifact_take_'..math.random(1,9)"},
		{"Snd2D:'specials/accents/accent_'..math.random(1,15)"},
		{"Snd2D:'Atmosphere/Glass/vehicle_impact_foodcart_glassroof_0'..math.random(1,5)"},
		{"APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"},
		{"APFX:'SpawnCold',1,PX, PY+2, PZ"},
		})
------------------------
    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"VampireArtifact_1_Ice")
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