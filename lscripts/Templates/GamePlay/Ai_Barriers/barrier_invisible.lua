o.OnInitTemplate = CItem.StdOnInitTemplate

o.DisableOnStart  = false

function o:OnPlay()
    ENTITY.EnableDraw( self._Entity, false, true )
end

function o:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil,ECollisionGroups.Barrier)

	if self.DisableOnStart then
		ENTITY.PO_SetCollisionGroup(self._Entity,ECollisionGroups.Noncolliding)    		
	end
end

function o:OnLaunch(val)	
	if val then
		ENTITY.PO_SetCollisionGroup(self._Entity,ECollisionGroups.Noncolliding)    				
	else
		ENTITY.PO_SetCollisionGroup(self._Entity,ECollisionGroups.Barrier)    				
	end
end

