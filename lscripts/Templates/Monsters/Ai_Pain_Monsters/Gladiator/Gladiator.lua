--===========================================================================================
function Gladiator:OnInitTemplate()
    self:SetAIBrain()
end
--===========================================================================================
function Gladiator:CustomOnDeath()
    ENTITY.UnregisterAllChildren(self._Entity, ETypes.ParticleFX)
end
--===========================================================================================
function Gladiator:ShieldBlow(par3, par4)
	local br = self._AIBrain
	if br and br.r_closestEnemy and br.r_closestEnemy._Class == "CPlayer" then
		local aiParams = self.AiParams
		local dist = Dist3D(self._groundx, self._groundy, self._groundz, br.r_closestEnemy._groundx, br.r_closestEnemy._groundy, br.r_closestEnemy._groundz)
		local angleAttack = math.atan2(br.r_closestEnemy._groundx - self._groundx, br.r_closestEnemy._groundz - self._groundz)
		local aDist = AngDist(self.angle, angleAttack)
		
		if dist <= aiParams.attackRange and math.abs(aDist) < aiParams.attackRangeAngle*math.pi/180 then
			local cam = aiParams.ShieldBlow
			Game._EarthQuakeProc:Add(br.r_closestEnemy._groundx, br.r_closestEnemy._groundy, br.r_closestEnemy._groundz, cam.cameraShakeTime, self.StompRange, cam.cameraShake * 0.1, cam.cameraShake)
			local x,y,z = CAM.GetAng()

			x = x - cam.cameraMess.X * FRand(0.9, 1.1)
			y = y - cam.cameraMess.Y * FRand(0.9, 1.1)
			z = z - cam.cameraMess.Z * FRand(0.9, 1.1)
			-- [CAMSHIFT START]
			if Player then
				Player.RawRotation.X = Player.RawRotation.X - cam.cameraMess.X * FRand(0.9, 1.1)
				Player.RawRotation.Y = Player.RawRotation.Y - cam.cameraMess.Y * FRand(0.9, 1.1)
			end
			-- [CAMSHIFT END]

            PlaySound2D(self._SoundDirectory.."zombie_shieldhit")
           -- PlaySound2D("actor/templar/templ-weapon-lost"..math.random(2,3))
		end
	end
end
--===========================================================================================
function o:CustomOnDamage(he,x,y,z,obj, damage, type)

    if type == AttackTypes.Demon or type == AttackTypes.Railgun then
        return false
    else
	damage = damage/self.ArmorReactFactor
    end

	if Game.BelialAssault then damage = damage * self.ArmorReactFactor end
	
	self._armored = nil

    local armJ = self.s_SubClass.ArmorReactJoints

    if he then
        local t,e,j = PHYSICS.GetHavokBodyInfo(he)
        local jName = MDL.GetJointName(e,j)

        if jName == "r_l_lokiec" then
		if x and IsArmorReactAttackType(type) then
			self:PlaySound({"$/impacts/bullet-metal1","$/impacts/bullet-metal2","$/impacts/bullet-metal3","$/impacts/bullet-metal4","$/impacts/bullet-metal5"},22,52)
			AddPFX("Armor_hit_weapon",0.5,Vector:New(x,y,z) )
		end
			return true
		end

		for i,v in armJ do
			if jName == v then
				if IsArmorReactAttackType(type) then
					self:PlaySound({self.s_SubClass.ArmorReact_sound .. math.random(1,self.s_SubClass.ArmorReact_num)},22,52)
					AddPFX("Armor_hit_weapon",0.5,Vector:New(x,y,z) ) 
				end
					self._armored = true
					return false, damage
			end
		end
    end
	return false
end