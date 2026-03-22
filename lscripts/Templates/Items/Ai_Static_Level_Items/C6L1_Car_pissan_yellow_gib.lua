o.OnInitTemplate = CItem.StdOnInitTemplate
--=============================================
function o:OnCreateEntity()

    MDL.SetRagdollLinearDamping(self._Entity,0.5)
    MDL.SetRagdollAngularDamping(self._Entity,0.9)
    MDL.EnableRagdoll(self._Entity,true,ECollisionGroups.RagdollNonColliding)        
    ENTITY.EnableCollisionsToRagdoll(self._Entity, 0, 0.1, 0.1)
    ENTITY.EnableCollisionsToRagdoll(self._Entity, 1, 0.1, 0.1)
    if self.alarmON then
        self:BindSound("misc/car-alarm"..math.random(1,3).."-loop",8,30,true,"joint2_getmass")
    end
    if self.Pinned then
        MDL.SetPinned(self._Entity, true)
    end
end
--=============================================
function o:endfire()
    if self.TimeToDisappear then
        self:AddTimer("disappear",self.TimeToDisappear * FRand(1.0,1.2))
    end
end
--=============================================
function o:disappear()
	GObjects:ToKill(self,true)
    ENTITY.SetTimeToDie(self._Entity,2)
end
--=============================================
function o:SetKillOnCol()
    self.killOnCollision = true
end
--=============================================
function o:CustomOnDeath()
end