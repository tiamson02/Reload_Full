function iUpg_RTF_CQB:OnTake(player)
  AddAction({
    {
      "EnableWeapon:6"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_RTF_QCB and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1123, 26, 26, 1, 5, 0.5, 720, 4"
      },
      {
        "RenderAnimatedText:1111, 26, 26, 1.5, 4.5, 0.5, 450, 9"
      },
      {"Wait:7"},
      {
        "TrainingMsg:876,12,100,210"
      }
    })
    self.TakeFX(player._Entity)
  end
  AddAction({
    {
      "TLight:'Demon02', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"
    },
    {
      "EarthQuake:2.5,15,0.2,0.3"
    },
    {
      "Snd2D:'Atmosphere/SW2_content/collect_rage'"
    },
    {
      "Snd2D:'Atmosphere/SW2_content/Morph_to_normal_version_0'..math.random(1,3)"
    },
    {
      "Snd2D:'Weapons/Assault-Rifle/RTF_Upgrade/rtf_superbeam_'..math.random(1,4)"
    },
    {
      "Customfade:220,40,20,3,130"
    },
    {
      "APFX:'Ai_RTF_CQB_take_FX',1.0,PX, PY+2, PZ"
    }
  })
  if profile then
    profile.WeaponUpg_RTF_QCB = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_RTF_CQB")
  else
    return true
  end
end

function iUpg_RTF_CQB:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["IRifleFlameThrower.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_RTF_CQB.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
