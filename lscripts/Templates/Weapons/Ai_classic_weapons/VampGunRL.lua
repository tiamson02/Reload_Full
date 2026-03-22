o._ammoToReload = 0
o._ammoInMagazineLeft = 0
o._NoHoldOnReload = true
--============================================================================
function VampGunRL:WeaponRespect()
end
--============================================================================
function VampGunRL:OnCreateEntity(entity)

	self:ReloadTextures()
	if self.ObjOwner.Ammo.Grenades <= self.AmmoInMagazine then           
		self._ammoInMagazineLeft = self.ObjOwner.Ammo.Grenades
		self.ObjOwner.Ammo.Grenades = 0
	else
		self._ammoInMagazineLeft = self.AmmoInMagazine 
		self.ObjOwner.Ammo.Grenades = self.ObjOwner.Ammo.Grenades - self.AmmoInMagazine
	end
end
--============================================================================
function VampGunRL:OnSelectWeapon()
	self._NoHoldOnReload = true
		self:SetAnim("showWeapon",false)
		self._ActionState = "draw"
end
--============================================================================
function VampGunRL:OnChangeWeapon()
		self._ActionState = "idle"
end
--============================================================================
function VampGunRL:OnPrecache()
    CloneTemplate("VampGunRL.CWeapon"):LoadHUDData()
	Cache:PrecacheItem("VampRocket.CItem")
	Cache:PrecacheItem(self.Mag_template)
    Cache:PrecacheDecal("bullethole")
end
--============================================================================
function VampGunRL:ReloadTextures()
	if not self._Entity then return end
	MDL.EnableNormalMaps(self._Entity,Cfg.WeaponNormalMap)
end
--============================================================================
function VampGunRL:LoadHUDData()
end
--============================================================================
function VampGunRL:MuzzleFlashFX()
    -- protection for multiply lights simultaneously
    if not self._LightName or getfenv()[self._LightName] == nil then
        local x,y,z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
        local fv = self.ObjOwner.ForwardVector
        local a = AddAction({{"Light:a[1],a[2],a[3],252,172,90, 5, 8 , 1, 0.05,0.3,0.2"}},nil,nil,x+fv.X*2.5,y+1,z+fv.Z*2.5)
        self._LightName = a._Name
        self:MuzzleFlash("rocket_launcher1",0,0,0,0.4)
--------------
        self:MuzzleFlash("rocket_launcher1",0.2,0,1,1)
    end    
end
--============================================================================
function VampGunRL:DrawHUD(delta)
    local w,h = R3D.ScreenSize()
    local gray = R3D.RGB(120,120,70)
    local sizex, sizey = MATERIAL.Size(Hud._matHUDLeft)

	if not (INP.IsFireSwitched() or (not Game.SwitchFire[11] and Cfg.SwitchFire[11]) or (not Cfg.SwitchFire[11] and Game.SwitchFire[11])) then
		Hud:Quad(Hud._matRocketIcon,(1024-43*Cfg.HUDSize)*w/1024,((768+Cfg.HUDSize*24)-Cfg.HUDSize*sizey)*h/768,Cfg.HUDSize,false)
		Hud:DrawDigitsText((1024-102*Cfg.HUDSize)*w/1024,((768+Cfg.HUDSize*21)-Cfg.HUDSize*sizey)*h/768,string.sub(string.format("%03d",Player.Ammo.Grenades),-3),0.9 * Cfg.HUDSize,Player.s_SubClass.AmmoWarning.Grenades)
	else
		Hud:Quad(Hud._matRocketIcon,(1024-70*Cfg.HUDSize)*w/1024,((768+Cfg.HUDSize*70)-Cfg.HUDSize*sizey)*h/768,Cfg.HUDSize,false)
		Hud:DrawDigitsText((1024-130*Cfg.HUDSize)*w/1024,((768+Cfg.HUDSize*67)-Cfg.HUDSize*sizey)*h/768,string.sub(string.format("%03d",Player.Ammo.Grenades),-3),0.9 * Cfg.HUDSize,Player.s_SubClass.AmmoWarning.Grenades)
	end

	local x = self._ammoInMagazineLeft/self.AmmoInMagazine * self.AmmoInMagazine
	if x < 1 and x > 0 then x = 1 end
	
	local dist = 20
	local startX = 25
	local startY = 80 * Cfg.HUDSize
    
	local trans = HUD.GetTransparency()
    
	for i=1,x do
		Hud:QuadTransNoAspect(Hud._matRocketIcon, w - startX*w/1024  , h - startY*h/768 - 42 - (i-1)*dist, 1.1 * Cfg.HUDSize,false,trans+30)	
	end
