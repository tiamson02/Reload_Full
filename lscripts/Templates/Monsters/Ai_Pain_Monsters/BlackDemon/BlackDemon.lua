--===========================================================================================
function o:OnInitTemplate()
    self:SetAIBrain()
    self._disableHits = true
    self._hitsCounter = 0
    self._AIBrain._lastThrowTime = FRand(-3, 3)
end
--===========================================================================================
function o:Explode(joint)
	local x,y,z = self:GetJointPos(joint)
	--Game._EarthQuakeProc:Add(x,y,z, self.StompTimeOut, self.StompRange, self.CameraMov, self.CameraRot, 1.0)
	if debugMarek then
		DebugSphereX = x
		DebugSphereY = y + 1
		DebugSphereZ = z
		DebugSphereRange = self.AiParams.explosionWhenWalkRange
	end
	WORLD.Explosion2(x,y + 1,z, self.AiParams.explosionWhenWalkStreng, self.AiParams.explosionWhenWalkRange, nil, AttackTypes.Step, self.AiParams.explosionWhenWalkDamage)		-- damege na zero?
    local j = MDL.GetJointIndex(self._Entity, joint)
end
--===========================================================================================
function o:CustomOnDamage(he,x,y,z,obj, damage, type)

    if type == AttackTypes.Demon then
        return false
    else
	damage = damage/self.ArmorReactFactor
    end

	if Game.BelialAssault then damage = damage * self.ArmorReactFactor end
	
	self._armored = nil

    local armJ = self.s_SubClass.ArmorReactJoints

    if he and armJ then
        local t,e,j = PHYSICS.GetHavokBodyInfo(he)
        local jName = MDL.GetJointName(e,j)

		for i,v in armJ do
			if jName == v then
				if x and IsArmorReactAttackType(type) then
					self:PlaySound({self.s_SubClass.ArmorReact_sound .. math.random(1,self.s_SubClass.ArmorReact_num)},22,52)
					AddPFX("Armor_hit_weapon",0.5,Vector:New(x,y,z) ) 
				end
					self._armored = true
					return false, damage
			end
		end
    end
end
--===========================================================================================
--[[function o:CustomOnHit()
	if not self.s_SubClass.Hits then return end
	self._hitsCounter = self._hitsCounter + 1
	if self._hitsCounter >= 4 and not self._isRotating then
		self._hitsCounter = 0

		if not self._speeded then
			self._randomizedParams.WalkSpeed = self._randomizedParams.WalkSpeed * 1.1
			self._speeded = true
		end

		local animName = self.s_SubClass.Hits[math.random(1,table.getn(self.s_SubClass.Hits))]
						
		if not self.AIenabled and self._isAnimating then
			self._animationBeforeHit = self.Animation
		end
		if self:ForceAnim(animName, false) then
			self._lastHitAnim = animName
			self._hitDelay = self.minimumTimeBetweenHitAnimation
			if not self._hitDelay then
				self._hitDelay = 4
			end
			if self.AIenabled then
				self:Stop()
			else
				self._hitDelay = 99999	-- az do zakonczenia animacji
			end
		end
	end
end]]--
--==================================================================================
function o:ShockAttack()
	local v = Vector:New(self:GetJointPos("ROOOT"))
	v.Y = v.Y - 1

    AddPFX("bublebloto",0.2,Vector:New(v.X, v.Y+1, v.Z))
    AddPFX("Ai_stone_dust_item_FX",1.5,Vector:New(v.X, v.Y+1, v.Z))

    AddPFX("Ai_stone_dust_Babel",1.3,Vector:New(v.X, v.Y-1, v.Z))

	Game._EarthQuakeProc:Add(self._groundx, self._groundy, self._groundz, 50, 60, 0.2, 0.2, 1.7, 27)

	local dist = Dist3D(v.X,v.Y,v.Z,Player._groundx, Player._groundy, Player._groundz) 
	
    local b,d,x,y,z,nx,ny,nz,he,e
	if "decal_Mlot" then
		b,d,x,y,z,nx,ny,nz,he,e = WORLD.LineTraceFixedGeom(v.X,v.Y + 2.0,v.Z,v.X,v.Y - 6.0,v.Z)
		if debugMarek then
		 self.DEBUG_P1 = v.X
		 self.DEBUG_P2 = v.Y + 2.0
		 self.DEBUG_P3 = v.Z
		end
		ENTITY.SpawnDecal(e,"decal_Mlot",v.X,v.Y,v.Z,0,1,0, 10)
	end

	--Game:Print("SHOCK "..dist)
	if dist < self.AiParams.ShockWaweRange then
		if not ENTITY.PO_IsFlying(Player._Entity) then
			ENTITY.PO_SetPlayerFlying(Player._Entity, 0.2)
			Player:OnDamage(1.2 * dist, self)
			local v2 = Vector:New(Player._groundx - v.X,0,Player._groundz - v.Z)
			v2:Normalize()
			v2.Y = 0.7
			v2:MulByFloat(16 * FRand(0.9,1.1))
			ENTITY.SetVelocity(Player._Entity, v2.X, v2.Y, v2.Z)
		end
	end
end
--============================================================
function o:BurnHands()
	self._HandsPFX = {}
	self:AddTimer("BurnHand",0.1)
end
--============================================================
function o:BurnHand()
	local count = table.getn(self.AiParams.handJoints)
	local b = math.random(1,count)
	if not self._HandsPFX[b] then
		local p = self.s_SubClass.ParticlesDefinitions.hands
		self._HandsPFX[b] = self:BindFX(p.pfx, p.scale, self.AiParams.handJoints[b])
	end
end
--============================================================
function o:Firewall()
    	for i,v in self._HandsPFX do
		PARTICLE.Die(v)
	end

    self:ReleaseTimers()

    local v = Vector:New(math.sin(self.angle), 0, math.cos(self.angle))
	v:Normalize()
	local v3 = Clone(v)
	v3:MulByFloat(22)
	v:MulByFloat(6)	-- start pos

	v.X = v.X + self._groundx
	v.Y = v.Y + self._groundy - 0.5
	v.Z = v.Z + self._groundz

    local v2 = Vector:New(math.sin(self.angle + math.pi/2), 0, math.cos(self.angle + math.pi/2))
	v2:Normalize()
	v2:MulByFloat(4)
	
    for i=1,self.AiParams.ThrowableIWalltem_number do
		local obj = GObjects:Add(TempObjName(),CloneTemplate(self.AiParams.ThrowableIWalltem))
		obj.Pos = Vector:New(v.X + v2.X * (i-2),v.Y,v.Z + v2.Z * (i-4))
		obj.ObjOwner = self
		obj:Apply()
		if obj.Synchronize then
			obj:Synchronize()
		end
		--Game:Print("CW")
		if i == self.AiParams.ThrowableIWalltem_number then
			obj:BindSound(self.AiParams.ThrowableIWalltem_Sound,20,40, true)
		end
		ENTITY.SetVelocity(obj._Entity, v3.X,v3.Y,v3.Z)
	end
end
