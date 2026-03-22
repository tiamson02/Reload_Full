function iUpg_CrossBowisSaw:OnCreateEntity()
  self._angler = 0
  
  MDL.SetMeshVisibility(self._Entity, "goad1_2sidedShape", false)
  MDL.SetMeshVisibility(self._Entity, "goad2_2sidedShape", false)
  MDL.SetMeshVisibility(self._Entity, "goad3_2sidedShape", false)
end

function iUpg_CrossBowisSaw:Client_OnCreateEntity(entity, param)
end

function iUpg_CrossBowisSaw:OnTake(player)
  AddAction({
    {
      "EnableWeapon:10"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_crossbow_IsSaw and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1120, 26, 26, 1, 5, 0.5, 770, 4"
      },
      {
        "RenderAnimatedText:1108, 26, 26, 1.5, 4.5, 0.5, 500, 9"
      },
      {"Wait:7"},
      {
        "TrainingMsg:880,6,100,210"
      }
    })
    self.TakeFX(player._Entity)
  end
  AddAction({
    {
      "TLight:'fire_Light', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"
    },
    {
      "EarthQuake:2.5,15,0.2,0.3"
    },
    {
      "Snd2D:'Atmosphere/Magic/firebolt/impact/mgk_firebolt_impact_0'..math.random(1,4)"
    },
    {
      "Snd2D:'Atmosphere/SW2_content/Take_crossbow_upgrd'"
    },
    {
      "Customfade:150,90,80,3,180"
    },
    {
      "APFX:'Ai_BulletTime_Fire_FX',1.2,PX, PY+2, PZ"
    },
    {"Wait:0.3"},
    {
      "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
    },
    {"Wait:0.2"},
    {
      "Snd2D:{'weapons/Sawthrower/saw_fire'}"
    }
  })
  if profile then
    profile.WeaponUpg_crossbow_IsSaw = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_CrossBowisSaw")
  else
    return true
  end
end

function iUpg_CrossBowisSaw:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["ICrossbow.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_CrossBowisSaw.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function iUpg_CrossBowisSaw:Tick(delta)
  if self.IsRotate then
    self._angler = self._angler + delta * self.RotateSpeed
    local q = Quaternion:New_FromEuler(0, self._angler, 0)
    ENTITY.SetRotationQ(self._Entity, q.W, q.X, q.Y, q.Z)
  end
end

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
