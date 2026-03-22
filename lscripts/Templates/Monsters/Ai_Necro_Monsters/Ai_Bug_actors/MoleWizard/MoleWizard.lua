MoleWizard._LastSpawn=0
MoleWizard._playerX=0
MoleWizard._playerY=0
MoleWizard._playerZ=0
MoleWizard._spawnFX={}
MoleWizard._spawnStart=false
MoleWizard._spawnEnemiesTab={}
MoleWizard._spawnTotalEnemies=0
MoleWizard._spawnCurrentCount=0
MoleWizard._areaIndex=1
MoleWizard._trigTeleport=0
--=================================================================================
function MoleWizard:OnPrecache()
    Cache:PrecacheParticleFX("molewizardflame")
	Cache:PrecacheParticleFX("MoleWizard_teleport")
	Cache:PrecacheParticleFX("MoleWizard_show")
end
--=================================================================================
--AlastorenergyFX
function MoleWizard:OnInitTemplate()
    self:SetAIBrain()
	self._AIBrain._nextTeleportTime = self._AIBrain._currentTime + FRand(4,6)
end
--=================================================================================
function MoleWizard:EnableSpawn()
	self.spawnEnabled = true
end
--=================================================================================
function MoleWizard:OnApply()
    self._spawnTotalEnemies=self.spawnGroupsCount * self.spawnEnemiesCount
end
--=================================================================================
function MoleWizard:CustomUpdate() 
    if self._flameFX then
		if math.random(100) < 15 then		
			self:CheckDamageFromFlame()
        end
    end
	
	if self.IsBoss then
		if not self._died then
			Game.MegaBossHealth = self.Health
		end
	end
	
end
--=================================================================================
function MoleWizard:LookAtPlayer()
end
--=================================================================================
function MoleWizard:OnStunAnimEnd()
            local te = ENTITY.GetPtrByIndex(self._Entity)
            self:EnableRagdoll(true,true)
end
--=================================================================================
function MoleWizard:OnCreateEntity()
    self._AIBrain._lastTeleportTime = FRand(0, 1)
    self._AIBrain._currentAreaAiState = "AI_None"
    self._LastSpawn=INP.GetTime()
	--MDL.SetMaterial(self._Entity,"palskinned2sided")

	if self.IsBoss then
		Game.MegaBossHealthMax = self.Health
		Game.MegaBossHealth = self.Health	
	end
end
--=========================================================================
--function o:RestoreFromSave() 
--	MDL.SetMaterial(self._Entity,"") 
--	MDL.SetMaterial(self._Entity,"palskinned2sided")
-- end
--=================================================================================
function MoleWizard:StartFlame()
    if not self._flameFX then
        local idx1  = MDL.GetJointIndex(self._Entity,"Laska_joint_RogA")
        
		self._flameFX = BindFX(self._Entity, self.flamerFX, self.flamerFXScale, idx1, 0,0,0,  0,0,0,  0,math.rad(84), math.rad(-64) ) -- AddPFX(self.flamerFX, size, Vector:New(0,0,0), q)
		
    end
end
--=================================================================================
function MoleWizard:StopFlame()
    PARTICLE.Die(self._flameFX)
    self._flameFX = nil
end
--=================================================================================
function MoleWizard:CustomOnDeath()
    self:StopFlame()
	
	if self.IsBoss then
		Game.MegaBossHealth = 0
	end

	local v=Vector:New( self:GetJointPos("SpineA") )
	AddPFX(self.AiParams.teleportHidePFX, 2.0 ,v)		
end
--=================================================================================
function MoleWizard:DisableHits()
	self._disableHits = true
end
--=================================================================================
o._CustomAiStates = {}
o._CustomAiStates.MoleIdle={
    name="MoleIdle"
}
--=================================================================================
function o._CustomAiStates.MoleIdle:OnInit(brain)
    local actor = brain._Objactor

	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
	
    actor:SetAnim("idle",false)
end
--=================================================================================
function o._CustomAiStates.MoleIdle:OnUpdate(brain)
    local actor = brain._Objactor
    
    if not actor._isAnimating then
        actor:Stop()
        actor:SetAnim("idle",false)
    end
     
    local actor = brain._Objactor
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
end
--=================================================================================
function o._CustomAiStates.MoleIdle:Evaluate(brain)
    return 0.1
end
--=================================================================================
-- spawnowanie przeciwnikow
o._CustomAiStates.MoleSpawnAttack={
    name="MoleSpawnAttack"
}
--=================================================================================
function o._CustomAiStates.MoleSpawnAttack:OnInit(brain)
    local actor = brain._Objactor
    --if actor.spawnGroupsCount>0 then
        local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
        actor:RotateToVector(x,y,z)
        actor:Stop()
        actor:SetAnim("awake",false)
        actor._startSpawn=false
        self._spawnEnemiesTab={}
        --actor.spawnGroupsCount=actor.spawnGroupsCount-1
    --end    
