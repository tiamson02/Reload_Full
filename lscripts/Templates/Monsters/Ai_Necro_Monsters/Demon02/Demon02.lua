--==================================================
function o:OnInitTemplate()
    self:SetAIBrain()
end
--==================================================
function o:OnPrecache()
    Cache:PrecacheParticleFX("Demon02_explo")
	Cache:PrecacheParticleFX("Demon1_explo")
	Cache:PrecacheParticleFX("demon2rflamethr")
	Cache:PrecacheItem("Demon02_fireball.CItem")	
end
--==================================================
function o:OnCreateEntity()
	ENTITY.PO_EnableGravity(self._Entity,false)
--	self._flyWithAngle = true
        self._bindedFlyLoop = self:BindSound("actor/manta/manta-fly-loop",30,60,true)
	ENTITY.EnableCollisions(self._Entity, true, 0.2)
	DebugSpheres = {}
end
--==================================================
function o:CustomOnDeath()

	if self.DropSoul then
		self:ThrowHeart(true)   
	end
	
    if self._bindedFlyLoop then
        ENTITY.Release(self._bindedFlyLoop)
        self._bindedFlyLoop = nil
    end

    if self._bindedFireLoop then
        ENTITY.Release(self._bindedFireLoop)
        self._bindedFireLoop = nil
    end

    if self._flameFX then
	    PARTICLE.Die(self._flameFX)
	    self._flameFX = nil
    end

	AddPFX( self.DeathFx, self.DeathFxScale,Vector:New(self.Pos.X, self.Pos.Y, self.Pos.Z) )
	self:PlaySound("death",nil,nil,nil,nil,self.Pos.X, self.Pos.Y, self.Pos.Z)
end
--==================================================
function o:CustomOnDamage(he,x,y,z,obj, damage, type,nx,ny,nz)
	if FRand(0,100) < 50 then
		if self._AIBrain then
			self._AIBrain._useStrafe = true
		end
	end
	if type and type == AttackTypes.FlameThrower then
		local coeff = 1 - self.Health/self._HealthMax
		AddPFX(self.DemonBurnEffect,self.DemonBurnEffectScale + coeff*self.DemonBurnEffectScale,Vector:New( self.Pos.X, self.Pos.Y, self.Pos.Z))
	end
	
	return false
end
--==================================================
function o:CustomUpdate()
	if self._flameFX then
		if math.random(100) < 15 then		
			self:CheckDamageFromFlame()
		end
	else
	    if self._bindedFireLoop then
	        ENTITY.Release(self._bindedFireLoop)
	        self._bindedFireLoop = nil

	        self:PlaySound( self:GetSndInfo("fire_end",true) )
	    end

	end

	if self.TimeToLive then
		self.TimeToLive = self.TimeToLive - 1
		if self.TimeToLive < 0 then
			self.TimeToLive = nil
			self:OnDamage(self.Health + 2, self)
		end
	end
end
--------------------------

o._CustomAiStates = {}

o._CustomAiStates.DemonIdle = {
	name = "DemonIdle",
	active = false,
	_wait = 0,
	_retryWalk = false,
    _lastAttackAmbient = 0,
    _flySpeedMod = 0,
}
--==================================================
function o._CustomAiStates.DemonIdle:OnInit(brain)
end
--==================================================
function o._CustomAiStates.DemonIdle:OnUpdate(brain)
	local actor = brain._Objactor
    local aiParams = actor.AiParams
    if brain._seeEnemy then
        if actor.s_SubClass.SoundsDefinitions.attackAmbient then
            if self._lastAttackAmbient + aiParams.soundAmbientDelay < brain._currentTime and math.random(100) < 3 then
				self._lastAttackAmbient = brain._currentTime
                actor:PlaySoundHitBinded("attackAmbient")
            end
        end
    end

	ENTITY.RemoveRagdollFromIntersectionSolver(actor._Entity)

	if self._flySpeedMod > 0 then
 		actor._Speed = actor._Speed +0.03
		self._flySpeedMod = self._flySpeedMod + 1

		if self._flySpeedMod > 200 then
			self._flySpeedMod = 0
			actor._Speed = actor._randomizedParams.FlySpeed
		end
	end
	
