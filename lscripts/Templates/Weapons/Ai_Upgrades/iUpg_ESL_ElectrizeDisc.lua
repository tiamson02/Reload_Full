function iUpg_ESL_ElectrizeDisc:OnCreateEntity()
  self._angler = 0
end

function iUpg_ESL_ElectrizeDisc:Client_OnCreateEntity(entity, param)
end

function iUpg_ESL_ElectrizeDisc:OnTake(player)
  AddAction({
    {
      "EnableWeapon:5"
    }
  })
  local profile = Game:GetProfile()
  if not profile.WeaponUpg_ESL_ElectrizeDisc and self.ToggleUpgrade then
    AddAction({
      {
        "RenderAnimatedImage:\"HUD/Hud_multi/Specials/frame_artifact\", 1, 0, 26, 1,6,0.5, 1,1, 0, 0"
      },
      {"Wait:0.5"},
      {
        "RenderAnimatedText:1115, 26, 25, 1, 5, 0.5, 660, 0"
      },
      {
        "RenderAnimatedText:1116, 26, 26, 1, 5, 0.5, 790, 4"
      },
      {
        "RenderAnimatedText:1104, 26, 26, 1.5, 4.5, 0.5, 350, 9"
      }
    })
    self.TakeFX(player._Entity)
  end
  AddAction({
    {
      "TLight:'Demon02_Blue', PX, PY+3, PZ, 0.05, 0.3, 0.5, true, nil, nil, nil, 12, 5"
    },
    {
      "EarthQuake:2.5,15,0.2,0.3"
    },
    {
      "Snd2D:{'Atmosphere/Magic/shock/mag_shock_ff_fire_01','Atmosphere/Magic/shock/mag_shock_ff_fire_02','Atmosphere/Magic/shock/mag_shock_ff_fire_03','Atmosphere/Magic/shock/mag_shock_ff_fire_04','Atmosphere/Magic/shock/mag_shock_ff_fire_05','Atmosphere/Magic/shock/mag_shock_ff_fire_06'}"
    },
    {
      "Snd2D:{'Atmosphere/Electro/Sparks/ambient_sparks_small_01_mono','Atmosphere/Electro/Sparks/ambient_sparks_small_02_mono'}"
    },
    {
      "Customfade:50,50,240,3,180"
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
    profile.WeaponUpg_ESL_ElectrizeDisc = self.ToggleUpgrade
    PlayerProfile:Save(Cfg.CurrentProfile, profile)
  end
  if ENTITY.IsDrawEnabled(self._Entity) then
    self.Client_OnTake(player.ClientID, player._Entity, self._Entity, "iUpg_ESL_ElectrizeDisc")
  else
    return true
  end
end

function iUpg_ESL_ElectrizeDisc:TakeFX(pe)
  local player = EntityToObject[pe]
  local t = Templates["IDriverElectro.CItem"]
  if player.Weapons[t.SlotIndex] then
    player.Weapons[t.SlotIndex]:WeaponRespect("upgrade")
  end
end

Network:RegisterMethod("iUpg_ESL_ElectrizeDisc.TakeFX", NCallOn.ServerAndAllClients, NMode.Reliable, "euu")

function iUpg_ESL_ElectrizeDisc:Tick(delta)
  self._angler = self._angler + delta * 1.5
  local q = Quaternion:New_FromEuler(0, self._angler, 0)
  ENTITY.SetRotationQ(self._Entity, q.W, q.X + 2, q.Y, q.Z)
end

function o:OnInitTemplate()
  self._Synchronize = self.Synchronize
  self.Synchronize = nil
end
