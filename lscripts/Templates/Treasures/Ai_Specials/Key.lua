--===============================================================================
function Key:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Normal)

	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
end
--===============================================================================
function Key:OnTake(player)
	AddAction({
				{"Snd2D:'items/pickup_key'"},															
	}) 
    player.TotalKeysCount = player.TotalKeysCount + 1

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Key")
    else
		return true
    end
end