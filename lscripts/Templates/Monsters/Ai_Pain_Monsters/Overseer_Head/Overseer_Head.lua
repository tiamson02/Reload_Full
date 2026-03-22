--===============================================
function o:OnInitTemplate()
    self:SetAIBrain()
end
--===============================================
function o:OnCreateEntity()
	local x,y,z = ENTITY.GetPosition(self._Entity)   
	AddPFX("molotowexplo",1.2,Vector:New(x,y,z))
	SOUND.Play3D("Atmosphere/SW2_content/Morph_to_rage_version_0"..math.random(1,3),x,y,z,30,200)

	SOUND.Play3D("actor/OverseerHead/OverseerHead_battlecry_start_voice"..math.random(1,2),x,y,z,30,200)
end
--===============================================
function o:CustomOnDeath()
	local x,y,z = ENTITY.GetPosition(self._Entity)   
	AddPFX("explo_mechrocket",1,Vector:New(x,y,z))
	SOUND.Play3D("Atmosphere/SW2_content/collect_rage",x,y,z,30,200)
	SOUND.Play3D("actor/OverseerHead/OverseerHead_death"..math.random(1,2),x,y,z,30,200)
end