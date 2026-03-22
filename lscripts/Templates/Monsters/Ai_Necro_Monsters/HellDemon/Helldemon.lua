o._fakeDeath = 0
o._fxTab={}
o._burnBurn=0
--====================================================================================
function Helldemon:OnPrecache()
    Cache:PrecacheParticleFX("flame_city")
	Cache:PrecacheParticleFX("helldemon_birthFX2")
end
--====================================================================================
function Helldemon:CustomOnDeath()
    self:BurnStop()
end
--====================================================================================
function Helldemon:OnInitTemplate()
    self:SetAIBrain()

end
--====================================================================================
function Helldemon:OnCreateEntity()
    self._AIBrain._lastThrowTime = FRand(-3,3)
    self._time=INP.GetTime()
end
--====================================================================================
function Helldemon:OnApply()
end
--====================================================================================
function Helldemon:CustomUpdate()
    if self._burnBurn==1 then
        if INP.GetTime()-self._time>4 then
            self:BurnStop()
        end
    end
end
--====================================================================================
function Helldemon:CustomOnGib()
	if not self._DecalMap then
		self._DecalMap = true
	end
	
	if self._DecalMap then

		if self.s_SubClass.GibEmitters then
			for i,v in self.s_SubClass.GibEmitters do
				local gibJoint = v[1]
				local jIdx = MDL.GetJointIndex(self._Entity, gibJoint)
				if jIdx ~= -1 then
					for i=0,10 do	    
						local rOff = 0.15*i
						local size = 16*(2.5 - rOff)
					end
					
					for i=0,10 do	    
						local rOff = 0.15*i
						local size = 16*(0.25 + rOff)
					end
				end
			end
		end
		
	end
end
--====================================================================================
function Helldemon:Burn()
    Game:Print("Plon niewierny :P   ?? ")
    
    if self._burnBurn==0 then
        local x,y,z=self.Pos.X,self.Pos.Y,self.Pos.Z
        
      --  AddPFX("master_invisiblein",1.4,Vector:New(x,y+1.0,z))
       
        for i, v in self.s_SubClass.BurnJoints do
            local x,y,z=self:GetJointPos(v)
            local idx  = MDL.GetJointIndex(self._Entity,v)
            
            self._fxTab[i] = BindFX(self._Entity, "flame_city", 0.1 ,idx,0,0,0, 0,0,0, 0,0,0 )

        end

        local idx=MDL.GetJointIndex(self._Entity,"ROOOT")
        table.insert(self._fxTab,BindFX(self._Entity,"master_invisiblein", 1.5, idx, 0,0,0, 0,0,0, 0,0,0 ))
        
        self._burnBurn=1
    end
    Game:Print("Table size: "..table.getn(self._fxTab))
end
--====================================================================================
function Helldemon:BurnStop()

    if self._burnBurn==1 then
        self._burnBurn=0
        
                
        for i,v in self._fxTab do
            PARTICLE.Die(v)
            v=nil
        end
        
    end
end
--====================================================================================