end
--============================================================================
-- FIRE - BULLET (Server Side)
--============================================================================
function VampGunRL:Fire()		-- Vampire Razor

     local s = self:GetSubClass()

    if self._ammoInMagazineLeft > 0 then
		self._NoHoldOnReload = false
		Game:UpdateWeaponCounter(self)

	MDL.SetMeshVisibility(self._Entity, "shell"..self._ammoInMagazineLeft-1, false )
	if self._ammoInMagazineLeft -1 == 0 then
		MDL.SetMeshVisibility(self._Entity, "shell6", false )
	end

        local action = {{"L:p:RocketFire()"}} AddAction(action,self)
            
        self.FireSFX(self.ObjOwner._Entity)                 
    else
        self.OutOfAmmoFX(self.ObjOwner._Entity,1)
        self.ShotTimeOut = 2
    end

    PlayLogicSound("FIRE",PX,PY,PZ,12,24,Player) 

end
--==================================================
function VampGunRL:ShowShells()
	if self.ObjOwner.Ammo.Grenades > 0 then
		MDL.SetMeshVisibility(self._Entity, "shell6", true)
	end
		if self.ObjOwner.Ammo.Grenades > 1 then
			MDL.SetMeshVisibility(self._Entity, "shell5", true)
		end
			if self.ObjOwner.Ammo.Grenades > 2 then
				MDL.SetMeshVisibility(self._Entity, "shell4", true)
			end
				if self.ObjOwner.Ammo.Grenades > 3 then
					MDL.SetMeshVisibility(self._Entity, "shell3", true)
				end
					if self.ObjOwner.Ammo.Grenades > 4 then
						MDL.SetMeshVisibility(self._Entity, "shell2", true)
					end
						if self.ObjOwner.Ammo.Grenades > 5 then
							MDL.SetMeshVisibility(self._Entity, "shell1", true)
						end
end
--============================================================================
function VampGunRL:RocketFire()

     local s = self:GetSubClass()

        if Player then Player.ExplosiveFired = true end

        -- create rocket object
        local obj = GObjects:Add(TempObjName(),CloneTemplate("VampRocket.CItem"))
        -- set position
        local x,y,z = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)
        local orientation = ENTITY.GetOrientation(self.ObjOwner._Entity)

        local fv = self.ObjOwner.ForwardVector
        local rv = self.ObjOwner.RightVector
    	y = y - 0.1 + Player._CamDisplacement
    	local rmod = -0.1
    	x = x - rv.X*rmod
    	y = y - rv.Y*rmod
    	z = z - rv.Z*rmod

        local b = self.ObjOwner:Trace(0.2)

        if not b then
            x,y,z = x + fv.X*1, y + fv.Y*1, z + fv.Z*1
        end

        obj.Pos:Set(x,y,z)
        obj.Rot:FromNormalZ(-fv.X, -fv.Y, -fv.Z)
        obj:Apply()
        obj.ObjOwner = self.ObjOwner

        local speed = s.RocketSpeed
        if self.ObjOwner.HasWeaponModifier then
            speed = speed * 1.5
        end

        ENTITY.SetVelocity(obj._Entity,fv.X*speed,fv.Y*speed,fv.Z*speed)
        ENTITY.PO_EnableGravity(obj._Entity,true)
        obj.ExplosionStrength = s.RocketExplosionStrength
        obj.ExplosionRange    = s.RocketExplosionRange
        obj.Damage            = s.RocketDamage
        if self.ObjOwner.HasQuad then            
            obj.Damage = math.floor(obj.Damage * 4)
    end
end
--============================================================================
function VampGunRL:OnFinishFire()
			self._NoHoldOnReload = true
		if self._ammoInMagazineLeft <= 0 then
			--MDL.SetMeshVisibility(self._Entity,"shotgun_mag",false)
			self._ActionState = "Idle"
			self:Reload()
		end
end
--============================================================================
function VampGunRL:DropMagazine()
	local obj = GObjects:Add(TempObjName(),CloneTemplate(self.Mag_template))
        local j = MDL.GetJointIndex(self._Entity,"magazine")
        local x,y,z,rw,rx,ry,rz = MDL.TransformPointByJoint(self._Entity,j,0,0,0)
	local fv = self.ObjOwner.ForwardVector 
	obj.Pos:Set(x,y,z) 
	obj:Apply()
