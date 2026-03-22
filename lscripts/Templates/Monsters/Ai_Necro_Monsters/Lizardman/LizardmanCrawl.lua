LizardmanCrawl._onJump=0
--=========================================================
function LizardmanCrawl:OnInitTemplate()
    self:SetAIBrain()
end
--=========================================================
function LizardmanCrawl:OnCreateEntity()
    self._AIBrain._lastThrowTime = FRand(-3,3)
end
--=========================================================
function LizardmanCrawl:OnApply()
--    MDL.SetRagdollLinearDamping(self._Entity, 0.9)
--    MDL.SetRagdollAngularDamping(self._Entity, 0.9)
end
--=========================================================
function LizardmanCrawl:OnFinishAnim(anim)
    if anim then
        if anim=="crawl_attack1" then
            self._onJump=0
        end
    end
end
--=========================================================
function LizardmanCrawl:CustomOnRagdollCollision(x,y,z,nx,ny,nz,j,velocity_me,velocity_other, e_other)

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
--=========================================================
o._CustomAiStates = {}
--------------------------
-- idle, 0.1
o._CustomAiStates.LizardmanIdle=
{
    name="LizardmanIdle"
}
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanIdle:OnInit(brain)
    Game:Print("Set idle")
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanIdle:OnUpdate(brain)
    local actor=brain._Objactor

    if actor.Animation~="crawl" then
        actor:Stop()
        actor:SetAnim("crawl")
    end        
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanIdle:Evaluate(brain)
    return 0.1
end
--=========================================================
-- goto player 0.55
o._CustomAiStates.LizardmanGoToPlayer=
{
    name="LizardmanGoToPlayer",
}
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanGoToPlayer:OnInit(brain)
    local actor = brain._Objactor
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
    actor:RotateToVector(x,y,z)

    
    --if actor.Animation~="crawl_attack1" then
    --if actor.Animation~="crawl_fast" or actor.Animation~="crawl" then
    actor:Stop()
    Game:Print("set crawl fast")
    actor:SetAnim("crawl_fast",true)
    actor:WalkTo(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z,true)    
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanGoToPlayer:OnUpdate(brain)
    local actor = brain._Objactor
    actor:WalkTo(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z,true)    
    --Game:Print("lizardman goto")
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanGoToPlayer:Evaluate(brain)
    local actor = brain._Objactor
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    local distToE = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
    
    if brain._seeEnemy then
        return 0.55
    else
        return 0.0
    end
    return 0.0
end
--=========================================================
-- jump attack 0.6
o._CustomAiStates.LizardmanJumpAttack=
{
    name="LizardmanJumpAttack"
}
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanJumpAttack:OnInit(brain)
    local actor = brain._Objactor
    
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
    --actor:RotateToVector(x,y,z)
    
    --actor:Stop()

    actor:Stop()
    actor:WalkTo(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z,false)     
    actor:SetAnim("crawl_attack1",false)          
    
    Game:Print("InitJumpAttack")
    actor._onJump=1
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanJumpAttack:OnUpdate(brain)
    local actor=brain._Objactor
    local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
    
    if not actor._isAnimating then
        actor:Stop()
        actor:SetAnim("crawl_fast")
        actor:RotateToVector(x,y,z)
        actor:WalkTo(x,y,z,true)
    end
    --Game:Print("JumpAttackUpdate")
    
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanJumpAttack:Evaluate(brain)
    local actor = brain._Objactor
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    local distToE = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)
    
    if not actor._isAnimating then
        actor._onJump=0
    end

    if actor._onJump==1 and actor._isAnimating then
        --Game:Print("Jump eval 1")
        return 0.6
    end
    
    if brain._seeEnemy then
        --if distToE<3.5 then
        if distToE<4.5 then
            --Game:Print("Jump eval 2")
            return 0.6
        else
            return 0.0
        end
    else
        return 0.0    
    end
end
--=========================================================
-- attack 0.7
o._CustomAiStates.LizardmanAttack=
{
    name="LizardmanAttack"
}
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanAttack:OnInit(brain)
    local actor = brain._Objactor
    
	local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
    actor:RotateToVector(x,y,z)

    actor:Stop()
    --actor:WalkTo(brain._enemyLastSeenPoint.X, brain._enemyLastSeenPoint.Y, brain._enemyLastSeenPoint.Z,true)     
    actor:SetAnim("crawl_attack2",true)      
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanAttack:OnUpdate(brain)
   local actor=brain._Objactor
   local x,y,z = brain._enemyLastSeenPoint.X,brain._enemyLastSeenPoint.Y,brain._enemyLastSeenPoint.Z
    
    actor:RotateToVector(x,y,z)
    actor:SetAnim("crawl_attack2",true)      
    --Game:Print("lizardman attack")
end
--=========================================================
function LizardmanCrawl._CustomAiStates.LizardmanAttack:Evaluate(brain)
    local actor = brain._Objactor
    local x,y,z = Player._groundx,Player._groundy,Player._groundz
    local distToE = Dist3D(x,y,z,actor.Pos.X,actor.Pos.Y,actor.Pos.Z)

  
    if brain._seeEnemy then
        if distToE<2 and actor._onJump==0 then
            return 0.7
        else
            return 0.0
        end
    else
        return 0.0    
    end
end
--=========================================================
function LizardmanCrawl:CheckDamage()
    --Game:Print("CheckDamage")
    local x,y,z=Player._groundx,Player._groundy,Player._groundz
    local distToE = Dist3D(x,y,z,self.Pos.X,self.Pos.Y,self.Pos.Z)
    if distToE<2 then
        Player:OnDamage(self.AiParams.weaponDamage, self)
        --Player:OnDamage(self.flameDamage, self)
    end
end