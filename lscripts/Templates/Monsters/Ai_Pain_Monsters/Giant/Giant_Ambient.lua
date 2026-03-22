function o:OnCreateEntity()
	self._lastDamageStep = -100
	ENTITY.PO_EnableGravity(self._Entity,false)

    MDL.SetMeshLighting(self._Entity,"transp_tornado",false)
    MDL.SetMeshLighting(self._Entity,"transp_tornado1",false)

	for i,v in self.s_SubClass.zasysa do
		MDL.SetMeshVisibility(self._Entity, v, false)		-- narazie 
	end

			Game.MegaBossHealth = nil
			Game.MegaBossHealthMax = nil
			Game._BossCompassIcon = {nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil}
end
