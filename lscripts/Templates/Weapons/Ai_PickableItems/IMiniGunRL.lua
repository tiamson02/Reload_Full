	if Game:GetProfile().AllowWS_MiniGunRL and Cfg.WeaponSkin_MiniGunRL == "PKHD" then
		o.Model = "CRLHD_item"
	else
		o.Model = "CRL_item"
	end
--============================================================================
function IMiniGunRL:OnPrecache()
    Cache:PrecacheActor("MiniGunRL.CWeapon")
end
--============================================================================
function IMiniGunRL:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--============================================================================
function IMiniGunRL:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)

    local param  = "r"
    if self.Ammo.MiniGun > self.Ammo.Grenades then param = "c" end
    ENTITY.SetSynchroString(self._Entity,"IMiniGunRL.CItem"..":"..param)        

    self:Client_OnCreateEntity(self._Entity,param)
    MDL.SetMeshVisibility(self._Entity,"Upgrade_mesh_on",false)
end
--============================================================================
function IMiniGunRL:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IMiniGunRL")

    local tex = "HUD/weapons/ikona_granat_rakieta"        
    if param == "c" then
        tex = "HUD/weapons/ikona_chaingun"
    end
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)
    ENTITY.SetPosition(e,0,-0.7,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================
--function IMiniGunRL:OnRespawn()
--    local x,y,z = ENTITY.GetPosition(self._Entity)
--    AddObject("FX_ItemRespawn.CActor",1,Vector:New(x,y,z),nil,true) 
--end
--============================================================================
function IMiniGunRL:OnTake(player)         
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.MiniGun,self.Ammo.Grenades,self.Ammo.TrapMine)        
    end

    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang then
			if Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
				Game.lastchat=Game.currentTime
				self._ambientdelay=0
				PlaySound2D("Heroes/LoWang/Chat_ingame/Weapon/LoWang_take_RL_"..math.random(1,7),Cfg.chatvolume,nil,true)	
			    end
    end
end
--============================================================================
function IMiniGunRL:TakeFX(pe,aMiniGun,aGrenades,aTrapMine)
    local player = EntityToObject[pe]    
    local t = Templates["IMiniGunRL.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "MiniGunRL"            
        player.Ammo.MiniGun = player.Ammo.MiniGun + aMiniGun
        player.Ammo.Grenades = player.Ammo.Grenades + aGrenades
        player.Ammo.TrapMine = player.Ammo.TrapMine + aTrapMine
        player:CheckMaxAmmo()
		if player == Player then 
			player:Client_OnTakeWeapon(t.SlotIndex)
			player:PickupFX()
		if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
		end
    end

    t:SndEnt("pickup",pe)    
end
Network:RegisterMethod("IMiniGunRL.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================