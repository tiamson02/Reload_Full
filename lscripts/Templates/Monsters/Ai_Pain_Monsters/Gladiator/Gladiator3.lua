--===========================================================================================
function o:OnInitTemplate()
    self:SetAIBrain()
end
--===========================================================================================
--function o:OnCreateEntity()
--	self:BindFX("pochodnia",0.1,self.s_SubClass.hitGroundJoint,0,-0.8,0)
--end
--===========================================================================================
function o:OnPrecache()
    Cache:PrecacheParticleFX("monsterweap_hitground")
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
function o:IfMissedPlaySound()
	local brain = self._AIBrain
	if brain then
		if brain._lastHitTime < brain._lastMissedTime then
			self:PlaySound("missed")
			if self.s_SubClass.hitGroundJoint then
				local idx  = MDL.GetJointIndex(self._Entity,self.s_SubClass.hitGroundJoint)
				--local x,y,z = self:GetJointPos(self.s_SubClass.hitGroundJoint)
				local x,y,z = MDL.TransformPointByJoint(self._Entity, idx,0,-0.6,0)

				--self.yzdebug1 = x
				--self.yzdebug2 = y+0.2
				--self.yzdebug3 = z
				--self.yzdebug4 = x
				--self.yzdebug5 = y-0.8
				--self.yzdebug6 = z

				local b,d,x1,y1,z1 = WORLD.LineTraceFixedGeom(x,y,z,x,y-1.0,z)
				if b then
					local q = Quaternion:New_FromNormal(nx,ny,nz)
					AddPFX("monsterweap_hitground",0.2, Vector:New(x1,y1,z1),q)
				end
			end
		end
	end
end
--===========================================================================================
function o:CustomOnDeath()
    ENTITY.UnregisterAllChildren(self._Entity, ETypes.ParticleFX)
end
--===========================================================================================