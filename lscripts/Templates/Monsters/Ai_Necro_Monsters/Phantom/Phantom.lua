Resurrected = {} 

o._AllResurrected = false
--=========================================================
function Phantom:OnInitTemplate()
    self:SetAIBrain()
    self._AIBrain._lastThrowTime = -100    
    self._minimumTimeBetweenResurrect =  math.random( self.minimumTimeBetweenResurrect[1], self.minimumTimeBetweenResurrect[2] )
end
--============================================================================================================================================
function Phantom:OnPrecache()
	Cache:PrecacheParticleFX("phantom_hit")
	Cache:PrecacheParticleFX(self.TeleportFx)
	Cache:PrecacheParticleFX("FX_samurajshock")
end
--============================================================================================================================================
function Phantom:OnApply(old)
	ENTITY.PO_EnableGravity(self._Entity,false)
	self._flyWithAngle = true
	self._flyloop = self:BindRandomSound("fly",nil,nil,nil,nil,true)
	SND.SetVelocityScaleFactor(self._flyloop, 0.0)
    

    if self.Crystal then
        	self._crystal = GObjects:Add("IMechCrystal_001",CloneTemplate("IMechCrystal.CItem")) 
		self._crystal.Rot:FromEuler(math.pi/2,0,math.pi)
        	self._crystal:Apply()
		ENTITY.PO_Enable(self._crystal._Entity,false)
        self._bindProc = AddObject(Templates["PBindToJoint.CProcess"]:New(self._crystal._Entity,self._Entity,self.BindJoint , self.BindShift.X  ,self.BindShift.Y, self.BindShift.Z))
    end
end
--============================================================================================================================================
function Phantom:CustomOnDamage(he,x,y,z,obj, damage, type,nx,ny,nz)
	if self._teleportInProgress then return end
	
	if x then 
		AddPFX("phantom_hit",2,Vector:New(x,y,z) )
	end

	if not self._accumulateDamage then
		self._accumulateDamage = math.random(self.DamageToTeleport * 0.8, self.DamageToTeleport*1.2 )
	end
	
	self._accumulateDamage = self._accumulateDamage - damage
	--CONSOLE.AddMessage(tostring(self._accumulateDamage))
	-- teleport!
	
	if self.AIenabled and not self._objTakenToThrow and self._accumulateDamage <= 0 then
		
		if self.Animation ~= "fireball" and self.Animation ~= "awake" then
			-- find point  to teleport
			if self._customPath and self._customPath.Nodes then
			
				-- Get Point
				local list = {}
				
				for i,v in self._customPath.Nodes do
					local obj = _G[v]
					if obj then
						local d = Dist3D( obj.Pos.X, obj.Pos.Y, obj.Pos.Z, self.Pos.X, self.Pos.Y, self.Pos.Z )
							Game:Print("DISTS = "..d)						
						if obj and d > self.MinTeleportDist and d < self.MaxTeleportDist then
							table.insert(list, v)
						end
					end
				end
			
				if table.getn(list) == 0 then
					list = self._customPath.Nodes
				end
				
				local point = _G[ GetRndElement( list ) ]

				if point then			
					self.AIenabled = false
					self:AddTimer("TeleportEnd",1.3)
								
					self:Stop()
					AddPFX(self.TeleportFx,self.TeleportFxScale,self.Pos)    				
					
					ENTITY.SetPosition(self._Entity, point.Pos.X,point.Pos.Y, point.Pos.Z)
					self.Pos:Set(point.Pos)
					
					ENTITY.EnableDraw(self._Entity,false, true)
					self._teleportInProgress = true
				end
			end
		end
	end
end
--============================================================================================================================================
function Phantom:TeleportEnd()

		self.AIenabled = true
		self._teleportInProgress = false
		ENTITY.EnableDraw(self._Entity,true, true)				
		
		-- fx
		AddPFX(self.TeleportEndFx,self.TeleportEndFxScale,self.Pos)    		
		
		self._accumulateDamage = nil
		
		self:RemoveTimer("TeleportEnd")
end
--============================================================================================================================================
function Phantom:OnCreateEntity()
	ENTITY.EnableCollisions(self._Entity, true, 0.2)

	ENTITY.PO_SetCollisionGroup(self._Entity, ECollisionGroups.OnlyWithFixedSpecial)

	if self.IsBoss then
		Game.MegaBossHealthMax = self.Health
		Game.MegaBossHealth = self.Health
	end

	l = self.s_SubClass.Light
		if l then
			local obj = CloneTemplate(l.template)
			obj.Pos:Set(1.0,0.0,-0.1)
			obj:Apply()
			ENTITY.RegisterChild(self._Entity,obj._Entity,true,MDL.GetJointIndex(self._Entity, l.joint))
			self._bindedLight = obj
		end
