	if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and (Cfg.WeaponSkin_Shotgun == "Redux" or Cfg.WeaponSkin_Shotgun == "ReduxBlack") then
		o.Model = "ASGREDUX_item"
	else
		o.Model = "asg_item"
	end
--============================================================================
function IShotgunFZ:OnPrecache()
    Cache:PrecacheActor("Shotgun.CWeapon")
end
--============================================================================
function IShotgunFZ:OnInitTemplate()
    self._Synchronize = self.Synchronize
    self.Synchronize = nil
end
--==============================================
function IShotgunFZ:SetSkin()

	if Game:GetProfile().AllowWS_ShotgunSkin and Cfg.WeaponSkin_Shotgun == "Black" then
            MATERIAL.Replace("models/asg_item/asg_item","models/asg_item/asg_item_black")

	elseif Game:GetProfile().AllowWS_ShotgunSkin and Cfg.WeaponSkin_Shotgun == "Original" then
            MATERIAL.Replace("models/asg_item/asg_item","models/asg_item/asg_item")
	end
----------------------------------------
	if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and Cfg.WeaponSkin_Shotgun == "Redux" then
			MATERIAL.Replace("models/ASGREDUX_item/ASG_Remake_Color_1","models/ASGREDUX_item/ASG_Remake_Color_1")

	elseif Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and Cfg.WeaponSkin_Shotgun == "ReduxBlack" then
			MATERIAL.Replace("models/ASGREDUX_item/ASG_Remake_Color_1","models/ASGREDUX_item/ASG_Remake_Color_1_black")
	end
end
--============================================================================
function IShotgunFZ:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)    

    local param  = "f"
    if self.Ammo.Shotgun > self.Ammo.IceBullets then param = "s" end
    ENTITY.SetSynchroString(self._Entity,"IShotgunFZ.CItem"..":"..param)            
    
    self:Client_OnCreateEntity(self._Entity,param)
		self:SetSkin()
end
--============================================================================
function IShotgunFZ:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IShotgunFZ")  

    local tex = "HUD/weapons/ikona_freezer"
    if param == "s" then
        tex = "HUD/weapons/ikona_shell"
    end
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)    
    ENTITY.SetPosition(e,0,-0.7,0)
    ENTITY.RegisterChild(entity,e,true,0) 
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--=========================================================================
function IShotgunFZ:RestoreFromSave() 
	self:SetSkin()
end
--============================================================================
--function IShotgunFZ:OnRespawn()
--    local x,y,z = ENTITY.GetPosition(self._Entity)
--    AddObject("FX_ItemRespawn.CActor",1,Vector:New(x,y,z),nil,true) 
--end
--============================================================================
function IShotgunFZ:OnTake(player)    
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.Shotgun,self.Ammo.IceBullets) 
    end

    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
    if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang then
			if Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
				Game.lastchat=Game.currentTime
				self._ambientdelay=0
				PlaySound2D("Heroes/LoWang/Chat_ingame/Weapon/LoWang_take_Shotgun_"..math.random(1,2),Cfg.chatvolume,nil,true)	
			    end
    end
end
--============================================================================
function IShotgunFZ:TakeFX(pe,aShotgun,aIceBullets)
    local player = EntityToObject[pe]    
    local t = Templates["IShotgunFZ.CItem"]
    if player then
	local FirstTime = not player.EnabledWeapons[t.SlotIndex]
        player.EnabledWeapons[t.SlotIndex] = "Shotgun"
        player.Ammo.Shotgun = player.Ammo.Shotgun + aShotgun
        player.Ammo.IceBullets = player.Ammo.IceBullets + aIceBullets
        player:CheckMaxAmmo()
        if player == Player then
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX()
	    if FirstTime and not Game.IsDemon then player.WeaponChangeRequest(pe,t.SlotIndex) player.Weapons[t.SlotIndex]:WeaponRespect("respect") end 
        end
    end

    t:SndEnt("pickup",pe)    
end
Network:RegisterMethod("IShotgunFZ.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")
--============================================================================