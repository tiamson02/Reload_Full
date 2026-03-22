function lever_4:OnCreateEntity()
--	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
	self.Animation = nil
	MDL.SetAnim(self._Entity,"Idle",false)
	MDL.ResetFrame(self._Entity)
end
--===============================================================================
function lever_4:OnUse()
	self.DisableUse  = true
    MDL.SetAnim(self._Entity,"switch",false,1,0)
    self:Snd3D( "Unlock" )
	if Player then
    		Player.TotalLeversCount = Player.TotalLeversCount + 1
		--Player.TotalKeysCount = Player.TotalKeysCount - 1
		--if Player.TotalKeysCount < 0 then Player.TotalKeysCount = 0 end
	end
end
--===============================================================================