end
--=================================================================================
function o._CustomAiStates.MoleSpawnAttack:OnUpdate(brain)
	--Game:Print("MoleSpawn")
    local actor = brain._Objactor

    actor:StopFlame()
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
    
    if not actor._isAnimating then
        actor:Stop()
        actor:SetAnim("awake",false)
    end
    
    if actor._spawnStart then
        for i,v in actor._spawnEnemiesTab do
            if brain._currentTime>=v[1] and v[2]==false then
                v[2]=true
                actor:SpawnEnemy(i)
            end
        end
    end
end
--=================================================================================
function o._CustomAiStates.MoleSpawnAttack:Evaluate(brain)
    local actor = brain._Objactor
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    
    if actor.spawnEnabled==false then return 0 end
    
    local distToE = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
    --if distToE<actor.spawnActivationRadius then
    if distToE<actor.AiParams.viewDistance and brain._seeEnemy then
        if INP.GetTime()-actor._LastSpawn<actor.spawnIntervalTime then
            return 0.0
        else
            if actor._spawnTotalEnemies>0 then
	            return 0.6
            else
                return 0.0
            end
        end
    else
        return 0.0
    end
end
--=================================================================================
-- atak kulka ognia
o._CustomAiStates.MoleFireballAttack={
    name="MoleFireballAttack"
}
--=================================================================================
function o._CustomAiStates.MoleFireballAttack:OnInit(brain)
    local actor = brain._Objactor
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
    actor:SetAnim("fireball",false)
end
--=================================================================================
function o._CustomAiStates.MoleFireballAttack:OnUpdate(brain)
    --Game:Print("MoleFireball")
	local actor = brain._Objactor
    
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
	actor:RotateToVector(x,y,z)
    
    _playerX = brain._enemyLastSeenPoint.X
    _playerY=brain._enemyLastSeenPoint.Y
    _playerZ=brain._enemyLastSeenPoint.Z
    
    if not actor._isAnimating then
        actor:Stop()
        actor:SetAnim("fireball",false)
    end
end
--=================================================================================
function o._CustomAiStates.MoleFireballAttack:Evaluate(brain)
    local actor = brain._Objactor
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    
    local distToE = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
    --Game:Print(INP.GetTime()-_LastSpawn)

    if distToE<actor.fireballDistance and brain._seeEnemy then
            return 1.0
    else
        return 0.0
    end
end
--=================================================================================
-- teleport
o._CustomAiStates.MoleTeleport={
    name="MoleTeleport"
}
--=================================================================================
function o._CustomAiStates.MoleTeleport:OnInit(brain)
    local actor = brain._Objactor
	local aiParams = actor.AiParams
    actor:StopFlame()

	actor._disableHits = true
	self.active = true

    actor._lastTeleportTime = brain._currentTime
    actor._teleportEndTime = brain._currentTime +0.01
    
    self._state = 0
    
    local v=Vector:New(actor:GetJointPos("SpineA"))
    AddPFX(aiParams.teleportHidePFX, 1.0 ,v)		

    ENTITY.EnableDraw( self._Entity, false, true )
