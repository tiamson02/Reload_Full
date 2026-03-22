function Deto:OnPrecache()
    Cache:PrecacheItem("Deto_bomb.CItem")
end

function Deto:OnInitTemplate()
    self:SetAIBrain()
    --self._AIBrain._lastSliceTime = 0
    self._bombs = {}
end

function Deto:CustomOnDamage(he,x,y,z,obj, damage, type)
	if type == AttackTypes.Suicide then
		return true
	end
end

function Deto:CustomOnDeath()
	if LEVEL_RELEASING then return end
	local x,y,z = self:GetJointPos("root")
	SOUND.Play3D("actor/deto/deto-dynamite-explosion",x,y,z,12,48)
	AddPFX("Grenade",0.6,Vector:New(x,y,z))            

	local s = self.s_SubClass
	
	WORLD.Explosion2(x,y,z,s.DeathExplosionStrength,s.DeathExplosionRange,nil,AttackTypes.Suicide,s.DeathExplDamage)  
    
    -- light
    AddAction({{"Light:a[1],a[2],a[3],200,200,100, 8, 10 , 1, 0.02,0.1,0.02"}},nil,nil,x,y+1.5,z)
    if Game._EarthQuakeProc then
        Game._EarthQuakeProc:Add(x,y,z, 12, 10, 0.25, 0.25)
    end

end

function o:SStop()
	self:Stop()
end

function o:Detonate()
	self:OnDamage(self.Health + 1000, true)
end
