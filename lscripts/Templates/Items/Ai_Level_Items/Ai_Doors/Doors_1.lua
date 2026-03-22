o.OnInitTemplate = CItem.StdOnInitTemplate

function Doors_1:OnCreateEntity()
    self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)    
end
