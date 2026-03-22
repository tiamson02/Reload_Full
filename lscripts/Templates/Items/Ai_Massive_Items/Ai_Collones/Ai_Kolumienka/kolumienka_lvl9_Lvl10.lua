o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMeshNonConvex, nil, ECollisionGroups.Fixed )
	if self.IfEffect then
	i = self.Scale
	self.Destroy.EffectScale = i * 5 * 1.6
	BindFX(self._Entity,"Kolumienka_lvl9_Lvl10", 1.2*3.3*i , nil, 0,3.3*5.6*i,0)
	
	end
end
