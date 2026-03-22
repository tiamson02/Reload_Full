o.OnInitTemplate = CItem.StdOnInitTemplate

function Doors_3_Resized:OnCreateEntity()
    self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)    
end
