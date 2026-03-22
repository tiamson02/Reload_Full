o.OnInitTemplate = CItem.StdOnInitTemplate
--=========================================================================
function o:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
    if self.Invisible then
        ENTITY.EnableDraw(self._Entity, false)
    end
end