end
--============================================================================================================================================
function Phantom:CustomOnDeath()

	if self.IsBoss then
		Game.MegaBossHealth = 0
	end
	
	PlaySound3D("actor/phantom/phantom_death",self.Pos.X,self.Pos.Y,self.Pos.Z,45,100)
	
	ENTITY.PO_EnableGravity(self._Entity, false)
	ENTITY.EnableDraw(self._Entity, false,true)
	self:StopSoundHitBinded()
	if self._flyloop then
		local snd = SND.GetSound3DPtr(self._flyloop)
		if snd then
			SOUND3D.SetVolume(snd, 0, 2.0)
		else
			ENTITY.Release(self._flyloop)
		end
		self._flyloop = nil
	end
    ENTITY.UnregisterAllChildren(self._Entity, ETypes.ParticleFX)
	
	AddPFX("phantom_teleport",1.5,self.Pos )	
	
end
--============================================================================================================================================
function Phantom:OnToKill()  
    if self.Crystal then
        GObjects:ToKill(self._bindProc)
        if self._crystal then
		ENTITY.PO_Enable(self._crystal._Entity,true)
		self._crystal.Pinned = false
            ENTITY.PO_SetPinned(self._crystal._Entity,pin)
        end
    end
end
--============================================================================================================================================
function o:CustomUpdate()

	if self.IsBoss then
		if not self._died then
			Game.MegaBossHealth = self.Health
		end
	end

    if self._minimumTimeBetweenResurrect then
        self._minimumTimeBetweenResurrect = self._minimumTimeBetweenResurrect - 1

        if self._minimumTimeBetweenResurrect <= 0 then
            self._minimumTimeBetweenResurrect = nil
        end
    end

end

Phantom._CustomAiStates = {}
---------------------------------

Phantom._CustomAiStates.resurrect = {
	name = "resurrect",
  --  _lastTimeSound = 0,
--	delayRandom = FRand(3,6),

}

function Phantom._CustomAiStates.resurrect:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams        
Game:Print("res init")
	self.active = true
