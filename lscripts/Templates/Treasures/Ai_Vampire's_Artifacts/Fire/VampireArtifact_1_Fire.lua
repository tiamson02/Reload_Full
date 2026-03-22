function o:OnCreateEntity()
	self._angler = 0
end
--============================================================================
function o:OnTake(player)


	if Cfg.BulletTimeDeath and Game.Difficulty > 0 and not Player.EnabledArtifacts[5] then
		AddAction({
		{"RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"},
		{"Wait:0.5"},
		{"RenderAnimatedText:1335, 26, 25, 1, 5, 0.5, 660, 0"},
		{"RenderAnimatedText:1342, 26, 26, 1, 5, 0.5, 710, 4, nil, 210,100,30"},
		{"RenderAnimatedText:1343, 26, 26, 1.5, 4.5, 0.5, 300, 9"},
			{"Wait:7"},
			{"TrainingMsg:899,10,40,450"},
				})
	end

	Player.EnabledArtifacts[5] = "Fire"
------------------------------------
	AddAction({{"TLight:'FuryFire',PX, PY+3, PZ, 0.05, 0.3, 0.6, true, nil, nil, nil, 12, 3"},
		{"Customfade:255,102,0,3,70"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Items/Artifacts/artifact_take_'..math.random(1,9)"},
		{"APFX:'Ai_BulletTime_Fire_FX',1,PX, PY+2, PZ"},{"L:Reload:Colorize(0,0)"},
		{"EarthQuake:1,2,0.5,0.5"},
                {"Snd2D:'weapons/Necro_Weapons/PlayerDragon/dragon_flamer'..math.random(1,5)"},
		})
------------------------------------
    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"VampireArtifact_1_Fire")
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