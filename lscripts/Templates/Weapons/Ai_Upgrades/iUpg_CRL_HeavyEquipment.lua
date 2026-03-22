if Game:GetProfile().AllowWS_MiniGunRL and Cfg.WeaponSkin_MiniGunRL == "PKHD" then
  o.Model = "CRLHD_item"
else
  o.Model = "CRL_item"
end

function iUpg_CRL_HeavyEquipment:OnTake(player)
  AddAction({
    {
      "EnableWeapon:4"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_CRL_HeavyEquipment and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1117, 26, 26, 1, 5, 0.5, 770, 4"
      },
      {
        "RenderAnimatedText:1105, 26, 26, 1.5, 4.5, 0.5, 430, 9"
      },
      {"Wait:7"},
      {
        "TrainingMsg:875,6,100,210"
      }
    })
    self.TakeFX(player._Entity)
  end
  AddAction({
    {
      "TLight:'Generator', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"
    },
    {
      "EarthQuake:2.5,15,0.2,0.3"
    },
    {
      "Snd2D:{'Atmosphere/Magic/shock/mag_shock_ff_fire_01','Atmosphere/Magic/shock/mag_shock_ff_fire_02','Atmosphere/Magic/shock/mag_shock_ff_fire_03','Atmosphere/Magic/shock/mag_shock_ff_fire_04','Atmosphere/Magic/shock/mag_shock_ff_fire_05','Atmosphere/Magic/shock/mag_shock_ff_fire_06'}"
    },
    {
      "Snd2D:{'Atmosphere/Electro/ExplosionElectrical01','Atmosphere/Electro/ExplosionElectrical02'}"
    },
    {
      "Customfade:222,208,160,3,180"
    },
    {
      "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
    },
    {"Wait:0.3"},
    {
      "APFX:'Ai_Hellbound_FX',1,PX, PY+2, PZ"
    }
  })
  if profile then
    profile.WeaponUpg_CRL_HeavyEquipment = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_CRL_HeavyEquipment")
  else
    return true
  end
end

function iUpg_CRL_HeavyEquipment:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["IMiniGunRL.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_CRL_HeavyEquipment.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
