--==========================================================================================================
function DeadVampire:OnInitTemplate()
    self:ReplaceFunction("Update", nil)
	self:ReplaceFunction("Tick", nil)
    self:ReplaceFunction("_Synchronize","Synchronize")
--    self:ReplaceFunction("Synchronize")
end
--==========================================================================================================
function DeadVampire:OnApply()
    MDL.SetRagdollLinearDamping(self._Entity,0.5)
    MDL.SetRagdollAngularDamping(self._Entity,0.5)
    --MDL.EnableRagdoll(self._Entity,true,ECollisionGroups.RagdollNonColliding)
    self:EnableRagdoll(true)
    self._enabledRD = true
    self._died = true
    self._deathTimer = 200
end
--==========================================================================================================
function DeadVampire:OnCreateEntity()

    MDL.SetMeshVisibility(self._Entity, "glowaShape", true)		-- голова вампира
    MDL.SetMeshVisibility(self._Entity, "klataShape", true)		-- Грудь
    MDL.SetMeshVisibility(self._Entity, "brzuchShape", true)		-- Нижняя часть тела (пояс)
    MDL.SetMeshVisibility(self._Entity, "reka_lewa", true)		-- Левая рука
    MDL.SetMeshVisibility(self._Entity, "reka_prawa", true)		-- Правая рука
    MDL.SetMeshVisibility(self._Entity, "noga_lewa", true)		-- Левая нога
    MDL.SetMeshVisibility(self._Entity, "reka_prawa", true)		-- Правая нога

    MDL.SetMeshVisibility(self._Entity, "ladownica2Shape", true)	-- подсумок слева
    MDL.SetMeshVisibility(self._Entity, "pleacakShape", true)		-- Сумка на спине
    MDL.SetMeshVisibility(self._Entity, "MeshShape", false)		-- Держит в руке пистолет
    MDL.SetMeshVisibility(self._Entity, "szableShape", true)		-- Клинок на левой руке
    MDL.SetMeshVisibility(self._Entity, "szable1Shape", true)		-- Клинок на правой руке
    MDL.SetMeshVisibility(self._Entity, "granatnikShape", false)	-- Держит в руке лезвие вампиров (ракетница)
end