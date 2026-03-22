--===============================================================================
function Big_Key:OnCreateEntity()

	self._angler = 0

	if self.Pinned then
	else
		self:PO_Create(BodyTypes.FromMesh)
	end

	self:BindFX (self.BindEffect,self.BindEffectScale,Vector:New(0,0,0))

	self._light = CloneTemplate("Gem_Green.CLight")
	self._light.Color = Color:New(self.BindLight[1],self.BindLight[2],self.BindLight[3],0)
	self._light.Intensity = 2
	self._light.Range = 3
	self._light.Pos:Set(0,0,0)
	self._light:Apply()
	ENTITY.RegisterChild(self._Entity,self._light._Entity,true,nil)
end
--===============================================================================
function Big_Key:OnTake(player)
	AddAction({
				{"EarthQuake:1,3,0.3,0.2"},
				{"Snd2D:'items/take_big_key'"},															
	}) 
    player.TotalKeysCount = player.TotalKeysCount + 1

    if ENTITY.IsDrawEnabled(self._Entity) then
        self.Client_OnTake(player.ClientID,player._Entity,self._Entity,"Big_Key")
    else
		return true
    end
            GObjects:ToKill(self._light)
end
--============================================================================
function Big_Key:Tick(delta)
	if self.IsRotate then
		self._angler = self._angler + delta * self.RotateSpeed
		local q = Quaternion:New_FromEuler(0,self._angler,0)
		ENTITY.SetRotationQ(self._Entity, q.W, q.X, q.Y, q.Z)
	end
end
--============================================================================
function Big_Key:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end