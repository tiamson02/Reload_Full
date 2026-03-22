o._CurAnimTime = 0
o.InfiniteUse = false

function o:OnCreateEntity()
--	self:PO_Create(BodyTypes.FromMeshNonConvex,nil, ECollisionGroups.Fixed)

	self.Animation = nil
	self:SetAnim("Idle")

--	MDL.SetAnim(self._Entity,"Idle",false)
	MDL.ResetFrame(self._Entity)
    
	
end

function o:OnUse()

    if not self.InfiniteUse then
	self.DisableUse  = true
    else
      self._disableUse = true
    end

    self:SetAnim("open",false)
    self:Snd3D( "Unlock" )
	if Player then
    		Player.TotalLeversCount = Player.TotalLeversCount + 1
	end
end

function o:Tick()

    if not self.InfiniteUse then
        return
    end

    if not self._CurAnimTime  then return end   
    self._CurAnimTime = MDL.GetAnimTime(self._Entity,self._CurAnimIndex)

    if  self._CurAnimTime >= self._CurAnimLength  then         
        if self.Animation == "open" then           
            self:SetAnim("switch_back", false,4)                    
        elseif self.Animation == "switch_back" then           
	        self._disableUse = nil
            self:SetAnim("idle")          
        end        
    end

end

function o:SetAnim(name,loop,spd)
    self.Animation = name
    if not spd then spd = 1 end
    self._CurAnimIndex = MDL.SetAnim(self._Entity,self.Animation, loop, spd , 0)    
    self._CurAnimLength = MDL.GetAnimLength(self._Entity, self._CurAnimIndex)            
end

--[[
function lever_1:OnCreateEntity()
--	self:PO_Create(BodyTypes.FromMesh)
	self.Animation = nil
	MDL.SetAnim(self._Entity,"Idle",false)
	MDL.ResetFrame(self._Entity)
end

function lever_1:OnUse()
    self.OnUse = nil
    MDL.SetAnim(self._Entity,"switch",false,1,0)
    self:Snd3D( "Unlock" )        
end

--]]