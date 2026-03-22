--================================================================================
function NecroJumpPad:OnPrecache()
    Cache:PrecacheParticleFX("jumppad_jump")
    Cache:PrecacheSounds("items/jumppod")
end
--================================================================================
function NecroJumpPad:OnInitTemplate()
    self:ReplaceFunction("Synchronize","nil")
end
--================================================================================
function NecroJumpPad:RestoreFromSave()
    local w,h,d = ENTITY.GetDimensions(self._Entity)
    self._Region = CreateRegion(w*0.6,h,d*0.6)
    ENTITY.SetPosition(self._Region,self.Pos.X,self.Pos.Y+0.8,self.Pos.Z)
end
--================================================================================
function NecroJumpPad:PostRestoreFromSave()
    EntityToObject[self._Region] = self
end
--================================================================================
function NecroJumpPad:OnCreateEntity()
    local w,h,d = ENTITY.GetDimensions(self._Entity)
    self._Region = CreateRegion(w*0.6,h,d*0.6)
    ENTITY.SetPosition(self._Region,self.Pos.X,self.Pos.Y+0.8,self.Pos.Z)
    EntityToObject[self._Region] = self
    ENTITY.EnableNetworkSynchronization(self._Entity)
end
--================================================================================
function NecroJumpPad:OnEnter(entity)
    if self.Frozen then return end
    local obj = EntityToObject[entity]
    if obj and obj._Class == "CPlayer" then
        local cx,cy,cz = ENTITY.GetPosition(obj._Entity)        
        
        local vx,vy,vz,vl = ENTITY.GetVelocity(obj._Entity)
        local hl = Dist2D(0,0,vx,vz) 
        if hl < 1 then 
            --Game:Print("aaaaaaaa")
            vx = FRand(-5,5)
            vz = FRand(-5,5)
        end
        ENTITY.SetVelocity(obj._Entity,vx*2.5,self.JumpStrength/45,vz*2.5)        
        --ENTITY.PO_Impulse(obj._Entity,cx,cy,cz,0,self.JumpStrength,0)
        ENTITY.SetPosition(self._Entity,self.Pos.X,self.Pos.Y+0.3,self.Pos.Z)
        --ENTITY.PO_SetPlayerShocked(obj._Entity)
        self:AddTimer("Hide",0.2)
        self.EnterFX(self._Entity)
    end
end
--================================================================================
function NecroJumpPad:EnterFX(entity)    
    if not entity then return end
    local x,y,z = ENTITY.GetPosition(entity)
    SOUND.Play3D("items/jumppod",x,y,z,10,20)    
    
    local w,h,d = ENTITY.GetDimensions(entity)
    AddPFX('jumppad_jump', 0.8, Vector:New(x,y+1.2,z))
    --AddPFX('jumppad_jump',0.2,Vector:New(x-w/2,y+1.2,z+d/2))
    --AddPFX('jumppad_jump',0.2,Vector:New(x-w/2,y+1.2,z-d/2))
    --AddPFX('jumppad_jump',0.2,Vector:New(x+w/2,y+1.2,z-d/2))
end
Network:RegisterMethod("NecroJumpPad.EnterFX", NCallOn.AllClients, NMode.Unreliable, "e") 
 --================================================================================
function NecroJumpPad:Hide()
    self:ReleaseTimers()    
    ENTITY.SetPosition(self._Entity,self.Pos.X,self.Pos.Y,self.Pos.Z)    
end
--================================================================================
function NecroJumpPad:EditTick()
    ENTITY.SetPosition(self._Region,self.Pos.X,self.Pos.Y,self.Pos.Z)    
end
--================================================================================