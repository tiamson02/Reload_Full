--============================================================================
function ILC_VampGunRL:OnPrecache()
    Cache:PrecacheActor("VampGunRL.CWeapon")
end
--============================================================================
function ILC_VampGunRL:OnInitTemplate()
--	self._Synchronize = self.Synchronize
--	self.Synchronize = nil
end
--============================================================================
function ILC_VampGunRL:OnCreateEntity()

    ENTITY.EnableNetworkSynchronization(self._Entity,true,true)    

    local param  = "f"
    if self.Ammo.Grenades then param = "s" end
    ENTITY.SetSynchroString(self._Entity,"ILC_VampGunRL.CItem"..":"..param)            
    
    self:Client_OnCreateEntity(self._Entity,param)
end
--============================================================================
function ILC_VampGunRL:Client_OnCreateEntity(entity,param)
    local e = ENTITY.Create(ETypes.Billboard,"Script","IDevastator")

    local tex = "HUD/weapons/ikona_granat_rakieta"        
    BILLBOARD.SetupCorona(e,1,0,0,0,0,0.25,0,0,0,tex,Color:New(255,255,255,0):Compose(),4,true)
    ENTITY.SetPosition(e,0,-0.6,0)
    ENTITY.RegisterChild(entity,e,true,0)
----------------------------------------------------------
	if not self.DisableIcon then WORLD.AddEntity(e) else WORLD.AddEntity() end
----------------------------------------------------------
end
--============================================================================ 
function ILC_VampGunRL:CustomOnCollision(e,v1,v2,x,y,z) 
  self:Snd3D("collisiondetect",x,y,z) 
  return true 
end 
--============================================================================
--function ILC_VampGunRL:OnRespawn()
--    local x,y,z = ENTITY.GetPosition(self._Entity)
--    AddObject("FX_ItemRespawn.CActor",1,Vector:New(x,y,z),nil,true) 
--end
--============================================================================
function ILC_VampGunRL:OnTake(player)    
    if Game.GMode == GModes.SingleGame or not (Cfg.WeaponsStay and player.EnabledWeapons[self.SlotIndex]) then 
        self.TakeFX(player._Entity,self.Ammo.Grenades) 
    end
    if Game.GMode ~= GModes.SingleGame and Cfg.WeaponsStay then return true end
------------------	-- Автовыбор оружия при подборе (в оба направления)
AddAction({{"EnableWeapon:11" }})
------------------
end
--============================================================================
function ILC_VampGunRL:TakeFX(pe,aGrenades)
    local player = EntityToObject[pe]    
    local t = Templates["ILC_VampGunRL.CItem"]
    if player then    
        player.EnabledWeapons[t.SlotIndex] = "VampGunRL"
        player.Ammo.Grenades = player.Ammo.Grenades + aGrenades
    	player:CheckMaxAmmo()

        if player == Player then 
            player:Client_OnTakeWeapon(t.SlotIndex)
            player:PickupFX() 
        end
    end
    
    t:SndEnt("pickup",pe)
end
Network:RegisterMethod("ILC_VampGunRL.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eu")