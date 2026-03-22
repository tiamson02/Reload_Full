o.rand = 1
o.StartGesture = false
o.PupsName = nil
--============================================================================
function BelialHand:OnCreateEntity()
    ENTITY.EnableGunPass(self._Entity,true)
    self:ReloadTextures()
end
--============================================================================
function BelialHand:RestoreFromSave()
    ENTITY.EnableGunPass(self._Entity,true)    
    self._CurAnimLength = MDL.GetAnimLength(self._Entity, self._CurAnimIndex)
    self._lastTime = nil
end
--============================================================================
function BelialHand:ReloadTextures()
	if not self._Entity then return end
end
--============================================================================
function BelialHand:Delete()
    --Game:Print("BelialHand:Delete()")
    ENTITY.Release(self._Entity)
    self._Entity = nil
end
--=====================================================================
function BelialHand:StartFuck(pupsname)

    local cw = Player:GetCurWeapon()

    if cw and cw._zoom and cw._zoom > 0 then return end

        if self.StartGesture == false then
	    self.PupsName = pupsname
            ENTITY.EnableDraw(self._Entity,true) -- pokazujemy ryke

		Game.hideweaponhand = true
            local los = math.random(1,self.AnimMaxNumber)
            while los == self.rand do
            los = math.random(1,self.AnimMaxNumber)
            end
            self.rand = los
            self.StartGesture = true
--------------------
	if self.PupsName then
            self:SetAnim("ShowPups_"..self.PupsName,false)
	else
            self:SetAnim("fuckyourself_"..self.rand,false)
	end
--------------------

            local id = "BelialHand_cloth_"..self.rand
            local path = self.s_SubClass.SoundsDefinitions.path.."/"..id
            PlaySound2D(path,nil,nil,true)
        end
end
--=====================================================================
function BelialHand:Apply(old)      
    if not old or old.Model ~= self.Model then 
        --Game:Print("BelialHand:Apply()")
        ENTITY.Release(self._Entity)
        self._Entity = nil

		-- HACK: hardcoded argument gunSort ( reflects engine enum value Entity::ESortGun )
		local gunSort = 7
        self._Entity = ENTITY.Create(ETypes.Model,self.Model,"",self.Scale*0.1,true, gunSort)    
        WORLD.AddEntity(self._Entity)
        
        if not self._Entity then
            --Game:Print("BelialHand:Apply() - Entity creation failed")
        end

        if self.OnCreateEntity then self:OnCreateEntity(self._Entity) end
        ENTITY.EnableDraw(self._Entity,false)
    end   
end
--============================================================================
function BelialHand:ClientTick2(delta)
    local back = 0
    local down = 0
    if Cfg.FOV > 90 then back = -(Cfg.FOV - 90)/150 end
    
	if Cfg.Resolution == "1280X960" or Cfg.Resolution == "1280X1024" or Cfg.Resolution == "1600X1200" then	-- for quad monitors
		down = 0.1
	end

    ENTITY.SetPosAndRotRelativeToCamera(self._Entity,self.Pos.X,self.Pos.Y-down,self.Pos.Z-back,self.Ang.X,self.Ang.Y,self.Ang.Z)  
end
--============================================================================
function BelialHand:ForceAnim(anim,loop,speed,bt)
    self.Animation = ""
    self:SetAnim(anim,loop,speed,bt)
end
--============================================================================
function BelialHand:SetAnim(anim,loop,speed,blendtime)
    if anim == self.Animation then return end

    --Game:Print(anim)
    
    local s = self:GetSubClass()
    if s and s.Animations and s.Animations[anim] then
        if not speed and s.Animations[anim][1] then 
            speed = s.Animations[anim][1]
        end
        if not blendtime and self.s_SubClass.Animations[anim][1] then 
            blendtime = s.Animations[anim][2]
        end
    end

    if not speed then speed = 1 end
    if not blendtime then blendtime = 0.5 end

	speed = speed / Game.ReloadSpeedFactor

    self.Animation = anim    
    self._CurAnimIndex = MDL.SetAnim(self._Entity,anim,loop,speed,blendtime)    
    self._CurAnimLength = MDL.GetAnimLength(self._Entity,self._CurAnimIndex)    
    self._LastAnimTime = 0
end
--============================================================================
function BelialHand:GetSubClass()
    return self.s_SubClass
end
--============================================================================
function BelialHand:OnFinishAnim(anim)   
    -- na koniec animki kopniecie chowamy model nogi
    if 	anim == "fuckyourself_"..self.rand or self.PupsName and anim == "ShowPups_"..self.PupsName then
        self.StartGesture = false
	Game.hideweaponhand = false
	self.PupsName = nil

        ENTITY.EnableDraw(self._Entity,false)
    end
end
--============================================================================
function BelialHand:Tick(delta)      

                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_SnowGiant",false)
                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_Sado",false)
                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_Preacher",false)
                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_HellBiker3",false)
                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_Frankenstein",false)
                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_2sided_DevilMonk",false)
                    MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_Master",false)

    if self.OnFinishAnim then

        self._CurAnimTime = MDL.GetAnimTime(self._Entity,self._CurAnimIndex)

        if  self._CurAnimTime < self._LastAnimTime or self._CurAnimTime == self._CurAnimLength then 
            if self._CurAnimTime ~= self._LastAnimTime then

                self:OnFinishAnim(self.Animation)            
                
                if self.Animation == "fuckyourself_"..self.rand or self.PupsName and self.Animation == "ShowPups_"..self.PupsName then
                    self.Animation = "idle"
                end
                
            end
        end
        self._LastAnimTime = self._CurAnimTime
    end

			if self.PupsName == "DevilMonk" then
				MDL.SetMeshLighting(self._Entity,"Ai_PK_Pups_2sided_DevilMonk",false,220,180,10)
                    		MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_2sided_DevilMonk",true)

			elseif self.PupsName then
				MDL.SetMeshLighting(self._Entity,"Ai_PK_Pups_"..self.PupsName,false,220,180,10)
                    		MDL.SetMeshVisibility(self._Entity,"Ai_PK_Pups_"..self.PupsName,true)
			end

    self._CurAnimTime = MDL.GetAnimTime(self._Entity,self._CurAnimIndex)
end
--============================================================================