if self.Animation == "strafe_left" or self.Animation == "strafe_right" then return end

	if brain._useStrafe then	
				local angle = 90
					      
				local anim = "strafe_left"

						if math.random(100) < 50 then
							angle = -angle
							anim = "strafe_right"
						end
						local v = Vector:New(math.sin(actor.angle + angle), 0, math.cos(actor.angle + angle))		-- na bok wzgl. patrzenia potwora
						v:Normalize()
						local dist = FRand(aiParams.strafeDist*0.8,aiParams.strafeDist*1.6)
						local x,y,z = actor._groundx+v.X*dist, actor._groundy+v.Y*dist, actor._groundz+v.Z*dist

						local b,d = WORLD.LineTraceFixedGeom(actor._groundx, actor._groundy, actor._groundz, x,y,z)
						
						if not d then
							--Game:Print("strafe 1 OK")
							local b,d = nil,nil
								--Game:Print("strafe 2 OK")
								actor.doNotUseWP = true			-- pozniej save
								actor._disableRotatingWhileWalking = true
								
								actor:WalkTo(x,y,z, false, nil, anim)
								actor.doNotUseWP = false
								self.changePosOrEscapeInProgress = true
								brain._useStrafe = nil								
								return
						end


				brain._useStrafe = nil
				self._strafing = true
	end
	

	if brain._seeEnemy then
		brain._distToNearestEnemy = Dist2D(brain.r_closestEnemy._groundx,brain.r_closestEnemy._groundz, actor._groundx,actor._groundz)
	end

    
    if brain.r_closestEnemy then
		
        if brain._delay_to_far_attack then 
            brain._delay_to_far_attack = brain._delay_to_far_attack - 1
            if brain._delay_to_far_attack <= 0 then 
                if brain._distToNearestEnemy < actor.FiraballRange then
                    brain._atak = "far_attack"
                    brain._delay_to_far_attack = actor.FireballDelay * FRand(0.8,1.2)
                    return
                end        
            end
            
        else
            brain._delay_to_far_attack = actor.FireballDelay * FRand(0.8,1.2)
        end
        
            
        if brain._distToNearestEnemy < actor.AiParams.attackRange * 0.9 and not brain._disableAtak then		-- albo przeszkoda (disttoplayer spr)
            local deltaY = actor.Pos.Y - (brain.r_closestEnemy._groundy + 1.0)

            if deltaY < actor.AiParams.maxDeltaY then
