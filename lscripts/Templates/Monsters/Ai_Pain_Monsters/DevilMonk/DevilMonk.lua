--===========================================================================================
function DevilMonk:OnInitTemplate()
    self:SetAIBrain()
end
--===========================================================================================
function DevilMonk:OnCreateEntity()
	self._fx2 = self:BindFX(self.FX,0.3,'br1',-0.9,0,0)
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
function DevilMonk:CustomUpdate()
	if self._fx2 and not self._gibbed then
		if math.random(100) < 20 and Player then
			self._checkSpeed = 30/self.Poison.checkSpeed 
			local x,y,z = ENTITY.GetPosition(self._fx2)
			local dist = Dist3D(x,y,z, Player._groundx,Player._groundy, Player._groundz)
			local distLast = 9999
			if self._fx_lastx then
				distLast = Dist3D(self._fx_lastx,self._fx_lasty,self._fx_lastz, Player._groundx,Player._groundy, Player._groundz)
			end
			if dist < self.Poison.Range or distLast < self.Poison.Range then
				--Game:Print("PLAYER poisoned")
	                if not SOUND2D.IsPlaying(Player._oldSND) then
				if Game.GHero == GModes.Daniel then
					Player._oldSND = PlaySound2D("Heroes/Daniel/Daniel_poison_"..math.random(1,3),nil,nil,true)
				elseif Game.GHero == GModes.Belial then
					Player._oldSND = PlaySound2D("Heroes/Belial/belial_poison_"..math.random(1,8),nil,nil,true)
                		elseif Game.GHero == GModes.Simon then
					Player._oldSND = PlaySound2D("Heroes/Simon/Simon_poison_"..math.random(1,3),nil,nil,true)
                		elseif Game.GHero == GModes.Gray then
					Player._oldSND = PlaySound2D("Heroes/Gray/Gray_poison_"..math.random(1,3),nil,nil,true)
                		elseif Game.GHero == GModes.LoWang then
					Player._oldSND = PlaySound2D("Heroes/LoWang/LoWang_poison_"..math.random(1,3),nil,nil,true)
                		end
		        end

				Player._poisoned = self.Poison.TimeOut
				Player._poisonedTime = 0
				Player._poison = self.Poison
				Player._DrawColorQuad = true
				Player._ColorOfQuad = Color:New(255, 10, 10)
				Player._QuadAlphaMax = 50
			end

			self._fx_lastx = x
			self._fx_lasty = y
			self._fx_lastz = z
		end
	end
end
--===========================================================================================
DevilMonk.CustomOnDeathUpdate = DevilMonk.CustomUpdate
--===========================================================================================