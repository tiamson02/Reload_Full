function VampireBanner:OnCreateEntity()        
	if self.BillBoard then
		local a
		a, self._fx = AddObject(self.BillBoard[1],self.BillBoard[2],Vector:New(self.BillBoard[4],self.BillBoard[5],self.BillBoard[6]))
		local j = MDL.GetJointIndex(self._Entity,self.BillBoard[3])
		ENTITY.RegisterChild(self._Entity, self._fx, true, j)
	end
	MDL.SetMaterial(self._Entity,"palskinned2sided")
end
--=========================================================================
function VampireBanner:RestoreFromSave() 
	MDL.SetMaterial(self._Entity,"") 
	MDL.SetMaterial(self._Entity,"palskinned2sided")
 end