o.OnInitTemplate = CItem.StdOnInitTemplate

function Ai_Vase_DA:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
