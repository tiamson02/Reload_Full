-------------------------------------------------------------------------------
function SoulGrenade:OnCreateEntity()
    ENTITY.EnableNetworkSynchronization(self._Entity,true,false,2)
    ENTITY.SetSynchroString(self._Entity,"SoulGrenade.CItem")
    if Game.GMode == GModes.SingleGame then
        self:PO_Create(BodyTypes.Sphere,0.15,ECollisionGroups.Missile)    
    else
        self:PO_Create(BodyTypes.Sphere,0.05,ECollisionGroups.Missile)    
    end
    ENTITY.PO_SetMovedByExplosions(self._Entity, false)    
    ENTITY.RemoveFromIntersectionSolver(self._Entity) 
    self:Client_OnCreateEntity(self._Entity)

    ENTITY.EnableCollisions(self._Entity,true,0.3,0)
    ENTITY.PO_SetGrenade(self._Entity)    
    ENTITY.PO_SetMissile(self._Entity, MPProjectileTypes.Grenade )
end
--============================================================================
function SoulGrenade:Client_OnCreateEntity(entity)

    local x,y,z = ENTITY.GetPosition(entity)
    local smokefx = AddPFX("Ai_RadiactiveBall_PFX",0.15,Vector:New(x,y,z))
    ENTITY.RegisterChild(entity,smokefx)
    PARTICLE.SetParentOffset(smokefx,0,-0.15,0)

 --   local e = ENTITY.Create(ETypes.Trail,"trail_zombie","trailName")
    ENTITY.SetPosition(e,0,-0.15,0)
    ENTITY.AttachTrailToBones(entity,e)
    WORLD.AddEntity(e)
end
--============================================================================
function SoulGrenade:Client_OnCreatePO(entity,po)
    ENTITY.EnableCollisions(entity,true,0.3,0.3)
    ENTITY.PO_SetGrenade(entity)
    ENTITY.PO_SetCollisionGroup(entity, ECollisionGroups.ClientGrenade)
end
--============================================================================
function SoulGrenade:OnPrecache()
    	Cache:PrecacheParticleFX("Grenade")
    	Cache:PrecacheParticleFX("Ai_GrenadeWarp")
    	Cache:PrecacheParticleFX("Ai_Explo1")
    	Cache:PrecacheParticleFX("Ai_SoulGrenade_Explo_FX")
    	Cache:PrecacheParticleFX("molotowexplo")
	Cache:PrecacheParticleFX("GrenadeSmoke")
	Cache:PrecacheItem("KamykWybuch.CItem")
    Cache:PrecacheItem("FlameThrowerGas.CItem")
end
--============================================================================
function SoulGrenade:Client_OnCollision(x,y,z)
    PlaySound3D("weapons/grenadelauncher/weapon_grenade_bounce",x,y,z,15,20)
end             
--============================================================================
function SoulGrenade:Update()
    self.Timeout = self.Timeout - 1
    if self.Timeout <= 0 then self:Explode() end
end
--============================================================================
function SoulGrenade:Explode()    
    local x,y,z = ENTITY.GetPosition(self._Entity)   
    ENTITY.EnableCollisions(self._Entity,false) -- disable next callbacks        
    ENTITY.RemoveFromIntersectionSolver(self._Entity)
    ENTITY.PO_Enable(self._Entity, false)	-- bo inaczej by zglaszal msg 'explosion' z soba samym

    Explosion(x,y,z,self.ExplosionStrength,self.ExplosionRange,self.ObjOwner.ClientID,AttackTypes.SoulGrenade,self.Damage,nil,disableShock,color)

    self.Client_Explosion(self._Entity,x,y,z)

    Game.GRCounter = 0

    GObjects:ToKill(self)

-----------------------------------------------
-- собирает души во время взрыва
	for i,v in GObjects.Elements do
		if v._Class == "CItem" and (v.BaseObj == "Energy.CItem" or v.BaseObj == "Energyred.CItem" or v.BaseObj == "Energyblue.CItem" or v.BaseObj == "Energyfire.CItem" or v.BaseObj == "Energyelectro.CItem") and v._Entity then
			local dist = Dist3D(v.Pos.X,v.Pos.Y,v.Pos.Z,self.Pos.X,self.Pos.Y,self.Pos.Z)
				if dist < 12 then
					v._enableSoulCatch = true
				end
		end
	end
-----------------------------------------------
end
--============================================================================
function SoulGrenade:OnCollision(x,y,z,nx,ny,nz,e)
        
    if Game.GMode == GModes.MultiplayerClient then return end
    
    if Game.GMode == GModes.SingleGame and ENTITY.IsWater(e) then 
		self:InDeathZone(x,y,z,"wat")
		return
    end
