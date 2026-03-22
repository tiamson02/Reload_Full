function Amputee_ceiling:OnInitTemplate()
    self:SetAIBrain()
end

function Amputee_ceiling:OnCreateEntity()
--	ENTITY.PO_SetGravity(self._Entity, 0,50,0)
end

function Amputee_ceiling:CustomUpdate()
	if self._DontCheckFloors then
		local dist = Dist3D(self._groundx, self._groundy, self._groundz, Player._groundx,Player._groundy,Player._groundz)
		if dist < 6 then		-- pozniej trace, zeby nie wykrywal pietro nizej
			local dist2 = Dist3D(self._groundx, 0, self._groundz, Player._groundx,0,Player._groundz)
			if dist2 < 2 then
				self:OnDamage(self.Health + 2, self)
			end
		end
	end
end
