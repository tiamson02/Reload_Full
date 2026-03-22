
function o:OnCreateEntity()
	self:PO_Create(BodyTypes.FromMesh,nil, ECollisionGroups.Fixed)
--	self:PO_Create(BodyTypes.FromMesh)
end

function o:OnApply(old)

end


function o:Tick(delta)
    if self._move then       
        local dist = self._speed*delta
        self._dist = self._dist - dist
        self.Pos.Y = self.Pos.Y + self._moveDir*dist
        
        if self._dist <=0 then
            self._move = nil            
        end
        
        ENTITY.SetPosition(self._Entity,self.Pos.X,self.Pos.Y,self.Pos.Z)
        
    end
end

function o:MoveUp(dist,s)
        self._speed = s
        self._move = true
        self._moveDir = 1
        self._dist = dist
end
