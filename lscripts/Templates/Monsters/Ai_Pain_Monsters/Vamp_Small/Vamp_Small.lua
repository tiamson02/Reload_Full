function Vamp_Small:OnInitTemplate()
    self:SetAIBrain()
end

function Vamp_Small:CustomOnDeath()
	if self.enableTransformHP and self.enableTransformHP <= self.Health then
		if self._AIBrain._onFloor then
			self:PlaySound("morph")
			self:SetAnim(self.s_SubClass.Ambients[1], nil, nil, 0)
			self.throwHeart = false
			ENTITY.PO_Enable(self._Entity, false)

			local obj = GObjects:Add(TempObjName(),CloneTemplate("Vamp_Big_fullAttack.CActor"))
			obj.Pos.X = self.Pos.X
			obj.Pos.Y = self.Pos.Y
			obj.Pos.Z = self.Pos.Z
			obj.angle = self.angle
			obj._angleDest = self._angleDest
			obj:Apply()
			obj:Synchronize()

			local tdj = obj.s_SubClass.DeathJoints
			if tdj then
				local size = obj._SphereSize * 0.4
				for i=1,table.getn(tdj) do
					--local x,y,z = obj:GetJointPos(tdj[i])
					--AddPFX(self.transformIntoBigVampFX, size ,Vector:New(x,y,z))
					obj:BindFX(self.transformIntoBigVampFX, size, tdj[i])
				end
			end
			Game.BodyCountTotal = Game.BodyCountTotal - 1
			GObjects:ToKill(self)
		end		
	end
end
function Vamp_Small:GetThrowItemRotation()
	local q = Quaternion:New()
	q:FromEuler( 0, -self.angle+math.pi/2, math.pi/2)			-- -self.angle - math.pi/2
	return q
end