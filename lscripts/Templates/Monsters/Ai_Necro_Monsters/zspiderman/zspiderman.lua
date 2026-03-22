o._WarpingJoints = {}
o._WarpEmitters = {"ROOT","n_p_outkolano","n_l_outkolano","n_p_outkolano2","n_l_outkolano2","n_p_inkolano2","n_p_inkolano2","l_hand", "p_hand"}
o.BigFx = "hammerExplosion"
o.BigFxScale = 3
o.JointFx = "FX_transform"
o.JointFxScale = 1
--===============================================================
function zspiderman:OnPrecache()
	Cache:PrecacheItem("zspiderman_head.CItem")
end
--===============================================================
function zspiderman:OnInitTemplate()
    self:SetAIBrain()
end
--===============================================================
function zspiderman:LookAtPlayer()

local brain = self._AIBrain	

	if brain.r_closestEnemy then
		a,b,c = brain.r_closestEnemy._groundx, brain.r_closestEnemy._groundy, brain.r_closestEnemy._groundz
	        local action = {            
	            {"RotateToVector:p,"..a..","..b..","..c },	    
		        {"WaitForRotate:p"},	                    
	        }

	        AddAction(action, self)
	end
end
--===============================================================
function zspiderman:EndBT()    
    Game:EnableBulletTime(false)				
    self._BTEnabled = nil
end
--===============================================================
function zspiderman:OnCreateEntity()
    self._AIBrain._lastThrowTime = FRand(0, 3)
    self._AIBrain._currentAreaAiState = "AI_None"
end
--===============================================================
--function zspiderman:CustomOnDeathAfterRagdoll()
function zspiderman:CustomOnDeath()
	-- duszenie ma disableHits na true
	if self._disableHits then	        
		self._jnt = MDL.GetJointIndex(self._Entity,"k_szyja")
		local x,y,z = MDL.GetRagdollJointPos( self._Entity, self._jnt )
--	        local x,y,z = ENTITY.GetPosition(self._Entity)        
		local vx = math.sin(self.angle)
		local vz = math.cos(self.angle)		
		ENTITY.PO_Impulse( self._Entity,x,y,z,300*vx,0,300*vz )
	end     
end
--===============================================================
function zspiderman:DisableHits()
	self._disableHits = true
end
----------------------------
function o:CustomOnGib()

		if self._AIBrain._onFloor and self.Zspiderman_ressurect and math.random(100) < 50  then
			self:PlaySound("morph")
			self:SetAnim(self.s_SubClass.Ambients[1], nil, nil, 0)
			self.throwHeart = false
			ENTITY.PO_Enable(self._Entity, false)


		for i=1,2 do
			local obj = GObjects:Add(TempObjName(),CloneTemplate("zspiderman_green_ressurect.CActor"))
			obj.Pos.X = self.Pos.X
			obj.Pos.Y = self.Pos.Y
			obj.Pos.Z = self.Pos.Z
			obj.angle = self.angle
			obj._angleDest = self._angleDest
			obj:Apply()
			obj:Synchronize()

			local size = obj._SphereSize * 0.4 * self.BigFxScale
			
			AddPFX(self.BigFx, size ,Vector:New(self.Pos:Get()))

			local tdj = obj.s_SubClass.DeathJoints
			if tdj then
				local size = obj._SphereSize * 0.4 * self.JointFxScale
				for i=1,table.getn(tdj) do
					obj:BindFX(self.JointFx, size, tdj[i])
				end
			end
		end

			-- Game.BodyCountTotal = Game.BodyCountTotal - 1
			GObjects:ToKill(self)
		end
end