--                actor:Stop()
                brain._atak = "fire_attack"
                return
            end
        end
    
    end
 if not actor._isRotating then
	actor:RotateToVector(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z)
 end

	if not actor._isWalking then
		if self._wait > 0 then
			self._wait = self._wait - 1
			return
		end
		brain._disableAtak = false
		if (math.random(100) < 30 and not self._retryWalk) or (self._retryWalk and math.random(100) < 10) then

				actor:RotateToVector(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z)

		else
			if math.random(100) < 45 and not self._retryWalk then
				self._wait = FRand(aiParams.moveDelays[1], aiParams.moveDelays[2])
				if brain._distToNearestEnemy < 8 then
					self._wait = self._wait * 0.6
				end
			else
			
				local x,y,z
				
				local dist = FRand(4,11)
				local up = FRand(-aiParams.moveUpRange, aiParams.moveUpRange)
				local ang = nil
				if self._retryWalk then
					ang = FRand(0,360)
				end
				

					local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z

					local dist2D = Dist2D(x,z, actor._groundx,actor._groundz)

					local chance = 0.4
					if brain._distToNearestEnemy < 16 then		-- albo przeszkoda (disttoplayer spr)
						chance = 0.7
					end
					
					if FRand(0,1) < chance then		-- albo przeszkoda (disttoplayer spr)
						--Game:Print("to enemy -> "..((brain._enemyLastSeenPoint.Y + 2.0) - actor._groundy).." dist to = "..brain._distToNearestEnemy)
						actor:RotateToVector(x,y,z)
						
						dist = brain._distToNearestEnemy * FRand(0.3, 0.4)
						if dist < 2 then
							dist = 2
						end
						
						ang = FRand(-43,43)
						up = (brain._enemyLastSeenPoint.Y + 2.0) - actor._groundy + FRand(1.0,3.5)
					end
					-- ktory atak? jesli jest wysoko to acid?
					--

				local xd,yd,zd = actor._groundx,actor._groundy,actor._groundz
				yd = yd + up

				
				local dy = yd - (brain._enemyLastSeenPoint.Y + 2.0) 
				--Game:Print(" dy = "..dy)
				if aiParams.keepMinHeight and aiParams.keepMinHeight > 0 then
					if dy < aiParams.keepMinHeight then
						yd = yd + (aiParams.keepMinHeight - dy)
						
						--Game:Print(" dy modified = "..(yd - (brain._enemyLastSeenPoint.Y + 2.0)))
					end
				end

				local angle = actor._angleDest
				if ang then
					angle = math.mod(angle + ang * math.pi/180, math.pi * 2)
				end
				local v = Vector:New(math.sin(angle), 0, math.cos(angle))
				v:Normalize()
				
				x,y,z = xd + v.X*dist, yd, zd + v.Z*dist
				local b2,d2,x2,y2,z2,nx2,ny2,nz2,e = WORLD.LineTrace(actor._groundx, actor.Pos.Y, actor._groundz, x,y,z)	-- moze nie co update?
				self._retryWalk = false
				
				if debugMarek then
					actor.d1 = x
					actor.d2 = y
					actor.d3 = z
					actor.d4 = actor._groundx
					actor.d5 = actor.Pos.Y
					actor.d6 = actor._groundz
				end
				-- jesli za wysoko nad graczem, to w dol
				--
				if not b2 then
					--Game:Print("fly to")
					actor:FlyOn(x,y,z,nil,nil,true)
					self._flySpeedMod = 1				
				else
					--Game:Print("retry walk")
					self._retryWalk = true
				end

			end
		end
	end
	ENTITY.AddRagdollToIntersectionSolver(actor._Entity)
end
--==================================================
function o._CustomAiStates.DemonIdle:OnRelease(brain)
	self._retryWalk = false
end
--==================================================
function o._CustomAiStates.DemonIdle:Evaluate(brain)
	return 0.1
end
--==================================================
o._CustomAiStates.DemonAtak = {
	name = "DemonAtak",
	--active = false,
}
--==================================================
function o._CustomAiStates.DemonAtak:OnInit(brain)
	local actor = brain._Objactor
	actor:SetAnim(brain._atak,false)
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
	actor._doNotLoopWalkAnim = true
	--actor:FlyForward(FRand(4,5),nil,nil,brain._atak)
	actor._doNotLoopWalkAnim = nil
end
--==================================================
function o._CustomAiStates.DemonAtak:OnUpdate(brain)
	local actor = brain._Objactor

	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
	
--	Game:Print("atak update")
	if not actor._isAnimating or actor.Animation ~= brain._atak then
		brain._atak = false
		actor:FlyForward(FRand(2.5, 4.5),FRand(-50,50), FRand(-0.5, 1.2))
		brain._disableAtak = true
		PARTICLE.Die(actor._flameFX)
		actor._flameFX = nil
--	Game:Print("atak end")		
	end
end
--==================================================
--function o._CustomAiStates.DemonAtak:OnRelease(brain)
--end
--==================================================
function o._CustomAiStates.DemonAtak:Evaluate(brain)
	if brain._atak then
		return 0.2
	end
	return 0.0
