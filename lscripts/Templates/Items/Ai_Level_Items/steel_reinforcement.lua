o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
    self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)
end