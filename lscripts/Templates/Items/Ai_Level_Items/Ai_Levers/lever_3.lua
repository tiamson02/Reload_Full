function lever_3:OnCreateEntity()
--	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	self.Animation = nil
	MDL.SetAnim(self._Entity,"Idle",false)
	MDL.ResetFrame(self._Entity)
    
    MDL.SetMeshVisibility(self._Entity, "polySurfaceShape45", false )
end
--===============================================================================
function lever_3:OnUse()
self.DisableUse  = true

    MDL.SetAnim(self._Entity,"switch",false,1,0)
    MDL.SetMeshVisibility(self._Entity, "polySurfaceShape45", true )
    self:Snd3D( "Unlock" )
	if Player then
    		Player.TotalLeversCount = Player.TotalLeversCount + 1
		--Player.TotalKeysCount = Player.TotalKeysCount - 1
		--if Player.TotalKeysCount < 0 then Player.TotalKeysCount = 0 end
	end
end
--===============================================================================