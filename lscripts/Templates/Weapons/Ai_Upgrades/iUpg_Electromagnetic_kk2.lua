function iUpg_Electromagnetic_kk2:OnTake(player)
  AddAction({
    {
      "EnableWeapon:7"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_KK2_Electromagnetic and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1122, 26, 26, 1, 5, 0.5, 700, 4"
      },
      {
        "RenderAnimatedText:1110, 26, 26, 1.5, 4.5, 0.5, 400, 9"
      },
      {"Wait:7"},
      {
        "TrainingMsg:877,12,100,210"
      }
    })
    self.TakeFX(player._Entity)
  end
  AddAction({
    {
      "TLight:'AzazelWingsBlueSoftLight', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"
    },
    {
      "EarthQuake:2.5,15,0.2,0.3"
    },
    {
      "Snd2D:'Atmosphere/SW2_content/levitate_start'"
    },
    {
      "Snd2D:'Atmosphere/SW2_content/Morph_to_rage_version_0'..math.random(1,3)"
    },
    {
      "Snd2D:{'Atmosphere/SW2_content/ambient_thunder_close_01','Atmosphere/SW2_content/ambient_thunder_close_02','Atmosphere/SW2_content/ambient_thunder_close_03'}"
    },
    {
      "Customfade:20,40,200,3,130"
    },
    {
      "APFX:'Ai_Electromagnetic_KK2_Take_FX',1.0,PX, PY+2, PZ"
    }
  })
  if profile then
    profile.WeaponUpg_KK2_Electromagnetic = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_Electromagnetic_kk2")
  else
    return true
  end
end

function iUpg_Electromagnetic_kk2:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["IBoltGunHeater.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_Electromagnetic_kk2.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
