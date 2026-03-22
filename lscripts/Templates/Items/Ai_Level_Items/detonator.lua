
function detonator:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
	self.Animation = nil
	MDL.SetAnim(self._Entity,"Idle",false)
	MDL.ResetFrame(self._Entity)
  
end

function detonator:OnUse()
        self.DisableUse = true
	MDL.SetAnim(self._Entity,"switch",false,1,0)
	PlaySound2D("misc/detonator-use",nil,nil,true)
end
