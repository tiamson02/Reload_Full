--============================================================================
function IHellGun:OnPrecache()
    Cache:PrecacheActor("HellGun.CWeapon")
end
--============================================================================
function IHellGun:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--==============================================
function IHellGun:SetSkin()

   if Game:GetProfile().AllowWS_HellGun and Cfg.WeaponSkin_HellGun == "Alpha" then
	MATERIAL.Replace("models/GRFL_item/GRFL_KorpusC","models/GRFL_item/GRFL_KorpusC_pcf")
	MATERIAL.Replace("models/GRFL_item/GRFL_lufaC","models/GRFL_item/GRFL_lufaC_pcf")
	MATERIAL.Replace("models/GRFL_item/GRFL_MagazC","models/GRFL_item/GRFL_MagazC_pcf")
	MATERIAL.Replace("models/GRFL_item/GRFL_OslAC","models/GRFL_item/GRFL_OslAC_pcf")
   else
	MATERIAL.Replace("models/GRFL_item/GRFL_KorpusC","models/GRFL_item/GRFL_KorpusC")
	MATERIAL.Replace("models/GRFL_item/GRFL_lufaC","models/GRFL_item/GRFL_lufaC")
	MATERIAL.Replace("models/GRFL_item/GRFL_MagazC","models/GRFL_item/GRFL_MagazC")
	MATERIAL.Replace("models/GRFL_item/GRFL_OslAC","models/GRFL_item/GRFL_OslAC")
end
end
--============================================================================
function IHellGun:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)

    local param  = "h"
    if self.Ammo.PhantomBlades > self.Ammo.NapalmGrenades then param = "k" end
    ENTITY.SetSynchroString(self._Entity,"IHellGun.CItem"..":"..param)            
    
    self:Client_OnCreateEntity(self._Entity,param)
		self:SetSkin()
end
--=========================================================================
function IHellGun:RestoreFromSave() 
	self:SetSkin()
end
--============================================================================
function IHellGun:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IHellGun")

    local tex = "HUD/weapons/ikon_fantom_blades"
    if param == "r" then
        tex = "HUD/weaponss/ikona_granat_rakieta"        
    end
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)    
    ENTITY.SetPosition(e,0,-0.7,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================
function IHellGun:OnTake(player)
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.PhantomBlades,self.Ammo.NapalmGrenades)
    end
    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
end
--============================================================================
function IHellGun:TakeFX(pe,aPhantomBlades,aNapalmGrenades)
    local player = EntityToObject[pe]    
    local t = Templates["IHellGun.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "HellGun"
        player.Ammo.PhantomBlades = player.Ammo.PhantomBlades + aPhantomBlades
        player.Ammo.NapalmGrenades = player.Ammo.NapalmGrenades + aNapalmGrenades
        player:CheckMaxAmmo()

        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
	    if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
        end
    end

    t:SndEnt("pickup",pe)
end
Network:RegisterMethod("IHellGun.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")