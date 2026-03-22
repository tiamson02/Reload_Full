o.OnInitTemplate = CItem.StdOnInitTemplate

function Doors_3:OnCreateEntity()
    self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)    
end
