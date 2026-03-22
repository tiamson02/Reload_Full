o.OnInitTemplate = CItem.StdOnInitTemplate

o.DisableOnStart  = false

function o:OnPlay()
    ENTITY.EnableDraw( self._Entity, false, true )
end

function o:OnCreateEntity()
	if not self.DisableOnStart then
		self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Body)
	end
end

function o:OnLaunch()	
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Body)
end

