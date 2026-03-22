--============================================================================
function IDevastator:OnPrecache()
    Cache:PrecacheActor("Devastator.CWeapon")
end
--============================================================================
function IDevastator:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--==============================================
function IDevastator:SetSkin()

	if Game:GetProfile().AllowWS_Devastator and Cfg.WeaponSkin_Devastator == "Classic" then
            MATERIAL.Replace("models/DRG_item/elements1C","models/DRG_item/elements1C_classic")
            MATERIAL.Replace("models/DRG_item/elements2c","models/DRG_item/elements2c_classic")
            MATERIAL.Replace("models/DRG_item/oczkoC","models/DRG_item/oczkoC_classic")

	elseif Game:GetProfile().AllowWS_Devastator and Cfg.WeaponSkin_Devastator == "Old" then
            MATERIAL.Replace("models/DRG_item/elements1C","models/DRG_item/elements1C_af")
            MATERIAL.Replace("models/DRG_item/elements2c","models/DRG_item/elements2c_af")
            MATERIAL.Replace("models/DRG_item/oczkoC","models/DRG_item/oczkoC_af")
  	else
            MATERIAL.Replace("models/DRG_item/elements1C","models/DRG_item/elements1C")
            MATERIAL.Replace("models/DRG_item/elements2c","models/DRG_item/elements2c")
            MATERIAL.Replace("models/DRG_item/oczkoC","models/DRG_item/oczkoC")
	end
end
--============================================================================
function IDevastator:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)    

	if self.Pinned then
	else
		self:PO_Create(BodyTypes.FromMesh)
	end
		self:SetSkin()

    local param  = "r"
    ENTITY.SetSynchroString(self._Entity,"IDevastator.CItem"..":"..param)        

    self:Client_OnCreateEntity(self._Entity,param)
end
--============================================================================
function IDevastator:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IDevastator")

    local tex = "HUD/weapons/ikona_granat_rakieta"        
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)
    ENTITY.SetPosition(e,0.2,-0.4,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--=========================================================================
function IDevastator:RestoreFromSave() 
	self:SetSkin()
end
--============================================================================
function IDevastator:OnTake(player)
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.ExplosiveShell,self.Ammo.Railgun) 
    end
    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
end
--============================================================================
function IDevastator:TakeFX(pe,aExplosiveShell,aRailgun)
    local player = EntityToObject[pe]    
    local t = Templates["IDevastator.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "Devastator"
        player.Ammo.ExplosiveShell = player.Ammo.ExplosiveShell + aExplosiveShell
        player.Ammo.Railgun = player.Ammo.Railgun + aRailgun
        player:CheckMaxAmmo()

        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
	    if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
        end
    end

    t:SndEnt("pickup",pe)    
end
Network:RegisterMethod("IDevastator.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================