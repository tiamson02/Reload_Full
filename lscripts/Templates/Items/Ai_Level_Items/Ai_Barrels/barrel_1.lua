o.OnInitTemplate = CItem.StdOnInitTemplate
function o:OnPrecache()
    Cache:PrecacheParticleFX(self.Destroy.DelayFx)
end
--===================================================================================
function o:OnCreateEntity()

	if self.Pinned then
		self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
	else
		self:PO_Create(BodyTypes.FromMesh)
	end

end
--===================================================================================
function barrel_1:CustomOnDamage(damage, owner, attacktype, x, y, z, nx, ny, nz, he)
	
		local tm = self.Destroy.AverageDelay / 30
		if self.Destroy.AverageVariation and self.Destroy.AverageVariation > 0 then
			tm = FRand( self.Destroy.AverageDelay-self.Destroy.AverageVariation, self.Destroy.AverageDelay+self.Destroy.AverageVariation )
			if tm < 1 then tm = 1 end
			tm = tm /30
		end
		
		if self.Destroy.DelayFx then
			local scale = 1
			if self.Destroy.DelayFxScale then scale = self.Destroy.DelayFxScale end
			self:BindFX( self.Destroy.DelayFx , scale )
		end

		self:AddTimer("DestroyMe",tm)
	end
