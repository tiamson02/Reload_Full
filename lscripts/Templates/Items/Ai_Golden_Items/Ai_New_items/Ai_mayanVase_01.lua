o.OnInitTemplate = CItem.StdOnInitTemplate

function Ai_mayanVase_01:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh)
end
