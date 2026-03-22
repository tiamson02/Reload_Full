--===========================================================================================
function o:OnInitTemplate()
    self:SetAIBrain()
    self._AIBrain._lastThrowTime = FRand(-1,1)

--[[	self._x = -1
	self._y = -0.8
	self._z = 0.5--]]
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
--[[function o:OnTick()
	local plus = 0.1
	local update = false
	if INP.Key(Keys.RightShift) == 2 then
		plus = -0.1
	end
	if INP.Key(Keys.K6) == 1 then
		update = true
		self._x = self._x + plus
	end
	if INP.Key(Keys.K7) == 1 then
		update = true
		self._y = self._y + plus
	end
	if INP.Key(Keys.K8) == 1 then
		update = true	
		self._z = self._z + plus
	end

	if update or not self._pfx then
		ENTITY.Release(self._pfx)
		self._pfx = self:BindFX("pochodnia",0.1,self.AiParams.weaponBindPos,self._x,self._y,self._z)
	end
	
	Game:Print(self._x.." "..self._y.." "..self._z)
end
--]]
--===========================================================================================