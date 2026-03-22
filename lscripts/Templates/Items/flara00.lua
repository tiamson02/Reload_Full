-- o.OnInitTemplate = CItem.StdOnInitTemplate
function flara00:OnPrecache()
    Cache:PrecacheParticleFX("Hellbound_flara")
end

function flara00:OnCreateEntity()
		self:PO_Create(BodyTypes.FromMesh)
		ENTITY.EnableDraw(self._Entity, false)
    	local x,y,z = ENTITY.PO_GetPawnHeadPos(self._Entity)
        local _Fire = AddPFX("Hellbound_flara",0.8,Vector:New(self.Pos.X, self.Pos.Y , self.Pos.Z))
        ENTITY.RegisterChild(self._Entity, _Fire)
					
end

function flara00:OnLaunch()

		local l = self.s_SubClass.CustomLightDefinitions
		
		for i,v in l do
			self:CustomCreateLight(v,self)
		end						

end

function flara00:CustomCreateLight(v,creator)
	if not creator or not v or type(v) ~= "table" then return end
	
	if not v[3] then v[3] = {0,0,0} end             
	local obj = BindLight(creator._Entity, v[1],v[2], v[3][1], v[3][2], v[3][3], v[4],v[5],v[6] ,v[7], v[8],v[10] )
	
	AddAction( {{"FadeInOutLight:a[1],a[2],a[3],a[4],a[5],a[6]"}},nil,nil, obj._Entity, obj.Intensity, self.LightFadeIn, self.LightStay, self.LightFadeOut )
	
	return obj
end

