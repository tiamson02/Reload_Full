--============================================================================
function ICrossbow:OnPrecache()
    Cache:PrecacheActor("MagicCrossbow.CWeapon")
end
--============================================================================
function ICrossbow:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--============================================================================
function ICrossbow:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)
    --MDL.CreateShadowMap(self._Entity,64)

    local param  = "r"
    if self.Ammo.Arrows < self.Ammo.Heads then param = "k" end
    ENTITY.SetSynchroString(self._Entity,"ICrossbow.CItem"..":"..param)            
    
    self:Client_OnCreateEntity(self._Entity,param)
	MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh_on", false)
end
--============================================================================
function ICrossbow:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","ICrossbow")

	tex = "HUD/weapons/ikon_arrows"

    if param == "k" then
        tex = "HUD/weapons/ikon_heads"
    end
    BILLBOARD.SetupCorona(e,1,0,1,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)    
    ENTITY.SetPosition(e,0,-0.6,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================
function ICrossbow:OnTake(player)    
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity, self.Ammo.Arrows, self.Ammo.Heads) 
    end
    
    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.Belial then
			if Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
				Game.lastchat=Game.currentTime
				self._ambientdelay=0
				PlaySound2D("Heroes/Belial/Chat_ingame/Other/Belial_ingame_TakeWeapon_6",Cfg.chatvolume,nil,true)	
			    end
    end
end
--============================================================================
function ICrossbow:TakeFX(pe,aArrows,aHeads)
    local player = EntityToObject[pe]    
    local t = Templates["ICrossbow.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "MagicCrossbow"
        player.Ammo.Arrows = player.Ammo.Arrows + aArrows 
        player.Ammo.Heads = player.Ammo.Heads + aHeads 
        player:CheckMaxAmmo()

        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
	    if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
        end
    end

    t:SndEnt("pickup",pe)    
end
Network:RegisterMethod("ICrossbow.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================