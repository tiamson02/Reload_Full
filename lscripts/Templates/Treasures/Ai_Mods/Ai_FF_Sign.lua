function o:OnCreateEntity()
	self._angler = 0
	self:BindSound("Atmosphere/SW2_Content/whisperer_loop",5,15,true)
end
--============================================================================
function o:OnTake(player)

	AddAction({{"TLight:'fire_Light', PX, PY+3, PZ, 0.05, 1.5, 1, true, nil, nil, nil, 18, 6"},
		{"APFX:'Ai_PreacherFly_bloodBlast_FX',1.5,PX, PY+2, PZ"},
		{"APFX:'helldemon_redFX2',1.5,PX, PY+2, PZ"},
		{"APFX:'LC_pentagramcutscene',3,PX, PY, PZ"},

		{"Customfade:190,70,0,4,120"},
		{"EarthQuake:1,6,0.5,0.5"},
		{"Snd2D:'Atmosphere/Magic/alteration/ironflesh/mag_alteration_ebonyflesh_fire'"},
		{"Snd2D:'Atmosphere/Magic/frostbite/freeze/mag_frost_freeze_00'..math.random(1,3)"},
	}) 

	Game:GetProfile().Check_Fear_Factor_EasterEgg = true

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Ai_FF_Sign")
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