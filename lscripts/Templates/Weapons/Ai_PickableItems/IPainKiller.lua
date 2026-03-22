	if Game:GetProfile().AllowWS_Painkiller and Cfg.WeaponSkin_Painkiller == "PKHD" then
		o.Model = "PKWHD_item"
	else
		o.Model = "PKW_item"
	end
--============================================================================
function IPainKiller:OnPrecache()
    Cache:PrecacheActor("PainKiller.CWeapon")
end
--============================================================================
function IPainKiller:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--==============================================
function IPainKiller:SetSkin()

		if Game:GetProfile().AllowWS_Painkiller and Cfg.WeaponSkin_Painkiller == "Blood" then
            MATERIAL.Replace("models/PKW_item/pkw_item",    "models/PKW_item/pkw_item")

		elseif Game:GetProfile().AllowWS_Painkiller and Cfg.WeaponSkin_Painkiller == "ROE" then
            MATERIAL.Replace("models/PKW_item/pkw_item",    "models/PKW_item/pkw_item_roe")
            MATERIAL.Replace("models/PKW_item/pkw_item_t2a","models/PKW_item/pkw_item_t2a_roe")
	else
            MATERIAL.Replace("models/PKW_item/pkw_item",    "models/PKW_item/pkw_item_def")
    end
end
--============================================================================
function IPainKiller:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)

    local param  = "e"
    if self.Ammo.Shurikens > self.Ammo.Electro then param = "s" end
    ENTITY.SetSynchroString(self._Entity,"IPainKiller.CItem"..":"..param)            
    
    self:Client_OnCreateEntity(self._Entity,param)
	--MDL.SetMaterial(self._Entity,"palskinned2sided")
		self:SetSkin()
end
--=========================================================================
function IPainKiller:RestoreFromSave() 
	self:SetSkin()
end
--============================================================================
function IPainKiller:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IPainKiller")

    local tex = "HUD/weapons/ikona_haeterkulki"
    if param == "s" then
        tex = "HUD/weapons/ikona_haeterkulki"        
    end
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)    
    ENTITY.SetPosition(e,0,-0.7,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================
function IPainKiller:OnTake(player)     
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.Shurikens,self.Ammo.Electro)
    end
    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end

end
--============================================================================
function IPainKiller:TakeFX(pe,aShurikens,aElectro)
    local player = EntityToObject[pe]    
    local t = Templates["IPainKiller.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "PainKiller"
        player.Ammo.Shurikens = player.Ammo.Shurikens + aShurikens
        player.Ammo.Electro = player.Ammo.Electro + aElectro
        player:CheckMaxAmmo()
        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
		--if FirstTime then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
			if not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
        end
    end
    
    t:SndEnt("pickup",pe)
end
Network:RegisterMethod("IPainKiller.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================