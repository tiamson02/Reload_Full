o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
end

function o:OnUse(player)	
   -- self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"DoorKey")
end