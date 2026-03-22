o.Pinned = true
o.OnInitTemplate = CItem.StdOnInitTemplate

function barb_wire:OnCreateEntity()
        
    self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)    

--    ENTITY.EnableCollisions(self._Entity, true, 0.1, 1.0)
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)
end

function o:CustomOnCollision(e_other, velocity_me, velocity_other)

	if e_other then

			local obj = EntityToObject[e_other]
			if obj and obj.OnDamage then
				obj:OnDamage(5,self)
			end
	end

end
