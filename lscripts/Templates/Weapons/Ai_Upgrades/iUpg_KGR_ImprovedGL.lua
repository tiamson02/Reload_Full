function iUpg_KGR_ImprovedGL:OnTake(player)
  AddAction({
    {
      "EnableWeapon:3"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_KGR_ImprovedGL and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1121, 26, 26, 1, 5, 0.5, 790, 4"
      },
      {
        "RenderAnimatedText:1109, 26, 26, 1.5, 4.5, 0.5, 300, 9"
      },
      {"Wait:7"},
      {
        "TrainingMsg:879,12,100,210"
      }
    })
    self.TakeFX(player._Entity)
  end
  AddAction({
    {
      "TLight:'Soul', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"
    },
    {
      "EarthQuake:2.5,15,0.2,0.3"
    },
    {
      "Snd2D:'weapons/Ectoplasmer/Radiactiveball/Radiactiveball_splitting_'..math.random(1,8)"
    },
    {
      "Snd2D:'weapons/Stakegun/KGR_Upgrade/SoulGrenade_Freeing_souls_'..math.random(1,3)"
    },
    {
      "Snd2D:{'Atmosphere/SW2_content/ambient_thunder_close_01','Atmosphere/SW2_content/ambient_thunder_close_02','Atmosphere/SW2_content/ambient_thunder_close_03'}"
    },
    {
      "Customfade:10,220,10,3,130"
    },
    {
      "APFX:'Ai_kGRGL_Take_FX',1.0,PX, PY+2, PZ"
    }
  })
  if profile then
    profile.WeaponUpg_KGR_ImprovedGL = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_KGR_ImprovedGL")
  else
    return true
  end
end

function iUpg_KGR_ImprovedGL:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["IStakeGunGL.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_KGR_ImprovedGL.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
