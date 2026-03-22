--============================================================================
function DemonGun:OnTick(delta)
	if Game.EnableDemonScreams then
		if Game.ScreamstoDemonMorph <= 0 then
			Game:EnableDemon(true,0.7,nil,nil,0.2,true)
			Player.EnabledWeapons[12] = nil
			Game.ScreamstoDemonMorph = 3
		end
	end
end
--============================================================================
function DemonGun:WeaponRespect()
end
--==========================================================================
function DemonGun:Fire()

    local s = self:GetSubClass()
    local cx,cy,cz = ENTITY.PO_GetPawnHeadPos(self.ObjOwner._Entity)                
    local fv = self.ObjOwner.ForwardVector
    local rot = Quaternion:New_FromNormalZ(fv.X,fv.Y,fv.Z) 
    for i=1,s.HowManyTraces do
        local r = s.FireRadius
        local sx,sy = RadiusRandom2D(r)
        local sz = s.FireRange
        sx,sy,sz = rot:TransformVector(sx,sy,sz)                
        local b,d,x,y,z,nx,ny,nz,he,e = self.ObjOwner:TraceToPoint(cx+sx,cy+sy,cz+sz)
        if b then
            local obj = EntityToObject[e]
            if obj and obj.OnDamage then obj:OnDamage(s.FireDamage,self.ObjOwner,AttackTypes.Demon,x,y,z,nx,ny,nz,he) end
   --         CheckStartGlass(he,x,y,z,1,fv.X*50,fv.Y*50,fv.Z*50)
            if obj and obj._died and obj._gibbed and not obj.demonHitDisable then
				-- schedule velocity, because gib doest not react in the same tick after create
				obj._gibbedByDemon = Vector:New(fv.X*s.PhysicsImpulse,fv.Y*s.PhysicsImpulse,fv.Z*s.PhysicsImpulse)
            end
            if not obj or (obj and not obj.demonHitDisable) then
                WORLD.HitPhysicObject(he,x,y,z,fv.X*s.PhysicsImpulse,fv.Y*s.PhysicsImpulse,fv.Z*s.PhysicsImpulse)
            end
        end
    end
    self.ShotTimeOut = s.FireTimeout
    self._ActionState = "Idle"
	self:CamUpWhenShoot()
    SOUND.Play2D("hero-demon/demon-shoot"..math.random(1,2),100,true)
    SOUND.Play2D("hero-demon/Demon_attackadd_"..math.random(1,10),100,true)
    PlayLogicSound("FIRE",self.ObjOwner.Pos.X,self.ObjOwner.Pos.Y,self.ObjOwner.Pos.Z,40,90,self.ObjOwner)               
    GObjects:Add(TempObjName(),CloneTemplate("DemonFXWarp.CProcess"))
end
--==========================================================================
function DemonGun:AltFire()

   if Game.FlashDemon == true and Game.EnableDemonScreams then
	local s = self:GetSubClass()
	self._engulfing_scream = 0

	AddAction({{"Light:a[1],a[2],a[3],30,252,30, 3, 12, 4, 0.05,0.3,0.6"}},nil,nil,PX,PY+1.5,PZ)
-----------------------------------------------
	for i,v in GObjects.Elements do
		if v._Class == "CItem" and (v.BaseObj == "Energy.CItem" or 
					v.BaseObj == "Energyred.CItem" or 
					v.BaseObj == "Energyblue.CItem" or 
					v.BaseObj == "Energyfire.CItem" or v.BaseObj == "Energyelectro.CItem") and 
					v._Entity and not v._enableSoulCatch then
					v._enableSoulCatch = true
					self._engulfing_scream = self._engulfing_scream + 1
		end
	end
-----------------------------------------------

	--CONSOLE.AddMessage(tostring(self._engulfing_scream))

-----------------
	local profile = Game:GetProfile()
	if not profile.Achievement_Engulfing_Scream_Souls then 
		profile.AchievCounter_Engulfing_Scream_Souls_Num = profile.AchievCounter_Engulfing_Scream_Souls_Num + self._engulfing_scream
	end
-----------------

    self.ShotTimeOut = s.AltFireTimeout
    self._ActionState = "Idle"

    PlayLogicSound("FIRE",self.ObjOwner.Pos.X,self.ObjOwner.Pos.Y,self.ObjOwner.Pos.Z,40,90,self.ObjOwner)               
    GObjects:Add(TempObjName(),CloneTemplate("DemonFXWarp.CProcess"))

	Game._EarthQuakeProc:Add(PX,PY,PZ, 8, 150, 0.2, 0.4, false)
	Game.ScreamstoDemonMorph = Game.ScreamstoDemonMorph -1

		SOUND.Play2D("hero-demon/demon_soulcatch_"..math.random(1,3),100,true)
		SOUND.Play2D("hero-demon/Demon_scream_"..math.random(1,9),100,true)
   end
end
--============================================================================