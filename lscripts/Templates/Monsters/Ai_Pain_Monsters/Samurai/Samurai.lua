--===========================================================================================
function Samurai:OnInitTemplate()
    self:SetAIBrain()
end
--===========================================================================================
function Samurai:OnCreateEntity()
    self._AIBrain._lastThrowTime = FRand(-3, 3)
end
--===========================================================================================
function o:CustomOnDamage(he,x,y,z,obj, damage, type)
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
function Samurai:BindTrailSword2(name, joint1, joint2, joint3)
	if self._trailSword2 then
		Game:Print(self._Name.."  bylu JUZ TRAIL")
		ENTITY.Release(self._trailSword2)
	end
	self._trailSword2 = self:BindTrail(name, joint1, joint2, joint3)
end
--===========================================================================================
function Samurai:EndTrailSword2()
	if self._trailSword2 then
		ENTITY.Release(self._trailSword2)
		self._trailSword2 = nil
	end
end
--===========================================================================================