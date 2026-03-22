o._fakeDeath = 0
o._fxTab={}
--==========================================================================================================
function Vampire:OnPrecache()
    Cache:PrecacheParticleFX("vampire_smoke")
	Cache:PrecacheParticleFX("VampTeleport")
	Cache:PrecacheItem("VampZaslona.CItem")
end
--==========================================================================================================
function Vampire:OnInitTemplate()
    self:SetAIBrain()
end
--==========================================================================================================
function Vampire:OnCreateEntity()

	self._time=INP.GetTime()
    self._AIBrain._lastThrowTime = self._AIBrain._currentTime  + FRand(1,8)
    if self.Burn then
            local p = Templates["PBurningObject.CProcess"]:New(self,self.BurningTime) 
            p:Init()
            GObjects:Add(TempObjName(),p)
    end    
end
--=============================
function Vampire:UpdateSkin()
	MDL.SetTexture(self._Entity, self._StartSkin, self.Skin_Vampire)
end
--=============================
function Vampire:CustomOnGib()
	self:UpdateSkin()
end
--==========================================================================================================
function Vampire:CustomUpdate()
    if self._burnBurn==1 then
        if INP.GetTime() - self._time>7 then
            self:BurnStop()
        end
    end
	self:UpdateSkin()
end
--==========================================================================================================
function Vampire:BurnStop()

    if self._burnBurn==1 then
        self._burnBurn=0
        
                
        for i,v in self._fxTab do
            PARTICLE.Die(v)
            v=nil
        end
        
    end
end
--==========================================================================================================
function Vampire:Smoke()
    Game:Print("Plon niewierny :P   ?? ")
    
    if self._burnBurn==0 then
        local x,y,z=self.Pos.X,self.Pos.Y,self.Pos.Z

        AddPFX("VampTeleport",1.0,Vector:New(x,y,z))
       
        for i, v in self.s_SubClass.BurnJoints do
            local x,y,z=self:GetJointPos(v)
            local idx  = MDL.GetJointIndex(self._Entity,v)
            
            self._fxTab[i] = BindFX(self._Entity, "vampire_smoke", 0.3 ,idx,0,0,0, 0,0,0, 0,0,0 )
        end

        local idx=MDL.GetJointIndex(self._Entity,"ROOT")
        table.insert(self._fxTab,BindFX(self._Entity,"VampTeleport", 1.0, idx, 0,0,0, 0,0,0, 0,0,0 ))
        
        self._burnBurn=1
    end
    Game:Print("Table size: "..table.getn(self._fxTab))
end
--==========================================================================================================
function Vampire:ElectroSpawn()
    Game:Print("Plon niewierny :P   ?? ")
    
    if self._burnBurn==0 then
        local x,y,z=self.Pos.X,self.Pos.Y,self.Pos.Z

        AddPFX("VampTeleportElectro",1.0,Vector:New(x,y,z))
       
        for i, v in self.s_SubClass.BurnJoints do
            local x,y,z=self:GetJointPos(v)
            local idx  = MDL.GetJointIndex(self._Entity,v)
            
            self._fxTab[i] = BindFX(self._Entity, "vampire_electro", 0.3 ,idx,0,0,0, 0,0,0, 0,0,0 )
        end

        local idx=MDL.GetJointIndex(self._Entity,"ROOT")
        table.insert(self._fxTab,BindFX(self._Entity,"VampTeleportElectro", 1.0, idx, 0,0,0, 0,0,0, 0,0,0 ))
        
        self._burnBurn=1
    end
    Game:Print("Table size: "..table.getn(self._fxTab))
end
--==========================================================================================================
function Vampire:OnApply()
--    MDL.SetRagdollLinearDamping(self._Entity, 0.9)
--    MDL.SetRagdollAngularDamping(self._Entity, 0.9)
end
--==========================================================================================================
function Vampire:CustomOnRagdollCollision(x,y,z,nx,ny,nz,j,velocity_me,velocity_other, e_other)

	if e_other then
		local obj = EntityToObject[e_other]
		
        if obj and obj._Class == "CActor"then

            local vx,vy,vz,vl,ax,ay,az,al = MDL.GetVelocitiesFromJoint(self._Entity, MDL.GetJointIndex(self._Entity,"root") )

            if vl > 5 and not obj._enabledRD and obj.AiParams.GetUpFromRagdoll  then 
                if obj.Health > 0 then
        --            self:Stop()            
                    local vv = Vector:New(self:GetJointPos("ROOOT"))
                    obj._vv2 = Vector:New(self:GetJointPos("root"))
                    obj._vv2:Sub(vv.X,vv.Y,vv.Z)
                    obj:EnableRagdoll(true,true,type)                
                    -- pomijamy dalsza obs³uge 
                    return 
                end
             end

            end
        
    end
end


