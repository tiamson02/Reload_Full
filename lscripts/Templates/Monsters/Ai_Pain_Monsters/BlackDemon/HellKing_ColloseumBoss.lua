--====================================================================================
function HellKing_ColloseumBoss:OnCreateEntity()

self.Guards = {}
self.Guards.M1={}
self.Guards.M2={}
self.Guards.M3={}
self.Guards.M4={}
self.Guards.M1.pos=Vector:New(self.Pos.X + 20,self.Pos.Y,self.Pos.Z)
self.Guards.M2.pos=Vector:New(self.Pos.X,self.Pos.Y,self.Pos.Z + 20)
self.Guards.M3.pos=Vector:New(self.Pos.X - 20,self.Pos.Y,self.Pos.Z)
self.Guards.M4.pos=Vector:New(self.Pos.X,self.Pos.Y,self.Pos.Z - 20)

	for i,v in self.Guards do
		local obj = AddObject("Spawn.CSpawnPoint",nil,v.pos,nil,true)
		obj.SpawnTemplate = "Hellking_guard.CActor"
		obj.SpawnNightmare = "Hellking_guard.CActor"
		obj.SpawnFX = "MonsterSpawnGuardian.CAction"
		obj.NotCountable = true
		obj.StartDelay = 0
	        obj.GroupDelay = -1
	        obj.GroupCount = 1
	        obj.GroupSize = 1
	        obj.Actions.OnLastMonsterDie[1] = "CheckCountGuards"
	      --  obj.Actions.OnLastMonsterDie[2] = "L:CONSOLE.AddMessage(tostring(Lev.StrazKrolaPiekiel))"
	        obj:Apply()
	        obj:OnLaunch()
		v.obj=obj
	end

    local guards = 0
    for _,_ in pairs( self.Guards ) do
        guards = guards + 1
    end
	Lev.StrazKrolaPiekiel = guards

	--CONSOLE.AddMessage(tostring(Lev.StrazKrolaPiekiel))
end
--===========================================================================================
function HellKing_ColloseumBoss:CustomOnDamage(he,x,y,z,obj, damage, type)

    if type == AttackTypes.Demon then
        return true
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
--==================================================================================
function HellKing_ColloseumBoss:CustomOnDeath()
	if Lev.StrazKrolaPiekiel then Lev.StrazKrolaPiekiel = nil end

    for i,v in self.Guards do
        if v._AIBrain and v.OnDamage and v.Health > 0 then
            v:OnDamage(v.Health,nil,AttackTypes.OutOfLevel)
        end
    end
end
--==================================================================================
function HellKing_ColloseumBoss:CustomUpdate()

	if not self._died and Lev.StrazKrolaPiekiel == 0 and not self._sn then
	       	self._sn = self:PlaySound("mortal")
		AddAction({{"L:Reload:Colorize(5,0)"}})
		Lev.StrazKrolaPiekiel = nil
	end
end
--====================================================================================
function HellKing_ColloseumBoss:Render(delta)
	if self.dorender then
	local t = Templates["DriverElectro.CWeapon"]
	if not self._died then
		for i,v in self.Guards do
			if v.obj and v.obj._SpawnedMonsters[1] and not v.obj._SpawnedMonsters[1]._died then
				self._points = {}
				self._points[1]= Vector:New(self:GetJointPos("root"))
				self._points[2]= Vector:New(v.obj._SpawnedMonsters[1]:GetJointPos("root"))
				t:DrawBezierLine(self._points,10,3, FRand(0.3, 0.4), R3D.RGB(FRand(175,200),FRand(15,25),FRand(10,15)))
				t:DrawBezierLine(self._points,10,3, FRand(0.3, 0.4), R3D.RGB(FRand(175,200),FRand(15,25),FRand(10,15)))
				t:DrawBezierLine(self._points,10,3, FRand(0.3, 0.4), R3D.RGB(FRand(175,200),FRand(15,25),FRand(10,15)))
				t:DrawBezierLine(self._points,10,3, FRand(0.3, 0.4), R3D.RGB(FRand(175,200),FRand(15,25),FRand(10,15)))
				t:DrawBezierLine(self._points,10,3, FRand(0.3, 0.4), R3D.RGB(FRand(175,200),FRand(15,25),FRand(10,15)))
			end
		end
	end
end

end
o._CustomAiStates = {}
--====================================================================================
HellKing_ColloseumBoss._CustomAiStates.Chargeme = {
	name = "Chargeme",
	active = false,
}
--====================================================================================
function HellKing_ColloseumBoss._CustomAiStates.Chargeme:OnInit(brain)
	local actor = brain._Objactor
	self.active = true
	actor.Immortal = true
	self.timer = 60
	actor.dorender = true
	actor.chargecloud = actor:BindFX("House_charge",4,"root",7,-2,0)
end
--====================================================================================
function HellKing_ColloseumBoss._CustomAiStates.Chargeme:OnUpdate(brain)
	local actor = brain._Objactor
	self.timer = self.timer - 1
	if self.timer < 0 then self.active = false end
	actor.Health = actor.Health + (actor.MaxHealth - actor.ChargeHealth)/240
	if actor.Health > actor.MaxHealth then actor.Health = actor.MaxHealth end
end
--====================================================================================
function HellKing_ColloseumBoss._CustomAiStates.Chargeme:OnRelease(brain)
	local actor = brain._Objactor
	actor.Immortal = false
	actor.dorender = false 
	PARTICLE.Die(actor.chargecloud)
end
--====================================================================================
function HellKing_ColloseumBoss._CustomAiStates.Chargeme:Evaluate(brain)
	local actor = brain._Objactor
	local charge = false
	if self.active or (actor.Health < actor.ChargeHealth)  then 
		for i,v in actor.Guards do
			if v.obj and v.obj._SpawnedMonsters[1] and not v.obj._SpawnedMonsters[1]._died then charge = true end
		end
		if charge then
			return 0.8
		end
	end
	return 0.1
end
--====================================================================================