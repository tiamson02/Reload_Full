Hud = {
  _damageIndicator = {
    textures = {
      "HUD/damageindicator_4",
      "HUD/damageindicator_3",
      "HUD/damageindicator_2",
      "HUD/damageindicator_1",
      "HUD/damageindicator_0"
    },
    alpha_fade = {
      0,
      32,
      80,
      180,
      220
    },
    pos_x = 0,
    pos_y = 0,
    materials = {}
  },
  PickupConsole = {
    X = 20,
    Y = 140,
    Positions = 4,
    CoolDown = 5,
    _Items = 0,
    _Data = {},
    _YMod = 0
  },
  Enabled = true,
  DmgIndicatorStayTime = 3,
  _dmgIndicatorTime = 0,
  _dmgIndicatorX = 0,
  _dmgIndicatorY = 0,
  _dmgIndicatorAng = 0,
  _matDmgIndicator0 = -1,
  _matDmgIndicator1 = -1,
  _matDmgIndicator2 = -1,
  _matDmgIndicator3 = -1,
  DrawEyes = false,
  TickCount = 0,
  _matCrosshair = -1,
  _matGameOver = -1,
  _matHealth = -1,
  _matArmor = -1,
  _matArmorNormal = -1,
  _matArmorGreen = -1,
  _matArmorYellow = -1,
  _matArmorRed = -1,
  _matHealthAnim = {},
  _matArmorNormalAnim = {},
  _matArmorGreenAnim = {},
  _matArmorYellowAnim = {},
  _matArmorRedAnim = {},
  _matArmorBlue = -1,
  _matArmorblood = -1,
  _matDeath = -1,
  _matDeath_wide = -1,
  _matGoldIcon = -1,
  _matKeysToDisplayIcon = -1,
  _matStatScreen = -1,
  _matLevelStatScreen = -1,
  _matLevelStatScreen_Addon = -1,
  _matLevelStatScreen_PK_Other_Mods_Levels = -1,
  _matBlackBorder = -1,
  _matframe_top = -1,
  _matSkillBar = -1,
  _matSkill_blood_anim = {},
  _matSkill_electro_anim = {},
  _matSkill_blast_anim = {},
  _matSkill_stake_anim = {},
  _matSkill_fire_anim = {},
  _matSkill_ice_anim = {},
  _matSkill_dark_anim = {},
  _matHUDTop = -1,
  _matHUDLeft = -1,
  _matHUDRight = -1,
  _matMoney = -1,
  _matPentagram = -1,
  _matStar = -1,
  _matcatHead = -1,
  _matDMFHead = -1,
  _matLastPlayerHP = -1,
  _matDMFmode1 = -1,
  _matDMFmode2 = -1,
  _matDMFmode3 = -1,
  _matDMFmode4 = -1,
  _matBerserkMode = -1,
  _matBossFace = -1,
  _matBossAlastor = -1,
  _matBossGiant = -1,
  _matBossSwamp = -1,
  _matBossThor = -1,
  _matBossAlastor2 = -1,
  _matBossKerb1 = -1,
  _matBossKerb2 = -1,
  _matBossKerb3 = -1,
  _matBossSamael = -1,
  _matBossGuardian = -1,
  _matBossTank = -1,
  _matBossSpider = -1,
  _matCompassArrow = -1,
  _matCompassArrShadow = -1,
  _matCompassArrGlow = -1,
  _matCompassDown = -1,
  _matCompassDownOn = -1,
  _matCompassUp = -1,
  _matCompassUpOn = -1,
  _glowTime = 0,
  _glowDir = 0,
  _glowTrans = 0,
  _glowStart = 0,
  _glowTime2 = 0,
  _glowDir2 = 0,
  _glowTrans2 = 0,
  _glowStart2 = 0,
  showCompassArrow = true,
  r_closestEnemy = nil,
  _nearestCheckPoint = nil,
  _nearestIsCheckpoint = false,
  _lastTime = 0,
  _matDigits = {},
  _matDigitsRed = {},
  _lastCross = -1,
  CrossScale = 1,
  _matModifier = -1,
  _showSPStats = false,
  mpMsgColor = {
    255,
    255,
    255
  },
  mpMsgPosition = {0, 0},
  mpMsgFont = "courbd",
  mpMsgFontTex = "",
  mpMsgFontSize = 20,
  _matDemonCross = nil,
  _crosshairs = {
    "HUD/crosshair",
    "HUD/crossy/cross1",
    "HUD/crossy/cross2",
    "HUD/crossy/cross3",
    "HUD/crossy/cross4",
    "HUD/crossy/cross5",
    "HUD/crossy/cross6",
    "HUD/crossy/cross7",
    "HUD/crossy/cross8",
    "HUD/crossy/cross9",
    "HUD/crossy/cross91",
    "HUD/crossy/cross92",
    "HUD/crossy/cross93",
    "HUD/crossy/cross94",
    "HUD/crossy/cross95",
    "HUD/crossy/cross96",
    "HUD/crossy/cross97",
    "HUD/crossy/cross98",
    "HUD/crossy/cross99",
    "HUD/crossy/cross991",
    "HUD/crossy/cross992",
    "HUD/crossy/cross993",
    "HUD/crossy/cross994",
    "HUD/crossy/cross995",
    "HUD/crossy/cross996",
    "HUD/crossy/cross997",
    "HUD/crossy/cross998",
    "HUD/crossy/cross999",
    "HUD/crossy/cross9991",
    "HUD/crossy/cross9992",
    "HUD/crossy/cross9993",
    "HUD/crossy/cross9994"
  },
  _colors = {
    R3D.RGB(0, 0, 255)
  },
  _showCheckPointInfo = false,
  _showFPS = false,
  PlayerSelectedTarot = 0,
  PlayerUnlockTarot = 0,
  AllAchievements = 0,
  CompleteAchievements = 0,
  _showPacketLoss = false,
  _matPacketLoss = nil,
  _mpStatsDrawFunc = MPSTATS.Draw,
  _overlayMessage = "",
  _overlayMsgStart = 0,
  SplatsTexturesR = "HUD/Splats/splat_red_0",
  SplatsTexturesG = "HUD/Splats/splat_green_0",
  SplatsTexturesP = "HUD/Splats/splat_purple_0",
  SplatsCount = 6,
  matRenderSplats = {},
  PosSplats = {},
  SplatsTable = {},
  PreLoadSplat = false,
  SplatSlots = 1,
  MaxSplatsOnScreen = 8,
  DistanceActivate = 5,
  BloodFadeTime = 4
}