end
--============================================================================================================================================
function Phantom._CustomAiStates.resurrect:OnUpdate(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams 

end
--============================================================================================================================================
function Phantom._CustomAiStates.resurrect:OnRelease(brain)
    local actor = brain._Objactor
    local aiParams = actor.AiParams

    self._awakeStateStarted = nil
    actor.showElectric = false
    actor.currentWakingActor = nil
end
--============================================================================================================================================
function Phantom._CustomAiStates.resurrect:Evaluate(brain)
--	luaProfiler_LUA3()
    local actor = brain._Objactor
    local aiParams = actor.AiParams
    
	if math.random(0,100) < 50 then 
		--luaProfiler_LUA4()
		return 0.0 
	end
    actor._hasResurretGoal = true
    
    for i,v in ipairs(Resurrected) do
      local obj = EntityToObject[Resurrected[i]]
      if obj and obj.Health and obj.Health < 0 then                               --kazdy znaleziony obiekt jest typu DeadNecroSzkop      
        if not ENTITY.PO_IsEnabled(Resurrected[i]) and obj._ResFinished == 1 then 
          --jezeli byl ozywiony i zginal to zwalnia miejsce w tablicy                                           
          table.remove(Resurrected, i)
          actor._minimumTimeBetweenResurrect =  math.random( actor.minimumTimeBetweenResurrect[1], actor.minimumTimeBetweenResurrect[2] )
        end
      else
        -- obiekt zostal podmieniont na inny
        table.remove(Resurrected, i)
        actor._minimumTimeBetweenResurrect =  math.random( actor.minimumTimeBetweenResurrect[1], actor.minimumTimeBetweenResurrect[2] )
      end     
    end

    
    if actor.Animation == "awake"  or actor._awakeStateStarted  then
        return 0.9
    else
        actor.showElectric = false
    end

    
  
    if math.random(0,100) < 40 then 
		--luaProfiler_LUA4()
		return 0.0 
	end
	
    local objs = WORLD.GetEntityList(4, brain._Objactor.ResRange, actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
--luaProfiler_LUA2()    
    for i,v in objs do
      local act = EntityToObject[i]
      if act and act._ResFinished and not actor._minimumTimeBetweenResurrect  then          --tylko DeadNecroszkop ma param ResFinished
        if ENTITY.PO_IsEnabled(act._Entity) == false and act._ResFinished == 0 then
          if table.getn(Resurrected) < brain._Objactor.MaxResCount then
            table.insert(Resurrected, act._Entity)

            -- biermey pozycje z kosci bo pozycja z Pos jest niepoprawna
            local x,y,z = act:GetJointPos("k_glowa")            
            actor.currentWakingActor = act                    
            
            y = y + 1
            
            local action = { 
                {"L:p:DisableHits(true)"},
                {"AI:p,false"},
              --  {"ForceAI:p,true"},                                
                {"RotateToVector:p,"..x..","..y..","..z},                        
	    	    {"WaitForRotate:p"},
                {"TLight:'SpawnLight',"..x..","..y..","..z..", 0.3, 1.7, 0.2, true"},    --    
                {"NewObj:'TestArea.CBox',nil,"..x..","..y..","..z},        
                {"PFX:'FX_samurajshock',0.6,"..x..","..y..","..z},                        
		{"Anim:p,'awake'"},
                {"WaitForAnim:p"},
		--{"Wait:3"},
              --  {"ForceAI:p,false"},                                
                {"AI:p,true"},
                {"L:p:DisableHits(false)"},
	        }
            
              AddAction(action,actor)
            
                actor._awakeStateStarted = true            
                actor._minimumTimeBetweenResurrect =  math.random( actor.minimumTimeBetweenResurrect[1], actor.minimumTimeBetweenResurrect[2] )
                
                actor.TotalResToAttack = actor.TotalResToAttack - 1
				--luaProfiler_LUA4()
            return 0.7
          end
        end
      end
    end	  

    if actor.TotalResToAttack == 0 then        --wszyscy mozliwi zostali wskrzeszeni
        actor._AllResurrected = true               
    end
--luaProfiler_LUA4()
    return 0.0
                                              
end
--=========================================================
function Phantom:PerformThrow()  
    if self.OnFirstThrowAction and not self._actionLaunched then
        local obj = _G[self.OnFirstThrowAction]
        if obj and obj.OnLaunch then
            obj:OnLaunch(self)
            self._actionLaunched = true
        end
    end
    
  self:ThrowImmid(nil, true, self.AiParams.throwItemBindTo, 0.0, 0, 0, 0) --wykonanie rzutu fireballem
end

o._time = 0
o.Fingers = { "L_FingerBigTIP", "L_FingerMedTIP", "R_FingerBigTIP", "R_FingerMedTIP"}
--=========================================================
function Phantom:EnableWakeEffect(b)
    if b and self.currentWakingActor then
        self.showElectric = true
        self.currentWakingActor._ABdo = 1                       --ozywienie                    
    else
        self.showElectric = false  
        self._awakeStateStarted  = nil
        self.currentWakingActor = nil
    end
end
--=========================================================
function Phantom:Render(delta)

    if self.Frozen then return end
    if not self.showElectric then return end
    if not self.currentWakingActor then return end
    
    self._time = self._time + delta*5
    
    for i,v in self.Fingers do
		local sx,sy,sz = self:GetJointPos(v)
        local aJoint
        
        local tdj = self.currentWakingActor.s_SubClass.DeathJoints
		
        if tdj then
            local rndJoint = math.random(1,table.getn(tdj))
            aJoint = tdj[rndJoint]
		else
            aJoint = "root"
        end
        
        local dx,dy,dz = self.currentWakingActor:GetJointPos(aJoint)
        
		local dir = Vector:New(dx - sx, dy - sy, dz - sz )
		local len = dir:Len()

		dir:Normalize()

--	        AddPFX("electro_hit", 0.2, Vector:New(dx,dy,dz))
              
		  points =
		        {
	        	    Vector:New( sx, sy , sz),
	
	        	    Vector:New(sx + dir.X*len*0.25 , sy + math.cos(self._time+ FRand(-2.1,2.1)) + FRand(-0.9,0.9), sz + dir.Z*len*0.25 ),
			        Vector:New(sx + dir.X*len*0.75 , sy + math.cos(self._time+ FRand(-1.3,1.3)) + FRand(-0.9,0.9), sz + dir.Z*len*0.75 ),
			    
		            Vector:New( dx, dy, dz),
		        }

		        self:DrawBezierLine(points,20,11,FRand(0.08,0.1),R3D.RGB(FRand(65,90),FRand(75,115),FRand(200,250)))
		        self:DrawBezierLine(points,20,12,FRand(0.08,0.1),R3D.RGB(FRand(65,100),FRand(75,115),FRand(200,250)))
    end -- for
end
--============================================================================
function Phantom:DrawBezierLine(points,parts,mode,size,color,rnd)

    local va = VARRAY.Create()
    for i,o in points do
        VARRAY.AddPoint(va,o.X,o.Y,o.Z)
    end
    local spr = R3D.Spr_Create(size,color,"particles/spaw",mode)
    if not rnd then rnd = 0.05 end
    local px,py,pz
    for i=0,parts do
        px,py,pz = VARRAY.GetBezierPoint(va,i/(parts-1))
        if i ~= 0 then
            px = FRand(px-rnd, px+rnd)
            py = FRand(py-rnd, py+rnd)
            pz = FRand(pz-rnd, pz+rnd)
        end
        R3D.Spr_AddPoint(spr,px,py,pz)
    end
    R3D.Spr_Render(spr)
    VARRAY.Delete(va)
end

o._CustomAiStates.DemonIdle = {
	name = "DemonIdle",
	active = false,
	_wait = 0,
	_retryWalk = false,
    _lastAttackAmbient = 0,
    _flySpeedMod = 0,
}
--=========================================================
function Phantom._CustomAiStates.DemonIdle:OnInit(brain)
end
--=========================================================
function Phantom._CustomAiStates.DemonIdle:OnUpdate(brain)
--luaProfiler_LUA3()	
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

	if self._flySpeedMod > 0 then
 		actor._Speed = actor._Speed + 0.03
		self._flySpeedMod = self._flySpeedMod + 1

		if self._flySpeedMod > 100 then
			self._flySpeedMod = 0
			actor._Speed = actor._randomizedParams.FlySpeed
		end
	end
	
if self.Animation == "strafe_left" or self.Animation == "strafe_right" then 
	return 
end

	if brain._useStrafe then
	Game:Print("Start strafe")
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
			Game:Print("powinienem uzywac: "..anim)								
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
				
				--if brain.r_closestEnemy then
					local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z

				if not b2 or actor._calculatedPath then
					--Game:Print("fly to")
					actor:FlyOn(x,y,z,nil,nil,true)
					self._flySpeedMod = 0				
				else
					--Game:Print("retry walk")
					self._retryWalk = true
				end

			end
		end
	end
	--luaProfiler_LUA2()
end
--=========================================================
function Phantom._CustomAiStates.DemonIdle:OnRelease(brain)
	self._retryWalk = false
end
--=========================================================
function Phantom._CustomAiStates.DemonIdle:Evaluate(brain)
    local actor = brain._Objactor
    
    return 0.3    
end
--=========================================================
o._CustomAiStates.FlyTo = {
	name = "FlyTo",
	active = false,
	flyPoints = {},
	once = false,
	lastPoint = nil,
}
--=========================================================
function o._CustomAiStates.FlyTo:OnInit(brain)
self.AP = 0
self.Max = nil
	local actor = brain._Objactor
	local aiParams = actor.AiParams
	if not self.once then
          self.once = true
            for i,v in brain._walkArea.Points do
              if v.X and v.Y and v.Z then
                  table.insert(self.flyPoints, v)
                  --v.ActionExecNum
              end
              self.Max = i
            end
          end
          for i,v in self.flyPoints do
            if v.ActionExecNum == 1 then
              actor:FlyOn(actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
              break
            end
          end
  
end
--=========================================================
function o._CustomAiStates.FlyTo:OnUpdate(brain)
  local actor = brain._Objactor
  local aiParams = actor.AiParams
  if not actor._flying then
    if self.AP == self.Max then 
      GObjects:ToKill(actor)
    else
      self.AP = self.AP + 1
          for i,v in self.flyPoints do
            if v.ActionExecNum == self.AP then      
            actor:FlyOn(self.flyPoints[i].X,self.flyPoints[i].Y,self.flyPoints[i].Z)
            break
            end
          end
    end
  end
end
--=========================================================
function o._CustomAiStates.FlyTo:Evaluate(brain)
    return 0.05
end