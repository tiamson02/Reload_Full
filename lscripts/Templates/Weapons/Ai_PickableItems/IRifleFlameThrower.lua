--============================================================================
function IRifleFlameThrower:OnPrecache()
    Cache:PrecacheActor("RifleFlameThrower.CWeapon")
end
--============================================================================
function IRifleFlameThrower:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--============================================================================
function IRifleFlameThrower:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)

    local param  = "r"
    if self.Ammo.FlameThrower > self.Ammo.Rifle then param = "f" end
    ENTITY.SetSynchroString(self._Entity,"IRifleFlameThrower.CItem"..":"..param)
    
    self:Client_OnCreateEntity(self._Entity,param)

	MDL.SetMeshVisibility(self._Entity, "Upgrade_mesh", false)
end
--============================================================================
function IRifleFlameThrower:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IRifleFlameThrower")

    local tex = "HUD/weapons/ikona_flamethower"
    if param == "f" then
        tex = "HUD/weapons/ikona_rifle"        
    end
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)    
    ENTITY.SetPosition(e,0,-0.7,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================
function IRifleFlameThrower:OnTake(player)     
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.Rifle,self.Ammo.FlameThrower)
    end

    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang then
			if Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
				Game.lastchat=Game.currentTime
				self._ambientdelay=0
				PlaySound2D("Heroes/LoWang/Chat_ingame/Weapon/LoWang_take_Rifle_"..math.random(1,5),Cfg.chatvolume,nil,true)	
			    end
    end
end
--============================================================================
--function IRifleFlameThrower:OnRespawn()
--    local x,y,z = ENTITY.GetPosition(self._Entity)
--    AddObject("FX_ItemRespawn.CActor",1,Vector:New(x,y,z),nil,true) 
--end
--============================================================================
function IRifleFlameThrower:TakeFX(pe,aRifle,aFlameThrower)
    local player = EntityToObject[pe]    
    local t = Templates["IRifleFlameThrower.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "RifleFlameThrower"            
        player.Ammo.Rifle = player.Ammo.Rifle + aRifle
        player.Ammo.FlameThrower = player.Ammo.FlameThrower + aFlameThrower
        player:CheckMaxAmmo()
        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
	    if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end
        end
    end
    
    t:SndEnt("pickup",pe)
end
Network:RegisterMethod("IRifleFlameThrower.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================
