--===============================================================
function o:OnInitTemplate()
    self:SetAIBrain()
    self._disableHits = true
    self._hitsCounter = 0
    self._AIBrain._lastThrowTime = FRand(-1, -1)
end
--===============================================================
function o:OnCreateEntity() 
	MDL.SetMeshVisibility(self._Entity,"polySurfaceShape905",false)
		self:BindFX("LCelectro_barrier", 0.5, "dlo_prawa_root", 0.2,0.1,0)
		self:BindFX("LCelectro_barrier", 0.7, "dlo_lewa_root")
		self:BindFX("LCelectro_barrier", 0.7, "dlo_prawa_root", -0.3,-0.15,-0.1)
end 
--===============================================================
function o:CustomOnGib()
	MDL.SetMeshVisibility(self._Entity,"polySurfaceShape905",false)
end
--===============================================
function o:CustomOnDeath()
	local x,y,z = ENTITY.GetPosition(self._Entity)   
	AddPFX("zombie_spawn",0.7,Vector:New(x,y,z))
	SOUND.Play3D("Atmosphere/SW2_content/collect_rage",x,y,z,30,200)

	if self._objTakenToThrow then
		GObjects:ToKill(self._objTakenToThrow)
	end
end