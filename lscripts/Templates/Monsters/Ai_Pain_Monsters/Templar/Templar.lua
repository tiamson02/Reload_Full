--==================================================================
function Templar:OnInitTemplate()
    self:SetAIBrain()
    --self._AIBrain._lastSliceTime = 0
end
--===============================================================
function o:OnCreateEntity()
	MDL.SetMeshVisibility(self._Entity,"staff",false)
	MDL.SetMeshVisibility(self._Entity,"ostiogi",false)
end 
--===============================================================
function o:CustomOnGib()
	MDL.SetMeshVisibility(self._Entity,"staff",false)
	MDL.SetMeshVisibility(self._Entity,"ostiogi",false)
end
--==================================================================
function Templar:CustomOnDamage(he,x,y,z,obj, damage, type)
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
        if jName == "shield" then
	if x and IsArmorReactAttackType(type) then
		self:PlaySound({"$/impacts/bullet-metal1","$/impacts/bullet-metal2","$/impacts/bullet-metal3","$/impacts/bullet-metal4","$/impacts/bullet-metal5"},22,52)
		AddPFX("Armor_hit_weapon",0.5,Vector:New(x,y,z) )
            end
			return true
		end
-----------------------------------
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
-----------------------------------
	else
		if type == AttackTypes.Physics then
			return false
		end
		if x and type == AttackTypes.Rocket then
			local x1,y1,z1 = self:GetJointPos("root")
			local dist = Dist3D(x,y,z,x1,y1,z1)
			Game:Print("odleglosc wybuchu od jointa : "..dist.." "..damage)
			if dist < 1.5 then
				damage = damage * (15/10 - dist)*10/15
				return false, damage
			end
		end
	end
	return false
end
--==================================================================
function Templar:OnThrow(x,y,z)
	--local q = Quaternion:New()
    --Game:Print("yaw "..(yaw*180/math.pi).." pitch "..(pitch*180/math.pi))
    local v = Vector:New(x,y,z)
    v:Normalize()
	local q = Quaternion:New_FromNormalX(v.X, v.Y, v.Z)
	--Game:Print(v.X.." "..v.Y.." "..v.Z)
	--Game:Print(q.X.." "..q.Y.." "..q.Z)
    q:ToEntity(self._objTakenToThrow._Entity)
end
--==================================================================