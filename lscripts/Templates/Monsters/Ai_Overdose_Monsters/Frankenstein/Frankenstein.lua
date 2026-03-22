--================================================
function Frankenstein:OnInitTemplate()
    self:SetAIBrain()
end
--================================================
function o:OnPrecache()
Cache:PrecacheParticleFX("DM3spellhit") 
Cache:PrecacheParticleFX(self.lightingFX) 
end
--================================================
function Frankenstein:CustomOnDeath()
    ENTITY.UnregisterAllChildren(self._Entity, ETypes.ParticleFX)
end
--================================================
function Frankenstein:CustomOnDamage(he,x,y,z,obj, damage, type)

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
--================================================
function Frankenstein:OnCreateEntity()
	self._AIBrain._lastThrowTime = FRand(-20, -10)
	self:ReplaceFunction("CustomUpdate", nil)
	self:ReplaceFunction("CustomOnDeathUpdate",nil)
	self:BindSound("actor/mw_frankenstein/frank_loop",3,20,true)

	
end
--================================================
function Frankenstein:Render(delta)
	local t = Templates["DriverElectro.CWeapon"]

if not self._died then
			
	self._points1 = {}
	self._points1[1]= Vector:New(self:GetJointPos("joint36"))
	self._points1[2]= Vector:New(self:GetJointPos("joint37"))
	self._points2 = {}
	self._points2[1]= Vector:New(ENTITY.GetPosition(self._Entity))
	self._points2[2]= Vector:New(self:GetJointPos("joint15"))
	self._points3 = {}
	self._points3[1]= Vector:New(self:GetJointPos("joint37"))
	self._points3[2]= Vector:New(self:GetJointPos("joint38"))
	self._points4 = {}
	self._points4[1]= Vector:New(self:GetJointPos("joint38"))
	self._points4[2]= Vector:New(self:GetJointPos("joint36"))
	self._points5 = {}
	self._points5[1]= Vector:New(self:GetJointPos("joint39"))
	self._points5[2]= Vector:New(self:GetJointPos("joint40"))
	self._points6 = {}
	self._points6[1]= Vector:New(self:GetJointPos("joint40"))
	self._points6[2]= Vector:New(self:GetJointPos("joint41"))
	self._points7 = {}
	self._points7[1]= Vector:New(self:GetJointPos("joint41"))
	self._points7[2]= Vector:New(self:GetJointPos("joint39"))
	self._points8 = {}
	self._points8[1]= Vector:New(self:GetJointPos("joint37"))
	self._points8[2]= Vector:New(self:GetJointPos("joint39"))
		
	if self._drawLighing then
		self._s0 = self._s0 + delta
		--R3D.DrawSprite1DOF(self._s1,self._s2,self._s3,self._s4,self._s5,self._s6,0.08,R3D.RGB(0,0,255),"particles/trailkolek") 
		if self._s0 > 0.05 then
			self._drawLighing = nil
		end
		
	    local d = Templates["ElectroDisk.CItem"]
		local p = VectorA:New(self._s1,self._s2,self._s3,0)
		local x,y,z = ENTITY.GetPosition(self._Entity)
		d:RenderFX(self._s4,self._s5,self._s6,p)
		--d:RenderFX(0,0,0,p)
	end
	end
end
--================================================
function o:Bindsparks()
	if not self._sparks then
		self._sparks = self:BindFX('sparks')
	end
end
--================================================
function o:Endsparks()
	if self._sparks then
		PARTICLE.Die(self._sparks)
		self._sparks=nil
	end
end
--================================================
function o:Charge()
	if not self._charge1 then
		self._charge1 = self:BindFX('chargestick')
		self._charge2 = self:BindFX('chargebody')
	end
end
--================================================
function o:EndCharge()
	if self._charge1 then
		PARTICLE.Die(self._charge1)
		PARTICLE.Die(self._charge2)
		self._charge2=nil
		self._charge1=nil
	end
end
--================================================
function Frankenstein:lighting()
	-- trace przed siebie
	local x,y,z = self:GetJointPos("weapon_head")
	self._s0 = 0.0
	self._s1 = x
	self._s2 = y
	self._s3 = z
	AddPFX(self.lightingFX, 0.3, Vector:New(x,y,z))
	self._drawLighing = true
	local v = Vector:New(self._targetX - x, self._targetY - y, self._targetZ - z)
	v:Normalize()
	v:MulByFloat(self.AiParams.lightingDist)
	self._s4 = PX	--x + v.X
	self._s5 = PY	--y + v.Y 
	self._s6 = PZ	--z + v.Z

	--ENTITY.RemoveRagdollFromIntersectionSolver(self._Entity)
	local b,d,xcol,ycol,zcol,nx,ny,nz,he,e = WORLD.LineTraceHitPlayerBalls(x,y,z, Player.Pos.X,Player.Pos.Y + 1.0,Player.Pos.Z)
	--ENTITY.AddRagdollToIntersectionSolver(self._Entity)
	if b and e then
    	CheckStartGlass(he,xcol,ycol,zcol,0.4, xcol, ycol, zcol)

		local r = Quaternion:New(1,0,0,0)
		local ay = math.atan2(nx,-nz) + 1.57
		r:FromEuler(0,ay,-1.57 + ny*1.57)    
		AddPFX("DM3spellhit",0.5,Vector:New(xcol,ycol,zcol),r)
		
		local obj = EntityToObject[e]
		 --self.d1 = xcol
		 --self.d2 = ycol
		 --self.d3 = zcol
		 --DEBUG1, DEBUG2, DEBUG3, DEBUG4, DEBUG5, DEBUG6 = xcol, ycol, zcol, x,y,z
        --Game:Print("ONDAMAGE lighting?")
		if obj and obj.OnDamage then
            --Game:Print("ONDAMAGE lighting")
			obj:OnDamage(self.AiParams.lightingDamage, self)
		--else
		--	Game:Print("ONDAMAGE no obj")
		end
		self._s4 = xcol
		self._s5 = ycol
		self._s6 = zcol

	end
	self._targetX = nil
	self._targetY = nil
	self._targetZ = nil
end
--================================================
function Frankenstein:lockTarget()
	self._targetX = Player._groundx
	self._targetY = Player._groundy + 1.6
	self._targetZ = Player._groundz
	self:RotateToVector(self._targetX, self._targetY, self._targetZ)
end
--================================================