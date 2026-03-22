function o:OnCreateEntity()
	self._angler = 0
end
--============================================================================
function o:OnTake(player)


	if Cfg.BulletTimeDeath and Game.Difficulty > 0 and not Player.EnabledArtifacts[1] then
		AddAction({
		{"RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"},
		{"Wait:0.5"},
		{"RenderAnimatedText:1335, 26, 25, 1, 5, 0.5, 660, 0"},
		{"RenderAnimatedText:1340, 26, 26, 1, 5, 0.5, 700, 4, nil, 235,10,10"},
		{"RenderAnimatedText:1341, 26, 26, 1.5, 4.5, 0.5, 340, 9"},
			{"Wait:7"},
			{"TrainingMsg:895,14,40,450"},
				})
	end

	Player.EnabledArtifacts[1] = "Blood"
------------------------
	AddAction({{"TLight:'Demon01Light', PX, PY+3, PZ, 0.05, 0.3, 0.6, true, nil, nil, nil, 12, 5"},
		{"APFX:'Ai_Hellbound_Gib_FX',1,PX, PY+2, PZ"},
		{"APFX:'gibExplosion2down',1.5,PX, PY+2, PZ"}, 
		{"APFX:'gibExplosion2left',1.5,PX, PY+2, PZ"}, 
		{"APFX:'gibExplosion2right',1.5,PX, PY+2, PZ"}, 
		{"Customfade:110,0,0,3,80"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Items/Artifacts/artifact_take_'..math.random(1,9)"},
		{"Snd2D:'specials/accents/BT_Blood_Action_'..math.random(1,15)"},
		{"Snd2D:{'actor/LC_Warewolf/LC_Warewolf_long1_voice','actor/LC_Warewolf/LC_Warewolf_death2_voice','actor/LC_Warewolf/LC_Warewolf_death1_voice','actor/LC_Warewolf/LC_Warewolf_charge2_voice2','actor/LC_Warewolf/LC_Warewolf_charge2_voice','actor/LC_Warewolf/LC_Warewolf_attack2_2_voice','actor/LC_Warewolf/LC_Warewolf_attack2_1_voice'}"},
		})
------------------------
    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"VampireArtifact_1_Blood")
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