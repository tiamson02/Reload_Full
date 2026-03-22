--============================================================================
function IDriverElectro:OnPrecache()
    Cache:PrecacheActor("DriverElectro.CWeapon")
end
--============================================================================
function IDriverElectro:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--==============================================
function IDriverElectro:SetSkin()

	if Game:GetProfile().AllowWS_DriverElectro and Cfg.WeaponSkin_DriverElectro == "FearFactor" then
            MATERIAL.Replace("models/ESL_ITEM/esl_lp_tex512","models/ESL_ITEM/esl_lp_tex512_FF")
	    else
            MATERIAL.Replace("models/ESL_ITEM/esl_lp_tex512","models/ESL_ITEM/esl_lp_tex512")
    end
end
--============================================================================
function IDriverElectro:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)

    local param  = "e"
    if self.Ammo.Shurikens > self.Ammo.Electro then param = "s" end
    ENTITY.SetSynchroString(self._Entity,"IDriverElectro.CItem"..":"..param)
    
    self:Client_OnCreateEntity(self._Entity,param)
		self:SetSkin()
end
--=========================================================================
function IDriverElectro:RestoreFromSave() 
	self:SetSkin()
end
--============================================================================
function IDriverElectro:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IDriverElectro")

    local tex = "HUD/weapons/ikona_electro"
    if param == "s" then
        tex = "HUD/weapons/ikona_szuriken"
    end
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)    
    ENTITY.SetPosition(e,0,-0.7,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================
function IDriverElectro:OnTake(player)
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.Shurikens,self.Ammo.Electro)
    end
    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
end
--============================================================================
function IDriverElectro:TakeFX(pe,aShurikens,aElectro)
    local player = EntityToObject[pe]    
    local t = Templates["IDriverElectro.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "DriverElectro"            
        player.Ammo.Shurikens = player.Ammo.Shurikens + aShurikens
        player.Ammo.Electro = player.Ammo.Electro + aElectro
        player:CheckMaxAmmo()
        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
	    if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
        end
    end

    t:SndEnt("pickup",pe)
end
Network:RegisterMethod("IDriverElectro.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================