function Hud:LoadCustomHud(image, text)
  image = image or 1
  text = text or 1
  if image == 1 then
    self._matHUDTop = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/hud_top_hd", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matHUDLeft = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/hud_left", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matHUDRight = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/hud_right", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matCompassArrow = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/kompas/strzalka_kompas", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matCompassArrShadow = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/kompas/strzalka_kompas_cien", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matCompassArrGlow = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/kompas/strzalka_glow_next", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  elseif image == 2 then
    self._matHUDTop = MATERIAL.Create("HUD/Hud_multi/Huds/Alternate_hud/hud_top_hd", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matHUDLeft = MATERIAL.Create("HUD/Hud_multi/Huds/Alternate_hud/hud_left", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matHUDRight = MATERIAL.Create("HUD/Hud_multi/Huds/Alternate_hud/hud_right", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matCompassArrow = MATERIAL.Create("HUD/hud_multi/Huds/Alternate_hud/kompas/strzalka_kompas", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matCompassArrShadow = MATERIAL.Create("HUD/hud_multi/Huds/Alternate_hud/kompas/strzalka_kompas_cien", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._matCompassArrGlow = MATERIAL.Create("HUD/hud_multi/Huds/Alternate_hud/kompas/strzalka_glow_next", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  if text == 1 then
    for i = 0, 9 do
      self._matDigits[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/numbers/" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
      self._matDigitsRed[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Normal_hud/numbers/" .. i .. "_cz", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    end
  elseif text == 2 then
    for i = 0, 9 do
      self._matDigits[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Alternate_hud/numbers/" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
      self._matDigitsRed[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Alternate_hud/numbers/" .. i .. "_cz", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    end
  elseif text == 3 then
    for i = 0, 9 do
      self._matDigits[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Overdose_hud/numbers/" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
      self._matDigitsRed[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Overdose_hud/numbers/" .. i .. "_cz", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    end
  elseif text == 4 then
    for i = 0, 9 do
      self._matDigits[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Bonus_hud/numbers/" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
      self._matDigitsRed[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Bonus_hud/numbers/" .. i .. "_cz", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    end
  elseif text == 5 then
    for i = 0, 9 do
      self._matDigits[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Ghotic_hud/numbers/" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
      self._matDigitsRed[i + 1] = MATERIAL.Create("HUD/Hud_multi/Huds/Ghotic_hud/numbers/" .. i .. "_cz", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    end
  end
end

function Hud:LoadData()
  Hud:LoadCustomHud(1, 1)
  self._matLastPlayerHP = MATERIAL.Create("HUD/Hud_multi/Specials/LastPlayerHP", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBerserkMode = MATERIAL.Create("HUD/Hud_multi/Specials/icona_berserk", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcatHead = MATERIAL.Create("HUD/Hud_multi/Specials/Hud_cat_ico", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDMFHead = MATERIAL.Create("HUD/Hud_multi/Specials/MultiplayMode", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDMFmode1 = MATERIAL.Create("HUD/Hud_multi/Specials/MultiplayMode_n1", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDMFmode2 = MATERIAL.Create("HUD/Hud_multi/Specials/MultiplayMode_n2", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDMFmode3 = MATERIAL.Create("HUD/Hud_multi/Specials/MultiplayMode_n3", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDMFmode4 = MATERIAL.Create("HUD/Hud_multi/Specials/MultiplayMode_n4", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamepainkillerIcon = MATERIAL.Create("HUD/weapons/Weapon_names/Painkiller", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnameshotgunIcon = MATERIAL.Create("HUD/weapons/Weapon_names/ShotgunFZ", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamestakeIcon = MATERIAL.Create("HUD/weapons/Weapon_names/StakegunGR", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnameminigunRLIcon = MATERIAL.Create("HUD/weapons/Weapon_names/MinigunRL", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamedriverIcon = MATERIAL.Create("HUD/weapons/Weapon_names/DriverEL", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamerifleIcon = MATERIAL.Create("HUD/weapons/Weapon_names/Rifleflamethrower", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnameboltgunIcon = MATERIAL.Create("HUD/weapons/Weapon_names/Boltgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamehellgunIcon = MATERIAL.Create("HUD/weapons/Weapon_names/Hellgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamedevastatorIcon = MATERIAL.Create("HUD/weapons/Weapon_names/DevastatorRG", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnamecrossbowIcon = MATERIAL.Create("HUD/weapons/Weapon_names/Crossbow", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matnameVGIcon = MATERIAL.Create("HUD/weapons/Weapon_names/VampireRazor", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcurweaponIcon = MATERIAL.Create("HUD/weapons/Special/Ammo_cur_weapon", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._mat_shotgunupgrdicon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_upgr_shotgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matSawIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_upgr_Cogwheels", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matKgrUpgrIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_upgr_kgr", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._mat_boltgun_upgrd_icon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_upgr_boltgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._mat_rifle_upgrd_icon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_upgr_rifle", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matOpenIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/painkiller_open", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matCloseIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/painkiller_close", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matInfinity = MATERIAL.Create("HUD/weapons/Weapon_icons/infinity", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matshotgunIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_shotgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matFreezerIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_freezer", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matStakeIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_stake", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matGrenadeIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_rocket", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matMinigunIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_minigun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matRocketIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_rocket", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matshurikenIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_shuriken", TextureFlags.NoLOD)
  self._matElectroIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_electro", TextureFlags.NoLOD)
  self._matRifleIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_rifle", TextureFlags.NoLOD)
  self._matFlameIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_flamer", TextureFlags.NoLOD)
  self._matBoltIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_boltgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matHeaterIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_heaterbomb", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matPlasmaIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_Fantom_blade", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matNapalmIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_napalmgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDevastatorIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_Devastator", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matRailIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_railgun", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBoneIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_bones", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matPetrifyIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_petrify", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcannongunIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_cannonrifle", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matcannonballIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_cannonball", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArrowsIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_arrows", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matHeadsIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_heads", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matSkullIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_skulls", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDarkIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_Dark_energy", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matEctoIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_GreenGoo", TextureFlags.NoLOD)
  self._matBreatheIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_Ectoplasm", TextureFlags.NoLOD)
  self._matEggIcon = MATERIAL.Create("HUD/weapons/Weapon_icons/i_eggbombs", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDmgIndicator0 = MATERIAL.Create("HUD/kompas/strzalka_krew", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDmgIndicator1 = MATERIAL.Create("HUD/kompas/strzalka_krew1", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDmgIndicator2 = MATERIAL.Create("HUD/kompas/strzalka_krew2", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDmgIndicator3 = MATERIAL.Create("HUD/kompas/strzalka_krew3", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matHealth = MATERIAL.Create("HUD/hud_multi/Main/energia", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArmorNormal = MATERIAL.Create("HUD/Armor/armor", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArmorRed = MATERIAL.Create("HUD/Armor/armor_czerwony", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArmorGreen = MATERIAL.Create("HUD/Armor/armor_zielony", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArmorYellow = MATERIAL.Create("HUD/Armor/armor_zolty", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArmorBlue = MATERIAL.Create("HUD/Armor/armor_necro", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matArmorBlood = MATERIAL.Create("HUD/Armor/armor_vampire", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  for i = 0, 64 do
    self._matArmorNormalAnim[i + 1] = MATERIAL.Create("HUD/Animated/Armor/Normal/Normal_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 64 do
    self._matArmorGreenAnim[i + 1] = MATERIAL.Create("HUD/Animated/Armor/Copper/Copper_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 64 do
    self._matArmorYellowAnim[i + 1] = MATERIAL.Create("HUD/Animated/Armor/Silver/Silver_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 64 do
    self._matArmorRedAnim[i + 1] = MATERIAL.Create("HUD/Animated/Armor/Gold/Gold_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 55 do
    self._matHealthAnim[i + 1] = MATERIAL.Create("HUD/Animated/Health/Health_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i, v in self._damageIndicator.textures, nil do
    self._damageIndicator.materials[i] = MATERIAL.Create(v, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  self._matArmor = self._matArmorNormal
  if Cfg.Crosshair then
    if Cfg.Crosshair == 0 then
      Cfg.Crosshair = 1
    end
    self._matCrosshair = MATERIAL.Create(self._crosshairs[Cfg.Crosshair], TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._lastCross = self._crosshairs[Cfg.Crosshair]
  else
    self._matCrosshair = MATERIAL.Create("HUD/crosshair", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._lastCross = "HUD/crosshair"
  end
  self._matGameOver = MATERIAL.Create("HUD/gejm_ouwer", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDeath = MATERIAL.Create("Decals/death", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDeath_wide = MATERIAL.Create("Decals/death_wide", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matGoldIcon = MATERIAL.Create("HUD/hud_multi/Main/kasa", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matKeysToDisplayIcon = MATERIAL.Create("HUD/hud_multi/Main/Key", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matStatScreen = MATERIAL.Create("HUD/Hud_multi/Specials/Stats", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matLevelStatScreen = MATERIAL.Create("HUD/Hud_multi/Specials/Level_Stats", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matLevelStatScreen_Addon = MATERIAL.Create("HUD/Hud_multi/Specials/Level_Stats_Addon", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matLevelStatScreen_PK_Other_Mods_Levels = MATERIAL.Create("HUD/Hud_multi/Specials/Level_Stats_AltLevels", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBlackBorder = MATERIAL.Create("HUD/Hud_multi/Specials/BlackBorder", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matframe_top = MATERIAL.Create("HUD/Hud_multi/Specials/frame_top", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matSkillBar = MATERIAL.Create("HUD/Hud_multi/Specials/SkillBar/BulletTimeSkillBar", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  for i = 0, 20 do
    self._matSkill_blood_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Blood/BT_Blood_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 10 do
    self._matSkill_electro_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Electro/BT_Electro_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 39 do
    self._matSkill_blast_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Blast/BT_Blast_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 20 do
    self._matSkill_stake_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Stake/BT_Stake_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 50 do
    self._matSkill_fire_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Fire/BT_Fire_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 49 do
    self._matSkill_ice_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Ice/BT_Ice_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  for i = 0, 36 do
    self._matSkill_dark_anim[i + 1] = MATERIAL.Create("HUD/HUD_multi/Specials/SkillBar/BT_Dark/BT_Dark_" .. i, TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  end
  self._matMoney = MATERIAL.Create("HUD/hud_multi/Main/ikona_dusze_zlota", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matPentagram = MATERIAL.Create("HUD/hud_multi/Main/pentagram", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matStar = MATERIAL.Create("HUD/hud_multi/Main/gwiazdka", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossFace = MATERIAL.Create("HUD/kompas/icon_boss", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossAlastor = MATERIAL.Create("HUD/kompas/icon_alastor", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossAlastor2 = MATERIAL.Create("HUD/kompas/icon_alastor2", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossGiant = MATERIAL.Create("HUD/kompas/icon_giant", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossSwamp = MATERIAL.Create("HUD/kompas/icon_swamp", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossThor = MATERIAL.Create("HUD/kompas/icon_thor", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossSpider = MATERIAL.Create("HUD/kompas/icon_spider", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossKerb1 = MATERIAL.Create("HUD/kompas/icon_kerb1", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossKerb2 = MATERIAL.Create("HUD/kompas/icon_kerb2", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossKerb3 = MATERIAL.Create("HUD/kompas/icon_kerb3", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossGuardian = MATERIAL.Create("HUD/kompas/icon_guardian", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossTank = MATERIAL.Create("HUD/kompas/icon_tank", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matBossSamael = MATERIAL.Create("HUD/kompas/icon_sammael", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matCompassDown = MATERIAL.Create("HUD/kompas/wsk_dol_wyl", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matCompassDownOn = MATERIAL.Create("HUD/kompas/wsk_dol_wl", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matCompassUp = MATERIAL.Create("HUD/kompas/wsk_gora_wyl", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matCompassUpOn = MATERIAL.Create("HUD/kompas/wsk_gora_wl", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._arrowRot = 0
  self._matPacketLoss = MATERIAL.Create("HUD/packet_loss", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matDemonCross = MATERIAL.Create("HUD/crossy/crosshair_demon_morph", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  self._matModifier = MATERIAL.Create("HUD/modifier", TextureFlags.NoLOD + TextureFlags.NoMipMaps)
  CONSOLE.SetMPMsgColor(self.mpMsgColor[1], self.mpMsgColor[2], self.mpMsgColor[3])
  CONSOLE.SetMPMsgPosition(self.mpMsgPosition[1], self.mpMsgPosition[2])
  CONSOLE.SetMPMsgFont(self.mpMsgFont, self.mpMsgFontTex, self.mpMsgFontSize)
  self.CrossScale = Cfg.CrosshairSize
  HUD.SetTransparency(Cfg.HUDTransparency)
end

function Hud:Clear()
  self.r_closestEnemy = nil
  self._nearestCheckPoint = nil
  self._lastTime = 0
end

function Hud:Tick(delta)
  self.TickCount = self.TickCount + delta * 10
end

function Hud:GetTextFromValue(s)
  if type(s) == "string" then
    local text = GetVartible(s)
    if text ~= nil and type(text) ~= "table" then
      return text
    end
  end
  return s
end

function Hud:ConvertText(s)
  if not s then
    return ""
  end
  s = string.gsub(s, "%$(.-)%$", function(h)
    return self:GetTextFromValue(h)
  end)
  return s
end

function Hud:RenderSplats(delta, w, h, trans)
  local pfx = TextureFlags.NoLOD + TextureFlags.NoMipMaps
  for i = 1, table.getn(self.SplatsTable) do
    if self.SplatsTable[i].Time > 0 then
      self.SplatsTable[i].Time = self.SplatsTable[i].Time - delta
      self.SplatsTable[i].Trans = self.SplatsTable[i].Time / self.BloodFadeTime * 255
      self.PosSplats[i].DownCount = self.PosSplats[i].DownCount + delta * self.PosSplats[i].DownSpeed
      self:QuadTrans(MATERIAL.Create(self.SplatsTable[i].Mat, pfx), self.PosSplats[i].X, self.PosSplats[i].Y + self.PosSplats[i].DownCount, 1, false, self.SplatsTable[i].Trans)
    end
  end
end

function Hud:RandomizeSplats(color)
  local w, h = R3D.ScreenSize()
  for i = 1, self.MaxSplatsOnScreen do
    local mw, mh = MATERIAL.Size(self.matRenderSplats[i])
    local d = table.getn(self.SplatsTable)
    if not self.PreLoadSplat then
      for j = 1, 46 do
        self.SplatsTable[j] = {
          Mat = "",
          Trans = 0,
          Time = 0
        }
        self.PosSplats[j] = {
          X = 0,
          Y = 0,
          DownSpeed = 0,
          DownCount = 0
        }
      end
      self.PreLoadSplat = true
    end
    if color == 1 then
      textures = self.SplatsTexturesR
    end
    if color == 2 then
      textures = self.SplatsTexturesG
    end
    if color == 3 then
      textures = self.SplatsTexturesP
    end
    if self.PreLoadSplat == true then
      self.SplatsTable[self.SplatSlots].Mat = textures .. math.random(1, self.SplatsCount)
      self.SplatsTable[self.SplatSlots].Trans = 255
      self.SplatsTable[self.SplatSlots].Time = self.BloodFadeTime
      self.PosSplats[self.SplatSlots].X = math.random(0, w)
      self.PosSplats[self.SplatSlots].Y = math.random(0, h)
      self.PosSplats[self.SplatSlots].DownCount = 0
      self.PosSplats[self.SplatSlots].DownSpeed = math.random(3, 16)
    else
      self.SplatsTable[d + i].Mat = textures .. math.random(1, self.SplatsCount)
      self.SplatsTable[d + i].Trans = 255
      self.SplatsTable[d + i].Time = self.BloodFadeTime
      self.PosSplats[d + i].X = math.random(0, w)
      self.PosSplats[d + i].Y = math.random(0, h)
      self.PosSplats[d + i].DownCount = 0
      self.PosSplats[d + i].DownSpeed = math.random(3, 16)
    end
    self.SplatSlots = self.SplatSlots + 1
    if self.SplatSlots >= 46 - 6 then
      self.SplatsTable[40 - 1 + i] = {
        Mat = "",
        Trans = 0,
        Time = 0
      }
      self.PosSplats[40 - 1 + i] = {
        X = 0,
        Y = 0,
        DownSpeed = 0,
        DownCount = 0
      }
      self.SplatSlots = 1
      self.PreLoadSplat = true
    end
  end
end

function Hud:Render(delta)
  if CONSOLE.DemoIsPlaying() then
    self:DrawForDemo()
    return
  end
  local w, h = R3D.ScreenSize()
  local sizex, sizey = MATERIAL.Size(self._matHUDLeft)
  local trans = HUD.GetTransparency()
  HUD.SetFont("timesbd", 26)
  if self._showFPS or Cfg.ShowFPS and Game.GMode ~= GModes.SingleGame then
    local fps = string.format("FPS: %d", R3D.GetFPS())
    HUD.SetFont("timesbd", 26)
    HUD.PrintXY(w - HUD.GetTextWidth(fps) + 1, 1, fps, "timesbd", 15, 15, 15, 26)
    HUD.PrintXY(w - HUD.GetTextWidth(fps), 0, fps, "timesbd", 200, 200, 200, 26)
    if Game.GMode ~= GModes.SingleGame then
      local ploss = TXT.MPStats.PacketLoss .. ": " .. NET.GetClientPacketLoss(NET.GetClientID()) .. "%"
      HUD.PrintXY(w - HUD.GetTextWidth(ploss) + 1, HUD.GetTextHeight() + 1, ploss, "timesbd", 15, 15, 15, 26)
      HUD.PrintXY(w - HUD.GetTextWidth(ploss), HUD.GetTextHeight(), ploss, "timesbd", 200, 200, 200, 26)
    end
  end
  if Game and Game.GMode ~= GModes.SingleGame and (self._showtimer or Cfg.ShowTimer) and Game._TimeLimitOut then
    local tm = (MPCfg.TimeLimit * 60 - Game._TimeLimitOut) / 60
    if Cfg.ShowTimerCountUp == true then
      tm = Game._TimeLimitOut / 60
    end
    if 0 > Game._TimeLimitOut then
      tm = 0
    end
    local m = math.floor(tm)
    local s = math.floor((tm - m) * 60)
    local red = false
    if m <= 0 and Cfg.ShowTimerCountUp == false then
      red = true
    elseif m >= MPCfg.TimeLimit - 1 and Cfg.ShowTimerCountUp then
      red = true
    end
    local time = string.format(m .. ":" .. string.format("%02d", s))
    HUD.SetFont("timesbd", 26)
    if (self._showtimer or Cfg.ShowTimer) and Game.GMode ~= GModes.SingleGame then
      HUD.PrintXY(w - HUD.GetTextWidth(time) + 1, HUD.GetTextHeight() * 2 + 1, time, "timesbd", 15, 15, 15, 26)
      if red then
        HUD.PrintXY(w - HUD.GetTextWidth(time), HUD.GetTextHeight() * 2, time, "timesbd", 230, 0, 0, 26)
      else
        HUD.PrintXY(w - HUD.GetTextWidth(time), HUD.GetTextHeight() * 2, time, "timesbd", 200, 200, 200, 26)
      end
    elseif Game.GMode ~= GModes.SingleGame then
      HUD.PrintXY(w - HUD.GetTextWidth(time) + 1, 1, time, "timesbd", 15, 15, 15, 26)
      if red then
        HUD.PrintXY(w - HUD.GetTextWidth(time), 0, time, "timesbd", 230, 0, 0, 26)
      else
        HUD.PrintXY(w - HUD.GetTextWidth(time), 0, time, "timesbd", 200, 200, 200, 26)
      end
    end
  end
  if Game and MPCfg.GameState == GameStates.Counting and Game._countTimer and Game._countTimer > 0.99 then
    HUD.SetFont("timesbd", 26)
    local countdown = "Match begins in: " .. string.format("%02d", Game._countTimer)
    HUD.PrintXY((w - HUD.GetTextWidth(countdown)) / 2 + 1, 24 + 1, countdown, "timesbd", 15, 15, 15, 26)
    HUD.PrintXY((w - HUD.GetTextWidth(countdown)) / 2, 24, countdown, "timesbd", 200, 200, 200, 26)
  end
  if Game and 0 < Game._voteTimeLeft then
    local yesVotes = 0
    local noVotes = 0
    for i, o in Game.PlayerStats, nil do
      if o._vote and o.Spectator == 0 then
        if o._vote == 1 then
          yesVotes = yesVotes + 1
        elseif o._vote == 0 then
          noVotes = noVotes + 1
        end
      end
    end
    HUD.SetFont("timesbd", 26)
    local currentvote = "Vote(" .. string.format("%02d", Game._voteTimeLeft) .. "): '" .. Game._voteCmd .. " " .. Game._voteParams .. "'  yes(" .. yesVotes .. ") no(" .. noVotes .. ")"
    HUD.PrintXY((w - HUD.GetTextWidth(currentvote)) / 2, h / 6, currentvote, "timesbd", 200, 200, 200, 26)
  end
  if not self.Enabled then
    return
  end
  if Player then
    if not Player._died and Game.IsDemon then
      self:QuadRGBA(self._matDemonCross, w / 2, h / 2, self.CrossScale, true, 255, 255, 255, Cfg.CrosshairTrans / 100 * 96)
    end
    if Player.HasWeaponModifier then
      HUD.DrawQuad(self._matModifier, 0, 0, w, h)
    end
  end
  if Game.IsDemon and not Lucifer_001 then
    return
  end
  self:RenderSplats(delta, w, h, trans)
  if Player and Cfg.FlashBlood then
    self:RenderDamageIndicator(delta, w, h, trans)
  end
  self.PickupConsole:Draw(delta, w, h, trans)
  if Game.MultiplayDamage then
    local dmf = Game.DamageFactor
    Hud:QuadTrans(Hud._matDMFHead, w / 1.06, h / 1.3, 0.18, true, 210)
    if 2 <= dmf and dmf < 3 then
      Hud:QuadTrans(Hud._matDMFmode2, w / 1.06, h / 1.3, 0.18, true, 210)
    elseif 3 <= dmf and dmf < 4 then
      Hud:QuadTrans(Hud._matDMFmode3, w / 1.06, h / 1.3, 0.18, true, 210)
    elseif dmf == 4 then
      Hud:QuadTrans(Hud._matDMFmode4, w / 1.06, h / 1.3, 0.18, true, 210)
    elseif dmf < 2 then
      Hud:QuadTrans(Hud._matDMFmode1, w / 1.06, h / 1.3, 0.18, true, 210)
    end
    if 2 <= dmf and not self.Damsnd1 then
      Player:PickupFX("orange")
      PlaySound2D("Atmosphere/SW2_content/Add_damageFactor")
      self.Damsnd1 = true
    elseif 3 <= dmf and not self.Damsnd2 then
      Player:PickupFX("orange")
      PlaySound2D("Atmosphere/SW2_content/Add_damageFactor")
      self.Damsnd2 = true
    elseif dmf == 4 and not self.Damsnd3 then
      Player:PickupFX("orange")
      PlaySound2D("Atmosphere/SW2_content/Add_damageFactor")
      self.Damsnd3 = true
    end
  end
  if 2 < Game.Difficulty then
    Trader:DrawQuickMenu()
  end
  if Cfg.Crosshair and not Game.IsDemon and self._crosshairs[Cfg.Crosshair] ~= self._lastCross then
    MATERIAL.Release(self._matCrosshair)
    self._matCrosshair = MATERIAL.Create(self._crosshairs[Cfg.Crosshair], TextureFlags.NoLOD + TextureFlags.NoMipMaps)
    self._lastCross = self._crosshairs[Cfg.Crosshair]
  end
  self:RenderAchievements()
  local trans = HUD.GetTransparency()
  if Game.GMode == GModes.SingleGame then
    self:QuadTrans(self._matHUDTop, (512 - Cfg.HUDSize * 230) * w / 1024, 0, Cfg.HUDSize * 0.48, false, trans)
  end
  local sizex, sizey = MATERIAL.Size(self._matHUDLeft)
  self:QuadTrans(self._matHUDLeft, 0, (768 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false, trans)
  self:QuadTrans(self._matHUDRight, (1024 - Cfg.HUDSize * sizex) * w / 1024, (768 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false, trans)
  if Game.GMode == GModes.SingleGame then
    self:Quad(self._matPentagram, (512 - Cfg.HUDSize * 105) * w / 1024, Cfg.HUDSize * 14 * h / 768, Cfg.HUDSize, false)
    self:QuadTrans(self._matMoney, (512 + Cfg.HUDSize * 55) * w / 1024, Cfg.HUDSize * 4 * h / 768, Cfg.HUDSize, false)
  end
  local hltm = Game.currentTime / 60 / 1
  local hlfl = math.floor(hltm)
  local anfl = math.floor((hltm - hlfl) * 55)
  self:Quad(self._matHealthAnim[anfl + 1], Cfg.HUDSize * -5 * w / 1024, (768 + Cfg.HUDSize * 10 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 2.6, false)
  if 2 < Game.Difficulty then
    self:Quad(self._matGoldIcon, Cfg.HUDSize * 110 * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 1.15, false)
  end
  if Player then
    local x = Player.TotalKeysCount
    x = x or 0
    local dist = 25
    local startX = 1020
    local startY = 130 * Cfg.HUDSize
    for i = 1, x do
      Hud:QuadTransNoAspect(self._matKeysToDisplayIcon, w - startX * w / 1024, h - startY * h / 768 - 42 - (i - 1) * dist, 0.5 * Cfg.HUDSize, false, trans + 20)
    end
    if Cfg.HUDMod then
      self:RenderHUDMod()
    end
    if not Player._died and not Hud.NoCrosshair and not Trader._DrawQuickOptions and Game.Difficulty ~= 4 then
      self:QuadRGBA(self._matCrosshair, w / 2, h / 2, self.CrossScale, true, Cfg.CrosshairR, Cfg.CrosshairG, Cfg.CrosshairB, Cfg.CrosshairTrans / 100 * 255)
    end
    local armt = Game.currentTime / 60 / 2
    local mt = math.floor(armt)
    local sf = math.floor((armt - mt) * 64)
    if Player.ArmorType == 0 then
      self:Quad(self._matArmorNormalAnim[sf + 1], Cfg.HUDSize * 20 * w / 1024, (768 + Cfg.HUDSize * 60 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 2.6, false)
    elseif Player.ArmorType == 1 then
      self:Quad(self._matArmorGreenAnim[sf + 1], Cfg.HUDSize * 20 * w / 1024, (768 + Cfg.HUDSize * 60 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 2.6, false)
    elseif Player.ArmorType == 2 then
      self:Quad(self._matArmorYellowAnim[sf + 1], Cfg.HUDSize * 20 * w / 1024, (768 + Cfg.HUDSize * 60 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 2.6, false)
    elseif Player.ArmorType == 3 then
      self:Quad(self._matArmorRedAnim[sf + 1], Cfg.HUDSize * 20 * w / 1024, (768 + Cfg.HUDSize * 60 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 2.6, false)
    elseif Player.ArmorType == 4 then
      self:Quad(self._matArmorBlue, Cfg.HUDSize * 35 * w / 1024, (768 + Cfg.HUDSize * 70 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    elseif Player.ArmorType == 5 then
      self:Quad(self._matArmorBlood, Cfg.HUDSize * 35 * w / 1024, (768 + Cfg.HUDSize * 70 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    end
    if Player:GetCurWeapon() then
      Player:GetCurWeapon():DrawHUD(delta)
    end
    if Game.GMode == GModes.SingleGame then
      local altarmoney = Game.ShopMoneyFound
      if Game.Difficulty == 4 then
        altarmoney = Game.PlayerMoney
      end
      self:DrawDigitsText((512 - Cfg.HUDSize * 202) * w / 1024, Cfg.HUDSize * 14 * h / 768, string.format("%05d", Game.BodyCountTotal), 0.8 * Cfg.HUDSize)
      self:DrawDigitsText((512 + Cfg.HUDSize * 105) * w / 1024, Cfg.HUDSize * 14 * h / 768, string.format("%05d", Player.SoulsCount), 0.8 * Cfg.HUDSize, 5 - Game.Demon_HowManyCorpses)
      if 2 < Game.Difficulty then
        self:DrawDigitsText(Cfg.HUDSize * 135 * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, string.format("%01d", altarmoney), 0.5 * Cfg.HUDSize)
      end
      self:DrawDigitsText((512 + Cfg.HUDSize * 200) * w / 1024, Cfg.HUDSize * 8 * h / 768, string.format("%01d", Game.DemonMorphCount), 0.4 * Cfg.HUDSize)
      self:DrawDigitsText((512 + Cfg.HUDSize * -75) * w / 1024, Cfg.HUDSize * 8 * h / 768, string.format("%01d", Game.MaxKilledInDemonMode), 0.4 * Cfg.HUDSize)
    end
    local he = Player.Health
    if he < 1 and 0 < he then
      he = 1
    end
    if Player.HasPentagram then
      self:Quad(self._matInfinity, Cfg.HUDSize * 35 * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize, false)
    else
      self:DrawDigitsText(Cfg.HUDSize * 35 * w / 1024, (768 + Cfg.HUDSize * 20 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%01d", he), -4), 0.9 * Cfg.HUDSize, Player.HealthWarning)
    end
    if Game.EnableBerserkMode and math.floor(Player.Health) <= Player.HealthWarning then
      self:Quad(self._matBerserkMode, Cfg.HUDSize * 5 * w / 1024, (768 + Cfg.HUDSize * -40 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize / 3, false)
      HUD.PrintXY(Cfg.HUDSize * 50 * w / 1024, (768 + Cfg.HUDSize * -30 - Cfg.HUDSize * sizey) * h / 768, Game.MultiPlayHPCrit, "courbd", 230, 190, 120, 22)
    end
    local armor = Player.Armor
    if Player.FrozenArmor then
      armor = 0
    end
    self:DrawDigitsText(Cfg.HUDSize * 70 * w / 1024, (768 + Cfg.HUDSize * 70 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%01d", armor), -3), 0.9 * Cfg.HUDSize, Player.ArmorWarning)
  end
  if Game.GMode == GModes.SingleGame then
    local time = INP.GetTime()
    if 1 <= time - self._lastTime then
      self:UpdateCompass()
      self._lastTime = time
    end
    if self.showCompassArrow == true then
      self:RenderCompass()
    end
    if Game.MegaBossHealth and Game.MegaBossHealthMax then
      local size = Game.MegaBossHealth / Game.MegaBossHealthMax
      if Game._BossCompassIcon[1] == "Giant" then
        self:Quad(self._matBossGiant, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[2] == "Swamp" then
        self:Quad(self._matBossSwamp, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[3] == "TankFA" then
        self:Quad(self._matBossTank, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[4] == "Thor" then
        self:Quad(self._matBossThor, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[5] == "Alastor" then
        self:Quad(self._matBossAlastor, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[6] == "Spider" then
        self:Quad(self._matBossSpider, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[7] == "Alastorking" then
        self:Quad(self._matBossAlastor2, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[8] == "Kerberosface_1" then
        self:Quad(self._matBossKerb1, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[9] == "Kerberosface_2" then
        self:Quad(self._matBossKerb2, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[10] == "Kerberosface_3" then
        self:Quad(self._matBossKerb3, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[11] == "CurrentBoss" then
        self:Quad(self._matBossFace, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      elseif Game._BossCompassIcon[12] == "Samael" then
        self:Quad(self._matBossSamael, (512 - Cfg.HUDSize * 48) * w / 1024, Cfg.HUDSize * 10 * h / 768, Cfg.HUDSize, false)
      end
      if size < 0.01 and 0 < Game.MegaBossHealth then
        size = 0.01
      end
      HUD.DrawBossHealth(size * 100)
    else
      self:RenderUpDown()
    end
    if self._showSPStats and not Trader._DrawQuickOptions then
      self:RenderSPStats()
    end
    if self._showCheckPointInfo then
      local w, h = R3D.ScreenSize()
      Hud:QuadTrans(Hud._matframe_top, w / 2.1, h / 2.75, 1, true, 180)
      HUD.PrintXY(-1, 240 * h / 768, Languages.Texts[647], "timesbd", 230, 230, 230, 26)
      HUD.PrintXY(-1, 280 * h / 768, Languages.Texts[648] .. "...", "timesbd", 230, 230, 230, 26)
    end
    if self._overlayMessage ~= "" and self._overlayMsgStart == 0 then
      self._overlayMsgStart = INP.GetTime()
    end
    if self._overlayMessage ~= "" and 5 > INP.GetTime() - self._overlayMsgStart then
      local w, h = R3D.ScreenSize()
      HUD.SetFont("timesbd", 26)
      local tw = HUD.GetTextWidth(self._overlayMessage)
      local th = HUD.GetTextHeight(self._overlayMessage)
      HUD.DrawBorder((w - tw) / 2 * 1024 / w - 20, 198, tw * 1024 / w + 40, th * 768 / h + 40)
      HUD.PrintXY(-1, 220 * h / 768, self._overlayMessage, "timesbd", 200, 200, 200, 26)
    else
      self._overlayMessage = ""
      self._overlayMsgStart = 0
    end
  end
  if Game.Paused then
    local w, h = R3D.ScreenSize()
    HUD.DrawQuadRGBA(nil, 0, 0, w, h, 0, 0, 0, 90)
    Hud:QuadTrans(Hud._matframe_top, w / 2.1, h / 2.8, 0.7, true, 180)
    HUD.PrintXY(-1, 260 * h / 768, Languages.Texts[709], "timesbd", 230, 230, 230, 30)
  end
  if Game.IsDemon then
    return
  end
  if Tweak.PlayerMove.ShowSpeedmeter and Player and Player._Entity then
    local vx, vy, vz, vl = ENTITY.GetVelocity(Player._Entity)
    local hl = Dist2D(0, 0, vx, vz)
    HUD.DrawQuadRGBA(nil, w / 2 - 50, h - 17, 100, 13, 100, 100, 100)
    HUD.DrawQuadRGBA(nil, w / 2 - 50, h - 17, hl * 2, 13, 255, 0, 0)
    HUD.PrintXY(w / 2 - 10, h - 15, string.format("%.02f", hl))
  end
  if self._showPacketLoss and Game.GMode ~= GModes.SingleGame then
    local w, h = R3D.ScreenSize()
    local mw, mh = MATERIAL.Size(self._matPacketLoss)
    HUD.DrawQuad(self._matPacketLoss, w - (mw + 8) * w / 1024, 8 * h / 768, mw * w / 1024, mh * h / 768)
  end
end

function Hud:DrawForDemo()
  local w, h = R3D.ScreenSize()
  if self._showFPS or Cfg.ShowFPS and Game.GMode ~= GModes.SingleGame then
    local fps = string.format("FPS: %d", R3D.GetFPS())
    HUD.SetFont("timesbd", 26)
    HUD.PrintXY(w - HUD.GetTextWidth(fps) + 1, 1, fps, "timesbd", 15, 15, 15, 26)
    HUD.PrintXY(w - HUD.GetTextWidth(fps), 0, fps, "timesbd", 230, 200, 200, 26)
  end
end

function Hud:RenderDamageIndicator(delta, w, h, trans)
  if self._dmgIndicatorTime > 0 then
    self._dmgIndicatorTime = self._dmgIndicatorTime - delta
    local alfa = self._dmgIndicatorTime / self.DmgIndicatorStayTime * 255
    local nx = self._dmgIndicatorNX
    local nz = self._dmgIndicatorNZ
    local angH = math.atan2(Player.ForwardVector.X, Player.ForwardVector.Z)
    local angD = math.atan2(nx, nz)
    local xDmgOld = math.cos(angD + math.pi) * 100
    local yDmgOld = math.sin(angD + math.pi) * 100
    angD = -AngDist(angD, angH)
    angH = 0
    local xMultiDmg = math.cos(angD + math.pi / 2) * 100
    local yMultiDmg = math.sin(angD + math.pi / 2) * 100
    xDmg = xDmgOld * 0.3
    yDmg = yDmgOld * 0.3
    self._dmgIndicatorScale = 0.8
    if Cfg.Resolution == "1920X1080" then
      self._dmgIndicatorScale = 0.6
    end
    local angDOld = self._dmgIndicatorAngle
    if Hud._dmgIndicatorVer == 0 then
      self:QuadRotTrans(self._matDmgIndicator0, w / 2 + xDmg, h / 2 - yDmg, self._dmgIndicatorScale * w / 1024, angDOld - math.pi / 2, w / 2 + xDmg, h / 2 - yDmg, alfa)
    elseif Hud._dmgIndicatorVer == 1 then
      self:QuadRotTrans(self._matDmgIndicator1, w / 2 + xDmg, h / 2 - yDmg, self._dmgIndicatorScale * w / 1024, angDOld - math.pi / 2, w / 2 + xDmg, h / 2 - yDmg, alfa)
    elseif Hud._dmgIndicatorVer == 2 then
      self:QuadRotTrans(self._matDmgIndicator2, w / 2 + xDmg, h / 2 - yDmg, self._dmgIndicatorScale * w / 1024, angDOld - math.pi / 2, w / 2 + xDmg, h / 2 - yDmg, alfa)
    elseif Hud._dmgIndicatorVer == 3 then
      self:QuadRotTrans(self._matDmgIndicator3, w / 2 + xDmg, h / 2 - yDmg, self._dmgIndicatorScale * w / 1024, angDOld - math.pi / 2, w / 2 + xDmg, h / 2 - yDmg, alfa)
    end
    self:RenderMultiImage(w, h, alfa, self._damageIndicator, false, false, w / 2 + xMultiDmg, h / 2 - yMultiDmg, nil, nil, 1, angD, w / 2 + xMultiDmg, h / 2 - yMultiDmg)
  end
end

function Hud:RenderMultiImage(w, h, alpha, img_def, subpos_x, subpos_y, ox, oy, invx, invy, scale, angle, rotx, roty, noBlending)
  scale = scale or 1
  if alpha < 0 then
    return
  end
  if 255 < alpha then
    alpha = 255
  end
  local trans = HUD.GetTransparency()
  for i, v in img_def.materials, nil do
    local a = (alpha - img_def.alpha_fade[i]) / (255 - img_def.alpha_fade[i]) * 255
    if a < 0 then
      a = 0
    end
    if noBlending then
      if alpha > img_def.alpha_fade[i] then
        a = 255
      else
        a = 0
      end
    end
    local px = img_def.pos_x * w / 1024
    local py = img_def.pos_y * h / 768
    if ox then
      px = ox
    end
    if oy then
      py = oy
    end
    local sizex, sizey = MATERIAL.Size(v)
    if invx then
      px = (1024 - img_def.pos_x) * w / 1024
    end
    if invy then
      py = (768 - img_def.pos_y) * h / 768
    end
    if subpos_x then
      px = px - sizex
    end
    if subpos_y then
      py = py - sizey
    end
    if rotx and roty and angle then
      self:QuadRotTransNoAspect(v, px, py, scale, angle, rotx, roty, a * (trans / 255))
    else
      self:QuadTransNoAspect(v, px, py, scale, false, a * (trans / 255))
    end
  end
end

function Hud:DrawSingleStat(index, name, val, total, bonus, show_star)
  local w, h = R3D.ScreenSize()
  HUD.SetFont("timesbd", 26)
  local fh = HUD.GetTextHeight() + 8 * h / 768
  local sepPos = w / 2 + 50 * w / 1024
  local spos = 0
  local sepWidth = HUD.GetTextWidth(": ")
  local slashWidth = HUD.GetTextWidth("/")
  local numWidth = HUD.GetTextWidth("000")
  local minPos = sepPos + sepWidth
  local slashPos = minPos + numWidth
  local maxPos = slashPos + slashWidth
  local y = h / 2 - fh * 5 + index * fh
  local colorTxt = {
    250,
    250,
    250
  }
  local colorMin = {
    185,
    185,
    185
  }
  local colorMax = {
    240,
    240,
    240
  }
  spos = sepPos - HUD.GetTextWidth(name)
  HUD.PrintXY(spos, y, name .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  local star_pos = maxPos
  if val < 1000 then
    HUD.PrintXY(minPos, y, string.format("%03d", val), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
    HUD.PrintXY(slashPos, y, "/", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
    HUD.PrintXY(maxPos, y, string.format("%03d", total), "timesbd", colorMax[1], colorMax[2], colorMax[3], 26)
    if bonus and 0 < bonus then
      HUD.PrintXY(maxPos + HUD.GetTextWidth(string.format("%03d", total)), y, string.format("+%d", bonus), "BREME_16", 150, 150, 150, 20)
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d+%d", total, bonus))
    else
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d", total))
    end
  else
    local len = HUD.GetTextWidth(string.format("%d", val))
    local diff = len - HUD.GetTextWidth("000")
    HUD.PrintXY(minPos, y, string.format("%03d", val), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
    HUD.PrintXY(slashPos + diff, y, "/", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
    HUD.PrintXY(maxPos + diff, y, string.format("%03d", total), "timesbd", colorMax[1], colorMax[2], colorMax[3], 26)
    if bonus and 0 < bonus then
      HUD.PrintXY(maxPos + diff + HUD.GetTextWidth(string.format("%03d", total)), y, string.format("+%d", bonus), "timesbd", 150, 150, 150, 18)
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d+%d", total, bonus))
    else
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d", total))
    end
  end
  if show_star and total <= val then
    self:Quad(self._matStar, star_pos, y + HUD.GetTextHeight() / 2 - 18 * h / 768, 1)
  end
end

function Hud:RenderSPStats()
  local colorTxt = {
    250,
    250,
    250
  }
  local colorDif = {
    245,
    160,
    90
  }
  local colorMin = {
    185,
    185,
    185
  }
  local colorMax = {
    240,
    240,
    240
  }
  local w, h = R3D.ScreenSize()
  if Game.AddOn then
    Hud:QuadTrans(Hud._matLevelStatScreen_Addon, w / 2, h / 2, 0.7, true, 200)
  elseif Game.PK_Other_Mods_Levels then
    Hud:QuadTrans(Hud._matLevelStatScreen_PK_Other_Mods_Levels, w / 2, h / 2, 0.7, true, 200)
  else
    Hud:QuadTrans(Hud._matLevelStatScreen, w / 2, h / 2, 0.7, true, 180)
  end
  HUD.SetFont("timesbd", 26)
  local fh = HUD.GetTextHeight() + 8 * h / 768
  HUD.PrintXY(-1, h / 2.1 - fh * 7, TXT.SPStats.YourScore, "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  local min = math.abs(Game.LevelTime / 60)
  local sec = math.mod(Game.LevelTime, 60)
  local sepPos = w / 2 + 50 * w / 1024
  local spos = 0
  local sepWidth = HUD.GetTextWidth(": ")
  local slashWidth = HUD.GetTextWidth("/")
  local numWidth = HUD.GetTextWidth("000")
  local minPos = sepPos + sepWidth
  local slashPos = minPos + numWidth
  local maxPos = slashPos + slashWidth
  local likeweapon = Game:GetMostUsedWeapon()
  spos = sepPos - HUD.GetTextWidth(TXT.SPStats.GameplayTime)
  HUD.PrintXY(spos, h / 2.2 - fh * 5, TXT.SPStats.GameplayTime .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  if min < 60 then
    HUD.PrintXY(minPos, h / 2.2 - fh * 5, string.format("%02d", min) .. ":" .. string.format("%02d", sec), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
  else
    local hour = math.floor(min / 60)
    min = min - hour * 60
    HUD.PrintXY(minPos, h / 2.2 - fh * 5, string.format("%02d", hour) .. ":" .. string.format("%02d", min) .. ":" .. string.format("%02d", sec), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
  end
  local diff = {
    TXT.Menu.Daydream,
    TXT.Menu.Insomnia,
    TXT.Menu.Nightmare,
    TXT.Menu.Trauma,
    TXT.Menu.Painkiller
  }
  spos = sepPos - HUD.GetTextWidth(TXT.SPStats.Difficulty)
  HUD.PrintXY(spos, h / 2.2 - fh * 4, TXT.SPStats.Difficulty .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  HUD.PrintXY(minPos, h / 2.2 - fh * 4, diff[Game.Difficulty + 1], "timesbd", colorDif[1], colorDif[2], colorDif[3], 26)
  if not Player then
    return
  end
  self:DrawSingleStat(1, TXT.SPStats.MonstersKilled, Game.BodyCountTotal, Game.TotalActors)
  self:DrawSingleStat(2, TXT.SPStats.SoulsCollected, Player.TotalSoulsCount, Game.TotalSouls)
  self:DrawSingleStat(3, TXT.SPStats.GoldFound, Game.PlayerMoneyFound - Player.BonusItems, Game.TotalMoney, Player.BonusItems)
  HUD.DrawQuadRGBA(nil, 300 * w / 1024, h / 2.21 - 5 * h / 768, 440 * w / 1024, 1, 230, 230, 230, 255)
  self:DrawSingleStat(4, TXT.SPStats.ArmorFound, Player.ArmorFound, Game.TotalArmor, nil, true)
  self:DrawSingleStat(5, TXT.SPStats.HolyItemsFound, Player.HolyItems, Game.TotalHolyItems, nil, true)
  self:DrawSingleStat(6, TXT.SPStats.AmmoFound, Game.PlayerAmmoFound, Game.TotalAmmo, nil, true)
  self:DrawSingleStat(7, TXT.SPStats.ObjectsDestroyed, Game.PlayerDestroyedItems, Game.TotalDestroyed, nil, true)
  self:DrawSingleStat(8, TXT.SPStats.SecretsFound, Player.SecretsFound, Game.TotalSecrets, nil, true)
  HUD.PrintXY(-1, h / 2.36 + fh * 6 - 8 * w / 768, TXT.SPStats.FavoriteWeapon .. ": " .. likeweapon, "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  HUD.PrintXY(-1, h / 2 + fh * 6 - 8 * w / 768, TXT.SPStats.CardCondition .. ":", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  HUD.PrintXY(-1, h / 2 + fh * 7 - 8 * w / 768, Lev._CardTask, "timesbd", colorMax[1], colorMax[2], colorMax[3], 26)
  local cardStatus = Lev:GetCardStatus()
  local cardText = TXT.SPStats.Locked
  if cardStatus == 0 then
    cardText = TXT.SPStats.Failed
    colorMin = {
      220,
      15,
      15
    }
  elseif cardStatus == 1 then
    cardText = TXT.SPStats.Unlocked
    colorMin = {
      235,
      105,
      35
    }
  end
  if Game.Difficulty == 0 or Lev._Name == "C6L0_PCFHQ" then
    cardText = TXT.SPStats.NA
  end
  local statLen = HUD.GetTextWidth(TXT.SPStats.Status .. ": " .. cardText)
  HUD.PrintXY(w / 2 - statLen / 2, h / 2 + fh * 8 - 8 * w / 768, TXT.SPStats.Status .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  HUD.PrintXY(w / 2 + statLen / 2 - HUD.GetTextWidth(cardText), h / 2 + fh * 8 - 8 * w / 768, cardText, "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
  if Lev._Name == "C5L2_City_On_Water" then
    Hud:QuadTrans(Hud._matcatHead, w / 1.06, h / 4, 0.18, true, 210)
    HUD.PrintXY(985 * w / 1024, 177 * h / 768, string.format("%01d", Player.USPFound), "timesbd", 230, 230, 230, 30)
  elseif Lev._Name == "C1L5_Graveyard" then
    Hud:QuadTrans(Hud._matPentagram, w / 1.07, h / 4.05, 1, true, 210)
    HUD.PrintXY(975 * w / 1024, 177 * h / 768, string.format("%01d", Game.NrOfGib), "timesbd", 230, 230, 230, 30)
  end
  if Editor.Enabled then
    HUD.PrintXY(905 * w / 1024, 650 * h / 768, string.format(tostring(os.date("%H:%M:%S"))), "timesbd", 230, 230, 230, 30)
  end
  if Cfg.BulletTimeDeath and 0 < Game.Difficulty then
    HUD.PrintXY(75 * w / 1024, 135 * h / 768, string.format("%01d", Game.NrOfCombo), "timesbd", 230, 230, 230, 30)
    Hud:QuadTrans(Hud._matSkillBar, w / 30, h / 1.9, 0.28, true, 235)
    if Player.EnabledArtifacts[1] then
      local btb = Game.currentTime / 60 / 1
      local bm1 = math.floor(btb)
      local bs1 = math.floor((btb - bm1) * 20)
      Hud:QuadTrans(Hud._matSkill_blood_anim[bs1 + 1], w / 30, h / 4, 0.33, true, 210)
    end
    if Player.EnabledArtifacts[2] then
      local bte = Game.currentTime / 60 / 0.55
      local bm2 = math.floor(bte)
      local bs2 = math.floor((bte - bm2) * 10)
      Hud:QuadTrans(Hud._matSkill_electro_anim[bs2 + 1], w / 30, h / 3, 0.33, true, 210)
    end
    if Player.EnabledArtifacts[3] then
      local btbl = Game.currentTime / 60 / 1.2
      local bm3 = math.floor(btbl)
      local bs3 = math.floor((btbl - bm3) * 40)
      Hud:QuadTrans(Hud._matSkill_blast_anim[bs3 + 1], w / 30, h / 2.3, 0.33, true, 210)
    end
    if Player.EnabledArtifacts[4] then
      local bts = Game.currentTime / 60 / 1
      local bm4 = math.floor(bts)
      local bs4 = math.floor((bts - bm4) * 20)
      Hud:QuadTrans(Hud._matSkill_stake_anim[bs4 + 1], w / 29, h / 1.975, 0.33, true, 210)
    end
    if Player.EnabledArtifacts[5] then
      local btf = Game.currentTime / 60 / 1
      local bm5 = math.floor(btf)
      local bs5 = math.floor((btf - bm5) * 50)
      Hud:QuadTrans(Hud._matSkill_fire_anim[bs5 + 1], w / 30, h / 1.64, 0.6, true, 210)
    end
    if Player.EnabledArtifacts[6] then
      local bti = Game.currentTime / 60 / 1.45
      local bm6 = math.floor(bti)
      local bs6 = math.floor((bti - bm6) * 49)
      Hud:QuadTrans(Hud._matSkill_ice_anim[bs6 + 1], w / 30, h / 1.43, 0.33, true, 210)
    end
    if Player.EnabledArtifacts[7] then
      local btd = Game.currentTime / 60 / 2
      local bm7 = math.floor(btd)
      local bs7 = math.floor((btd - bm7) * 36)
      Hud:QuadTrans(Hud._matSkill_dark_anim[bs7 + 1], w / 30, h / 1.28, 0.35, true, 210)
    end
  end
end

function Hud:DrawSingleStat2(index, name, val, total, bonus, show_star, diff)
  local w, h = R3D.ScreenSize()
  HUD.SetFont("timesbd", 26)
  local fh = HUD.GetTextHeight() + 8 * h / 768
  local sepPos = w / 2 - 80 * w / 1024
  local spos = 0
  local sepWidth = HUD.GetTextWidth(": ")
  local slashWidth = HUD.GetTextWidth("/")
  local numWidth = HUD.GetTextWidth("000")
  local minPos = sepPos + sepWidth
  local slashPos = minPos + numWidth
  local maxPos = slashPos + slashWidth
  local y = h / 2 - fh * 5 + index * fh
  local colorTxt = {
    240,
    240,
    240
  }
  local colorMin = {
    185,
    185,
    185
  }
  local colorMax = {
    235,
    235,
    235
  }
  spos = sepPos - HUD.GetTextWidth(name)
  HUD.PrintXY(spos, y, name .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  local star_pos = maxPos
  if val < 1000 then
    HUD.PrintXY(minPos, y, string.format("%03d", val), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
    HUD.PrintXY(slashPos, y, "/", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
    HUD.PrintXY(maxPos, y, string.format("%03d", total), "timesbd", colorMax[1], colorMax[2], colorMax[3], 26)
    if bonus and 0 < bonus then
      HUD.PrintXY(maxPos + HUD.GetTextWidth(string.format("%03d", total)), y, string.format("+%d", bonus), "BREME_16", 150, 150, 150, 20)
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d+%d", total, bonus))
    else
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d", total))
    end
  else
    local len = HUD.GetTextWidth(string.format("%d", val))
    local diff = len - HUD.GetTextWidth("000")
    HUD.PrintXY(minPos, y, string.format("%03d", val), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
    HUD.PrintXY(slashPos + diff, y, "/", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
    HUD.PrintXY(maxPos + diff, y, string.format("%03d", total), "timesbd", colorMax[1], colorMax[2], colorMax[3], 26)
    if bonus and 0 < bonus then
      HUD.PrintXY(maxPos + diff + HUD.GetTextWidth(string.format("%03d", total)), y, string.format("+%d", bonus), "timesbd", 150, 150, 150, 18)
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d+%d", total, bonus))
    else
      star_pos = maxPos + HUD.GetTextWidth(string.format("%03d", total))
    end
  end
  if show_star and total <= val then
    self:Quad(self._matStar, star_pos, y + HUD.GetTextHeight() / 2 - 18 * h / 768, 1)
  end
  if diff then
    HUD.PrintXY(maxPos + HUD.GetTextWidth("000000000"), y, string.format("(%s)", diff), "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  end
end

function Hud_RenderLevelStats()
  if not Game then
    return
  end
  local name = PMENU.MapGetCurrLevelName()
  Game:MakeEmptyLevelStats(name)
  local stats = Game.LevelsStats[name]
  if not stats then
    return
  end
  local colorTxt = {
    240,
    240,
    240
  }
  local colorMin = {
    185,
    185,
    185
  }
  local colorMax = {
    235,
    235,
    235
  }
  local w, h = R3D.ScreenSize()
  Hud:QuadTrans(Hud._matStatScreen, w / 2, h / 2, 0.7, true, 180)
  HUD.SetFont("timesbd", 26)
  local fh = HUD.GetTextHeight() + 8 * h / 768
  HUD.PrintXY(-1, h / 2 - fh * 7, TXT.SPStats.BestScore, "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  local min = math.abs(stats.GameplayTime / 60)
  local sec = math.mod(stats.GameplayTime, 60)
  local sepPos = w / 2 - 80 * w / 1024
  local spos = 0
  local sepWidth = HUD.GetTextWidth(": ")
  local slashWidth = HUD.GetTextWidth("/")
  local numWidth = HUD.GetTextWidth("000")
  local minPos = sepPos + sepWidth
  local slashPos = minPos + numWidth
  local maxPos = slashPos + slashWidth
  local diff = {
    TXT.Menu.Daydream,
    TXT.Menu.Insomnia,
    TXT.Menu.Nightmare,
    TXT.Menu.Trauma,
    TXT.Menu.Painkiller
  }
  spos = sepPos - HUD.GetTextWidth(TXT.SPStats.GameplayTime)
  HUD.PrintXY(spos, h / 2 - fh * 5, TXT.SPStats.GameplayTime .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  if min < 60 then
    HUD.PrintXY(minPos, h / 2 - fh * 5, string.format("%02d", min) .. ":" .. string.format("%02d", sec), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
  else
    local hour = math.floor(min / 60)
    min = min - hour * 60
    HUD.PrintXY(minPos, h / 2 - fh * 5, string.format("%02d", hour) .. ":" .. string.format("%02d", min) .. ":" .. string.format("%02d", sec), "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
  end
  if diff[stats.TimeDiff + 1] then
    HUD.PrintXY(maxPos + HUD.GetTextWidth("000000000"), h / 2 - fh * 5, string.format("(%s)", diff[stats.TimeDiff + 1]), "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  end
  if Game.Difficulty == 4 and Game.LastPlayerHP ~= nill then
    Hud:QuadTrans(Hud._matLastPlayerHP, 865 * w / 1024, 360 * h / 768, 0.18, true, 210)
    HUD.PrintXY(840 * w / 1024, 395 * h / 768, string.format("%03d", Game.LastPlayerHP), "timesbd", 230, 30, 30, 30)
    HUD.DrawQuadRGBA(nil, 830 * w / 1024, h / 2 + 66 * h / 768 - fh / 2, 70 * w / 1024, 1, 200, 200, 200, 255)
  end
  local show_stars = true
  if stats.GameplayTime == 0 then
    show_stars = false
  end
  Hud:DrawSingleStat2(1, TXT.SPStats.MonstersKilled, stats.MonstersKilled, stats.TotalMonsters, nil, false, diff[stats.MonstersDiff + 1])
  Hud:DrawSingleStat2(2, TXT.SPStats.SoulsCollected, stats.SoulsCollected, stats.TotalSouls, nil, false, diff[stats.SoulsDiff + 1])
  Hud:DrawSingleStat2(3, TXT.SPStats.GoldFound, stats.GoldFound, stats.TotalGold, stats.BonusItems, false, diff[stats.GoldDiff + 1])
  HUD.DrawQuadRGBA(nil, 300 * w / 1024, h / 2 - 5 * h / 768 - fh / 2, 440 * w / 1024, 1, 200, 200, 200, 255)
  Hud:DrawSingleStat2(5, TXT.SPStats.ArmorFound, stats.ArmorsFound, stats.TotalArmors, nil, show_stars, diff[stats.ArmorsDiff + 1])
  Hud:DrawSingleStat2(6, TXT.SPStats.HolyItemsFound, stats.HolyItemsFound, stats.TotalHolyItems, nil, show_stars, diff[stats.HolyDiff + 1])
  Hud:DrawSingleStat2(7, TXT.SPStats.AmmoFound, stats.AmmoFound, stats.TotalAmmo, nil, show_stars, diff[stats.AmmoDiff + 1])
  Hud:DrawSingleStat2(8, TXT.SPStats.ObjectsDestroyed, stats.ObjectsDestroyed, stats.TotalObjects, nil, show_stars, diff[stats.ObjectsDiff + 1])
  Hud:DrawSingleStat2(9, TXT.SPStats.SecretsFound, stats.SecretsFound, stats.TotalSecrets, nil, show_stars, diff[stats.SecretsDiff + 1])
  HUD.PrintXY(-1, h / 2 + fh * 6 - 8 * w / 768, TXT.SPStats.CardCondition .. ":", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  HUD.PrintXY(-1, h / 2 + fh * 7 - 8 * w / 768, PMENU.MapGetCurrLevelCardCondition(), "timesbd", colorMax[1], colorMax[2], colorMax[3], 26)
  local cardStatus = Game.CardsAvailable[PMENU.MapGetCurrLevelCardIndex()]
  local cardText = TXT.SPStats.Locked
  if cardStatus == true then
    cardText = TXT.SPStats.Unlocked
    colorMin = {
      235,
      105,
      35
    }
  end
  local statLen = HUD.GetTextWidth(TXT.SPStats.Status .. ": " .. cardText)
  HUD.PrintXY(w / 2 - statLen / 2, h / 2 + fh * 8 - 8 * w / 768, TXT.SPStats.Status .. ": ", "timesbd", colorTxt[1], colorTxt[2], colorTxt[3], 26)
  HUD.PrintXY(w / 2 + statLen / 2 - HUD.GetTextWidth(cardText), h / 2 + fh * 8 - 8 * w / 768, cardText, "timesbd", colorMin[1], colorMin[2], colorMin[3], 26)
end

function Hud:RenderCompass()
  if not Player then
    return
  end
  local check = false
  self.upDown = 0
  local vert = 0
  if self.r_closestEnemy then
    local tx = self.r_closestEnemy._groundx - Player._groundx
    local tz = self.r_closestEnemy._groundz - Player._groundz
    local angle = math.atan2(tx, tz)
    self._arrowRot = AngDist(Player.angle, angle)
    vert = self.r_closestEnemy._groundy - Player._groundy
  elseif self._nearestCheckPoint then
    local tx = self._nearestCheckPoint.Pos.X - Player._groundx
    local tz = self._nearestCheckPoint.Pos.Z - Player._groundz
    local angle = math.atan2(tx, tz)
    self._arrowRot = AngDist(Player.angle, angle)
    vert = self._nearestCheckPoint.Pos.Y - Player._groundy
    check = true
  else
    self._arrowRot = 0
  end
  if vert < -2 then
    self.upDown = 1
  elseif 2 < vert then
    self.upDown = 2
  else
    self.upDown = 0
  end
  local time = INP.GetTime()
  if check and self._nearestIsCheckpoint then
    if 0 >= self._glowTrans and time - self._glowStart > 1.5 then
      local dist = Dist3D(self._nearestCheckPoint.Pos.X, self._nearestCheckPoint.Pos.Y, self._nearestCheckPoint.Pos.Z, Player._groundx, Player._groundy, Player._groundz)
      local vol = 120 - 4 * dist
      if 0 < vol then
        if 100 < vol then
          vol = 100
        end
        PlaySound2D("specials/pickup_health_minisphere", vol, true, false)
      end
      self._glowDir = 1
      self._glowTrans = 0
    end
    if self._glowTrans >= 255 then
      self._glowDir = -1
      self._glowTrans = 255
      self._glowStart = time
    end
    if time - self._glowTime > 0.001 then
      if self._glowDir == 1 then
        self._glowTrans = self._glowTrans + self._glowDir * 18
      else
        self._glowTrans = self._glowTrans + self._glowDir * 6
      end
      if 0 >= self._glowTrans then
        self._glowTrans = 0
      end
      if self._glowTrans >= 255 then
        self._glowTrans = 255
      end
      self._glowTime = time
    end
  else
    self._glowTrans = 0
  end
  if self._glowTrans2 <= Tweak.HUD.CompassUpDownStrength then
    self._glowDir2 = 1
    self._glowTrans2 = Tweak.HUD.CompassUpDownStrength
  end
  if 255 <= self._glowTrans2 then
    self._glowDir2 = -1
    self._glowTrans2 = 255
    self._glowStart2 = time
  end
  if 0.001 < time - self._glowTime2 then
    self._glowTrans2 = self._glowTrans2 + self._glowDir2 * Tweak.HUD.CompassUpDownSpeed * (time - self._glowTime2)
    if self._glowTrans2 <= Tweak.HUD.CompassUpDownStrength then
      self._glowTrans2 = Tweak.HUD.CompassUpDownStrength
    end
    if 255 <= self._glowTrans2 then
      self._glowTrans2 = 255
    end
    self._glowTime2 = time
  end
  local w, h = R3D.ScreenSize()
  if not check then
    self:QuadRot(self._matCompassArrShadow, 500 * w / 1024, Cfg.HUDSize * 62 * h / 768, Cfg.HUDSize, self._arrowRot, 516 * w / 1024, Cfg.HUDSize * 58 * h / 768)
    self:QuadRot(self._matCompassArrow, 495 * w / 1024, Cfg.HUDSize * 58 * h / 768, Cfg.HUDSize, self._arrowRot, 511 * w / 1024, Cfg.HUDSize * 54 * h / 768)
  else
    self:QuadRot(self._matCompassArrShadow, 500 * w / 1024, Cfg.HUDSize * 62 * h / 768, Cfg.HUDSize, self._arrowRot, 516 * w / 1024, Cfg.HUDSize * 58 * h / 768)
    self:QuadRot(self._matCompassArrow, 495 * w / 1024, Cfg.HUDSize * 58 * h / 768, Cfg.HUDSize, self._arrowRot, 511 * w / 1024, Cfg.HUDSize * 54 * h / 768)
    self:QuadRotTrans(self._matCompassArrGlow, 495 * w / 1024, Cfg.HUDSize * 58 * h / 768, Cfg.HUDSize, self._arrowRot, 511 * w / 1024, Cfg.HUDSize * 54 * h / 768, self._glowTrans)
  end
end

function Hud:RenderUpDown()
  local w, h = R3D.ScreenSize()
  local trans = HUD.GetTransparency()
  if self.upDown == 0 then
    self:QuadTrans(self._matCompassUp, (512 - 17 * Cfg.HUDSize) * w / 1024, 0, Cfg.HUDSize, false, trans)
    self:QuadTrans(self._matCompassDown, (512 - 17 * Cfg.HUDSize) * w / 1024, 87 * Cfg.HUDSize * h / 768, Cfg.HUDSize, false, trans)
  elseif self.upDown == 1 then
    self:QuadTrans(self._matCompassUp, (512 - 17 * Cfg.HUDSize) * w / 1024, 0, Cfg.HUDSize, false, trans)
    self:QuadTrans(self._matCompassDownOn, (512 - 17 * Cfg.HUDSize) * w / 1024, 87 * Cfg.HUDSize * h / 768, Cfg.HUDSize, false, self._glowTrans2)
  elseif self.upDown == 2 then
    self:QuadTrans(self._matCompassUpOn, (512 - 17 * Cfg.HUDSize) * w / 1024, 0, Cfg.HUDSize, false, self._glowTrans2)
    self:QuadTrans(self._matCompassDown, (512 - 17 * Cfg.HUDSize) * w / 1024, 87 * Cfg.HUDSize * h / 768, Cfg.HUDSize, false, trans)
  end
end

function Hud:UpdateCompass()
  self.r_closestEnemy = GetNearestLiveActor()
  if self.r_closestEnemy then
    for i, v in GObjects.CheckPoints, nil do
      if v.Frozen == false and v.BaseObj == "CheckPoint.CItem" then
        GObjects:ToKill(v)
      end
    end
  end
  self._nearestIsCheckpoint = false
  self._nearestCheckPoint, self._nearestIsCheckpoint = GetNearestCheckPoint()
end

function Hud:QuadSlice(mat, mw, mh, x, y, u1, v1, u2, v2)
  if 0 < u1 then
    mw = mw * (1 - u1)
  end
  if 0 < v1 then
    mh = mh * (1 - v1)
  end
  if 0 < u2 then
    mw = mw * u2
  end
  if 0 < v2 then
    mh = mh * v2
  end
  HUD.DrawQuad(mat, x, y, mw, mh, color, u1, v1, u2, v2)
end

function Hud:Quad(mat, x, y, size, center)
  local mw, mh = MATERIAL.Size(mat)
  if mw == -1 then
    Game:Print("Hud:Quad - material: " .. mat .. " not found!")
    return
  end
  local w, h = R3D.ScreenSize()
  mw = mw * size * w / 1024
  mh = mh * size * h / 768
  if center then
    x = x - mw / 2
    y = y - mh / 2
  end
  HUD.DrawQuad(mat, x, y, mw, mh)
end

function Hud:QuadTrans(mat, x, y, size, center, trans)
  local mw, mh = MATERIAL.Size(mat)
  local w, h = R3D.ScreenSize()
  mw = mw * size * w / 1024
  mh = mh * size * h / 768
  if center then
    x = x - mw / 2
    y = y - mh / 2
  end
  HUD.DrawQuadRGBA(mat, x, y, mw, mh, 255, 255, 255, trans)
end

function Hud:QuadRGBA(mat, x, y, size, center, r, g, b, a)
  local mw, mh = MATERIAL.Size(mat)
  local w, h = R3D.ScreenSize()
  mw = mw * size * w / 1024
  mh = mh * size * h / 768
  if center then
    x = x - mw / 2
    y = y - mh / 2
  end
  HUD.DrawQuadRGBA(mat, x, y, mw, mh, r, g, b, a)
end

function Hud:QuadRot(mat, x, y, size, angle, rotx, roty)
  local mw, mh = MATERIAL.Size(mat)
  local w, h = R3D.ScreenSize()
  mw = mw * size * w / 1024
  mh = mh * size * h / 768
  HUD.DrawQuadRotated(mat, x, y, mw, mh, angle, rotx, roty)
end

function Hud:QuadRotTrans(mat, x, y, size, angle, rotx, roty, trans)
  local mw, mh = MATERIAL.Size(mat)
  local w, h = R3D.ScreenSize()
  mw = mw * size * w / 1024
  mh = mh * size * h / 768
  HUD.DrawQuadRotated(mat, x, y, mw, mh, angle, rotx, roty, 255, 255, 255, trans)
end

function Hud:DrawDigit(x, y, chr, scale)
  local w, h = R3D.ScreenSize()
  local n = tonumber(chr)
  if not n then
    return
  end
  local mw, mh = MATERIAL.Size(self._matDigits[n + 1])
  HUD.DrawQuad(self._matDigits[n + 1], x, y, mw * scale * w / 1024, mh * scale * h / 768)
end

function Hud:DrawDigitRed(x, y, chr, scale)
  local w, h = R3D.ScreenSize()
  local n = tonumber(chr)
  if not n then
    return
  end
  local mw, mh = MATERIAL.Size(self._matDigitsRed[n + 1])
  HUD.DrawQuad(self._matDigitsRed[n + 1], x, y, mw * scale * w / 1024, mh * scale * h / 768)
end

function Hud:DrawDigitsText(x, y, txt, scale, warning)
  local w, h = R3D.ScreenSize()
  local l = string.len(txt)
  local mw, mh = MATERIAL.Size(self._matDigits[5])
  if warning == nil or 0 <= warning and warning < tonumber(txt) or warning < 0 and -warning > tonumber(txt) then
    for i = 1, l do
      self:DrawDigit(x + (i - 1) * (mw - 4) * (w / 1024) * scale, y, string.sub(txt, i, i), scale)
    end
  else
    for i = 1, l do
      self:DrawDigitRed(x + (i - 1) * (mw - 4) * (w / 1024) * scale, y, string.sub(txt, i, i), scale)
    end
  end
end

ConCommands = {
  {
    cmd = "god",
    params = {
      p1 = "GOD = true",
      p0 = "GOD = false",
      default = "p1"
    }
  },
  {cmd = "quit", action = "Exit()"}
}

function Hud_OnConsoleCommand(cmd)
  Console:OnCommand(cmd)
end

function Hud_OnSayToAll(txt, color)
  if Game.GMode == GModes.SingleGame then
    return
  end
  txt = string.sub(txt, 1, 200)
  color = color or R3D.RGB(255, 0, 0)
  Game.SayToAll(NET.GetClientID(), txt, color)
  CONSOLE.Activate(false)
end

function Hud_OnSayToTeam(txt, color)
  if Game.GMode == GModes.SingleGame then
    return
  end
  txt = string.sub(txt, 1, 200)
  if Player then
    color = color or R3D.RGB(0, 255, 0)
    Game.SayToTeam(NET.GetClientID(), txt, color)
  end
  CONSOLE.Activate(false)
end

function Hud_OnSayTo(index)
  if not Cfg.MessagesTexts[index] then
    return
  end
  local txt = Cfg.MessagesTexts[index]
  local prefix = string.sub(txt, 1, 1)
  local c = string.sub(txt, 2, 2)
  local color
  if prefix == "#" and c then
    Game:Print("color message -" .. c .. "- " .. txt)
    c = tonumber(c)
    if c and type(c) == "number" and 0 <= c and c < 16 then
      local r, g, b = PMENU.GetTextColor("" .. c)
      color = R3D.RGB(r, g, b)
      txt = string.sub(txt, 3)
    end
  end
  if color then
    Game:Print("Color ok")
  end
  if Cfg.MessagesSayAll[index] == 1 then
    Hud_OnSayToAll(txt, color)
  else
    Hud_OnSayToTeam(txt, color)
  end
end

function Hud:ExecConsoleCommand(i, param)
  if ConCommands[i].params then
    if ConCommands[i].params["p" .. param] then
      dostring(ConCommands[i].params["p" .. param])
    elseif param == "" then
      dostring(ConCommands[i].params[ConCommands[i].params.default])
    end
  elseif ConCommands[i].action then
    dostring(ConCommands[i].action)
  end
end

function Hud:OnConsoleTab(cmd)
  Console:OnPrompt(cmd)
end

function Hud_OnConsoleTab(cmd)
  Hud:OnConsoleTab(cmd)
end

function Hud:DrawTextCenteredStandard(text, x, y, width, shadow, font, size, center)
  local w, h = R3D.ScreenSize()
  if font and size then
    HUD.SetFont(font, size)
  else
    font = "timesbd"
    size = 26
  end
  local text_length = string.len(text)
  local chars_in_line = width / HUD.GetTextWidth("O")
  local start_ch = 1
  local last_char = 0
  local last_char_checked
  local lines = 0
  while 1 == 1 do
    last_char = start_ch + chars_in_line
    if text_length <= last_char then
      last_char = text_length
    end
    local s = string.sub(text, start_ch, last_char)
    last_char_checked = string.len(s)
    if chars_in_line <= last_char_checked and string.sub(s, last_char, last_char) ~= " " and string.sub(s, last_char + 1, last_char + 1) ~= " " then
      local idx
      for k = last_char_checked, 1, -1 do
        local ss = string.sub(s, k, k)
        if ss == " " then
          idx = k
          break
        end
      end
      if idx then
        last_char_checked = idx
      end
    end
    local s_line = string.sub(s, 1, last_char_checked)
    local isNewLine = string.find(s_line, "/")
    if isNewLine then
      last_char_checked = isNewLine
      s_line = string.sub(s_line, 1, last_char_checked - 1)
    end
    local yDst = y + lines * HUD.GetTextHeight("O")
    if 0 < yDst then
      local screen_x
      if not center then
        screen_x = x
      else
        screen_x = x - HUD.GetTextWidth(s_line) * 0.5
      end
      if shadow then
        HUD.PrintXY(screen_x + 2, yDst + 2, s_line, font, 0, 0, 0, size)
      end
      HUD.PrintXY(screen_x, yDst, s_line, font, 255, 255, 255, size)
    end
    lines = lines + 1
    start_ch = start_ch + last_char_checked
    if text_length < start_ch then
      break
    end
  end
end

function Hud:QuadTransNoAspect(mat, x, y, size, center, trans)
  local mw, mh = MATERIAL.Size(mat)
  local w, h = R3D.ScreenSize()
  mw = mw * size
  mh = mh * size
  if center then
    x = x - mw / 2
    y = y - mh / 2
  end
  HUD.DrawQuadRGBA(mat, x, y, mw, mh, 255, 255, 255, trans)
end

function Hud:QuadRotTransNoAspect(mat, x, y, size, angle, rotx, roty, trans)
  local mw, mh = MATERIAL.Size(mat)
  mw = mw * size
  mh = mh * size
  HUD.DrawQuadRotated(mat, x, y, mw, mh, angle, rotx, roty, 255, 255, 255, trans)
end

function Hud:CalculateTarotCards()
  self.PlayerSelectedTarot = 0
  self.PlayerUnlockTarot = 0
  for k, v in pairs(Game.CardsSelected) do
    if v == true then
      self.PlayerSelectedTarot = self.PlayerSelectedTarot + 1
    end
  end
  for k, v in pairs(Game.CardsAvailable) do
    if v == true then
      self.PlayerUnlockTarot = self.PlayerUnlockTarot + 1
    end
  end
end

function Hud:CalculateAchievements()
  local profile = Game:GetProfile()
  self.AllAchievements = 0
  self.CompleteAchievements = 0
  for i, v in profile, nil do
    if string.find(i, "Achievement_", 1, true) and not string.find(i, "GetAchievement_", 1, true) then
      self.AllAchievements = self.AllAchievements + 1
    end
    if string.find(i, "Achievement_", 1, true) and v == true and not string.find(i, "GetAchievement_", 1, true) then
      self.CompleteAchievements = self.CompleteAchievements + 1
    end
  end
end

function Hud:RenderAchievements()
  if Game.LevelStarted == false or Player and Player._died then
    return
  end
  local profile = Game:GetProfile()
  local profile_task = "EmptyTask"
  local profile_task_count = 1
  local achievement_name = 6
  local achievement_desc = 6
  local globalachievement_image = "achievement_lock_glow"
  if not self.ShowAchievement then
    if profile.SecretsFound >= 100 and not profile.GetAchievement_PKHDMinigun then
      profile_task = "SecretsFound"
      profile_task_count = 100
      achievement_name = 951
      achievement_desc = 952
      profile.GetAchievement_PKHDMinigun = true
    elseif profile.DemonMorphCount >= 50 and not profile.GetAchievement_ASGBlack then
      profile_task = "DemonMorphCount"
      profile_task_count = 50
      achievement_name = 953
      achievement_desc = 954
      profile.GetAchievement_ASGBlack = true
    elseif profile.NrOfGibFrozen >= 600 and not profile.GetAchievement_ASGiceBullets then
      profile_task = "NrOfGibFrozen"
      profile_task_count = 600
      achievement_name = 955
      achievement_desc = 956
      profile.GetAchievement_ASGiceBullets = true
    elseif profile.NrOfPinnedofWall >= 250 and not profile.GetAchievement_KGRDark then
      profile_task = "NrOfPinnedofWall"
      profile_task_count = 250
      achievement_name = 957
      achievement_desc = 958
      profile.GetAchievement_KGRDark = true
    elseif profile.NrOfGib >= 5000 and not profile.GetAchievement_PKWPack then
      profile_task = "NrOfGib"
      profile_task_count = 5000
      achievement_name = 959
      achievement_desc = 960
      profile.GetAchievement_PKWPack = true
    elseif profile.GoldenCardsUseCount >= 30 and not profile.GetAchievement_GRFLPack then
      profile_task = "GoldenCardsUseCount"
      profile_task_count = 30
      achievement_name = 961
      achievement_desc = 962
      profile.GetAchievement_GRFLPack = true
    elseif 100 <= profile.HolyItemsFound and not profile.GetAchievement_GRFLElectroAmmo then
      profile_task = "HolyItemsFound"
      profile_task_count = 100
      achievement_name = 963
      achievement_desc = 964
      profile.GetAchievement_GRFLElectroAmmo = true
    elseif profile.GameplayTime >= 28800 and not profile.GetAchievement_DevastatorPack then
      profile_task = "GameplayTime"
      profile_task_count = 28800
      achievement_name = 965
      achievement_desc = 966
      profile.GetAchievement_DevastatorPack = true
    elseif profile.AmmoFound >= 2000 and not profile.GetAchievement_DevastatorFireRail then
      profile_task = "AmmoFound"
      profile_task_count = 2000
      achievement_name = 967
      achievement_desc = 968
      profile.GetAchievement_DevastatorFireRail = true
    elseif profile.GoldFound >= 15000 and not profile.GetAchievement_ESL_FearFactor then
      profile_task = "GoldFound"
      profile_task_count = 15000
      achievement_name = 969
      achievement_desc = 970
      profile.GetAchievement_ESL_FearFactor = true
    elseif Levels == LevelsMain and Levels[1][6] and Game.LevelsStats[Levels[1][6][1]] and Game.LevelsStats[Levels[1][6][1]].Finished == true and not profile.Achievement_Finish_CH_1 then
      self.RenderGlobalAchievement = true
      achievement_name = 1129
      achievement_desc = 1130
      globalachievement_image = "achievement_finish_CH_1"
      profile.Achievement_Finish_CH_1 = true
    elseif Levels == LevelsMain and Levels[2][6] and Game.LevelsStats[Levels[2][6][1]] and Game.LevelsStats[Levels[2][6][1]].Finished == true and not profile.Achievement_Finish_CH_2 then
      self.RenderGlobalAchievement = true
      achievement_name = 1131
      achievement_desc = 1132
      globalachievement_image = "achievement_finish_CH_2"
      profile.Achievement_Finish_CH_2 = true
    elseif Levels == LevelsMain and Levels[3][6] and Game.LevelsStats[Levels[3][6][1]] and Game.LevelsStats[Levels[3][6][1]].Finished == true and not profile.Achievement_Finish_CH_3 then
      self.RenderGlobalAchievement = true
      achievement_name = 1133
      achievement_desc = 1134
      globalachievement_image = "achievement_finish_CH_3"
      profile.Achievement_Finish_CH_3 = true
    elseif Levels == LevelsMain and Levels[4][6] and Game.LevelsStats[Levels[4][6][1]] and Game.LevelsStats[Levels[4][6][1]].Finished == true and not profile.Achievement_Finish_CH_4 then
      self.RenderGlobalAchievement = true
      achievement_name = 1135
      achievement_desc = 1136
      globalachievement_image = "achievement_finish_CH_4"
      profile.Achievement_Finish_CH_4 = true
    elseif profile.Check_Complete_MainCampain and not profile.Achievement_Finish_CH_5 then
      self.RenderGlobalAchievement = true
      achievement_name = 1137
      achievement_desc = 1138
      globalachievement_image = "achievement_finish_CH_5"
      profile.Achievement_Finish_CH_5 = true
    elseif profile.Check_Complete_BOOH and not profile.Achievement_Finish_BOOH then
      self.RenderGlobalAchievement = true
      achievement_name = 1139
      achievement_desc = 1140
      globalachievement_image = "achievement_Finish_BOOH"
      profile.Achievement_Finish_BOOH = true
    elseif profile.ThrdCmpnyIsOn and not profile.Achievement_Unlock_third_company then
      self.RenderGlobalAchievement = true
      achievement_name = 1141
      achievement_desc = 1142
      globalachievement_image = "achievement_Unlock_third_company"
      profile.Achievement_Unlock_third_company = true
    elseif profile.Check_Complete_ModsCampain and not profile.Achievement_Finish_Third_Company then
      self.RenderGlobalAchievement = true
      achievement_name = 1143
      achievement_desc = 1144
      globalachievement_image = "achievement_Finish_Third_Company"
      profile.Achievement_Finish_Third_Company = true
    elseif profile.Check_when_you_kill_Black_Demon and profile.Check_when_you_kill_HellKing and profile.Check_when_you_kill_TemplarBoss and profile.Check_when_you_kill_WhiteDemon and profile.Check_when_you_kill_Gladiator and not profile.Achievement_Kill_BD then
      self.RenderGlobalAchievement = true
      achievement_name = 1145
      achievement_desc = 1146
      globalachievement_image = "achievement_Kill_BD"
      profile.Achievement_Kill_BD = true
    elseif profile.Check_Complete_MainCampain_on_PKDIFF and not profile.Achievement_Finish_CH_5_on_PK_Diff then
      self.RenderGlobalAchievement = true
      achievement_name = 1147
      achievement_desc = 1148
      globalachievement_image = "achievement_Finish_CH_5_on_PK_Diff"
      profile.Achievement_Finish_CH_5_on_PK_Diff = true
    elseif profile.Check_Complete_BOOH_on_PKDIFF and not profile.Achievement_Finish_BOOH_on_PK_Diff then
      self.RenderGlobalAchievement = true
      achievement_name = 1149
      achievement_desc = 1150
      globalachievement_image = "achievement_Finish_BOOH_on_PK_Diff"
      profile.Achievement_Finish_BOOH_on_PK_Diff = true
    elseif profile.Check_Complete_ModsCampain_on_PKDIFF and not profile.Achievement_Finish_Third_Company_on_PK_Diff then
      self.RenderGlobalAchievement = true
      achievement_name = 1151
      achievement_desc = 1152
      globalachievement_image = "achievement_Finish_Third_Company_on_PK_Diff"
      profile.Achievement_Finish_Third_Company_on_PK_Diff = true
    elseif profile.WeaponUpg_ASG_Reinforced and not profile.Achievement_WU_SSG_Shotgun then
      self.RenderGlobalAchievement = true
      achievement_name = 1153
      achievement_desc = 1154
      globalachievement_image = "achievement_WU_SSG_Shotgun"
      profile.Achievement_WU_SSG_Shotgun = true
    elseif profile.WeaponUpg_KGR_ImprovedGL and not profile.Achievement_WU_Soul_KGR then
      self.RenderGlobalAchievement = true
      achievement_name = 1155
      achievement_desc = 1156
      globalachievement_image = "achievement_WU_Soul_KGR"
      profile.Achievement_WU_Soul_KGR = true
    elseif profile.WeaponUpg_CRL_HeavyEquipment and not profile.Achievement_WU_HeavyEquipment_CRL then
      self.RenderGlobalAchievement = true
      achievement_name = 1157
      achievement_desc = 1158
      globalachievement_image = "achievement_WU_CRL_Heavy_Equipment"
      profile.Achievement_WU_HeavyEquipment_CRL = true
    elseif profile.WeaponUpg_ESL_ElectrizeDisc and not profile.Achievement_WU_Energy_ESL then
      self.RenderGlobalAchievement = true
      achievement_name = 1159
      achievement_desc = 1160
      globalachievement_image = "achievement_WU_Energy_ESL"
      profile.Achievement_WU_Energy_ESL = true
    elseif profile.WeaponUpg_RTF_QCB and not profile.Achievement_WU_Tactical_RTF then
      self.RenderGlobalAchievement = true
      achievement_name = 1161
      achievement_desc = 1162
      globalachievement_image = "achievement_WU_Tactical_RTF"
      profile.Achievement_WU_Tactical_RTF = true
    elseif profile.WeaponUpg_KK2_Electromagnetic and not profile.Achievement_WU_Electromagnetic_kk2 then
      self.RenderGlobalAchievement = true
      achievement_name = 1163
      achievement_desc = 1164
      globalachievement_image = "achievement_WU_Electromagnetic_kk2"
      profile.Achievement_WU_Electromagnetic_kk2 = true
    elseif self.PlayerSelectedTarot == 5 and not profile.Achievement_Tarot_5_Buing_Cards then
      self.RenderGlobalAchievement = true
      achievement_name = 1165
      achievement_desc = 1166
      globalachievement_image = "achievement_tarot_5_buing_cards"
      profile.Achievement_Tarot_5_Buing_Cards = true
    elseif Player and Player.EnabledWeapons[9] == "Devastator" and not profile.Achievement_Player_Find_Devastator then
      self.RenderGlobalAchievement = true
      achievement_name = 1167
      achievement_desc = 1168
      globalachievement_image = "achievement_Player_Find_Devastator"
      profile.Achievement_Player_Find_Devastator = true
    elseif Player and Player.EnabledWeapons[8] == "HellGun" and not profile.Achievement_Player_Find_Hellgun then
      self.RenderGlobalAchievement = true
      achievement_name = 1169
      achievement_desc = 1170
      globalachievement_image = "achievement_Player_Find_Hellgun"
      profile.Achievement_Player_Find_Hellgun = true
    elseif Player and Player.EnabledWeapons[10] == "MagicCrossbow" and not profile.Achievement_Player_Find_Crossbow then
      self.RenderGlobalAchievement = true
      achievement_name = 1171
      achievement_desc = 1172
      globalachievement_image = "achievement_Player_Find_Crossbow"
      profile.Achievement_Player_Find_Crossbow = true
    elseif profile.WeaponUpg_crossbow_IsSaw and not profile.Achievement_WU_Saw_crossbow then
      self.RenderGlobalAchievement = true
      achievement_name = 1173
      achievement_desc = 1174
      globalachievement_image = "achievement_WU_Saw_crossbow"
      profile.Achievement_WU_Saw_crossbow = true
    elseif 10 <= profile.AchievCounter_CriticalHP_RestoredNum and not profile.Achievement_CriticalHeal_Player then
      self.RenderGlobalAchievement = true
      achievement_name = 1175
      achievement_desc = 1176
      globalachievement_image = "achievement_CriticalHeal_Player"
      profile.Achievement_CriticalHeal_Player = true
    elseif profile.Check_when_you_Freeze_HellBiker and not profile.Achievement_HellBiker_Freeze_Ramming then
      self.RenderGlobalAchievement = true
      achievement_name = 1177
      achievement_desc = 1178
      globalachievement_image = "achievement_HellBiker_Freeze_Ramming"
      profile.Achievement_HellBiker_Freeze_Ramming = true
    elseif profile.Check_when_you_Kill_VampMasta and not profile.Achievement_Kill_VampMasta then
      self.RenderGlobalAchievement = true
      achievement_name = 1179
      achievement_desc = 1180
      globalachievement_image = "achievement_Kill_VampMasta"
      profile.Achievement_Kill_VampMasta = true
    elseif profile.Check_when_you_Find_Hellen_Arts and not profile.Achievement_Player_Find_Hellen_Arts then
      self.RenderGlobalAchievement = true
      achievement_name = 1181
      achievement_desc = 1182
      globalachievement_image = "achievement_Player_Find_Hellen_Arts"
      profile.Achievement_Player_Find_Hellen_Arts = true
    elseif profile.Check_when_you_Destroy_Lenin_statue and not profile.Achievement_Player_Destroy_Lenin_statue then
      self.RenderGlobalAchievement = true
      achievement_name = 1183
      achievement_desc = 1184
      globalachievement_image = "achievement_Player_Destroy_Lenin_statue"
      profile.Achievement_Player_Destroy_Lenin_statue = true
    elseif 10 <= profile.AchievCounter_LeperMonk_Headshots_Num and not profile.Achievement_LeperMonk_Headshot_Kill then
      self.RenderGlobalAchievement = true
      achievement_name = 1185
      achievement_desc = 1186
      globalachievement_image = "achievement_LeperMonk_Headshot_Kill"
      profile.Achievement_LeperMonk_Headshot_Kill = true
    elseif profile.Check_when_Player_SN_Rope_Walker and not profile.Achievement_Player_Rope_Walker then
      self.RenderGlobalAchievement = true
      achievement_name = 1187
      achievement_desc = 1188
      globalachievement_image = "achievement_Player_Rope_Walker"
      profile.Achievement_Player_Rope_Walker = true
    elseif profile.Check_when_Player_Find_Abbey_Heart and not profile.Achievement_Player_Find_Abbey_Heart then
      self.RenderGlobalAchievement = true
      achievement_name = 1189
      achievement_desc = 1190
      globalachievement_image = "achievement_Player_Find_Abbey_Heart"
      profile.Achievement_Player_Find_Abbey_Heart = true
    elseif profile.AchievCounter_RailgunAttackBosses_Num >= 60 and not profile.Achievement_Useless_Railgun then
      self.RenderGlobalAchievement = true
      achievement_name = 1191
      achievement_desc = 1192
      globalachievement_image = "achievement_Useless_Railgun"
      profile.Achievement_Useless_Railgun = true
    elseif profile.Check_when_Player_Fall_To_Pirate_Bay and not profile.Achievement_Player_Fall_A_Pirate_Bay then
      self.RenderGlobalAchievement = true
      achievement_name = 1193
      achievement_desc = 1194
      globalachievement_image = "achievement_Player_Fall_A_Pirate_Bay"
      profile.Achievement_Player_Fall_A_Pirate_Bay = true
    elseif profile.Check_when_Officer_No_Call_Artillery and not profile.Achievement_Officer_No_Call_Artillery then
      self.RenderGlobalAchievement = true
      achievement_name = 1195
      achievement_desc = 1196
      globalachievement_image = "achievement_Officer_No_Call_Artillery"
      profile.Achievement_Officer_No_Call_Artillery = true
    elseif profile.Check_when_Player_Wins_a_Gladiator_Fight and not profile.Achievement_Player_As_a_Gladiator then
      self.RenderGlobalAchievement = true
      achievement_name = 1197
      achievement_desc = 1198
      globalachievement_image = "achievement_Player_As_a_Gladiator"
      profile.Achievement_Player_As_a_Gladiator = true
    elseif profile.Check_when_you_Kill_VooDoo_Whis_Any_Artifact and not profile.Achievement_Kill_VooDoo_Whis_Any_Artifact then
      self.RenderGlobalAchievement = true
      achievement_name = 1199
      achievement_desc = 1200
      globalachievement_image = "achievement_Kill_VooDoo_Whis_Any_Artifact"
      profile.Achievement_Kill_VooDoo_Whis_Any_Artifact = true
    elseif profile.Check_when_Player_Skip_Lift_in_Stone_Pit and not profile.Achievement_Player_Skip_Lift_in_Stone_Pit then
      self.RenderGlobalAchievement = true
      achievement_name = 1201
      achievement_desc = 1202
      globalachievement_image = "achievement_Player_Skip_Lift_in_Stone_Pit"
      profile.Achievement_Player_Skip_Lift_in_Stone_Pit = true
    elseif profile.Check_when_Player_Visits_PCFHQ and not profile.Achievement_Player_Visits_PCFHQ then
      self.RenderGlobalAchievement = true
      achievement_name = 1203
      achievement_desc = 1204
      globalachievement_image = "achievement_Player_Visits_PCFHQ"
      profile.Achievement_Player_Visits_PCFHQ = true
    elseif profile.AchievCounter_DoubleFreeze_Enemies_Num == 2 and not profile.Achievement_DoubleFreeze_Enemies then
      self.RenderGlobalAchievement = true
      achievement_name = 1205
      achievement_desc = 1206
      globalachievement_image = "achievement_DoubleFreeze_Enemies"
      profile.Achievement_DoubleFreeze_Enemies = true
    elseif profile.Check_when_Player_Escaped_Catacomb_Trap and not profile.Achievement_Player_Escaped_Catacomb_Trap then
      self.RenderGlobalAchievement = true
      achievement_name = 1207
      achievement_desc = 1208
      globalachievement_image = "achievement_Player_Escaped_Catacomb_Trap"
      profile.Achievement_Player_Escaped_Catacomb_Trap = true
    elseif profile.Check_when_Player_Replay_Any_Level and not profile.Achievement_Player_Replay_Any_Level then
      self.RenderGlobalAchievement = true
      achievement_name = 1209
      achievement_desc = 1210
      globalachievement_image = "achievement_Player_Replay_Any_Level"
      profile.Achievement_Player_Replay_Any_Level = true
    elseif Player and Player.EnabledArtifacts[1] == "Blood" and Player.EnabledArtifacts[2] == "Electro" and Player.EnabledArtifacts[3] == "Blast" and Player.EnabledArtifacts[4] == "Stake" and Player.EnabledArtifacts[5] == "Fire" and Player.EnabledArtifacts[6] == "Ice" and Player.EnabledArtifacts[7] == "Dark" and not profile.Achievement_Player_Have_All_Artifacts then
      self.RenderGlobalAchievement = true
      achievement_name = 1211
      achievement_desc = 1212
      globalachievement_image = "achievement_Player_Have_All_Artifacts"
      profile.Achievement_Player_Have_All_Artifacts = true
    elseif profile.Check_when_Player_Find_Devilmonk_Pups and profile.Check_when_Player_Find_Frankenstein_Pups and profile.Check_when_Player_Find_HellBiker3_Pups and profile.Check_when_Player_Find_Master_Pups and profile.Check_when_Player_Find_Preacher_Pups and profile.Check_when_Player_Find_Sado_Pups and profile.Check_when_Player_Find_Snow_Giant_Pups and not profile.Achievement_Player_Find_All_Pups then
      self.RenderGlobalAchievement = true
      achievement_name = 1213
      achievement_desc = 1214
      globalachievement_image = "achievement_Player_Find_All_Pups"
      profile.Achievement_Player_Find_All_Pups = true
    elseif profile.Check_Cyclop_Headshot and not profile.Achievement_Cyclop_Headshot_Kill then
      self.RenderGlobalAchievement = true
      achievement_name = 1215
      achievement_desc = 1216
      globalachievement_image = "achievement_Cyclop_Headshot_Kill"
      profile.Achievement_Cyclop_Headshot_Kill = true
    elseif profile.Check_when_Player_Find_Overdose_Japan_loc and not profile.Achievement_Overdose_Japan then
      self.RenderGlobalAchievement = true
      achievement_name = 1217
      achievement_desc = 1218
      globalachievement_image = "achievement_Overdose_Japan"
      profile.Achievement_Overdose_Japan = true
    elseif profile.GameplayTime >= 54000 and not profile.Achievement_Fifteen_thousand_GameTime then
      self.RenderGlobalAchievement = true
      achievement_name = 1219
      achievement_desc = 1220
      globalachievement_image = "achievement_Fifteen_thousand_GameTime"
      profile.Achievement_Fifteen_thousand_GameTime = true
    elseif 15000 <= profile.AchievCounter_Spend_Altar_Gold_Num and not profile.Achievement_Spend_Altar_Gold then
      self.RenderGlobalAchievement = true
      achievement_name = 1221
      achievement_desc = 1222
      globalachievement_image = "achievement_Spend_Altar_Gold"
      profile.Achievement_Spend_Altar_Gold = true
    elseif profile.AchievCounter_Collect_Secrets_Num >= 185 and not profile.Achievement_Collect_Secrets then
      self.RenderGlobalAchievement = true
      achievement_name = 1223
      achievement_desc = 1224
      globalachievement_image = "achievement_Collect_Secrets"
      profile.Achievement_Collect_Secrets = true
    elseif profile.AchievCounter_Seven_Legions_Of_Demons_Num >= 7000 and not profile.Achievement_Seven_Legions_Of_Demons then
      self.RenderGlobalAchievement = true
      achievement_name = 1225
      achievement_desc = 1226
      globalachievement_image = "achievement_Seven_Legions_Of_Demons"
      profile.Achievement_Seven_Legions_Of_Demons = true
    elseif profile.AchievCounter_Soul_Absorber_Num >= 2500 and not profile.Achievement_Soul_Absorber then
      self.RenderGlobalAchievement = true
      achievement_name = 1227
      achievement_desc = 1228
      globalachievement_image = "achievement_Soul_Absorber"
      profile.Achievement_Soul_Absorber = true
    elseif profile.ShotsNum >= 30000 and not profile.Achievement_Guns_Do_BAM then
      self.RenderGlobalAchievement = true
      achievement_name = 1229
      achievement_desc = 1230
      globalachievement_image = "achievement_Guns_Do_BAM"
      profile.Achievement_Guns_Do_BAM = true
    elseif profile.JumpsNum >= 20000 and not profile.Achievement_Morning_Exercises then
      self.RenderGlobalAchievement = true
      achievement_name = 1231
      achievement_desc = 1232
      globalachievement_image = "achievement_Morning_Exercises"
      profile.Achievement_Morning_Exercises = true
    elseif profile.AchievCounter_BulletTimeRush_Num >= 800 and not profile.Achievement_BulletTimeRush then
      self.RenderGlobalAchievement = true
      achievement_name = 1233
      achievement_desc = 1234
      globalachievement_image = "achievement_BulletTimeRush"
      profile.Achievement_BulletTimeRush = true
    elseif self.PlayerUnlockTarot >= 20 and not profile.Achievement_Italian_deck then
      self.RenderGlobalAchievement = true
      achievement_name = 1235
      achievement_desc = 1236
      globalachievement_image = "achievement_Italian_deck"
      profile.Achievement_Italian_deck = true
    elseif profile.AchievCounter_Engulfing_Scream_Souls_Num >= 333 and not profile.Achievement_Engulfing_Scream_Souls then
      self.RenderGlobalAchievement = true
      achievement_name = 1237
      achievement_desc = 1238
      globalachievement_image = "achievement_Engulfing_Scream_Souls"
      profile.Achievement_Engulfing_Scream_Souls = true
    elseif profile.AchievCounter_DemolitionMan_Num >= 400 and not profile.Achievement_DemolitionMan then
      self.RenderGlobalAchievement = true
      achievement_name = 1239
      achievement_desc = 1240
      globalachievement_image = "achievement_DemolitionMan"
      profile.Achievement_DemolitionMan = true
    elseif profile.AchievCounter_Gibbed_Enemies_Num >= 3000 and not profile.Achievement_Gibbed_Enemies then
      self.RenderGlobalAchievement = true
      achievement_name = 1241
      achievement_desc = 1242
      globalachievement_image = "achievement_Gibbed_Enemies"
      profile.Achievement_Gibbed_Enemies = true
    elseif profile.AchievCounter_Painkiller_KillCount_Num >= 1000 and not profile.Achievement_Kills_With_Painkiller then
      self.RenderGlobalAchievement = true
      achievement_name = 1243
      achievement_desc = 1244
      globalachievement_image = "achievement_Kills_With_Painkiller"
      profile.Achievement_Kills_With_Painkiller = true
    elseif profile.AchievCounter_Shotgun_KillCount_Num >= 1500 and not profile.Achievement_Kills_With_Shotgun then
      self.RenderGlobalAchievement = true
      achievement_name = 1245
      achievement_desc = 1246
      globalachievement_image = "achievement_Kills_With_Shotgun"
      profile.Achievement_Kills_With_Shotgun = true
    elseif profile.AchievCounter_SSG_KillCount_Num >= 500 and not profile.Achievement_Kills_With_SSG then
      self.RenderGlobalAchievement = true
      achievement_name = 1247
      achievement_desc = 1248
      globalachievement_image = "achievement_Kills_With_SSG"
      profile.Achievement_Kills_With_SSG = true
    elseif profile.AchievCounter_Frozen_KillCount_Num >= 300 and not profile.Achievement_Kill_Frozen_Enemies then
      self.RenderGlobalAchievement = true
      achievement_name = 1249
      achievement_desc = 1250
      globalachievement_image = "achievement_Kill_Frozen_Enemies"
      profile.Achievement_Kill_Frozen_Enemies = true
    elseif 600 <= profile.AchievCounter_Stakes_KillCount_Num and not profile.Achievement_Kills_With_Stakes then
      self.RenderGlobalAchievement = true
      achievement_name = 1251
      achievement_desc = 1252
      globalachievement_image = "achievement_Kills_With_Stakes"
      profile.Achievement_Kills_With_Stakes = true
    elseif profile.AchievCounter_StakeGunCombo_KillCount_Num >= 80 and not profile.Achievement_Kills_With_StakeGunCombo then
      self.RenderGlobalAchievement = true
      achievement_name = 1253
      achievement_desc = 1254
      globalachievement_image = "achievement_Kills_With_StakeGunCombo"
      profile.Achievement_Kills_With_StakeGunCombo = true
    elseif profile.AchievCounter_Explosives_KillCount_Num >= 1000 and not profile.Achievement_Kills_With_Explosives then
      self.RenderGlobalAchievement = true
      achievement_name = 1255
      achievement_desc = 1256
      globalachievement_image = "achievement_Kills_With_Explosives"
      profile.Achievement_Kills_With_Explosives = true
    elseif profile.AchievCounter_SoulGrenade_KillCount_Num >= 200 and not profile.Achievement_Kills_With_SoulGrenade then
      self.RenderGlobalAchievement = true
      achievement_name = 1257
      achievement_desc = 1258
      globalachievement_image = "achievement_Kills_With_SoulGrenade"
      profile.Achievement_Kills_With_SoulGrenade = true
    elseif 600 <= profile.AchievCounter_Minigun_KillCount_Num and not profile.Achievement_Kills_With_Minigun then
      self.RenderGlobalAchievement = true
      achievement_name = 1259
      achievement_desc = 1260
      globalachievement_image = "achievement_Kills_With_Minigun"
      profile.Achievement_Kills_With_Minigun = true
    elseif profile.AchievCounter_TrapMine_KillCount_Num >= 200 and not profile.Achievement_Kills_With_TrapMine then
      self.RenderGlobalAchievement = true
      achievement_name = 1261
      achievement_desc = 1262
      globalachievement_image = "achievement_Kills_With_TrapMine"
      profile.Achievement_Kills_With_TrapMine = true
    elseif profile.AchievCounter_Shurikens_KillCount_Num >= 500 and not profile.Achievement_Kills_With_Shurikens then
      self.RenderGlobalAchievement = true
      achievement_name = 1263
      achievement_desc = 1264
      globalachievement_image = "achievement_Kills_With_Shurikens"
      profile.Achievement_Kills_With_Shurikens = true
    elseif profile.AchievCounter_Electro_KillCount_Num >= 400 and not profile.Achievement_Kills_With_Electro then
      self.RenderGlobalAchievement = true
      achievement_name = 1265
      achievement_desc = 1266
      globalachievement_image = "achievement_Kills_With_Electro"
      profile.Achievement_Kills_With_Electro = true
    elseif profile.AchievCounter_Rifle_KillCount_Num >= 500 and not profile.Achievement_Kills_With_Rifle then
      self.RenderGlobalAchievement = true
      achievement_name = 1267
      achievement_desc = 1268
      globalachievement_image = "achievement_Kills_With_Rifle"
      profile.Achievement_Kills_With_Rifle = true
    elseif profile.AchievCounter_FlameThrower_KillCount_Num >= 300 and not profile.Achievement_Kills_With_FlameThrower then
      self.RenderGlobalAchievement = true
      achievement_name = 1269
      achievement_desc = 1270
      globalachievement_image = "achievement_Kills_With_FlameThrower"
      profile.Achievement_Kills_With_FlameThrower = true
    elseif profile.AchievCounter_BoltGun_KillCount_Num >= 400 and not profile.Achievement_Kills_With_BoltGun then
      self.RenderGlobalAchievement = true
      achievement_name = 1271
      achievement_desc = 1272
      globalachievement_image = "achievement_Kills_With_BoltGun"
      profile.Achievement_Kills_With_BoltGun = true
    elseif profile.AchievCounter_Electromagnetic_KillCount_Num >= 300 and not profile.Achievement_Kills_With_Electromagnetic then
      self.RenderGlobalAchievement = true
      achievement_name = 1273
      achievement_desc = 1274
      globalachievement_image = "achievement_Kills_With_Electromagnetic"
      profile.Achievement_Kills_With_Electromagnetic = true
    elseif profile.AchievCounter_HeaterBombs_KillCount_Num >= 400 and not profile.Achievement_Kills_With_HeaterBombs then
      self.RenderGlobalAchievement = true
      achievement_name = 1275
      achievement_desc = 1276
      globalachievement_image = "achievement_Kills_With_HeaterBombs"
      profile.Achievement_Kills_With_HeaterBombs = true
    elseif profile.AchievCounter_HellGun_KillCount_Num >= 400 and not profile.Achievement_Kills_With_HellGun then
      self.RenderGlobalAchievement = true
      achievement_name = 1277
      achievement_desc = 1278
      globalachievement_image = "achievement_Kills_With_HellGun"
      profile.Achievement_Kills_With_HellGun = true
    elseif profile.AchievCounter_Devastator_KillCount_Num >= 400 and not profile.Achievement_Kills_With_Devastator then
      self.RenderGlobalAchievement = true
      achievement_name = 1279
      achievement_desc = 1280
      globalachievement_image = "achievement_Kills_With_Devastator"
      profile.Achievement_Kills_With_Devastator = true
    elseif profile.AchievCounter_RailGun_KillCount_Num >= 300 and not profile.Achievement_Kills_With_RailGun then
      self.RenderGlobalAchievement = true
      achievement_name = 1281
      achievement_desc = 1282
      globalachievement_image = "achievement_Kills_With_RailGun"
      profile.Achievement_Kills_With_RailGun = true
    elseif 250 <= profile.AchievCounter_HeadShot_Master_Num and not profile.Achievement_HeadShot_Master then
      self.RenderGlobalAchievement = true
      achievement_name = 1283
      achievement_desc = 1284
      globalachievement_image = "achievement_HeadShot_Master"
      profile.Achievement_HeadShot_Master = true
    elseif profile.AchievCounter_Pin_Master_Num >= 300 and not profile.Achievement_Pin_Master then
      self.RenderGlobalAchievement = true
      achievement_name = 1285
      achievement_desc = 1286
      globalachievement_image = "achievement_Pin_Master"
      profile.Achievement_Pin_Master = true
    elseif 30 <= profile.AchievCounter_Fire_and_Ice_Num and not profile.Achievement_Fire_and_Ice then
      self.RenderGlobalAchievement = true
      achievement_name = 1287
      achievement_desc = 1288
      globalachievement_image = "achievement_Fire_and_Ice"
      profile.Achievement_Fire_and_Ice = true
    elseif profile.AchievCounter_TacticalRifle_Num >= 150 and not profile.Achievement_TacticalRifle then
      self.RenderGlobalAchievement = true
      achievement_name = 1289
      achievement_desc = 1290
      globalachievement_image = "achievement_TacticalRifle"
      profile.Achievement_TacticalRifle = true
    elseif profile.AchievCounter_Destroy_Everysing_Num >= 4000 and not profile.Achievement_Destroy_Everysing then
      self.RenderGlobalAchievement = true
      achievement_name = 1291
      achievement_desc = 1292
      globalachievement_image = "achievement_Destroy_Everysing"
      profile.Achievement_Destroy_Everysing = true
    elseif 30 <= profile.AchievCounter_Powerfull_Rocket_Killer_Num and not profile.Achievement_Powerfull_Rocket_Killer then
      self.RenderGlobalAchievement = true
      achievement_name = 1293
      achievement_desc = 1294
      globalachievement_image = "achievement_Powerfull_Rocket_Killer"
      profile.Achievement_Powerfull_Rocket_Killer = true
    elseif profile.AchievCounter_Five_Stars_Maniac_Num >= 15 and not profile.Achievement_Five_Stars_Maniac then
      self.RenderGlobalAchievement = true
      achievement_name = 1295
      achievement_desc = 1296
      globalachievement_image = "achievement_Five_Stars_Maniac"
      profile.Achievement_Five_Stars_Maniac = true
    elseif 30 <= profile.AchievCounter_Double_SSG_KillCount_Num and not profile.Achievement_Double_SSG_Killer then
      self.RenderGlobalAchievement = true
      achievement_name = 1297
      achievement_desc = 1298
      globalachievement_image = "achievement_Double_SSG_Killer"
      profile.Achievement_Double_SSG_Killer = true
    elseif 10 <= profile.AchievCounter_MiniGun_Queue_KillCount_Num and not profile.Achievement_MiniGun_Queue then
      self.RenderGlobalAchievement = true
      achievement_name = 1299
      achievement_desc = 1300
      globalachievement_image = "achievement_MiniGun_Queue"
      profile.Achievement_MiniGun_Queue = true
    elseif profile.Check_Supernatural_EasterEgg and not profile.Achievement_Supernatural_EasterEgg then
      self.RenderGlobalAchievement = true
      achievement_name = 1301
      achievement_desc = 1302
      globalachievement_image = "achievement_Supernatural_EasterEgg"
      profile.Achievement_Supernatural_EasterEgg = true
    elseif profile.Check_HellBound_EasterEgg and not profile.Achievement_HellBound_EasterEgg then
      self.RenderGlobalAchievement = true
      achievement_name = 1303
      achievement_desc = 1304
      globalachievement_image = "achievement_HellBound_EasterEgg"
      profile.Achievement_HellBound_EasterEgg = true
    elseif profile.Check_Fear_Factor_EasterEgg and not profile.Achievement_Fear_Factor_EasterEgg then
      self.RenderGlobalAchievement = true
      achievement_name = 1305
      achievement_desc = 1306
      globalachievement_image = "achievement_Fear_Factor_EasterEgg"
      profile.Achievement_Fear_Factor_EasterEgg = true
    elseif profile.Check_ROE_EasterEgg and not profile.Achievement_ROE_EasterEgg then
      self.RenderGlobalAchievement = true
      achievement_name = 1307
      achievement_desc = 1308
      globalachievement_image = "achievement_ROE_EasterEgg"
      profile.Achievement_ROE_EasterEgg = true
    elseif profile.Check_Platinum_AllStars_MainCampain and not profile.Achievement_Platinum_AllStars_MainCampain then
      self.RenderGlobalAchievement = true
      achievement_name = 1309
      achievement_desc = 1310
      globalachievement_image = "achievement_Platinum_AllStars_MainCampain"
      profile.Achievement_Platinum_AllStars_MainCampain = true
    elseif profile.Check_Platinum_AllStars_BOOH and not profile.Achievement_Platinum_AllStars_BOOH then
      self.RenderGlobalAchievement = true
      achievement_name = 1311
      achievement_desc = 1312
      globalachievement_image = "achievement_Platinum_AllStars_BOOH"
      profile.Achievement_Platinum_AllStars_BOOH = true
    elseif profile.Check_Platinum_AllStars_ModsCampain and not profile.Achievement_Platinum_AllStars_ModsCampain then
      self.RenderGlobalAchievement = true
      achievement_name = 1313
      achievement_desc = 1314
      globalachievement_image = "achievement_Platinum_AllStars_ModsCampain"
      profile.Achievement_Platinum_AllStars_ModsCampain = true
    elseif 2000 <= profile.AchievCounter_JumpKills_Num and not profile.Achievement_Platinum_JumperKiller then
      self.RenderGlobalAchievement = true
      achievement_name = 1315
      achievement_desc = 1316
      globalachievement_image = "achievement_Platinum_JumperKiller"
      profile.Achievement_Platinum_JumperKiller = true
    elseif Player and Player.Health >= 300 and not profile.Achievement_Platinum_Player_Health_Overflow then
      self.RenderGlobalAchievement = true
      achievement_name = 1317
      achievement_desc = 1318
      globalachievement_image = "achievement_Platinum_Player_Health_Overflow"
      profile.Achievement_Platinum_Player_Health_Overflow = true
    elseif Game.PlayerMoney >= 10000 and not profile.Achievement_Platinum_Player_Gold_Overflow then
      self.RenderGlobalAchievement = true
      achievement_name = 1319
      achievement_desc = 1320
      globalachievement_image = "achievement_Platinum_Player_Gold_Overflow"
      profile.Achievement_Platinum_Player_Gold_Overflow = true
    elseif profile.AchievCounter_PCL_Wthout_Deadths_Num >= 20 and not profile.Achievement_Platinum_PCL_Whithout_Deadths then
      self.RenderGlobalAchievement = true
      achievement_name = 1321
      achievement_desc = 1322
      globalachievement_image = "achievement_Platinum_PCL_Whithout_Deadths"
      profile.Achievement_Platinum_PCL_Whithout_Deadths = true
    elseif 250 <= profile.AchievCounter_Kills_With_Powerups_Num and not profile.Achievement_Platinum_Kills_With_Powerups then
      self.RenderGlobalAchievement = true
      achievement_name = 1323
      achievement_desc = 1324
      globalachievement_image = "achievement_Platinum_Kills_With_Powerups"
      profile.Achievement_Platinum_Kills_With_Powerups = true
    elseif profile.Check_Platinum_Get_Incredible_Damage and not profile.Achievement_Platinum_Get_Incredible_Damage then
      self.RenderGlobalAchievement = true
      achievement_name = 1325
      achievement_desc = 1326
      globalachievement_image = "achievement_Platinum_Get_Incredible_Damage"
      profile.Achievement_Platinum_Get_Incredible_Damage = true
    end
    if profile_task_count <= profile[profile_task] then
      self.ShowAchievement = true
      PlayerProfile:Save(Cfg.CurrentProfile, profile)
      AddAction({
        {"Wait:2"},
        {
          "Snd2D:'misc/Achievments/Achievment_unlock_'..math.random(1,6)"
        },
        {
          "FadeToBlack:255,128,0,30,0.2,0.3,0.5"
        },
        {
          "L:Reload:Colorize(1,0)"
        },
        {
          "TLight:'LC_Zombie_Host', PX+1, PY+2, PZ, 0.3, 0.5, 0.5, false, nil, nil, nil, 15, 2"
        },
        {
          "RenderAnimatedImage:\"HUD/Achievements/achievement_ramka\", 0.4, 1, 47, 0.7,5,0.5, 2,2, 0, 0"
        },
        {
          "RenderAnimatedText:" .. achievement_name .. ", 25, 48, 0.7, 5, 0.5, 30, 0, nil, 250, 180, 120"
        },
        {"Wait:0.3"},
        {
          "RenderAnimatedImage:\"HUD/Achievements/achievement_ramka_desc\", 0.4, 1, 57.5, 0.7,5,0.5, 2,2, -20, 0"
        },
        {
          "RenderAnimatedText:" .. achievement_desc .. ", 17, 57.2, 0.7, 5, 0.5, 30, 0"
        },
        {"Wait:4.5"},
        {
          "L:Hud.ShowAchievement = nil"
        }
      })
    elseif self.RenderGlobalAchievement then
      self.ShowAchievement = true
      PlayerProfile:Save(Cfg.CurrentProfile, profile)
      AddAction({
        {"Wait:2"},
        {
          "Snd2D:'misc/Achievments/Achievment_unlock_'..math.random(1,6)"
        },
        {
          "FadeToBlack:0,128,255,30,0.2,0.3,0.5"
        },
        {
          "L:Reload:Colorize(1,0)"
        },
        {
          "TLight:'MoleWizard', PX+1, PY+2, PZ, 0.3, 0.5, 0.5, false, nil, nil, nil, 15, 2"
        },
        {
          "RenderAnimatedImage:\"HUD/Achievements/" .. globalachievement_image .. "\", 1, 1, 50, 0.7,5,0.5, 2,2, 10, 0"
        },
        {
          "RenderAnimatedImage:\"HUD/Achievements/achievement_lock\", 1, 1, 50, 0.7,0.5,0.5, 0,1, 10, 0"
        },
        {"Wait:0.15"},
        {
          "RenderAnimatedImage:\"HUD/Achievements/achievement_ramka_global\", 0.4, 1, 61, 0.7,5,0.5, 2,2, 0, 0"
        },
        {
          "RenderAnimatedText:" .. achievement_name .. ", 25, 60.1, 0.7, 5, 0.5, 30, 0, nil, 250, 180, 120"
        },
        {"Wait:0.3"},
        {
          "RenderAnimatedImage:\"HUD/Achievements/achievement_ramka_desc_global_\"..math.random(1,3), 0.4, 1, 71.5, 0.7,5,0.5, 2,2, -20, 0"
        },
        {
          "RenderAnimatedText:" .. achievement_desc .. ", 19, 70.8, 0.7, 5, 0.5, 30, 0"
        },
        {"Wait:0.7"},
        {
          "RenderAnimatedImage:\"HUD/Achievements/" .. globalachievement_image .. "_glow\", 1, 1, 50, 0.4,0.3,0.4, 1,1, 10, 0"
        },
        {"Wait:3.7"},
        {
          "L:Hud.ShowAchievement = nil"
        },
        {
          "L:Hud.RenderGlobalAchievement = nil"
        }
      })
    end
  end
end

function Hud:RenderHUDMod()
  local w, h = R3D.ScreenSize()
  local sizex, sizey = MATERIAL.Size(self._matHUDLeft)
  local startposIX1 = 190
  local startposIX2 = 220
  local startposAX1 = 220
  local startposAX2 = 250
  local MoveX = 65
  local jumpX = 0
  if Player.EnabledWeapons[1] then
    Hud:Quad(self._matOpenIcon, (1024 - (startposIX1 + MoveX - MoveX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matCloseIcon, (1024 - (startposIX2 + MoveX - MoveX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matInfinity, (1024 - (startposAX1 + MoveX - MoveX + 2) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matInfinity, (1024 - (startposAX2 + MoveX - MoveX + 2) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    if Player._CurWeaponIndex == 1 then
      Hud:Quad(Hud._matnamepainkillerIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX - MoveX + 2 + 3) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 43 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX - MoveX + 2 + 3) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[2] == "Shotgun" then
    jumpX = jumpX + 1
    Hud:Quad(self._matshotgunIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matFreezerIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Shotgun), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Shotgun)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.IceBullets), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.IceBullets)
    if Player._CurWeaponIndex == 2 then
      Hud:Quad(Hud._matnameshotgunIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[3] == "StakeGunGL" then
    jumpX = jumpX + 1
    Hud:Quad(self._matStakeIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matGrenadeIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Stakes), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Stakes)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Grenades), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
    if Player._CurWeaponIndex == 3 then
      Hud:Quad(Hud._matnamestakeIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[4] == "MiniGunRL" then
    jumpX = jumpX + 1
    Hud:Quad(self._matRocketIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matMinigunIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Grenades), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.MiniGun), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.MiniGun)
    if Player._CurWeaponIndex == 4 then
      Hud:Quad(Hud._matnameminigunRLIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[5] == "DriverElectro" then
    jumpX = jumpX + 1
    Hud:Quad(self._matshurikenIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matElectroIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 73 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Shurikens), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Shurikens)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Electro), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Electro)
    if Player._CurWeaponIndex == 5 then
      Hud:Quad(Hud._matnamedriverIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[6] == "RifleFlameThrower" then
    jumpX = jumpX + 1
    Hud:Quad(self._matRifleIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matFlameIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Rifle), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Rifle)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.FlameThrower), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.FlameThrower)
    if Player._CurWeaponIndex == 6 then
      Hud:Quad(Hud._matnamerifleIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[7] == "BoltGunHeater" then
    jumpX = jumpX + 1
    Hud:Quad(self._matBoltIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 50 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matHeaterIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.Bolt), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Bolt)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.HeaterBomb), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.HeaterBomb)
    if Player._CurWeaponIndex == 7 then
      Hud:Quad(Hud._matnameboltgunIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[8] == "HellGun" then
    jumpX = jumpX + 1
    Hud:Quad(self._matPlasmaIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matNapalmIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.PhantomBlades), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.PhantomBlades)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%04d", Player.Ammo.NapalmGrenades), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.NapalmGrenades)
    if Player._CurWeaponIndex == 8 then
      Hud:Quad(Hud._matnamehellgunIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[9] == "Devastator" then
    jumpX = jumpX + 1
    Hud:Quad(self._matDevastatorIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matRailIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.ExplosiveShell), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.ExplosiveShell)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Railgun), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Railgun)
    if Player._CurWeaponIndex == 9 then
      Hud:Quad(Hud._matnamedevastatorIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[10] == "MagicCrossbow" then
    jumpX = jumpX + 1
    Hud:Quad(self._matArrowsIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:Quad(self._matHeadsIcon, (1024 - (startposIX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Arrows), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Arrows)
    Hud:DrawDigitsText((1024 - (startposAX2 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 75 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Heads), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Heads)
    if Player._CurWeaponIndex == 10 then
      Hud:Quad(Hud._matnamecrossbowIcon, (1024 - (startposAX2 + MoveX * jumpX + 40) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX2 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 65 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
  if Player.EnabledWeapons[11] == "VampGunRL" then
    jumpX = jumpX + 1
    Hud:Quad(self._matRocketIcon, (1024 - (startposIX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.5, false)
    Hud:DrawDigitsText((1024 - (startposAX1 + MoveX * jumpX) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 52 - Cfg.HUDSize * sizey) * h / 768, string.sub(string.format("%03d", Player.Ammo.Grenades), -3), 0.35 * Cfg.HUDSize, Player.s_SubClass.AmmoWarning.Grenades)
    if Player._CurWeaponIndex == 11 then
      Hud:Quad(Hud._matnameVGIcon, (1024 - (startposAX2 + MoveX * jumpX + 25) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 85 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.25, false)
      Hud:Quad(Hud._matcurweaponIcon, (1024 - (startposAX1 + MoveX * jumpX + 5) * Cfg.HUDSize) * w / 1024, (768 + Cfg.HUDSize * 41 - Cfg.HUDSize * sizey) * h / 768, Cfg.HUDSize * 0.28, false)
    end
  end
end

function Hud.PickupConsole:NewPosition(text)
  local c = table.getn(self._Data)
  if c >= self.Positions then
    self._Data[1 + c - self.Positions].cd = 1
    self._YMod = self._YMod + 20
  end
  local n = {
    text = text,
    cd = self.CoolDown
  }
  table.insert(self._Data, n)
end

function Hud.PickupConsole:Draw(delta, w, h, trans)
  if self._Data ~= nil then
    for i, v in self._Data, nil do
      HUD.PrintXY(w / 1024 * self.X, h / 768 * (self.Y + i * 25 + self._YMod), v.text, "courbd", 255, 186, 122, 21)
      v.cd = v.cd - delta
      if v.cd < 0 then
        table.remove(self._Data, 1)
        self._YMod = self._YMod + 20
      end
    end
  end
  if self._YMod > 0 then
    self._YMod = self._YMod - 200 * delta
  end
end
