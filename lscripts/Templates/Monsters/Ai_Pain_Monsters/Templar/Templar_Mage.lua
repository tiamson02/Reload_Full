--===============================================================
function o:OnCreateEntity()
	self:BindFX('Mag')
	MDL.SetMeshVisibility(self._Entity,"kusza1_polySurfaceShape6",false)

	l = self.s_SubClass.BillBoard
	if l then
		local obj = CloneTemplate(l.template)
		obj.Pos:Set(0,0,0)
		obj:Apply()
		ENTITY.RegisterChild(self._Entity,obj._Entity,true,MDL.GetJointIndex(self._Entity, l.joint))
		self._bindedBill = obj
	end
end 
--===============================================================
function o:CustomOnGib()
	MDL.SetMeshVisibility(self._Entity,"kusza1_polySurfaceShape6",false)
end
--========================================================================
function o:CustomOnDeath()
    if self._bindedBill then
		GObjects:ToKill(self._bindedBill)
		--ENTITY.Release(self._bindedBill)
		self._bindedBill = nil
	end
end
--===============================================================
function o:ELectroEffect()
	self._TemplarEffect = self:BindFX("railwayelectro2",0.5,'staff',0,0,0)

    	local obj = GObjects:Add(TempObjName(),CloneTemplate("TestArea.CBox"))
	local j = MDL.GetJointIndex(self._Entity, 'Staff')
	local x,y,z = MDL.TransformPointByJoint(self._Entity, j,0,0,0)
	obj.Pos:Set(x,y+1,z)

	obj.Range = 7
	--obj.Time = 1.5

	obj:Apply()
	if obj.Synchronize then
		obj:Synchronize()
	end
end
--===============================================================
function o:DieELectroEffect()
	if self._TemplarEffect then
		PARTICLE.Die(self._TemplarEffect)
		self._TemplarEffect = nil
	end
end