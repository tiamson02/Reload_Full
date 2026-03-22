function o:OnCreateEntity()
	self:BindSound("Specials/RTS/item-SPN_dm-loop_mono",5,15,true)
end
--============================================================================
function o:OnTake(player)

	AddAction({{"TLight:'Vampire_artifact_Blood', PX, PY+3, PZ, 0.05, 1.5, 1, true, nil, nil, nil, 18, 6"},
		{"APFX:'Ai_PreacherFly_bloodBlast_FX',1.5,PX, PY+2, PZ"},
		{"APFX:'helldemon_redFX2',1.5,PX, PY+2, PZ"},
		{"APFX:'LC_pentagramcutscene',3,PX, PY, PZ"},

		{"Customfade:190,70,0,4,120"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Specials/RTS/item-SPN_dm-take-mono'"},
	}) 

	Game:GetProfile().Check_Supernatural_EasterEgg = true

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Ai_FF_Sign")
    else
		return true
    end
end
--============================================================================
function o:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end