------------------------ -- safe distance for Player
	local sm = Templates["StakeGunGL.CWeapon"]:GetSubClass()
	local Pdist = Dist3D(x,y,z,Player._groundx, Player._groundy, Player._groundz) 

		if Pdist < sm.GrenadeExplosionRange/2 then
        		self._collided = true
		end
------------------------
    local obj = EntityToObject[e]

    if not self._collided then
        if obj and not obj._ToKill and obj.OnDamage then 

            obj:OnDamage(self.Damage,self.ObjOwner,AttackTypes.SoulGrenade)
            obj._GotInstantExplosion = Game.Counter
        end

        self:Explode()
    end
end
-------------------------------------------------------------------------------
function SoulGrenade:Client_Explosion(entity,x,y,z)
    ENTITY.EnableDraw(entity,false) 
    
    --local x,y,z = ENTITY.GetPosition(entity)
    ENTITY.PO_Enable(entity,false)
    --Game:Print("Explosion: "..s..", "..i..", "..f)
    
    -- special FX
	AddPFX("Ai_SoulGrenade_Explo_FX",1,Vector:New(x,y,z))
	AddPFX("Ai_Vamp_rocket_EX_Warp",0.7,Vector:New(x,y,z))

	SOUND.Play3D("weapons/Ectoplasmer/Radiactiveball/Radiactiveball_splitting_"..math.random(1,8),x,y,z,30,200)
	SOUND.Play3D("weapons/Ectoplasmer/Radiactiveball/geigerzaehler",x,y,z,30,200)

	SOUND.Play3D("weapons/Stakegun/KGR_Upgrade/kgr_gl_explode"..math.random(1,3),x,y,z,30,200)

	SOUND.Play3D("weapons/Stakegun/KGR_Upgrade/SoulGrenade_Freeing_souls_"..math.random(1,3),x,y,z,30,200)
-----------------------------------------------------------------------------------------------------------------------
	if Game.GMode == GModes.SingleGame and Game.GHero == GModes.Belial and Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
			Game.lastchat=Game.currentTime
		PlaySound2D("Heroes/Belial/Chat_ingame/Other/Belial_ingame_Weapon_"..math.random(3,5),Cfg.chatvolume,nil,true)
			end
-----------------------------------------------------------------------------------------------------------------------
	if Game.GMode == GModes.SingleGame and Game.GHero == GModes.Simon and Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
			Game.lastchat=Game.currentTime
		PlaySound2D("Heroes/Simon/Generic_ingame/Weapon/Simon_ingame_eggbomb_"..math.random(1,1),Cfg.chatvolume,nil,true)
			end
-----------------------------------------------------------------------------------------------------------------------
	if Game.GMode == GModes.SingleGame and Game.GHero == GModes.Gray and Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
			Game.lastchat=Game.currentTime
		PlaySound2D("Heroes/Gray/Chat_ingame/Weapon/Gray_ingame_eggbomb_"..math.random(1,7),Cfg.chatvolume,nil,true)
			end
-----------------------------------------------------------------------------------------------------------------------
	if Game.GMode == GModes.SingleGame and Game.GHero == GModes.LoWang and Game.lastchat and Game.lastchat + Game.chatdelay < Game.currentTime then
			Game.lastchat=Game.currentTime
		PlaySound2D("Heroes/LoWang/Chat_ingame/Weapon/LoWang_grenade_"..math.random(1,8),Cfg.chatvolume,nil,true)
			end
-----------------------------------------------------------------------------------------------------------------------

    if Game.GMode == GModes.SingleGame then 
        -- physical parts
        local n = math.random(3,6) -- how many (min,max)
        for i = 1, n do
            local ke = AddItem("Trail_SoulGrenade.CItem",0.6,Vector:New(x,y+0.5+i/10,z),
			false,Quaternion:New_FromEuler(FRand(0,3.14), FRand(0,3.14), FRand(0,3.14)))
            local vx = FRand(-27,37) -- velocity x
            local vy = FRand(22,34)  -- velocity y
            local vz = FRand(-27,37) -- velocity z
            ENTITY.SetVelocity(ke,vx,vy,vz)
            ENTITY.SetTimeToDie(ke,FRand(1,2)) -- lifetime (min,max)
        end
    end
--------------------------------------------------------------------------------------
    				-- light
				   -- RGB, startoff, range, intensivity, fadein, fadestay, fadeout
    AddAction({{"Light:a[1],a[2],a[3],30,252,30, 3, 12, 6, 0.05,0.7,0.4"}},nil,nil,x,y+1.5,z)
--------------------------------------------------------------------------------------
    if Game._EarthQuakeProc then
        local g = Templates["SoulGrenade.CItem"]
        Game._EarthQuakeProc:Add(x,y,z, 5, 150, 0.2, 0.3, false)
    end
end
-------------------------------------------------------------------------------
Network:RegisterMethod("SoulGrenade.Client_Explosion", NCallOn.AllClients, NMode.Reliable, "efff")
-------------------------------------------------------------------------------