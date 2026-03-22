--===========================================================================================
function HellBiker_V4:OnInitTemplate()
    self:SetAIBrain()
end
--===========================================================================================
function HellBiker_V4:CustomOnDamage(he,x,y,z,obj, damage, type)

    if type == AttackTypes.Demon then
        return false
    else
	damage = damage/self.ArmorReactFactor
    end

	if Game.BelialAssault then damage = damage * self.ArmorReactFactor end
	
	self._armored = nil

    local armJ = self.s_SubClass.ArmorReactJoints

    if he and armJ then
        local t,e,j = PHYSICS.GetHavokBodyInfo(he)
        local jName = MDL.GetJointName(e,j)

		for i,v in armJ do
			if jName == v then
				if x and IsArmorReactAttackType(type) then
					self:PlaySound({self.s_SubClass.ArmorReact_sound .. math.random(1,self.s_SubClass.ArmorReact_num)},22,52)
					AddPFX("Armor_hit_weapon",0.5,Vector:New(x,y,z) ) 
				end
					self._armored = true
					return false, damage
			end
		end
    end
end
--===========================================================================================
function HellBiker_V4:OnCreateEntity()
	--self:BindFX("pochodnia",0.1,"joint22",0.6,0.1,0.3)
end
--===========================================================================================
function HellBiker_V4:PlaySoundIfMissed(par1, par2, par3, par4, par5)		-- do aktora?
	local brain = self._AIBrain
	if brain._lastMissedTime > brain._lastHitTime then
		self:PlaySound(par1, par2, par3, par4, par5)
	end
end
--===========================================================================================
function o:OnThrow(x,y,z)
    local v = Vector:New(x,y,z)
    v:Normalize()
	local q = Quaternion:New_FromNormalX(v.X, v.Y, v.Z)
    q:ToEntity(self._objTakenToThrow._Entity)
end
--===========================================================================================