o._CustomAiStates = {}
--------------------------
o._CustomAiStates.wakeup = {
	name = "wakeup",
}
--==========================================================================================================
function Vampire._CustomAiStates.wakeup:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
end
--==========================================================================================================
function Vampire._CustomAiStates.wakeup:OnUpdate(brain)
	local actor = brain._Objactor
	if actor._ABdo then           
        if actor._ABdo == 10 then	
                -- opoznienie wstawania        
                if actor._getupdelay then
                    actor._getupdelay = actor._getupdelay - 1
                    if actor._getupdelay < 0 then
                        actor._getupdelay = nil
                    else
                        return
                    end
                end
                
                actor._enabledRD = false
                                
				local rjnt = MDL.GetJointIndex(actor._Entity,"root")
                local q = Quaternion:New(MDL.GetRagdollJointRotation(actor._Entity, MDL.GetJointIndex(actor._Entity,"root")))

                -- sprawdzenie jak lezy
                local v_dir = Vector:New( q:InverseTransformVector(0,0,1) )
                local v_up = Vector:New( q:InverseTransformVector(0,1,0) )
                
                v_up.Y = 0
                v_up:Normalize()
                                                
                if v_dir.Y > 0 then 
                    -- wstawnie z plecow 
                    v_up:MulByFloat(-1)                    
                    actor.getupAnimName  = "zombie_getup1"
                    local a = math.atan2(v_up.X, v_up.Z)
                    actor.angle = a
                    actor._angleDest = a                    
--                    Game:Print("plecy")
--                    actor.v_test = Vector:New(v_up)
                else
                    -- wstawnie z brzucha                    
                    actor.getupAnimName = "zombie_getup2"                    
                    local a = math.atan2(v_up.X, v_up.Z)
                    actor.angle = a
                    actor._angleDest = a                    
--                    Game:Print("brzuch")
--                    actor.v_test = Vector:New(v_up)                    
                end
                actor._isRotating = false
                actor.a_test = actor.angle
                                                
                actor.Pos = Vector:New(actor:GetJointPos("root"))		-- czy rooot?
				actor.Pos:Sub(actor._vv2.X,actor._vv2.Y,actor._vv2.Z)
                
                -- troche do góry zeby nie zapadam sie pod zmienie
                actor.Pos.Y = actor.Pos.Y + 0.7
                                    
				MDL.SetRagdollCollisionGroup(actor._Entity, ECollisionGroups.Ragdoll)
				MDL.EnableRagdoll(actor._Entity,false)
				actor:PO_Create()
                
                ENTITY.SetPosition(actor._Entity,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
				ENTITY.SetOrientation(actor._Entity,actor.angle)                
                --ENTITY.SetVelocity(actor._Entity,0,0,0)                

				
				actor.disableNoAnimDetection = false
				actor._DontCheckFloors = false
            
                actor:Stop()            
                if actor:ForceAnim(actor.getupAnimName,false) then
--                    Game:Print("SET ANIM: "..actor.Animation)
                end
            
				actor._ABdo = 20

        elseif actor._ABdo == 20 then              
--            if actor._isRotating then
--                Game:Print("rotuje !!!")
--            end
            if not actor._isAnimating or actor.Animation ~= actor.getupAnimName then
                actor:SetIdle()
                brain._getUpStarted = nil                
            end
	end
    end
end
--==========================================================================================================
function Vampire._CustomAiStates.wakeup:OnRelease(brain)
    local actor = brain._Objactor
    actor._DontCheckFloors = false
    actor.disableFreeze = false
    brain._readyToGetUp = nil
    Game:Print("wakeup RELEASE")
end
--==========================================================================================================
function Vampire._CustomAiStates.wakeup:Evaluate(brain)
    local actor = brain._Objactor
   
    if brain._getUpStarted then
		return 0.99
	end

    if not actor._gibbed and actor._enabledRD and actor.Health > 0 then
        --local vx,vy,vz = ENTITY.GetVelocity(actor._Entity)
        
        local vx,vy,vz,vl,ax,ay,az,al = MDL.GetVelocitiesFromJoint(actor._Entity, MDL.GetJointIndex(actor._Entity,"root") )
               
        if vl <= 0.4 then        
            actor.disableFreeze = true
            brain._getUpStarted = true
            actor._ABdo = 10
            if not self._hitDamage then
                self._hitDamage = 10
            end
            actor._getupdelay = 30 + math.random(0,self._hitDamage)
            
            self._hitDamage = nil
            return 0.99
        end
        
    end
    
	return 0.0
end


o._CustomAiStates.VampireCloseAttack = {
	name = "VampireCloseAttack",
}
--==========================================================================================================
function Vampire._CustomAiStates.VampireCloseAttack:OnInit(brain)	
end
--==========================================================================================================
function Vampire._CustomAiStates.VampireCloseAttack:OnUpdate(brain)
end
--==========================================================================================================
function Vampire._CustomAiStates.VampireCloseAttack:OnRelease(brain)
end
--==========================================================================================================
function Vampire._CustomAiStates.VampireCloseAttack:Evaluate(brain)
	return 0.0
end