end
--==================================================
--------------
function o:damageCustom()
	local br = self._AIBrain
	if br and br.r_closestEnemy then
		local aiParams = self.AiParams
		local dist = Dist3D(self._groundx, self._groundy, self._groundz, br.r_closestEnemy._groundx, br.r_closestEnemy._groundy + 2.0, br.r_closestEnemy._groundz)
		local angleAttack = math.atan2(br.r_closestEnemy._groundx - self._groundx, br.r_closestEnemy._groundz - self._groundz)
		local aDist = AngDist(self.angle, angleAttack)
		
		local angleRange = aiParams.attackRangeAngle
		if not angleRange then
			--if debugMarek then Game:Print(self._Name.." nie ma aiParams.attackRangeAngle!!") end
			angleRange = 120
		end
		local weaponRange = aiParams.weaponRange
		if not weaponRange then
			weaponRange = aiParams.attackRange
		end
		if dist <= weaponRange and math.abs(aDist) < angleRange*math.pi/180 then
			self:PlayRandomSound2D("damage")
			if br.r_closestEnemy.OnDamage then
				local x,y,z
				local nx,ny,nz
				if br.r_closestEnemy._Class == "CActor" and br.r_closestEnemy.GetAnyJoint then
					local j = br.r_closestEnemy:GetAnyJoint()
					x,y,z = MDL.GetJointPos(br.r_closestEnemy._Entity, j)
					nx = 0
					ny = 1
					nz = 0
				end
				br.r_closestEnemy:OnDamage(aiParams.weaponDamage,self,AttackTypes.AIClose,x,y,z,nx,ny,nz)
			end
		end
	end
end
--==================================================
function o:CustomOnFreeze()
	self:OnDamage(999,AttackTypes.Fire)
end
--==================================================
function o:CheckDamageFromFlame()
	-- dodac min. time between attacks
	local idx  = MDL.GetJointIndex(self._Entity,"head")
	local qRot = Quaternion:New( MDL.GetJointRotation(self._Entity,idx) ) 

	local x,y,z = MDL.GetJointPos(self._Entity,idx)
	local dx,dy,dz = qRot:TransformVector(1,0,0)
		
	local v = Vector:New(dx,dy,dz)
	
	-- spr. kilka sfer na drodze promienia, czy Player jest w zasiegu plomienia
	local i = 1
	if debugmgc then
		DebugSpheres = {}
	end
	
	local dist = 10 * self.flamerFXScale/0.25
	local size = 3 * self.flamerFXScale/0.25

	while i < dist do
		local v3 = Clone(v)
		v3:MulByFloat(i)
		i = i + size
		local x1,y1,z1 = x + v3.X, y + v3.Y, z + v3.Z
		
		if debugmgc then
			local a = {}
			a.X = x1
			a.Y = y1
			a.Z = z1
			a.Size = size
			table.insert(DebugSpheres, a)
		end
		local dist = Dist3D(x1,y1,z1, Player._groundx, Player._groundy + 1.5, Player._groundz)

		if dist < size then
			
			Player:OnDamage(self.flameDamage, self)
			break
		end
	end
end
--==================================================
function o:StartFlameSound()
   if not self._bindedFireLoop then
	--Game:Print("Start Fire sound")
    self._bindedFireLoop = self:BindSound("actor/manta/manta-fire-loop",8,28,true)
   end
end
--==================================================
function o:StartFlame()
	if not self._flameFX then

		local idx  = MDL.GetJointIndex(self._Entity,"head")

		local x2,y2,z2 = MDL.TransformPointByJoint(self._Entity, idx)
		
		self._flameFX = BindFX(self._Entity,self.flamerFX,self.flamerFXScale,idx,0,0,0, 0,0,0, 0,0, math.rad(30) ) -- AddPFX(self.flamerFX, size, Vector:New(0,0,0), q)
--	        ENTITY.RegisterChild(self._Entity, self._flameFX, true,idx2 )
	end
end