o._fxTab={}
--==========================================================================================================
function VampireGunner:OnPrecache()
    Cache:PrecacheParticleFX("vampire_smoke")
	Cache:PrecacheParticleFX("VampTeleport")
	Cache:PrecacheParticleFX("vampire_electro")
	Cache:PrecacheParticleFX("VampTeleportElectro")
	Cache:PrecacheItem("VampGranat.CItem")
end
--==========================================================================================================
function VampireGunner:OnInitTemplate()
    self:SetAIBrain()
end
--==========================================================================================================
function VampireGunner:OnCreateEntity()

    self._AIBrain._lastThrowTime = FRand(0, 3)
	self._time=INP.GetTime()
    if self.Burn then
            local p = Templates["PBurningObject.CProcess"]:New(self,self.BurningTime) 
            p:Init()
            GObjects:Add(TempObjName(),p)
    end 
end
--=============================
function VampireGunner:UpdateSkin()
	MDL.SetTexture(self._Entity, self._StartSkin, self.Skin_Vampire)
end
--=============================
function VampireGunner:CustomOnGib()
	self:UpdateSkin()
end
--==========================================================================================================
function VampireGunner:CustomUpdate()
	local brain = self._AIBrain
	local aiParams = self.AiParams
	
	if brain._nearAttackChangeTime then return end
	
	if brain.r_closestEnemy and brain._seeEnemy and brain._distToNearestEnemy < aiParams.RunToPlayerDist and 
	   brain._distToNearestEnemy > aiParams.attackRange then
		brain:SetNearAttackPrioTime(1,4)
	end
	if self._burnBurn==1 then
        if INP.GetTime() - self._time>7 then
            self:BurnStop()
        end
    end
	self:UpdateSkin()
end
--==========================================================================================================
function VampireGunner:BurnStop()

    if self._burnBurn==1 then
        self._burnBurn=0
        
                
        for i,v in self._fxTab do
            PARTICLE.Die(v)
            v=nil
        end
        
    end
end
--==========================================================================================================
function VampireGunner:Smoke()
    if self._burnBurn==0 then
        local x,y,z=self.Pos.X,self.Pos.Y,self.Pos.Z
        
        AddPFX("VampTeleport",1.0,Vector:New(x,y,z))
       
        for i, v in self.s_SubClass.BurnJoints do
            local x,y,z=self:GetJointPos(v)

            --AddPFX("flame_city",0.1,Vector:New(x,y,z))

            local idx  = MDL.GetJointIndex(self._Entity,v)
            
            self._fxTab[i] = BindFX(self._Entity, "vampire_smoke", 0.3 ,idx,0,0,0, 0,0,0, 0,0,0 )

        end
        
        --x,y,z=self:GetJointPos("ROOOT")
        local idx=MDL.GetJointIndex(self._Entity,"ROOT")
        table.insert(self._fxTab,BindFX(self._Entity,"VampTeleport", 1.0, idx, 0,0,0, 0,0,0, 0,0,0 ))
        
        self._burnBurn=1
    end
    Game:Print("Table size: "..table.getn(self._fxTab))
end
--==========================================================================================================
function VampireGunner:ElectroSpawn()
    Game:Print("elektrospawn")

    if self._burnBurn==0 then
        local x,y,z=self.Pos.X,self.Pos.Y,self.Pos.Z
        AddPFX("VampTeleportElectro",1,Vector:New(x,y,z))
       
        for i, v in self.s_SubClass.BurnJoints do
            local x,y,z=self:GetJointPos(v)
            local idx  = MDL.GetJointIndex(self._Entity,v)         
            self._fxTab[i] = BindFX(self._Entity, "vampire_electro", 0.2 ,idx,0,0,0, 0,0,0, 0,0,0 )            
        end
        local idx=MDL.GetJointIndex(self._Entity,"ROOT")
        table.insert(self._fxTab,BindFX(self._Entity,"VampTeleportElectro", 1, idx, 0,0,0, 0,0,0, 0,0,0 ))
        
        self._burnBurn=1
    end
    Game:Print("Table size: "..table.getn(self._fxTab))
end