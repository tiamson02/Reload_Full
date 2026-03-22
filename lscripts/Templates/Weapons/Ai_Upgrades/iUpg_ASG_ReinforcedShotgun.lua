if Game:GetProfile().AllowWS_ShotgunSkin and Game:GetProfile().Give_Bonus_ASGREDUX and (Cfg.WeaponSkin_Shotgun == "Redux" or Cfg.WeaponSkin_Shotgun == "ReduxBlack") then
  o.Model = "ASGREDUX_item"
else
  o.Model = "asg_item"
end

function iUpg_ASG_ReinforcedShotgun:OnTake(player)
  AddAction({
    {
      "EnableWeapon:2"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_ASG_Reinforced and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1119, 26, 26, 1, 5, 0.5, 740, 4"
      },
      {
        "RenderAnimatedText:1107, 26, 26, 1.5, 4.5, 0.5, 450, 9"
      },
      {"Wait:7"},
      {
        "TrainingMsg:878,6,100,210"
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
      "Snd2D:{'weapons/Shotgun/Shotgun_Upgrade/WeaponUpg_ASG_Reinforced'}"
    },
    {
      "Snd2D:{'Atmosphere/Magic/firebolt/impact/mgk_firebolt_impact_01','Atmosphere/Magic/firebolt/impact/mgk_firebolt_impact_02','Atmosphere/Magic/firebolt/impact/mgk_firebolt_impact_03','Atmosphere/Magic/firebolt/impact/mgk_firebolt_impact_04'}"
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
    }
  })
  if profile then
    profile.WeaponUpg_ASG_Reinforced = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_ASG_ReinforcedShotgun")
  else
    return true
  end
end

function iUpg_ASG_ReinforcedShotgun:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["IShotgunFZ.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_ASG_ReinforcedShotgun.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