end
--=================================================================================
function o._CustomAiStates.MoleTeleport:OnUpdate(brain)
    local actor = brain._Objactor   
	local aiParams = actor.AiParams
    actor:StopFlame()
    
    if self._state == 1 then
        --Game:Print("zwis")
        --return
    end
    
    if actor._teleportEndTime < brain._currentTime then
        --Game:Print("TELEPORTATION END et = "..actor._teleportEndTime.." ct = "..brain._currentTime)    
  
    -- zapamietanie poprzedniej wartosci teleportAreaUse
    local prevTeleportAreaUse=actor.teleportAreaUse
    
    -- aktywacja trybu ucieczki losowej
    if actor._trigTeleport==0 and actor.teleportRandomWithArea==true then
        --Game:Print("Teleportacja, triggera nie bylo, prev="..actor.teleportAreaUse.." zamieniam na false")
        actor.teleportAreaUse=false
    end
    
        if actor.teleportAreaUse then
            local obj=_G[actor.teleportArea]
            
            if not obj then
                actor.teleportAreaUse=false
            else
                local x,y,z,a=obj:GetPoint(actor._areaIndex)
                
                if x==y and y==z and z==a and x==0 then
                    actor.teleportAreaUse=false
                else
                    actor.Pos:Set(x,y,z)
                    actor._areaIndex=actor._areaIndex+1
                end            
            end
        end
        
        if actor.teleportAreaUse==false then
            local count=10
            -- 10 prob odszukania nowego miejsca
            while(count>0) do
                -- losuje nowe miejsce
                x,y,z=actor:RandomTeleportPos()
                if x then
                    -- jezeli jest x, to sprawdzam czy kontrolowac epsilonY
                    if actor.teleportYEpsilon == 0 then 
                        -- jezeli nie to ustawiam gracza w nowe miejsce
                        actor.Pos:Set(x,y,z)
                        -- koniec losowania
                        count=0
                    else
                        -- jezeli kontroluje wysokosc, to sprawdzam wartosc roznicy po osi Y
                        if math.abs(actor.Pos.Y-y)<=actor.teleportYEpsilon then
                            -- jezeli roznica jest mniejsza od dopuszczalnej to ustawiam w nowym miejscu
                            actor.Pos:Set(x,y,z)
                            -- i zakanczam losowanie
                            count=0
                        else
                            -- jezeli nie znalazlem, to ponowna proba
                            count=count-1
                        end
                    end
                end
            end
        end

        -- jezeli wlaczony tryb ucieczki to odtwarzam poprzednia wartosc
        if actor._trigTeleport==0 and actor.teleportRandomWithArea==true then
            --Game:Prin("Koniec teleportu bez triggera, przywracam: "..actor.teleportAreaUse.." na "..prevTeleportAreaUse)
            actor.teleportAreaUse=prevTeleportAreaUse            
        end
        
        ENTITY.SetPosition(actor._Entity,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
        
       
        self.active = false
        actor._lastTeleportTime = brain._currentTime
        self._state  = 1
        actor._trigTeleport=0
    end
end
--=================================================================================
function o._CustomAiStates.MoleTeleport:OnRelease(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams

	brain._lastTeleportTime = brain._lastTeleportTime + FRand(0,1)
	self.active = false
    actor._disableHits = nil
    
    
        local v=Vector:New(actor:GetJointPos("SpineA"))
        AddPFX(aiParams.teleportShowPFX, 1.0 ,v)
        
        
        ENTITY.EnableDraw( actor._Entity, true, true )       
end
--=================================================================================
function o._CustomAiStates.MoleTeleport:Evaluate(brain)
    local actor = brain._Objactor
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    
    local distToE = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)

    if actor._trigTeleport==1 then
        return 3
    end
    
    if self.active then
		return 3
	else
        local actor = brain._Objactor    
				
        if distToE<actor.teleportDist or brain._nextTeleportTime < brain._currentTime then
			brain._nextTeleportTime = brain._currentTime + actor.teleportMinTime * FRand(0.7,1.2)
            return 3.0
        else
            return 0.0
        end		
	end
	return 0
end
--=================================================================================
-- funkcje dodatkowe
function MoleWizard:SpawnStart()
    Game:Print("Spawn start")
    self._spawnStart=true
    local time=self._AIBrain._currentTime
    local dt=0
    local count=3
        
    if self._spawnTotalEnemies>self.spawnEnemiesCount then
        dt=1.3/self.spawnEnemiesCount
        count=self.spawnEnemiesCount
    else
        dt=1.3/self._spawnTotalEnemies
        count=self._spawnTotalEnemies
    end
    self._spawnCurrentCount=count
    self._spawnEnemiesTab={}
    for i=1,count do
        self._spawnEnemiesTab[i]={ time+i*dt, false }
    end
    
end
--=================================================================================
function MoleWizard:SpawnFXDie()
    for a=0, 3 do
        if self._spawnFX[a] then
            PARTICLE.Die(self._spawnFX[a])
            self._spawnFX[a]=nil
        end
    end
end
--=================================================================================
function MoleWizard:SpawnEnemy(count)
   Game:Print("SpawnEnemy: "..count)
   --Game:Print("angle: "..self.angle*180/3.14)
            
    local angle=self.angle
    
    local angleOffset=(self.spawnAngle/self._spawnCurrentCount)*3.14/180
    
    local vx=0
    local vz=0
    if self.spawnSymmetry then
        vx=math.sin(angle+(count-2)*angleOffset)
        vz=math.cos(angle+(count-2)*angleOffset)
    else
        local tempAngle=math.random(0,self.spawnAngle)-self.spawnAngle/2
        tempAngle=tempAngle*3.14/180
        
        vx=math.sin(angle+tempAngle)
        vz=math.cos(angle+tempAngle)
                
    end
    
    if self.spawnMinRadius>self.spawnMaxRadius then
        local temp=self.spawnMinRadius
        self.spawnMinRadius=self.spawnMaxRadius
        self.spawnMaxRadius=temp
    end
    
    
    local radius=math.random( self.spawnMinRadius,self.spawnMaxRadius)
    local x = self.Pos.X +radius*vx
    local y = self.Pos.Y 
    local z = self.Pos.Z + radius*vz
    
    local wpnZone,wpnIdx = WPT.GetClosest(x,y,z)        
    
    x,y,z = WPT.GetPos(wpnIdx)
    
    if x then            
        local playx,playy,playz = self.Pos.X,self.Pos.Y,self.Pos.Z
        local distToMole = Dist3D(playx,playy,playz,x,y,z)
            local obj = GObjects:Add(TempObjName(),CloneTemplate(self.spawnTemplate))

            obj.Pos:Set(x,y,z)
            obj._groundx=x
            obj._groundy=y
            obj._groundz=z
            obj:Apply()

            if not self._spawnFX[count] then        
                local newVec=Vector:New(x,y,z)
                
                self._spawnFX[count]  = AddPFX(self.spawnFX,0.5,newVec)
            end
            
            self._spawnTotalEnemies=self._spawnTotalEnemies-1
            
        
        if count==self.spawnEnemiesCount then
            self._LastSpawn=INP.GetTime()
        end    
    else
    end
end
--=================================================================================
function MoleWizard:CheckDamageFromFlame()
	local idx  = MDL.GetJointIndex(self._Entity,"Laska_joint_Kosa")
	local idx2  = MDL.GetJointIndex(self._Entity,"Laska_joint_Kosa")
	local x2,y2,z2 = MDL.TransformPointByJoint(self._Entity, idx)
	local x3,y3,z3-- = MDL.TransformPointByJoint(self._Entity, idx2)
    
    x3=Player._groundx
    y3=Player._groundy
    z3=Player._groundz
    
	local v2 = Vector:New(x3 - x2, y3 - y2, z3 - z2)
	v2:Normalize()
	
	-- spr. kilka sfer na drodze promienia, czy Player jest w zasiegu plomienia
	local i =1
	
	local dist = 22
	local size = 2.5

	
	while i < dist do
		local v3 = Clone(v2)
		v3:MulByFloat(i)
		i = i + size
		local x,y,z = x2 + v3.X, y2 + v3.Y, z2 + v3.Z
		
		local dist = Dist3D(x,y,z, Player._groundx, Player._groundy + 1.5, Player._groundz)
			--Game:Print("Dist, iteration: "..i.."dist= "..dist.."    size="..size)
		if dist < size then
			Player:OnDamage(self.flameDamage, self)
			break
		end
	end
end
--=================================================================================
function MoleWizard:TeleportToNextPoint()
    self._trigTeleport=1
end
--=================================================================================
function MoleWizard:RandomTeleportPosMarkers()
	
	local markers = TableClone(self.TeleportMarkers)
		
	for i,v in markers do
		local obj = _G[v]
		if obj then
			local d = Dist3D(obj.Pos.X, obj.Pos.Y, obj.Pos.Z, PX, PY, PZ)
			if d < 4  or (self._currentMarker and self._currentMarker == v) then
				table.remove(markers,i)
				
			end
		else
			table.remove(markers,i)
		end
	end
		
	local x,y,z
	
	if table.getn(markers) > 0 then
		self._currentMarker = GetRndElement(markers)
		
		local obj = _G[ self._currentMarker ]
			
		if obj then
			x,y,z = obj.Pos.X, obj.Pos.Y, obj.Pos.Z
		else
			x,y,z = self.Pos.X, self.Pos.Y, self.Pos.Z -- if somth goes wrong (missing markers), propably it shound never reach here
		end
	else
		x,y,z = self.Pos.X, self.Pos.Y, self.Pos.Z 
	end
	
	return x,y,z	
end
--=================================================================================
function MoleWizard:RandomTeleportPos()
	if self.TeleportMarkers then
		return self:RandomTeleportPosMarkers()
	end
	
	local radius1 = 6
    local radius2 = 15

    local rnd1 = math.random(radius1,radius2)
    local rnd2 = math.random(radius1,radius2)
        
    if math.random(0,100) < 50 then
        rnd1 = -rnd1
    end        

    if math.random(0,100) < 50 then
        rnd2 = -rnd2
    end        

    local x = self.Pos.X + rnd1
    local y = self.Pos.Y 
    local z = self.Pos.Z + rnd2
	
    local wpnZone,wpnIdx = WPT.GetClosest(x,y,z)        
        
    x,y,z = WPT.GetPos(wpnIdx)
    
    return x,y,z
end
--=================================================================================