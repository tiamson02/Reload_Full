--===============================================================
function o:ELectroEffect()
	self._TemplarEffect = self:BindFX("explo_tank",0.6,'Staff',0,0,0)
end

--================================================================
function o:Throwall()
	local aiParams = self.AiParams
	local idx  = MDL.GetJointIndex(self._Entity,"Staff")
	local a = -3
	while a < 3 do
		local zzx = math.random(10)/7

	local x,y,z = MDL.TransformPointByJoint(self._Entity, idx, 0+a,0+zzx, 0)

	y=y+1
	local obj = GObjects:Add(TempObjName(),CloneTemplate("Templar_BlazeBall.CItem"))
	obj.ObjOwner = self
	obj.Pos.X = x
	obj.Pos.Y = y
	obj.Pos.Z = z
	obj:Apply()
	obj:Synchronize()

	self._objTakenToThrow = obj
	self:ThrowTaken(nil, nil, nil )

	a = a + 1
	end
end