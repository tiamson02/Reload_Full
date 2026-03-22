o._LightIntensity = -1
o._TTLHalf = -1
o._LightGrad = -1

o.OnInitTemplate = CItem.StdOnInitTemplate

function o:OnCreateEntity()

  -- Ragdoll setup
  MDL.SetRagdollLinearDamping(self._Entity,0.5)
  MDL.SetRagdollAngularDamping(self._Entity,0.9)
  MDL.EnableRagdoll(self._Entity,true,ECollisionGroups.RagdollNonColliding)    
    
  self._alreadyBurned = false
  
end

function o:disappear()
  GObjects:ToKill(self,true)
  ENTITY.SetTimeToDie(self._Entity,2)
end

function o:CustomOnRagdollCollision(x,y,z,nx,ny,nz,j)

	self:CreateLampFlame(true)
end

function o:CreateLampFlame(b)

	PlaySound3D("impacts/molotov-explode",self.Pos.X,self.Pos.Y,self.Pos.Z,20,50)
    
	if self._alreadyBurned == true then
		return 
	end

	local jnt = MDL.GetJointIndex(self._Entity, self.s_SubClass.Light.joint )

	local x,y,z = MDL.GetJointPos(self._Entity,  jnt  )

	local amount = self.gasElements
	for i=1,amount do
		
		local obj = GObjects:Add(TempObjName(),CloneTemplate("Gas.CItem"))
		obj.ObjOwner = self.ObjOwner
	
		if b == true then
			obj._changeFx = true
		end
		obj.Pos.X = x
		obj.Pos.Y = y
		obj.Pos.Z = z
			
	
		if i == amount then
			obj.TimeToLive = obj.TimeToLive * 1.2
			obj.sound = "impacts/barrel-wood-fire-loop"
		else
			obj.sound = nil
			obj.TimeToLive = FRand(obj.TimeToLive * 0.8, obj.TimeToLive * 1.2)			
		end

		obj:Apply()
		obj:Synchronize()


-- spawn one light
		if i == 1 then				
				if self.s_SubClass.LightTemplates and self.s_SubClass.LightTemplates["hitground"] then
                    local lp = self.s_SubClass.LightTemplates["hitground"]
                    local name = lp[1]..".CLight"
                    local r,g,b = lp[2], lp[3], lp[4] 
                    local range, intensity = lp[5], lp[6]  
					
					obj._bindedLight = BindLight(obj._Entity, name, nil,0,0.1,0,r,g,b,range,intensity)					
                end									
		end		

	end

	self._alreadyBurned = true
end

function o:CustomOnDeath()
            
    if self.DestroyLight  then
		self:DestroyLightEffect(self.DestroyLight)
	end
			
	if self.enableGibWhenHPBelow == nil then
            self:CreateLampFlame(false)
            GObjects:ToKill(self)
	else	
            Game:Print("self:AddTimer")
            self:AddTimer("disappear", 10)
            return true
	end

        if self.Explosion and not self.enableGibWhenHPBelow then
            local e = self.Explosion
            --WORLD.Explosion2(x,y,z, e.stren, e.range, nil, AttackTypes.Rocket, e.damage)
            local x,y,z = self.Pos.X, self.Pos.Y, self.Pos.Z
            AddPFX(e.fx,e.fxSize,Vector:New(x,y,z)) 
            self:PlaySound("explosion",nil,nil,nil,nil,x,y,z)
            
            Game._EarthQuakeProc:Add(x,y,z, e.eqTimeOut, e.eqRange, e.eqCamera, e.eqCamera, 1.0)
        end

end
