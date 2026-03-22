function o:OnCreateEntity()
	self._angler = 0
end
--============================================================================
function o:OnTake(player)

	if Cfg.BulletTimeDeath and Game.Difficulty > 0 and not Player.EnabledArtifacts[3] then
		AddAction({
		{"RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"},
		{"Wait:0.5"},
		{"RenderAnimatedText:1335, 26, 25, 1, 5, 0.5, 660, 0"},
		{"RenderAnimatedText:1346, 26, 26, 1, 5, 0.5, 740, 4, nil, 210,150,230"},
		{"RenderAnimatedText:1347, 26, 26, 1.5, 4.5, 0.5, 220, 9"},
			{"Wait:7"},
			{"TrainingMsg:897,10,40,450"},
				})
	end

	Player.EnabledArtifacts[3] = "Blast"
------------------------
	AddAction({{"L:Reload:Colorize(0,0)"},
		{"APFX:'Ai_Hellbound_Dust_FX',1,PX, PY+2, PZ"},
                {"TLight:'Vampire_artifact_Blast',PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 10, 5"},
		{"Customfade:15,15,240,3,60"},
		{"Snd2D:'Items/Artifacts/artifact_take_'..math.random(1,9)"},
		{"Snd2D:'specials/accents/accent_'..math.random(1,15)"},
                {"Snd2D:'Atmosphere/Glass/glass_impact_broke_'..math.random(1,14)"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Wait:0.3"},
		{"APFX:'Ai_Hellbound_Dust_FX',1,PX, PY+2, PZ"}
		})
------------------------
    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"VampireArtifact_1_Blast")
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