--====================================
function o:OnInitTemplate()
    self:SetAIBrain()
end
--====================================
function o:OnCreateEntity()

self:BindSound("Atmosphere/Electro/Loop/ambient_electric_hum_0"..math.random(1,3),7,30,true)

self:BindFX("level09_HoldDragon", 0.1, "r_p_bark")
self:BindFX("level09_HoldDragon", 0.1, "r_l_bark")
self:BindFX("level09_HoldDragon", 0.1, "joint24")
self:BindFX("level09_HoldDragon", 0.1, "joint27")
self:BindFX("level09_HoldDragon", 0.1, "k_szyja")
self:BindFX("level09_HoldDragon", 0.1, "s_l_kostka")
self:BindFX("level09_HoldDragon", 0.1, "s_l_srodstopie")
self:BindFX("level09_HoldDragon", 0.1, "s_p_srodstopie")
self:BindFX("level09_HoldDragon", 0.1, "k_zebra")
self:BindFX("level09_HoldDragon", 0.1, "rekaw_L1")
self:BindFX("level09_HoldDragon", 0.1, "rekaw_P1")
self:BindFX("level09_HoldDragon", 0.1, "s_p_kostka")
self:BindFX("level09_HoldDragon", 0.1, "root")

self:BindFX("energy_blue", 0.3, "r_p_bark")
self:BindFX("energy_blue", 0.3, "r_l_bark")
self:BindFX("energy_blue", 0.3, "r_p_lokiec")
self:BindFX("energy_blue", 0.3, "r_l_lokiec")
self:BindFX("energy_blue", 0.3, "joint24")
self:BindFX("energy_blue", 0.3, "joint27")
self:BindFX("energy_blue", 0.3, "k_ramiona")
self:BindFX("energy_blue", 0.3, "k_szyja")
self:BindFX("energy_blue", 0.3, "n_l_kolano")
self:BindFX("energy_blue", 0.3, "n_p_kolano")
self:BindFX("energy_blue", 0.3, "s_l_kostka")
self:BindFX("energy_blue", 0.3, "s_l_srodstopie")
self:BindFX("energy_blue", 0.3, "s_p_srodstopie")
self:BindFX("energy_blue", 0.3, "k_zebra")
self:BindFX("energy_blue", 0.3, "dlo_lewa_root")
self:BindFX("energy_blue", 0.3, "rekaw_L1")
self:BindFX("energy_blue", 0.3, "rekaw_L2")
self:BindFX("energy_blue", 0.3, "dlo_prawa_root")
self:BindFX("energy_blue", 0.3, "rekaw_P1")
self:BindFX("energy_blue", 0.3, "rekaw_P2")
self:BindFX("energy_blue", 0.3, "s_p_kostka")
self:BindFX("energy_blue", 0.3, "kabelek01")
self:BindFX("energy_blue", 0.3, "kabelek02")
self:BindFX("energy_blue", 0.3, "root")
self:BindFX("flamewarp", 0.3, "root")

		for i,v in self.meshestable do
			MDL.SetMeshVisibility(self._Entity, v, false)
		end
end
--====================================
function o:CustomOnDamage(he,x,y,z,obj, damage, type)
    if  type == AttackTypes.Electro or type == AttackTypes.Electromagnetic or type == AttackTypes.PainkillerRay or 
	type == AttackTypes.TrapMine or type == AttackTypes.PlasmaGrenade or type == AttackTypes.PlasmaFire or type == AttackTypes.Plasma then
	    if self._HealthMax > self.Health then 
			self.Health = self.Health + 5
		end
        return true
    end
	return false
end
--====================================
function o:Explosion(x,y,z)
	WORLD.Explosion2(x,y,z, self.DeathExplosionStrength,self.DeathExplosionRange,nil,AttackTypes.Fire,self.DeathExplosionDamage)
	-- sound
	SOUND.Play3D("Atmosphere/SW2_Content/Morph_to_rage_version_0"..math.random(1,3),x,y,z,20,150)
	SOUND.Play3D("Atmosphere/Electro/ExplosionElectrical0"..math.random(1,2),x,y,z,20,150)

	AddPFX("explo_generator1",0.7,Vector:New(x,y+1,z))
	AddPFX("Ai_Paranormal_explo_FX",0.7,Vector:New(x,y+1,z))

	-- light
	AddAction({{"Light:a[1],a[2],a[3],0,140,255, 8, 10 , 2, 0.1,1,0.5"}},nil,nil,x,y,z)
	if Game._EarthQuakeProc then
		local g = Templates["Grenade.CItem"]
		Game._EarthQuakeProc:Add(x,y,z, 5, g.ExplosionCamDistance, g.ExplosionCamMove, g.ExplosionCamRotate, false)
	end
end
--====================================
function o:CustomOnDeath()
	if math.random(100) < 25 then
		local x,y,z = self._groundx, self._groundy+0.5, self._groundz	--self:GetJointPos(self.AiParams.weaponBindPos)
		self:Explosion(x,y,z)
	end

    		local obj = GObjects:Add(TempObjName(),CloneTemplate("TestArea.CBox"))
        	local jx,jy,jz = self:GetJointPos("ROOOT")

		obj.Time = 2
		obj.Range = 18
        	obj.Pos:Set(jx,jy+1.4,jz)
		obj:Apply()

		AddPFX("thor_flash",2,Vector:New(jx,jy,jz))
end