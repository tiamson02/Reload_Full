--======================================================
function Lizardman:OnInitTemplate()
    self:SetAIBrain()
end
--======================================================
function Lizardman:OnCreateEntity()
    self._AIBrain._lastThrowTime = FRand(-3,3)
end
--=============================================================================================
function Lizardman:CustomUpdate()
	MDL.EnableNormalMaps(self._Entity,self.UseNormalMap)
end
--======================================================
o._CustomAiStates = {}
--------------------------
o._CustomAiStates.wakeup = {
	name = "wakeup",
}
--======================================================
function Lizardman._CustomAiStates.wakeup:OnInit(brain)
	local actor = brain._Objactor
	local aiParams = actor.AiParams
end
--======================================================
function Lizardman._CustomAiStates.wakeup:OnUpdate(brain)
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
--======================================================
function Lizardman._CustomAiStates.wakeup:OnRelease(brain)
    local actor = brain._Objactor
    actor._DontCheckFloors = false
    actor.disableFreeze = false
    brain._readyToGetUp = nil
    Game:Print("wakeup RELEASE")
end
--======================================================
function Lizardman._CustomAiStates.wakeup:Evaluate(brain)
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
--======================================================