end
--============================================================================
-- NET EVENTS
--============================================================================
function VampGunRL:FireSFX(pe,range)
    local player = EntityToObject[pe]
    local t = Templates["VampGunRL.CWeapon"]
    local s = t:GetSubClass()
    local x,y,z = ENTITY.GetPosition(pe)

    local fx = true        
    
    -- update ammo on client and server
    if player then
        local cw = player:GetCurWeapon()
            if not Game.NoAmmoLoss then cw._ammoInMagazineLeft = cw._ammoInMagazineLeft - 1 end

        cw._ActionState = "Idle"        
        cw.ShotTimeOut = s.FireTimeout 
        if cw.AfterPrediction then
            fx = false
            cw.AfterPrediction = false
        end
                
        if fx and player == Player  then

            Game._EarthQuakeProc:Add(x,y,z, 15, 4, s.ShotCamMove, s.ShotCamRotate, false)

            -- blysk i swiatlo
            cw:MuzzleFlashFX(1,0.4)
            cw:ForceAnim("shot",false)
		cw:CamUpWhenShoot()
        end
    else
        local px,py,pz = BindPoint(pe,0,2.3,1)
        AddAction({{"Light:a[1],a[2],a[3],255,255,185, 3, 4 , 2, 0, 0, 0.1"}},nil,nil,px,py,pz)
    end
    
    if fx then
	t:SndEnt("Grenade_shot",pe)
        QuadSound(pe)
    end

	if Cfg.WarninglowAmmo and Player.Ammo.Grenades < 7 then t:Snd2D("low_ammo") end
end
Network:RegisterMethod("VampGunRL.FireSFX", NCallOn.ServerAndAllClients, NMode.Reliable, "eb")
--============================================================================
function VampGunRL:OnFinishAnim(anim)
    if anim == "shot" then
        if Player.Ammo.Grenades > 0 then
            self:SetAnim("reload",false)
            else
            self:SetAnim("Idle",false)
        end
    end
    
    if anim == "reload" then
	self._NoHoldOnReload = false
    end

    if anim == "draw" then
  	   	 self._ammoInMagazineLeft = self._ammoInMagazineLeft + self._ammoToReload
	    	self.ObjOwner.Ammo.Grenades = self.ObjOwner.Ammo.Grenades - self._ammoToReload
        	self._ActionState = "Idle"

		MDL.SetMeshVisibility(self._Entity,"shotgun_mag",true)
                if self.ObjOwner.Ammo.Grenades < 0 then self.ObjOwner.Ammo.Grenades = 0 end
    end

    if anim == "showWeapon" then
        self._ActionState = "Idle"
    end
end
--============================================================================
function VampGunRL:Reload()
  if not self._ActionState == "Idle" then return end
	self._NoHoldOnReload = false

	if self._ammoInMagazineLeft < self.AmmoInMagazine and self.ObjOwner.Ammo.Grenades > 0 then
            
		if self.ObjOwner.Ammo.Grenades <= self.AmmoInMagazine then           
			self._ammoToReload = self.ObjOwner.Ammo.Grenades
		else
			self._ammoToReload = self.AmmoInMagazine - self._ammoInMagazineLeft
		end

            self._ActionState = "reload"	
            self:ForceAnim("draw",false)
	end
end
--============================================================================
function VampGunRL:OnUpdate()    
end
--============================================================================
-- ALT FIRE
--============================================================================
function VampGunRL:AltFire()
		self._NoHoldOnReload = true
end
--============================================================================
function VampGunRL:AltFireSFX()
end
--============================================================================
function VampGunRL:OnFinishAltFire()
		self._NoHoldOnReload = true
end
--============================================================================
function VampGunRL:OnTick(delta)
	if self._NoHoldOnReload then
		if INP.Key(Keys[Cfg.KeyPrimaryWeaponUpgradeKey]) == 1 or INP.Key(Keys[Cfg.KeyAlternativeWeaponUpgradeKey]) == 1 then
   	    		self:Reload()
		end
	end

	if self.ObjOwner.Ammo.Grenades == 0 and self._ammoInMagazineLeft == 0 then self.NeedReload = true end

	if self.NeedReload and self.ObjOwner.Ammo.Grenades > 0 then
		self:Reload()
		self.NeedReload = false
	end

			MDL.SetMeshVisibility(self._Entity,"Mesh1Shape",false)
end
--============================================================================
function VampGunRL:OnClientTick(delta)
end
--============================================================================
function VampGunRL:OnUpdate()
end
--============================================================================
function VampGunRL:OutOfAmmoFX(entity,fire)
    Templates["VampGunRL.CWeapon"]:SndEnt("out_of_ammo",entity)
end
Network:RegisterMethod("VampGunRL.OutOfAmmoFX", NCallOn.AllClients, NMode.Reliable, "eb") 
--============================================================================