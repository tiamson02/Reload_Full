--===============================================================================
function key_MoleBeast:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Normal)

	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
end
--===============================================================================
function key_MoleBeast:OnTake(player)
	AddAction({
				{"Snd2D:'items/pickup_key'"},
	}) 

    player.TotalKeysCount = player.TotalKeysCount + 1

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"key_MoleBeast")
    else
		return true
    end
end