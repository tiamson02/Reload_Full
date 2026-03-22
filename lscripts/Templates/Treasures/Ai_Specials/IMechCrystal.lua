--============================================================================
function IMechCrystal:OnCreateEntity()
	self._angler = 0

	if self.IsFixedMesh then
		self:PO_Create(BodyTypes.FromMesh)
	end
end
--============================================================================
function IMechCrystal:OnTake(player)
	AddAction({
				{"EarthQuake:2.5,15,0.2,0.3"}, 
				{"Snd2D:'specials/IMech'"},
				{"Customfade:15,15,240,3,40"}												
	}) 
    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"IMechCrystal")
    else
		return true
    end
end
--============================================================================
function o:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end