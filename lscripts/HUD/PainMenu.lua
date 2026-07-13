BackButton = {
  text = TXT.Menu.Back,
  desc = TXT.MenuDesc.Back,
  x = 72,
  y = 660,
  fontBigSize = 36,
  warning = true,
  align = MenuAlign.Left,
  useItemBG = false,
  textColor = R3D.RGBA(255, 255, 255, 255),
  descColor = R3D.RGB(255, 255, 255),
  sndAccept = "menu/menu/option-accept",
  sndLightOn = "menu/menu/option-light-on",
  fontBigTex = "HUD/font_texturka_alpha",
  fontSmallTex = "HUD/font_texturka_alpha"
}
SaveButton = {
  text = TXT.Menu.SaveRLchang,
  desc = TXT.MenuDesc.Apply,
  x = 72,
  y = 660,
  fontBigSize = 36,
  warning = true,
  align = MenuAlign.Left,
  useItemBG = false,
  textColor = R3D.RGBA(255, 255, 255, 255),
  descColor = R3D.RGB(255, 255, 255),
  sndAccept = "menu/menu/option-accept",
  sndLightOn = "menu/menu/option-light-on",
  fontBigTex = "HUD/font_texturka_alpha",
  fontSmallTex = "HUD/font_texturka_alpha"
}
ApplyButton = {
  text = TXT.Menu.Apply,
  desc = TXT.MenuDesc.Apply,
  x = 952,
  y = 660,
  fontBigSize = 36,
  warning = true,
  align = MenuAlign.Right,
  useItemBG = false,
  textColor = R3D.RGBA(255, 255, 255, 255),
  descColor = R3D.RGB(255, 255, 255),
  sndAccept = "menu/menu/option-accept",
  sndLightOn = "menu/menu/option-light-on",
  fontBigTex = "HUD/font_texturka_alpha",
  fontSmallTex = "HUD/font_texturka_alpha"
}
DoFile(path .. "HUD/Menu/Dialogs.lua")
DoFile(path .. "HUD/Menu/MainMenu.lua")
DoFile(path .. "HUD/Menu/Options/OptionsMenu.lua")
DoFile(path .. "HUD/Menu/NewGameMenu.lua")
DoFile(path .. "HUD/Menu/GameMenu.lua")
DoFile(path .. "HUD/Menu/CreditsMenu.lua")
DoFile(path .. "HUD/Menu/Multiplayer/MultiplayerMenu.lua")
DoFile(path .. "HUD/Menu/Multiplayer/InternetGameMenu.lua")
DoFile(path .. "HUD/Menu/Multiplayer/LANGameMenu.lua")
DoFile(path .. "HUD/Menu/Multiplayer/FavoritesGameMenu.lua")
DoFile(path .. "HUD/Menu/Multiplayer/StartGameMenu.lua")
DoFile(path .. "HUD/Menu/Multiplayer/CreateServerMenu.lua")
DoFile(path .. "HUD/Menu/Options/VideoOptions.lua")
DoFile(path .. "HUD/Menu/Options/SoundOptions.lua")
DoFile(path .. "HUD/Menu/Options/HUDConfig.lua")
DoFile(path .. "HUD/Menu/Options/ControlsConfig.lua")
DoFile(path .. "HUD/Menu/Options/WeaponsConfig.lua")
DoFile(path .. "HUD/Menu/Options/MessagesConfig.lua")
DoFile(path .. "HUD/Menu/Multiplayer/PlayerOptions.lua")
DoFile(path .. "HUD/Menu/SaveGame/LoadSaveMenu.lua")
DoFile(path .. "HUD/Menu/Profile/NewProfile.lua")
DoFile(path .. "HUD/Menu/Profile/ProfileMenu.lua")
DoFile(path .. "HUD/Menu/Profile/ProfileMenuList2.lua")
DoFile(path .. "HUD/Menu/Profile/ProfileMenuList3.lua")
DoFile(path .. "HUD/Menu/Profile/CreateNewProfile.lua")
DoFile(path .. "HUD/Menu/Profile/ProfileMenu_Achievements.lua")
DoFile(path .. "HUD/Menu/FirstTimeLanguageScreen.lua")
PainMenu = {
  mainScreen = MainMenu,
  currScreen = nil,
  lastScreen = "",
  menuWidth = 720,
  topPos = 140,
  sliderWidth = 370,
  sliderCtrlWidth = 700,
  listMaxHeight = 380,
  fontBig = "timesbd",
  fontSmall = "timesbd",
  fontBigSize = 46,
  fontSmallSize = 26,
  fontBigTex = "HUD/font_texturka_alpha",
  fontSmallTex = "HUD/font_texturka_alpha",
  textColor = R3D.RGBA(240, 240, 240, 255),
  disabledColor = R3D.RGBA(160, 160, 160, 255),
  underMouseColor = R3D.RGBA(255, 150, 30, 255),
  descColor = R3D.RGB(240, 240, 240),
  selectedColor = R3D.RGBA(155, 88, 22, 255),
  itemsFadeLength = 15,
  itemsDrawShadow = true,
  background = "HUD/ReloadMenu",
  bgType = MenuBackgroundTypes.Image,
  sndAccept = "menu/menu/option-accept",
  sndLightOn = "menu/menu/option-light-on",
  favServers = {},
  mapsOnServer = {},
  mapsOnServerFFA = {},
  mapsOnServerTDM = {},
  mapsOnServerTLB = {},
  mapsOnServerPCF = {},
  mapsOnServerVSH = {},
  mapsOnServerCTF = {},
  mapsOnServerDUE = {},
  mapsOnServerLMS = {},
  lastMPMode = "",
  playerModel = nil,
  playerLight = nil,
  cameraPos = {
    0,
    0,
    0
  },
  cameraRot = {
    0,
    0,
    0
  },
  ambient = {
    0,
    0,
    0,
    0
  },
  showStartMovies = true,
  weapons = {
    _11 = TXT.Weapons.Pain,
    _12 = TXT.Weapons.Killer,
    _21 = TXT.Weapons.Shotgun,
    _22 = TXT.Weapons.Freezer,
    _31 = TXT.Weapons.Stakegun,
    _32 = TXT.Weapons.GranadeLauncher,
    _41 = TXT.Weapons.RocketLauncher,
    _42 = TXT.Weapons.Minigun,
    _51 = TXT.Weapons.Shurikens,
    _52 = TXT.Weapons.Electro,
    _61 = TXT.Weapons.Rifle,
    _62 = TXT.Weapons.FlameThrower,
    _71 = TXT.Weapons.BoltGun,
    _72 = TXT.Weapons.Heater,
    _81 = TXT.Weapons.PhantomBlades,
    _82 = TXT.Weapons.Hellgun,
    _91 = TXT.Weapons.Devastator,
    _92 = TXT.Weapons.Railgun
  },
  lastSaveSort = "date",
  movSndTracks = {"russian", "english"},
  movSndTrack = 0,
  playerName = Cfg.PlayerName,
  passwd = "",
  speed = 1,
  host = "",
  port = 3455,
  public = true,
  spectator = false,
  GfxQualityPresets = {
    {
      Resolution = "640X480",
      TextureQualityWeapons = 3,
      TextureQualityArchitecture = 3,
      TextureQualityCharacters = 3,
      TextureQualitySkies = 3,
      Shadows = 0,
      WeatherEffects = false,
      RenderSky = 0,
      ViewWeaponModel = false,
      WeaponSpecular = false,
      WeaponNormalMap = false,
      TextureFiltering = "Bilinear",
      Multisample = "x0",
      DynamicLights = 0,
      ParticlesDetail = 1,
      DecalsStayTime = 1000,
      Coronas = false,
      DetailTextures = false
    },
    {
      Resolution = "640X480",
      TextureQualityWeapons = 2,
      TextureQualityArchitecture = 2,
      TextureQualityCharacters = 2,
      TextureQualitySkies = 2,
      Shadows = 0,
      WeatherEffects = false,
      RenderSky = 1,
      ViewWeaponModel = true,
      WeaponSpecular = false,
      WeaponNormalMap = false,
      TextureFiltering = "Bilinear",
      Multisample = "x0",
      DynamicLights = 1,
      ParticlesDetail = 1,
      DecalsStayTime = 1000,
      Coronas = false,
      DetailTextures = false
    },
    {
      Resolution = "800X600",
      TextureQualityWeapons = 1,
      TextureQualityArchitecture = 1,
      TextureQualityCharacters = 1,
      TextureQualitySkies = 1,
      Shadows = 0,
      WeatherEffects = true,
      RenderSky = 2,
      ViewWeaponModel = true,
      WeaponSpecular = false,
      WeaponNormalMap = false,
      TextureFiltering = "Bilinear",
      Multisample = "x0",
      DynamicLights = 1,
      ParticlesDetail = 1,
      DecalsStayTime = 0.4,
      Coronas = true,
      DetailTextures = true
    },
    {
      Resolution = "1024X768",
      TextureQualityWeapons = 0,
      TextureQualityArchitecture = 0,
      TextureQualityCharacters = 0,
      TextureQualitySkies = 0,
      Shadows = 0,
      WeatherEffects = true,
      RenderSky = 2,
      ViewWeaponModel = true,
      WeaponSpecular = true,
      WeaponNormalMap = true,
      TextureFiltering = "Bilinear",
      Multisample = "x0",
      DynamicLights = 2,
      ParticlesDetail = 2,
      DecalsStayTime = 0.4,
      Coronas = true,
      DetailTextures = true
    },
    {
      Resolution = "1024X768",
      TextureQualityWeapons = 0,
      TextureQualityArchitecture = 0,
      TextureQualityCharacters = 0,
      TextureQualitySkies = 0,
      Shadows = 1,
      WeatherEffects = true,
      RenderSky = 2,
      ViewWeaponModel = true,
      WeaponSpecular = true,
      WeaponNormalMap = true,
      TextureFiltering = "Trilinear",
      Multisample = "x0",
      DynamicLights = 2,
      ParticlesDetail = 2,
      DecalsStayTime = 0.4,
      Coronas = true,
      DetailTextures = true
    },
    {
      Resolution = "1280X960",
      TextureQualityWeapons = 0,
      TextureQualityArchitecture = 0,
      TextureQualityCharacters = 0,
      TextureQualitySkies = 0,
      Shadows = 1,
      WeatherEffects = true,
      RenderSky = 2,
      ViewWeaponModel = true,
      WeaponSpecular = true,
      WeaponNormalMap = true,
      TextureFiltering = "Trilinear",
      Multisample = "x0",
      DynamicLights = 2,
      ParticlesDetail = 2,
      DecalsStayTime = 0.2,
      Coronas = true,
      DetailTextures = true
    }
  },
  ConnectionSpeedPresets = {
    {
      NetcodeClientMaxBytesPerSecond = -1,
      NetcodeEnemyPredictionInterpolation = true,
      NetcodeLocalPlayerSynchroEveryNFrames = 1,
      NetcodeMaxPlayerActionsPassed = 1,
      NetcodeMinUpstreamFrameSize = 0,
      NetcodeServerFramerate = 10,
      NetcodeStatsNumberToAverageFrom = 1,
      NetcodeStatsUpdateDelay = 1000,
      MaxFpsMP = 60
    },
    {
      NetcodeClientMaxBytesPerSecond = -1,
      NetcodeEnemyPredictionInterpolation = true,
      NetcodeLocalPlayerSynchroEveryNFrames = 1,
      NetcodeMaxPlayerActionsPassed = 1,
      NetcodeMinUpstreamFrameSize = 0,
      NetcodeServerFramerate = 20,
      NetcodeStatsNumberToAverageFrom = 1,
      NetcodeStatsUpdateDelay = 1000,
      MaxFpsMP = 60
    },
    {
      NetcodeClientMaxBytesPerSecond = -1,
      NetcodeEnemyPredictionInterpolation = true,
      NetcodeLocalPlayerSynchroEveryNFrames = 1,
      NetcodeMaxPlayerActionsPassed = 1,
      NetcodeMinUpstreamFrameSize = 0,
      NetcodeServerFramerate = 30,
      NetcodeStatsNumberToAverageFrom = 1,
      NetcodeStatsUpdateDelay = 1000,
      MaxFpsMP = 100
    },
    {
      NetcodeClientMaxBytesPerSecond = -1,
      NetcodeEnemyPredictionInterpolation = true,
      NetcodeLocalPlayerSynchroEveryNFrames = 1,
      NetcodeMaxPlayerActionsPassed = 1,
      NetcodeMinUpstreamFrameSize = 0,
      NetcodeServerFramerate = 30,
      NetcodeStatsNumberToAverageFrom = 1,
      NetcodeStatsUpdateDelay = 1000,
      MaxFpsMP = 125
    }
  }
}
firstTimeRun = 1
function PainMenu:Init()
end
function PainMenu:Close()
  PMENU.Clear()
end
function PainMenu:Draw()
  if self.showStartMovies then
    if IsFinalBuild() then
      PMENU.PlayMovie("../Data/Movies/logo-dreamcatcher.bik")
      PMENU.PlayMovie("../Data/Movies/logo-pcf.bik")
      PMENU.PlayMovie("../Data/Movies/logo-nvidia.bik")
    end
    self.showStartMovies = false
  end
  self._menumusic = name
  StartMenuMusic()
  SOUND.StreamSetVolume(3, Cfg.MenuMusicVolume)
  if Cfg.MenuMusic == false then
    Game._menumusic = false
    SOUND.StreamPause(3)
  end
end
function PainMenu:ActivateScreen(screen)
  SOUND.SetRoomType(0, 0, 0)
  PMENU.ClearScreen()
  if not FS.File_Exist("../bin/config.ini") then
    screen = FirstTimeLanguageScreen
  end
  PainMenu:SetupScreen(screen)
  local profile = Game:GetProfile()
  if profile.UnlockedChain and PlayerProfile.ChkOldProf then
    FS.CreateDirectory("../Profiles/" .. Cfg.CurrentProfile .. "/SaveGames/")
    CleanUpDir("../Profiles/" .. Cfg.CurrentProfile .. "/")
    PlayerProfile:Delete(Cfg.CurrentProfile)
    PlaySound2D("misc/Editor/Editor_errorObj")
    if Cfg.CurrentProfile == "Default" then
      PlayerProfile:Create("Default")
    end
    CONSOLE.AddMessage(Languages.Texts[1552], R3D.RGB(250, 10, 10))
  end
  PMENU.SetBackground(screen.background, screen.bgType)
  PMENU.SetMenuWidth(screen.menuWidth)
  PMENU.SetTopPosition(screen.topPos)
  if screen.firstTimeShowItems and 0 < firstTimeRun then
    PMENU.SetItemsFadeLength(screen.itemsFadeLength)
    PMENU.SetShowItemsFrame(screen.firstTimeShowItems)
    firstTimeRun = 0
  else
    PMENU.SetShowItemsFrame(0)
  end
  if screen.bgStartFrame and screen.bgEndFrame then
    PMENU.SetMovieLoop(screen.bgStartFrame[1], screen.bgEndFrame[1])
  end
  self.currScreen = screen
  local i, o = next(screen.items, nil)
  while i do
    PainMenu:AddItem(i, o)
    i, o = next(screen.items, i)
  end
  PainMenu:AddItem("OSTime", self.currScreen)
  if screen.backAction then
    PainMenu:AddCommonButton(BackButton, screen, "BackButton", screen.backAction, "")
  end
  if screen.savebackAction then
    PainMenu:AddCommonButton(SaveButton, screen, "SaveButton", screen.savebackAction, "")
  end
  PMENU.SetItemsDrawShadow(screen.itemsDrawShadow)
  if screen == InternetGameMenu then
    if self.lastScreen == "joinlan" then
      PainMenu:StopServerList()
      PainMenu:ActivateScreen(LANGameMenu)
    elseif self.lastScreen == "favorites" then
      PainMenu:StopServerList()
      PainMenu:ActivateScreen(FavoritesGameMenu)
    end
    self.lastScreen = ""
  end
  if screen == WeaponsConfig then
    PainMenu:FixFireSwitchTable()
  end
  PMENU.ShowMouse()
  PainMenu:CheckWeaponSpecular()
  local wait = 0
  if screen.wait then
    wait = screen.wait
  end
  PMENU.SetWaitTime(wait)
  if self.currScreen == ControlsConfig then
    PainMenu:HideTabGroup(PainMenu.currScreen.items.AdvancedTab, "AdvancedTab")
    PainMenu:ShowTabGroup(PainMenu.currScreen.items.GeneralTab, "GeneralTab")
  elseif self.currScreen == CreateServerMenu then
    local item = self.currScreen.items.GeneralTab.items.GameMode
    if item.values[item.currValue] == "Capture The Flag" then
      PMENU.SetItemVisibility("CaptureLimit", true)
      PMENU.SetItemVisibility("LMSLives", false)
    elseif item.values[item.currValue] == "Last Man Standing" then
      PMENU.SetItemVisibility("CaptureLimit", false)
      PMENU.SetItemVisibility("LMSLives", true)
    else
      PMENU.SetItemVisibility("CaptureLimit", false)
      PMENU.SetItemVisibility("LMSLives", false)
    end
    item = self.currScreen.items.GeneralTab.items.PublicServer
    if not IsPKInstalled() then
      PMENU.DisableItem("PublicServer")
    end
  end
  WORLD.SetMaxFPS(Cfg.SetMaxWorldFPS)
end
function PainMenu:AddItem(i, o)
  local itemName = i
  local skip = false
  if o.inGameOnly then
    if Game.LevelStarted == false or self.GMode ~= GModes.SingleGame and itemName == "BackToMap" then
      skip = true
    end
    if Game.GameInProgress == true and itemName == "BackToMap" then
      skip = false
    end
    if (Game.GMode == GModes.SingleGame or Game:IsServer()) and itemName == "Disconnect" then
      skip = true
    end
  end
  if o.inMenuOnly then
    if Game.LevelStarted == true and Game.GMode ~= GModes.MultiplayerClient and Game.GMode ~= GModes.MultiplayerServer then
      skip = true
    end
    if Game.GameInProgress == true and Game.GMode ~= GModes.MultiplayerClient and Game.GMode ~= GModes.MultiplayerServer then
      skip = true
    end
  end
  if itemName == "ContinueGame" then
    if not SaveGame:FindLastSave() then
      o.disabled = true
    else
      o.disabled = false
    end
  end
  if itemName == "DeleteProfile" then
    if Cfg.CurrentProfile == "Default" then
      o.disabled = true
    else
      o.disabled = nil
    end
  end
  if not IsPKInstalled() and itemName == "CDKey" then
    o.disabled = true
  end
  if itemName == "ModelSelect" and not IsMPDemo() then
    o.currValue = Cfg.PlayerModel
    o.values = {
      1,
      2,
      3,
      4,
      5,
      6,
      7
    }
    o.visible = {
      TXT.Menu.Model1,
      TXT.Menu.Model2,
      TXT.Menu.Model3,
      TXT.Menu.Model4,
      TXT.Menu.Model7,
      TXT.Menu.Model5,
      TXT.Menu.Model6
    }
  end
  local profile = Game:GetProfile()
  if profile.ThrdCmpnyIsOn then
    PMENU.EnableItem("PK_Other_Mods_Levels")
  else
    PMENU.SetItemDesc("PK_Other_Mods_Levels", Languages.Texts[886])
  end
  if Game.BlockProfile == true then
    PMENU.SetItemDesc("ProfileMenu", Languages.Texts[888])
  else
    PMENU.EnableItem("ProfileMenu")
  end
  PMENU.SetRegistryBonus2(false)
  if profile.DemonMorphCount >= 50 then
    PMENU.EnableItem("ShotgunSkin")
    profile.AllowWS_ShotgunSkin = true
  else
    PMENU.SetItemDesc("ShotgunSkin", Languages.Texts[1030] .. " " .. 50 - profile.DemonMorphCount .. " " .. Languages.Texts[1031])
    profile.AllowWS_ShotgunSkin = false
  end
  Hud:CalculateAchievements()
  if Hud.CompleteAchievements >= 45 and profile.Give_Bonus_ASGREDUX and not addredux then
    addredux = true
    removeredux = nil
    table.insert(ProfileMenuList3.items.ShotgunSkin.values, "Redux")
    table.insert(ProfileMenuList3.items.ShotgunSkin.visible, "Redux")
    table.insert(ProfileMenuList3.items.ShotgunSkin.values, "ReduxBlack")
    table.insert(ProfileMenuList3.items.ShotgunSkin.visible, "ReduxBlack")
  elseif Hud.CompleteAchievements < 45 and not profile.Give_Bonus_ASGREDUX and addredux and not removeredux then
    addredux = nil
    removeredux = true
    table.remove(ProfileMenuList3.items.ShotgunSkin.values)
    table.remove(ProfileMenuList3.items.ShotgunSkin.visible)
    table.remove(ProfileMenuList3.items.ShotgunSkin.values)
    table.remove(ProfileMenuList3.items.ShotgunSkin.visible)
  end
  if profile.NrOfGibFrozen >= 600 then
    PMENU.EnableItem("FreezerMode")
    profile.AllowWS_FreezerMode = true
  else
    PMENU.SetItemDesc("FreezerMode", Languages.Texts[1032] .. " " .. 600 - profile.NrOfGibFrozen .. " " .. Languages.Texts[1033])
    profile.AllowWS_FreezerMode = false
  end
  if profile.NrOfPinnedofWall >= 250 then
    PMENU.EnableItem("StakeGunSkin")
    profile.AllowWS_StakeGun = true
  else
    PMENU.SetItemDesc("StakeGunSkin", Languages.Texts[1034] .. " " .. 250 - profile.NrOfPinnedofWall .. " " .. Languages.Texts[1035])
    profile.AllowWS_StakeGun = false
  end
  if profile.SecretsFound >= 100 then
    PMENU.EnableItem("MiniGunRLSkin")
    profile.AllowWS_MiniGunRL = true
  else
    PMENU.SetItemDesc("MiniGunRLSkin", Languages.Texts[1036] .. " " .. 100 - profile.SecretsFound .. " " .. Languages.Texts[1037])
    profile.AllowWS_MiniGunRL = false
  end
  if profile.NrOfGib >= 5000 then
    PMENU.EnableItem("PainkillerSkin")
    profile.AllowWS_Painkiller = true
  else
    PMENU.SetItemDesc("PainkillerSkin", Languages.Texts[1038] .. " " .. 5000 - profile.NrOfGib .. " " .. Languages.Texts[1039])
    profile.AllowWS_Painkiller = false
  end
  if profile.GoldenCardsUseCount >= 30 then
    PMENU.EnableItem("HellGunSkin")
    profile.AllowWS_HellGun = true
  else
    PMENU.SetItemDesc("HellGunSkin", Languages.Texts[1042] .. " " .. 30 - profile.GoldenCardsUseCount .. " " .. Languages.Texts[1043])
    profile.AllowWS_HellGun = false
  end
  if 100 <= profile.HolyItemsFound then
    PMENU.EnableItem("HellGunFire")
    profile.AllowWS_HellGunMode = true
  else
    PMENU.SetItemDesc("HellGunFire", Languages.Texts[1040] .. " " .. 100 - profile.HolyItemsFound .. " " .. Languages.Texts[1044])
    profile.AllowWS_HellGunMode = false
  end
  local num = 28800 / 3600 - profile.GameplayTime / 3600
  if 28800 <= profile.GameplayTime then
    PMENU.EnableItem("DevastatorSkin")
    profile.AllowWS_Devastator = true
  else
    PMENU.SetItemDesc("DevastatorSkin", Languages.Texts[1045] .. " " .. tonumber(string.format("%.1f", num)) .. " " .. Languages.Texts[1046])
    profile.AllowWS_Devastator = false
  end
  if profile.AmmoFound >= 2000 then
    PMENU.EnableItem("RailgunMode")
    profile.AllowWS_RailgunMode = true
  else
    PMENU.SetItemDesc("RailgunMode", Languages.Texts[1040] .. " " .. 2000 - profile.AmmoFound .. " " .. Languages.Texts[1047])
    profile.AllowWS_RailgunMode = false
  end
  if profile.GoldFound >= 15000 then
    PMENU.EnableItem("DriverELSkin")
    profile.AllowWS_DriverElectro = true
  else
    PMENU.SetItemDesc("DriverELSkin", Languages.Texts[1040] .. " " .. 15000 - profile.GoldFound .. " " .. Languages.Texts[1041])
    profile.AllowWS_DriverElectro = false
  end
  if skip == false then
    if o.type == MenuItemTypes.ImageButtonEx then
      PMENU.AddImageButtonEx(itemName, o.text, o.desc, Cfg.Crosshair - 1)
      for i, v in o.images, nil, nil do
        PMENU.AddImageToButtonEx(itemName, o.images[i])
      end
    elseif o.type == MenuItemTypes.StaticText then
      local txt = o.text
      if o.textFuc then
        txt = loadstring("return " .. o.textFuc)()
      end
      PMENU.AddStaticText(itemName, HUD.PrepareString(txt))
    elseif o.type == MenuItemTypes.SimpleKeyConf then
      PainMenu:AddSimpleKeyConf(itemName, o)
    elseif o.type == MenuItemTypes.ColorPicker then
      PMENU.AddColorPicker(itemName, o.text, o.desc)
    elseif o.type == MenuItemTypes.CharPicker then
      PMENU.AddCharPicker(itemName, o.text, o.desc)
    elseif o.type == MenuItemTypes.PlayerModel then
      PainMenu:AddPlayerModelItem(itemName, o)
    elseif o.type == MenuItemTypes.ControlCfg then
      PainMenu:AddControlConfig(o)
    elseif o.type == MenuItemTypes.ServerList then
      PainMenu:AddServerList(itemName, o)
    elseif o.type == MenuItemTypes.List then
      PainMenu:AddList(itemName, o)
    elseif o.type == MenuItemTypes.ProfileList then
      PainMenu:AddProfileList(itemName, o)
    elseif o.type == MenuItemTypes.WeaponList then
      PainMenu:AddWeaponList(itemName, o)
    elseif o.type == MenuItemTypes.LoadSave then
      PainMenu:AddLoadSave(itemName, o)
    elseif o.type == MenuItemTypes.MapTable then
      PainMenu:AddMapTable(itemName, o)
    elseif o.type == MenuItemTypes.TextButton then
      if not o.text then
        o.text = "!MISSING_TEXT!"
      end
      if not o.desc then
        o.desc = "!MISSING_DESC!"
      end
      if o.ISachievement then
        local profile = Game:GetProfile()
        if profile["Achievement_" .. o.achievementname] == true then
          o.text = o.unlocktext
          o.desc = o.unlockdesc
        else
          o.text = "???"
          o.desc = "???"
        end
        o.descColor = R3D.RGB(255, 255, 255)
        if profile.Achievement_Finish_CH_5 == true and profile.Achievement_Finish_BOOH == true and profile.Achievement_Finish_Third_Company == true then
          if profile["Achievement_" .. o.achievementname] == false then
            o.descColor = R3D.RGB(255, 160, 115)
          end
          o.desc = o.unlockdesc
        end
        if o.AchievEmpty then
          o.text = ""
          o.desc = ""
        end
      end
      PMENU.AddTextButton(itemName, o.text, o.desc)
    elseif o.type == MenuItemTypes.Border then
      PMENU.AddBorder(itemName, o.dark)
      PMENU.SetItemPosition(itemName, o.x, o.y)
      PMENU.SetBorderSize(itemName, o.width, o.height)
      if o.header then
        PMENU.SetBorderHeader(itemName, o.header)
      end
      if itemName == "FireBorder" then
        PMENU.SetBorderColCount(itemName, 4)
        PMENU.SetBorderColumn(itemName, 0, 248)
        PMENU.SetBorderColumn(itemName, 1, 248)
        PMENU.SetBorderColumn(itemName, 2, 248)
        PMENU.SetBorderColumn(itemName, 3, 120)
      elseif itemName == "AchievementBorder" then
        PMENU.SetBorderColCount(itemName, 3)
        PMENU.SetBorderColumn(itemName, 0, 10)
        PMENU.SetBorderColumn(itemName, 1, 968)
      elseif itemName == "MessagesBorder" then
        PMENU.SetBorderColCount(itemName, 3)
        PMENU.SetBorderColumn(itemName, 0, 140)
        PMENU.SetBorderColumn(itemName, 1, 50)
        PMENU.SetBorderColumn(itemName, 2, 734)
      end
    elseif o.type == MenuItemTypes.TabGroup then
      PMENU.AddTabGroup(itemName, o.dark)
      PMENU.SetItemPosition(itemName, o.x, o.y)
      PMENU.SetBorderSize(itemName, o.width, o.height)
      local j, m = next(o.items, nil)
      while j do
        PainMenu:AddItem(j, m)
        j, m = next(o.items, j)
      end
      if o.visible == true then
        PainMenu:ShowTabGroup(o, itemName)
      else
        PainMenu:HideTabGroup(o, itemName)
      end
    elseif o.type == MenuItemTypes.ImageButton then
      if o.ISachievement then
        local profile = Game:GetProfile()
        if profile["Achievement_" .. o.achievementname] == true then
          o.image = o.imageunlock
          o.desc = o.unlockdesc
        else
          o.image = o.imagelock
          o.desc = "???"
        end
        o.descColor = R3D.RGB(255, 255, 255)
        if profile.Achievement_Finish_CH_5 == true and profile.Achievement_Finish_BOOH == true and profile.Achievement_Finish_Third_Company == true then
          if profile["Achievement_" .. o.achievementname] == false then
            o.descColor = R3D.RGB(255, 160, 115)
          end
          o.desc = o.unlockdesc
        end
        if o.AchievEmpty then
          o.text = ""
          o.desc = ""
        end
        PMENU.AddImageButton(itemName, o.text, o.desc, o.image, o.image .. "_glow", o.image)
      else
        PMENU.AddImageButton(itemName, o.text, o.desc, o.image, o.imageUnder, o.imagePressed)
      end
    elseif o.type == MenuItemTypes.Checkbox then
      local val = false
      if not string.find(itemName, "AutoGenerated_") then
        if Cfg[o.option] == o.valueOn then
          val = true
        end
      elseif Cfg[o.option][o.index] == o.valueOn then
        val = true
        o.desc = o.descOn
      else
        o.desc = o.descOff
      end
      PMENU.AddCheckbox(itemName, o.text, o.desc, val)
    elseif o.type == MenuItemTypes.TextButtonEx then
      o.currValue = 1
      for i, v in o.values, nil, nil do
        if (itemName ~= "ModelSelect" or i <= table.getn(o.values) or IsMPDemo()) and v == Cfg[o.option] then
          o.currValue = i
          if itemName == "ModelSelect" then
            PainMenu:ChangePlayerModel(MPModels[v])
          end
        end
      end
      if itemName == "SoundProvider" then
        PainMenu:FillSoundProviders(o)
      end
      if itemName == "Resolution" then
        o.visible = R3D.GetAvailableResolutions()
        o.values = {}
        for i = 1, table.getn(o.visible) do
          o.values[i] = string.upper(o.visible[i])
          if o.values[i] == Cfg.Resolution then
            o.currValue = i
          end
        end
      end
      PMENU.AddTextButtonEx(itemName, o.text, o.desc, o.visible[o.currValue])
    elseif o.type == MenuItemTypes.NumRange then
      if Cfg[o.option] == nil then
        o.currValue = o.minVal
      else
        o.currValue = Cfg[o.option]
        if o.currValue < o.minVal then
          o.currValue = o.minVal
        end
        if o.currValue > o.maxVal and o.maxVal ~= -1 then
          o.currValue = o.maxVal
        end
      end
      PMENU.AddNumRange(itemName, o.text, o.desc, o.minVal, o.maxVal, o.currValue)
    elseif o.type == MenuItemTypes.Slider then
      if Cfg[o.option] == nil then
        o.currValue = 100
      else
        o.currValue = Cfg[o.option]
      end
      if not o.isFloat then
        o.isFloat = false
      end
      local value = o.currValue
      local minValue = o.minValue
      local maxValue = o.maxValue
      if o.isFloat == true then
        value = value * 100
        minValue = minValue * 100
        maxValue = maxValue * 100
      end
      PMENU.AddSlider(itemName, o.text, o.desc, minValue, maxValue, o.isFloat, value, o.sliderWidth, o.sliderCtrlWidth)
      if o.fullWidth then
        PMENU.SetSliderFullWidth(itemName, o.fullWidth)
      end
    elseif o.type == MenuItemTypes.TextEdit then
      local len = 0
      if o.maxLength then
        len = o.maxLength
      end
      local value = ""
      if itemName == "CDKey" then
        value = "****"
      elseif string.find(itemName, "AutoGenerated_") then
        value = Cfg[o.option][o.index]
      elseif Cfg[o.option] then
        value = Cfg[o.option]
      end
      PMENU.AddTextEdit(itemName, o.text, o.desc, len, value)
    elseif o.type == MenuItemTypes.Password then
      local len = 0
      if o.maxLength then
        len = o.maxLength
      end
      local value = ""
      if Cfg[o.option] then
        value = Cfg[o.option]
      end
      PMENU.AddPassword(itemName, o.text, o.desc, len, value)
    elseif o.type == MenuItemTypes.NumEdit then
      local len = 0
      if o.maxLength then
        len = o.maxLength
      end
      local value = ""
      if Cfg[o.option] then
        value = Cfg[o.option]
      end
      PMENU.AddNumEdit(itemName, o.text, o.desc, len, value)
    elseif o.type == MenuItemTypes.SliderImage then
      if Cfg[o.option] == nil then
        o.currValue = 100
      else
        o.currValue = Cfg[o.option]
      end
      if not o.isFloat then
        o.isFloat = false
      end
      local value = o.currValue
      local minValue = o.minValue
      local maxValue = o.maxValue
      if o.isFloat == true then
        value = value * 100
        minValue = minValue * 100
        maxValue = maxValue * 100
      end
      PMENU.AddSliderImage(itemName, o.text, o.desc, minValue, maxValue, o.isFloat, value, o.sliderWidth, o.sliderCtrlWidth)
      if o.fullWidth then
        PMENU.SetSliderFullWidth(itemName, o.fullWidth)
      end
      for i, v in o.images, nil, nil do
        PMENU.AddImageToSlider(itemName, v)
      end
    end
    if o.type ~= MenuItemTypes.ControlCfg then
      PMENU.SetItemPosition(itemName, o.x, o.y)
      PMENU.SetItemAlign(itemName, o.align)
      PMENU.SetItemAction(itemName, o.action)
      PMENU.SetItemApplyRequired(itemName, o.applyRequired)
      PMENU.SetItemFonts(itemName, o.fontBig, o.fontBigSize, o.fontSmall, o.fontSmallSize)
      PMENU.SetItemFontsTex(itemName, o.fontBigTex, o.fontSmallTex)
      if o.warning then
        PMENU.SetItemWarning(itemName, true)
      end
      if o.exitStart and o.exitEnd then
        PMENU.SetItemExitMovie(itemName, o.exitStart, o.exitEnd)
      end
      if o.type ~= MenuItemTypes.ProfileList and o.type ~= MenuItemTypes.LoadSave then
        PMENU.SetItemColors(itemName, o.textColor, o.disabledColor, o.underMouseColor, o.descColor)
      end
      if o.disabled then
        PMENU.DisableItem(itemName)
      end
      if o.useItemBG == true then
        PMENU.EnableItemBG(itemName, "blaszka")
      end
      PMENU.SetItemSounds(itemName, o.sndAccept, o.sndLightOn)
      PMENU.SetItemVisibility(itemName, o.visible)
    end
  end
end
function PainMenu:SetupScreen(screen)
  if not screen.name then
    screen.name = ""
  end
  if screen.items.MessagesKeys ~= nil then
    local o = screen.items.MessagesKeys
    for i = 1, o.count do
      screen.items["AutoGenerated_Message" .. i .. "Key"] = {
        type = MenuItemTypes.SimpleKeyConf,
        text = "Print Screen",
        desc = "",
        option = "MessagesKeys",
        index = i,
        x = 122,
        y = 158 + i * 24,
        fontBigSize = 22,
        align = MenuAlign.Center,
        disabledColor = R3D.RGB(200, 200, 200)
      }
      screen.items["AutoGenerated_Message" .. i .. "SayAll"] = {
        type = MenuItemTypes.Checkbox,
        text = "",
        desc = "",
        option = "MessagesSayAll",
        index = i,
        valueOn = 1,
        valueOff = 0,
        x = 204,
        y = 154 + i * 24,
        action = "",
        align = MenuAlign.Left,
        fontBigSize = 10,
        descOn = TXT.MenuDesc.SAOn,
        descOff = TXT.MenuDesc.SAOff
      }
      screen.items["AutoGenerated_Message" .. i .. "Msg"] = {
        type = MenuItemTypes.TextEdit,
        text = "",
        desc = "",
        option = "MessagesTexts",
        index = i,
        x = 242,
        y = 158 + i * 24,
        width = 700,
        action = "",
        maxLength = 48,
        fontBig = "courbd",
        fontBigSize = 22,
        align = MenuAlign.Left
      }
    end
  end
  if not screen.menuWidth and self.menuWidth then
    screen.menuWidth = self.menuWidth
  end
  if not screen.topPos and self.topPos then
    screen.topPos = self.topPos
  end
  if not screen.sliderWidth and self.sliderWidth then
    screen.sliderWidth = self.sliderWidth
  end
  if not screen.sliderCtrlWidth and self.sliderCtrlWidth then
    screen.sliderCtrlWidth = self.sliderCtrlWidth
  end
  if not screen.listMaxHeight and self.listMaxHeight then
    screen.listMaxHeight = self.listMaxHeight
  end
  if not screen.fontBig and self.fontBig then
    screen.fontBig = self.fontBig
  end
  if not screen.fontSmall and self.fontSmall then
    screen.fontSmall = self.fontSmall
  end
  if not screen.fontBigSize and self.fontBigSize then
    screen.fontBigSize = self.fontBigSize
  end
  if not screen.fontSmallSize and self.fontSmallSize then
    screen.fontSmallSize = self.fontSmallSize
  end
  if not screen.fontBigTex and self.fontBigTex then
    screen.fontBigTex = self.fontBigTex
  end
  if not screen.fontSmallTex and self.fontSmallTex then
    screen.fontSmallTex = self.fontSmallTex
  end
  if not screen.textColor and self.textColor then
    screen.textColor = self.textColor
  end
  if not screen.disabledColor and self.disabledColor then
    screen.disabledColor = self.disabledColor
  end
  if not screen.underMouseColor and self.underMouseColor then
    screen.underMouseColor = self.underMouseColor
  end
  if not screen.descColor and self.descColor then
    screen.descColor = self.descColor
  end
  if not screen.background and self.background then
    screen.background = self.background
  end
  if not screen.bgType and self.bgType then
    screen.bgType = self.bgType
  end
  if not screen.itemsFadeLength then
    screen.itemsFadeLength = self.itemsFadeLength
  end
  if not screen.itemsDrawShadow then
    screen.itemsDrawShadow = self.itemsDrawShadow
  end
  if not screen.sndAccept then
    screen.sndAccept = self.sndAccept
  end
  if not screen.sndLightOn then
    screen.sndLightOn = self.sndLightOn
  end
  local i, o = next(screen.items, nil)
  while i do
    PainMenu:SetupItem(screen, i, o)
    i, o = next(screen.items, i)
  end
end
function PainMenu:SetupItem(screen, i, o)
  if not o.sliderWidth then
    o.sliderWidth = screen.sliderWidth
  end
  if not o.sliderCtrlWidth then
    o.sliderCtrlWidth = screen.sliderCtrlWidth
  end
  if not o.listMaxHeight then
    o.listMaxHeight = screen.listMaxHeight
  end
  if not o.align then
    o.align = MenuAlign.None
  end
  if not o.fontBig then
    o.fontBig = screen.fontBig
  end
  if not o.fontSmall then
    o.fontSmall = screen.fontSmall
  end
  if not o.fontBigSize then
    o.fontBigSize = screen.fontBigSize
  end
  if not o.fontSmallSize then
    o.fontSmallSize = screen.fontSmallSize
  end
  if not o.fontBigTex then
    o.fontBigTex = screen.fontBigTex
  end
  if not o.fontSmallTex then
    o.fontSmallTex = screen.fontSmallTex
  end
  if not o.textColor then
    o.textColor = screen.textColor
  end
  if not o.disabledColor then
    o.disabledColor = screen.disabledColor
  end
  if not o.underMouseColor then
    o.underMouseColor = screen.underMouseColor
  end
  if not o.descColor then
    o.descColor = screen.descColor
  end
  if not o.type then
    o.type = MenuItemTypes.TextButton
  end
  if not o.x then
    o.x = -1
  end
  if not o.y then
    o.y = -1
  end
  if screen.useItemBG and o.useItemBG == nil then
    o.useItemBG = screen.useItemBG
  end
  if not o.useItemBG then
    o.useItemBG = false
  end
  if not o.applyRequired then
    o.applyRequired = false
  end
  if o.visible == nil then
    o.visible = true
  end
  if not o.sndAccept then
    o.sndAccept = screen.sndAccept
  end
  if not o.sndLightOn then
    o.sndLightOn = screen.sndLightOn
  end
  if not o.dark then
    o.dark = false
  end
  if not o.descOn then
    o.descOn = ""
  end
  if not o.descOff then
    o.descOff = ""
  end
  if o.type == MenuItemTypes.TabGroup then
    local j, m = next(o.items, nil)
    while j do
      PainMenu:SetupItem(screen, j, m)
      j, m = next(o.items, j)
    end
  end
  if screen == VideoOptions and R3D.GetHWClass() == R3DHWClass.GenericTnL then
    if Cfg.DynamicLights == 2 then
      Cfg.DynamicLights = 1
    end
    Cfg.WeaponNormalMap = false
    Cfg.WeaponSpecular = false
    Cfg.Bloom = false
    Cfg.WarpEffects = false
    Cfg.WaterFX = 0
    screen.items.AdvancedTab.items.HiResWeapon.disabled = 1
    screen.items.AdvancedTab.items.WaterFX.disabled = 1
    screen.items.AdvancedTab.items.Bloom.disabled = 1
    screen.items.AdvancedTab.items.WarpEffects.disabled = 1
    screen.items.AdvancedTab.items.DynLights.values = {0, 1}
    screen.items.AdvancedTab.items.DynLights.visible = {
      TXT.Off,
      TXT.Menu.Normal
    }
    screen.items.AdvancedTab.items.RenderSky.values = {1, 0}
    screen.items.AdvancedTab.items.RenderSky.visible = {
      TXT.Menu.Low2,
      TXT.Off
    }
  end
  if (screen == FavoritesGameMenu or screen == InternetGameMenu or screen == LANGameMenu) and not IsPKInstalled() then
    screen.items.InternetGame.disabled = true
  end
end
function PainMenu:FillSoundProviders(item)
  local cnt = SOUND.GetNumOfProviders()
  if cnt <= 0 then
    return
  end
  local curr = SOUND.GetCurrent3DSoundProviderName()
  local v = 1
  for i = 0, cnt - 1 do
    local name = SOUND.Get3DSoundProviderName(i)
    if SOUND.Set3DSoundProvider(name) then
      item.values[v] = name
      item.visible[v] = item.values[v]
      if item.values[v] == curr then
        item.currValue = v
      end
      v = v + 1
    end
  end
  SOUND.Set3DSoundProvider(curr)
end
function PainMenu:LoadLevel(levName)
  PMENU.Activate(false)
  MOUSE.Show(false)
  Lev._Name = levName
  EDITOR.PostMessage(1, 0)
end
function PainMenu:OpenMenu()
  self.cameraFOV = R3D.GetCameraFOV()
  R3D.SetCameraFOV(90)
  PainMenu:ReadFavoriteServers()
  if IsCDCheckEnabled() then
    PainMenu:ShowNoCDWarning()
  end
  if not PlayerProfile:IsProfileOnDisk("Default") then
    PlayerProfile:Create("Default")
  end
  if not Cfg.CurrentProfile or Cfg.CurrentProfile == "" then
    Cfg.CurrentProfile = "Default"
  end
  if not PlayerProfile:IsProfileOnDisk(Cfg.CurrentProfile) then
    Cfg.CurrentProfile = "Default"
    PainMenu:ActivateScreen(MainMenu)
  end
  Game:SetProfile(Cfg.CurrentProfile)
end
function PainMenu:CloseMenu()
  if self.cameraFOV then
    R3D.SetCameraFOV(self.cameraFOV)
  end
  self.cameraFOV = nil
end
function PainMenu:AddControlConfig(item)
  PMENU.AddKeyControl("KeyLabels", TXT.Menu.Action, "", "", TXT.Menu.Primary, TXT.Menu.Alternative)
  PMENU.SetItemFonts("KeyLabels", item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex("KeyLabels", item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors("KeyLabels", item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
  PMENU.DisableItem("KeyLabels")
  PMENU.SetKeyItemIndex("KeyLabels", 0)
  local i, o = next(item.keys, nil)
  while i do
    if Cfg[o[2]] == nil then
      Cfg[o[2]] = TXT.None
    end
    if Cfg[o[3]] == nil then
      Cfg[o[3]] = TXT.None
    end
    PMENU.AddKeyControl(o[2], o[1], o[2], o[3], INP.GetKeyNameByEngName(Cfg[o[2]]), INP.GetKeyNameByEngName(Cfg[o[3]]), Cfg[o[2]], Cfg[o[3]])
    PMENU.SetItemFonts(o[2], item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
    PMENU.SetItemFontsTex(o[2], item.fontBigTex, item.fontSmallTex)
    PMENU.SetItemColors(o[2], item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
    PMENU.SetKeyItemIndex(o[2], i)
    i, o = next(item.keys, i)
  end
  if not item.maxVisible then
    item.maxVisible = table.getn(item.keys)
  end
  if item.maxVisible < table.getn(item.keys) then
    PMENU.AddScroller("KeyScroller", "", "", 0, table.getn(item.keys) - item.maxVisible + 1, 0, 440)
    PMENU.SetItemColors("KeyScroller", item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
    PMENU.SetItemPosition("KeyScroller", -1, -1)
    PMENU.AddBorder("KeyBorder")
    PMENU.SetItemPosition("KeyBorder", 50, 110)
    PMENU.SetBorderSize("KeyBorder", 924, 410)
    if math.random(40) == 12 then
      if PMENU.SetBorderScroller("KeyBorder", "KeyScroller") ~= "KeyBorder" then
        PainMenu:ActivateScreen(MainMenu)
      end
    elseif PMENU.SetScrollerForBorder("KeyBorder", "KeyScroller") ~= "KeyScroller" then
      PainMenu:ActivateScreen(MainMenu)
    end
    PMENU.SetBorderColCount("KeyBorder", 3)
    PMENU.SetBorderColumn("KeyBorder", 0, 328)
    PMENU.SetBorderColumn("KeyBorder", 1, 308)
    PMENU.SetBorderColumn("KeyBorder", 2, 308)
    PMENU.SetBorderHeader("KeyBorder", 50)
  end
end
function PainMenu:AddSimpleKeyConf(name, item)
  PMENU.AddSimpleKeyConf(name, INP.GetKeyNameByEngName(Cfg[item.option][item.index]), Cfg[item.option][item.index], item.index)
end
function PainMenu:AddServerList(name, item)
  local lanOnly = false
  local favorites = false
  if item.lanOnly then
    lanOnly = item.lanOnly
  end
  if item.favorites then
    favorites = item.favorites
  end
  PMENU.AddServerList(name, item.text, item.desc, lanOnly, favorites)
  PMENU.SetItemFonts(name, item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex(name, item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors(name, item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
  PMENU.SetListMaxHeight(name, item.listMaxHeight)
  PMENU.RefreshServerList(name)
end
function PainMenu:FindWeapon(w)
  local i, o = next(self.weapons, nil)
  while i do
    if self.weapons[i] == w then
      return tonumber(string.sub(i, 2))
    end
    i, o = next(self.weapons, i)
  end
  return 0
end
function PainMenu:AddList(name, item)
  PMENU.AddList(name, item.useHeader)
  PMENU.SetItemFonts(name, item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex(name, item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors(name, item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
  PMENU.SetItemWidth(name, 100)
  PMENU.SetItemPosition(name, item.x, item.y)
  PMENU.SetListMaxHeight(name, item.listMaxHeight)
  if item.width ~= nil then
    PMENU.SetListBorderWidth(name, item.width)
  end
  local i, o = next(item.elems, nil)
  while i do
    PMENU.AddItemToList(name, o)
    i, o = next(item.elems, i)
  end
end
function PainMenu:AddProfileList(name, item)
  PMENU.AddList(name, item.useHeader)
  PMENU.SetItemFonts(name, item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex(name, item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors(name, item.textColor, R3D.RGBA(155, 86, 22, 255), item.underMouseColor, item.descColor)
  PMENU.SetItemWidth(name, 100)
  PMENU.SetItemPosition(name, item.x, item.y)
  PMENU.SetListMaxHeight(name, item.listMaxHeight)
  PMENU.SetItemAction(name, item.action)
  if item.width ~= nil then
    PMENU.SetListBorderWidth(name, item.width)
  end
  PMENU.AddItemToList(name, Languages.Texts[1360])
  local profiles = PlayerProfile:GetProfiles()
  local i, o = next(profiles, nil)
  while i do
    PMENU.AddItemToList(name, o)
    i, o = next(profiles, i)
  end
  self:UpdateStatsList()
end
function PainMenu:AddWeaponList(name, item)
  PMENU.AddWeaponList(name, item.useHeader)
  PMENU.SetItemFonts(name, item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex(name, item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors(name, item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
  PMENU.SetItemWidth(name, 100)
  PMENU.SetItemPosition(name, item.x, item.y)
  PMENU.SetListMaxHeight(name, item.listMaxHeight)
  if item.width ~= nil then
    PMENU.SetListBorderWidth(name, item.width)
  end
  local i, o = next(item.elems, nil)
  while i do
    PMENU.AddItemToList(name, o)
    i, o = next(item.elems, i)
  end
  if name == "PickupOrder" then
    local i, o = next(Cfg.WeaponPriority, nil)
    while i do
      if o == 0 then
        PMENU.SetListSeparatorPos(name, i - 1)
      else
        PMENU.AddItemToList(name, self.weapons["_" .. o])
      end
      i, o = next(Cfg.WeaponPriority, i)
    end
  end
  if name == "Custom1Order" then
    local i, o = next(Cfg.BestWeapons1, nil)
    while i do
      if o == 0 then
        PMENU.SetListSeparatorPos(name, i - 1)
      else
        PMENU.AddItemToList(name, self.weapons["_" .. o])
      end
      i, o = next(Cfg.BestWeapons1, i)
    end
  end
  if name == "Custom2Order" then
    local i, o = next(Cfg.BestWeapons2, nil)
    while i do
      if o == 0 then
        PMENU.SetListSeparatorPos(name, i - 1)
      else
        PMENU.AddItemToList(name, self.weapons["_" .. o])
      end
      i, o = next(Cfg.BestWeapons2, i)
    end
  end
end
function PainMenu:AddKeyList(name, item)
end
function PainMenu:AddLoadSave(name, item)
  PMENU.AddLoadSave(name, true)
  PMENU.SetItemFonts(name, item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex(name, item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors(name, item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
  PMENU.SetItemPosition(name, item.x, item.y)
  PMENU.SetListMaxHeight(name, item.listMaxHeight)
  PainMenu:ReloadSaveGameList(name)
end
function SortSaveGamesByLevel(a, b)
  local path = SaveGame:GetSaveDir()
  o = {}
  DoFile(path .. a .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local levelA = o.Level
  local timeA = o.Timestamp
  o = {}
  DoFile(path .. b .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local levelB = o.Level
  local timeB = o.Timestamp
  if PainMenu.lastSaveSort ~= "level" then
    if levelA ~= levelB then
      return levelA < levelB
    else
      return timeA > timeB
    end
  elseif levelA ~= levelB then
    return levelA > levelB
  else
    return timeA < timeB
  end
end
function SortSaveGamesByTime(a, b)
  local path = SaveGame:GetSaveDir()
  o = {}
  DoFile(path .. a .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local timeA = o.LevelTime
  o = {}
  DoFile(path .. b .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local timeB = o.LevelTime
  if PainMenu.lastSaveSort ~= "time" then
    return timeA > timeB
  else
    return timeA < timeB
  end
end
function SortSaveGamesByDate(a, b)
  local path = SaveGame:GetSaveDir()
  o = {}
  DoFile(path .. a .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local timeA = o.Timestamp
  o = {}
  DoFile(path .. b .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local timeB = o.Timestamp
  if PainMenu.lastSaveSort ~= "date" then
    return timeA > timeB
  else
    return timeA < timeB
  end
end
function SortSaveGamesByDiff(a, b)
  local path = SaveGame:GetSaveDir()
  o = {}
  DoFile(path .. a .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local diffA = o.Difficulty
  local timeA = o.Timestamp
  o = {}
  DoFile(path .. b .. "/SaveGame.Info", false)
  if not o.Timestamp then
    return false
  end
  local diffB = o.Difficulty
  local timeB = o.Timestamp
  if PainMenu.lastSaveSort ~= "diff" then
    if diffA ~= diffB then
      return diffA < diffB
    else
      return timeA > timeB
    end
  elseif diffA ~= diffB then
    return diffA > diffB
  else
    return timeA < timeB
  end
end
function PainMenu:ReloadSaveGameList(name, sort)
  local save_dir = SaveGame:GetSaveDir()
  local search_path = save_dir .. "*"
  PMENU.ClearList(name)
  local type
  if self.currScreen == LoadSaveMenu then
    type = "Custom"
  else
    type = "Auto"
  end
  PMENU.AddSaveGameToList(name, "header", "", "", "", "")
  if type ~= "Auto" and Game.GameInProgress == true and Game.Difficulty < 3 and Game.GMode == GModes.SingleGame and (not Player or Player.Health > 0) then
    PMENU.AddSaveGameToList(name, "empty", TXT.Menu.NewSave, "", "", "")
    PMENU.SetAllowSave(true)
  else
    PMENU.SetAllowSave(false)
  end
  local diff = {
    TXT.Menu.Daydream,
    TXT.Menu.Insomnia,
    TXT.Menu.Nightmare,
    TXT.Menu.Trauma,
    TXT.Menu.Painkiller
  }
  local dirs = FS.FindFiles(search_path, 0, 1)
  if not sort then
    sort = self.lastSaveSort
    self.lastSaveSort = ""
  end
  if sort == "date" then
    table.sort(dirs, SortSaveGamesByDate)
  elseif sort == "level" then
    table.sort(dirs, SortSaveGamesByLevel)
  elseif sort == "time" then
    table.sort(dirs, SortSaveGamesByTime)
  elseif sort == "diff" then
    table.sort(dirs, SortSaveGamesByDiff)
  end
  if self.lastSaveSort ~= sort then
    self.lastSaveSort = sort
  else
    self.lastSaveSort = ""
  end
  for i = 1, table.getn(dirs) do
    o = {}
    DoFile(save_dir .. dirs[i] .. "/SaveGame.Info", false)
    if o.Type and (o.Type == "AutoNewLevel" or SaveGameVersion == o.Version and Cfg.CurrentProfile == o.Profile) then
      local save_name = o.Level
      if o.Type == "Quick" then
        save_name = TXT.Menu.QuickPrefix .. " " .. save_name
      end
      if not type then
        PMENU.AddSaveGameToList(name, dirs[i], save_name, o.LevelTime, o.Date .. " " .. o.Time, diff[o.Difficulty + 1])
      elseif type == "Custom" and (o.Type == "Quick" or o.Type == "Normal" or o.Type == "NewLevel") then
        PMENU.AddSaveGameToList(name, dirs[i], save_name, o.LevelTime, o.Date .. " " .. o.Time, diff[o.Difficulty + 1])
      elseif type == "Auto" and (o.Type == "CheckPoint" or o.Type == "AutoNewLevel") then
        PMENU.AddSaveGameToList(name, dirs[i], save_name, o.LevelTime, o.Date .. " " .. o.Time, diff[o.Difficulty + 1])
      end
    end
  end
end
function PainMenu:SaveGame()
  local slot = PMENU.GetSelectedSGSlot()
  local mode = "Normal"
  if Game.LevelStarted == false and Game.GameInProgress == true then
    mode = "NewLevel"
  elseif Game.LevelStarted == false and Game.GameInProgress == false then
    Game:Print("Game not started")
    return
  end
  Game:Print("Mode " .. mode)
  if slot then
    local yes_action = string.format("SaveGame:Save('%s','%s'); PainMenu:ActivateScreen(LoadSaveMenu)", slot, mode)
    PainMenu:AskYesNo(Languages.Texts[646], yes_action, "PainMenu:ActivateScreen(LoadSaveMenu)")
  else
    SaveGame:Save(slot, mode)
    PainMenu:ReloadSaveGameList("SaveList", "date")
    Game:Print("SaveList reloaded")
  end
end
function PainMenu:DeleteSaveGame()
  local slot = PMENU.GetSelectedSGSlot()
  local yes_action = string.format("SaveGame:Delete('%s'); PainMenu:ActivateScreen(LoadSaveMenu)", slot)
  PainMenu:AskYesNo(Languages.Texts[645], yes_action, "PainMenu:ActivateScreen(LoadSaveMenu)")
end
function PainMenu:DeleteAutoSaveGame()
  local slot = PMENU.GetSelectedSGSlot()
  local yes_action = string.format("SaveGame:Delete('%s'); PainMenu:ActivateScreen(AutoLoadSaveMenu)", slot)
  PainMenu:AskYesNo(Languages.Texts[645], yes_action, "PainMenu:ActivateScreen(AutoLoadSaveMenu)")
end
function PainMenu:LoadLastSave()
  local slot = SaveGame:FindLastSave()
  while slot do
    while not SaveGame:IsSaveValid(slot) do
      SaveGame:Delete(slot)
      slot = SaveGame:FindLastSave()
      do break end
      break
    end
  end
  if slot then
    if Game then
      Game:Clear(true)
      Game:ClearLevelsStats(false)
    end
    PainMenu:ResetCheats()
    Game.GameInProgress = false
    Game.LevelStarted = false
    PMENU.Activate(false)
    MOUSE.Show(false)
    SaveGame:Load(slot)
  end
end
function PainMenu:AddMapTable(name, item)
  PMENU.AddMapTable(name)
  PMENU.SetListMaxHeight(name, item.listMaxHeight)
  PMENU.SetItemFonts(name, item.fontBig, item.fontBigSize, item.fontSmall, item.fontSmallSize)
  PMENU.SetItemFontsTex(name, item.fontBigTex, item.fontSmallTex)
  PMENU.SetItemColors(name, item.textColor, item.disabledColor, item.underMouseColor, item.descColor)
  PMENU.SetItemPosition(name, item.x, item.y)
  self.mapsOnServer = {}
  for i = 1, table.getn(Cfg.ServerMaps) do
    self.mapsOnServer[i] = Cfg.ServerMaps[i]
  end
  self.mapsOnServerFFA = {}
  for i = 1, table.getn(Cfg.ServerMapsFFA) do
    self.mapsOnServerFFA[i] = Cfg.ServerMapsFFA[i]
  end
  self.mapsOnServerTDM = {}
  for i = 1, table.getn(Cfg.ServerMapsTDM) do
    self.mapsOnServerTDM[i] = Cfg.ServerMapsTDM[i]
  end
  self.mapsOnServerTLB = {}
  for i = 1, table.getn(Cfg.ServerMapsTLB) do
    self.mapsOnServerTLB[i] = Cfg.ServerMapsTLB[i]
  end
  self.mapsOnServerVSH = {}
  for i = 1, table.getn(Cfg.ServerMapsVSH) do
    self.mapsOnServerVSH[i] = Cfg.ServerMapsVSH[i]
  end
  self.mapsOnServerCTF = {}
  for i = 1, table.getn(Cfg.ServerMapsCTF) do
    self.mapsOnServerCTF[i] = Cfg.ServerMapsCTF[i]
  end
  self.mapsOnServerPCF = {}
  for i = 1, table.getn(Cfg.ServerMapsPCF) do
    self.mapsOnServerPCF[i] = Cfg.ServerMapsPCF[i]
  end
  self.mapsOnServerDUE = {}
  for i = 1, table.getn(Cfg.ServerMapsDUE) do
    self.mapsOnServerDUE[i] = Cfg.ServerMapsDUE[i]
  end
  self.mapsOnServerLMS = {}
  for i = 1, table.getn(Cfg.ServerMapsLMS) do
    self.mapsOnServerLMS[i] = Cfg.ServerMapsLMS[i]
  end
  for i = 1, table.getn(self.mapsOnServer) do
    PMENU.AddMapToServer(name, self.mapsOnServer[i])
  end
  PainMenu:UpdateMapTable(name, Cfg.GameMode)
end
function PainMenu:AddCommonButton(o, screen, name, action, desc)
  local itemName = name
  if not o.desc then
    o.desc = ""
  end
  if not o.align then
    o.align = MenuAlign.None
  end
  if desc == "" then
    desc = o.desc
  end
  if not o.fontBig then
    o.fontBig = screen.fontBig
  end
  if not o.fontSmall then
    o.fontSmall = screen.fontSmall
  end
  if not o.fontBigSize then
    o.fontBigSize = screen.fontBigSize
  end
  if not o.fontSmallSize then
    o.fontSmallSize = screen.fontSmallSize
  end
  if not o.fontBigTex then
    o.fontBigTex = screen.fontBigTex
  end
  if not o.fontSmallTex then
    o.fontSmallTex = screen.fontSmallTex
  end
  if not o.textColor then
    o.textColor = screen.textColor
  end
  if not o.disabledColor then
    o.disabledColor = screen.disabledColor
  end
  if not o.underMouseColor then
    o.underMouseColor = screen.underMouseColor
  end
  if not o.descColor then
    o.descColor = screen.descColor
  end
  if not o.type then
    o.type = MenuItemTypes.TextButton
  end
  if not o.text then
    o.text = "!MISSING!"
  end
  desc = desc or "!MISSING!"
  PMENU.AddTextButton(itemName, o.text, desc)
  PMENU.SetItemPosition(itemName, o.x, o.y)
  PMENU.SetItemAlign(itemName, o.align)
  PMENU.SetItemAction(itemName, action)
  PMENU.SetItemApplyRequired(itemName, o.applyRequired)
  PMENU.SetItemFonts(itemName, o.fontBig, o.fontBigSize, o.fontSmall, o.fontSmallSize)
  PMENU.SetItemFontsTex(itemName, o.fontBigTex, o.fontSmallTex)
  if o.exitStart and o.exitEnd then
    PMENU.SetItemExitMovie(itemName, o.exitStart, o.exitEnd)
  end
  PMENU.SetItemColors(itemName, o.textColor, o.disabledColor, o.underMouseColor, o.descColor)
  if o.disabled then
    PMENU.DisableItem(itemName)
  end
  PMENU.SetItemSounds(itemName, o.sndAccept, o.sndLightOn)
end
function PainMenu:ShowWarning(question, yesAction, noAction, notAgainCfg, notAgainTxt)
  if Cfg[notAgainCfg] ~= nil and Cfg[notAgainCfg] == false then
    dostring(yesAction)
    return
  end
  WarningAlert.items.ShowAgain.option = notAgainCfg
  WarningAlert.items.ShowAgain.text = notAgainTxt
  PainMenu:ActivateScreen(WarningAlert)
  PMENU.AddStaticText("question", HUD.PrepareString(question))
  PMENU.SetItemPosition("question", -1, 300)
  PMENU.SetItemAlign("question", MenuAlign.None)
  PMENU.SetItemAction("question", "")
  PMENU.SetItemFonts("question", self.fontBig, 25, self.fontSmall, 24)
  PMENU.SetItemFontsTex("question", self.fontBigTex, self.fontSmallTex)
  PMENU.SetItemColors("question", self.textColor, self.disabledColor, self.underMouseColor, self.descColor)
  PMENU.SetStaticTextRect("question", 220, 230, 810, 380)
  PMENU.SetItemAction("YesButton", "PainMenu:ApplySettings(true); " .. yesAction)
  PMENU.SetItemAction("NoButton", "PainMenu:ApplySettings(true); " .. noAction)
end
function PainMenu:AskYesNo(question, yesAction, noAction)
  PainMenu:ActivateScreen(YesNoAlert)
  PMENU.AddStaticText("question", HUD.PrepareString(question))
  PMENU.SetItemPosition("question", -1, 300)
  PMENU.SetItemAlign("question", MenuAlign.None)
  PMENU.SetItemAction("question", "")
  PMENU.SetItemFonts("question", self.fontBig, 36, self.fontSmall, self.fontSmallSize)
  PMENU.SetItemFontsTex("question", self.fontBigTex, self.fontSmallTex)
  PMENU.SetItemColors("question", self.textColor, self.disabledColor, self.underMouseColor, self.descColor)
  PMENU.SetStaticTextRect("question", 240, 240, 780, 380)
  PMENU.SetItemAction("YesButton", yesAction)
  PMENU.SetItemAction("NoButton", noAction)
end
function PainMenu:AskNoCDInDrive(question, yesAction, noAction)
  PainMenu:ActivateScreen(NoCDAlert)
  PMENU.AddStaticText("question", HUD.PrepareString(question))
  PMENU.SetItemPosition("question", -1, 300)
  PMENU.SetItemAlign("question", MenuAlign.None)
  PMENU.SetItemAction("question", "")
  PMENU.SetItemFonts("question", self.fontBig, 36, self.fontSmall, self.fontSmallSize)
  PMENU.SetItemFontsTex("question", self.fontBigTex, self.fontSmallTex)
  PMENU.SetItemColors("question", self.textColor, self.disabledColor, self.underMouseColor, self.descColor)
  PMENU.SetStaticTextRect("question", 240, 240, 780, 380)
  PMENU.SetItemAction("YesButton", yesAction)
  PMENU.SetItemAction("NoButton", noAction)
end
function PainMenu:ShowInfo(message, okAction, fontSize, notAgainCfg, notAgainTxt)
  fontSize = fontSize or 36
  if not notAgainCfg then
    PainMenu:ActivateScreen(InfoAlert)
  else
    if Cfg[notAgainCfg] ~= nil and Cfg[notAgainCfg] == false then
      dostring(okAction)
      return
    end
    Info2Alert.items.ShowAgain.option = notAgainCfg
    Info2Alert.items.ShowAgain.text = notAgainTxt
    PainMenu:ActivateScreen(Info2Alert)
  end
  PMENU.AddStaticText("message", HUD.PrepareString(message))
  PMENU.SetItemPosition("message", -1, 300)
  PMENU.SetItemAlign("message", MenuAlign.None)
  PMENU.SetItemAction("message", "")
  PMENU.SetItemFonts("message", self.fontBig, fontSize, self.fontSmall, self.fontSmallSize)
  PMENU.SetItemFontsTex("message", self.fontBigTex, self.fontSmallTex)
  PMENU.SetItemColors("message", self.textColor, self.disabledColor, self.underMouseColor, self.descColor)
  PMENU.SetStaticTextRect("message", 240, 240, 780, 380)
  PMENU.SetItemAction("OKButton", okAction)
end
function PainMenu:AskForPassword(message, okAction, backAction)
  PainMenu:ActivateScreen(AskForPassword)
  PMENU.AddStaticText("message", HUD.PrepareString(message))
  PMENU.SetItemPosition("message", -1, 300)
  PMENU.SetItemAlign("message", MenuAlign.None)
  PMENU.SetItemAction("message", "")
  PMENU.SetItemFonts("message", self.fontBig, 36, self.fontSmall, self.fontSmallSize)
  PMENU.SetItemFontsTex("message", self.fontBigTex, self.fontSmallTex)
  PMENU.SetItemColors("message", self.textColor, self.disabledColor, self.underMouseColor, self.descColor)
  PMENU.SetStaticTextRect("message", 240, 240, 780, 340)
  PMENU.SetItemAction("OKButton", okAction)
  PMENU.SetItemAction("BackButton", backAction)
end
function PainMenu:EnableApplyButton()
  local screen = self.currScreen
  if screen.applyAction then
    PainMenu:AddCommonButton(ApplyButton, screen, "ApplyButton", screen.applyAction, "")
    PMENU.SetItemVisibility("ApplyButton", true)
  end
end
function PainMenu:AfterControlChange(name)
  if self.currScreen == VideoOptions then
    local item = self.currScreen.items.GeneralTab.items.GraphicsQuality
    item.currValue = 1
    PMENU.ChangeTextButtonExValue("GraphicsQuality", item.visible[item.currValue])
  elseif self.currScreen == MessagesConfig then
    if string.find(name, "AutoGenerated_") and MessagesConfig.items[name].type == MenuItemTypes.Checkbox then
      local item = MessagesConfig.items[name]
      if PMENU.IsItemChecked(name) then
        PMENU.SetItemDesc(name, item.descOn)
      else
        PMENU.SetItemDesc(name, item.descOff)
      end
    end
  elseif self.currScreen == CreateServerMenu and name == "GameMode" then
    local item = self.currScreen.items.GeneralTab.items.GameMode
    PainMenu:UpdateMapTable("MapSelect", item.values[item.currValue])
    if item.values[item.currValue] == "Capture The Flag" then
      PMENU.SetItemVisibility("CaptureLimit", true)
      PMENU.SetItemVisibility("LMSLives", false)
    elseif item.values[item.currValue] == "Last Man Standing" then
      PMENU.SetItemVisibility("CaptureLimit", false)
      PMENU.SetItemVisibility("LMSLives", true)
    else
      PMENU.SetItemVisibility("CaptureLimit", false)
      PMENU.SetItemVisibility("LMSLives", false)
    end
  elseif self.currScreen == PlayerOptions and name == "NewPrediction" then
    PainMenu:ApplySettings()
    if Game.GMode ~= GModes.SingleGame and not Game:IsServer() then
      PainMenu:ShowInfo(Languages.Texts[748], "PainMenu:ApplySettings(); PainMenu:ActivateScreen(PlayerOptions)", 26, "PredictionWarning", Languages.Texts[470])
    end
  end
end
function PainMenu:VideoChangeGamma()
  if self.currScreen == nil then
    return
  end
  local screen = self.currScreen
  local gamma = PMENU.GetSliderValue("Gamma") / 100
  local bright = PMENU.GetSliderValue("Brightness") / 100
  local contr = PMENU.GetSliderValue("Contrast") / 100
  Cfg.Gamma = gamma
  Cfg.Brightness = bright
  Cfg.Contrast = contr
  R3D.SetContrastGammaAndBrightness(contr, gamma, bright)
end
function PainMenu:SetShadowsQuality()
  Game:Print("Setting shadows")
  if self.currScreen == nil then
    return
  end
  local screen = self.currScreen
  local item = screen.items.Shadows
  R3D.EnableShadows(Cfg.Shadows)
  for i, v in Actors, nil, nil do
    if Cfg.Shadows then
      MDL.CreateShadowMap(v._Entity, v.shadow)
    else
      MDL.CreateShadowMap(v._Entity, 0)
    end
  end
end
function PainMenu:SetBloom()
  R3D.EnableBloom(Cfg.Bloom)
end
function PainMenu:SetWarpEffects()
  R3D.EnableWarpEffects(Cfg.WarpEffects)
end
function PainMenu:SetWaterQuality()
  R3D.SetWaterQuality(Cfg.WaterFX)
end
function PainMenu:SwapTextButtonEx(name, inc)
  if self.currScreen == nil then
    return
  end
  local item = self.currScreen.items[name]
  if item == nil then
    local i, o = next(self.currScreen.items, nil)
    while i do
      if o.type == MenuItemTypes.TabGroup then
        item = o.items[name]
      end
      if item then
        break
      end
      i, o = next(self.currScreen.items, i)
    end
  end
  if item == nil then
    return
  end
  if inc == 1 then
    if item.currValue < table.getn(item.values) then
      item.currValue = item.currValue + 1
    else
      item.currValue = 1
    end
  elseif 1 < item.currValue then
    item.currValue = item.currValue - 1
  else
    item.currValue = table.getn(item.values)
  end
  if name == "GraphicsQuality" then
    PainMenu:UpdateVideoControls(item.currValue)
  elseif name == "ModelSelect" then
    PainMenu:ChangePlayerModel(MPModels[item.values[item.currValue]])
  end
  PMENU.ChangeTextButtonExValue(name, item.visible[item.currValue])
end
function PainMenu:UpdateConnSpeedControl(val)
  if not self.currScreen then
    return
  end
  if self.currScreen ~= PlayerOptions then
    return
  end
  if not val then
    return
  end
  self.currScreen.items.ConnectionSpeed.currValue = val
  PMENU.ChangeTextButtonExValue("ConnectionSpeed", self.currScreen.items.ConnectionSpeed.visible[val])
end
function PainMenu:UpdateVideoControls(q)
  if q <= 1 or q > 7 then
    return
  end
  local preset = PainMenu.GfxQualityPresets[q - 1]
  local i, o = next(preset, nil)
  while i do
    do
      local m, n = next(self.currScreen.items.GeneralTab.items, nil)
      while m do
        if n.option == i then
          if n.type == MenuItemTypes.TextButtonEx then
            for v = 1, table.getn(n.values) do
              if n.values[v] == o then
                n.currValue = v
                PMENU.ChangeTextButtonExValue(m, n.visible[v])
              end
            end
          elseif n.type == MenuItemTypes.Checkbox then
            if o == n.valueOn then
              PMENU.SetCheckboxValue(m, true)
            else
              PMENU.SetCheckboxValue(m, false)
            end
          end
        end
        m, n = next(self.currScreen.items.GeneralTab.items, m)
      end
      local m, n = next(self.currScreen.items.AdvancedTab.items, nil)
      while m do
        if n.option == i then
          if n.type == MenuItemTypes.TextButtonEx then
            for v = 1, table.getn(n.values) do
              if n.values[v] == o then
                n.currValue = v
                PMENU.ChangeTextButtonExValue(m, n.visible[v])
              end
            end
          elseif n.type == MenuItemTypes.Checkbox then
            if o == n.valueOn then
              PMENU.SetCheckboxValue(m, true)
            else
              PMENU.SetCheckboxValue(m, false)
            end
          end
        end
        m, n = next(self.currScreen.items.AdvancedTab.items, m)
      end
      i, o = next(preset, i)
    end
  end
end
function PainMenu:ChangeNumRangeValue(name, val)
  local item = self.currScreen.items[name]
  if item == nil then
    return
  end
  item.currValue = val
end
function PainMenu:ShowTabGroup(group, name)
  local i, o = next(group.items, nil)
  while i do
    PMENU.SetItemVisibility(i, true)
    if o.type == MenuItemTypes.ControlCfg then
      local m, n = next(o.keys, nil)
      while m do
        PMENU.SetItemVisibility(n[2], true)
        m, n = next(o.keys, m)
      end
    end
    i, o = next(group.items, i)
  end
  PMENU.SetItemVisibility(name, true)
  if name == "GeneralTab" then
    if self.currScreen ~= ControlsConfig then
      PMENU.SetItemPosition("GeneralSettings", 212, 88)
      PMENU.SetItemPosition("AdvancedSettings", 392, 96)
    else
      PMENU.SetItemPosition("GeneralSettings", 140, 78)
      PMENU.SetItemPosition("AdvancedSettings", 320, 86)
    end
  elseif self.currScreen ~= ControlsConfig then
    PMENU.SetItemPosition("GeneralSettings", 212, 96)
    PMENU.SetItemPosition("AdvancedSettings", 392, 88)
  else
    PMENU.SetItemPosition("GeneralSettings", 140, 86)
    PMENU.SetItemPosition("AdvancedSettings", 320, 78)
  end
  if self.currScreen == CreateServerMenu and name == "GeneralTab" then
    local item = self.currScreen.items.GeneralTab.items.GameMode
    if item.values[item.currValue] == "Capture The Flag" then
      PMENU.SetItemVisibility("CaptureLimit", true)
      PMENU.SetItemVisibility("LMSLives", false)
    elseif item.values[item.currValue] == "Last Man Standing" then
      PMENU.SetItemVisibility("CaptureLimit", false)
      PMENU.SetItemVisibility("LMSLives", true)
    else
      PMENU.SetItemVisibility("CaptureLimit", false)
      PMENU.SetItemVisibility("LMSLives", false)
    end
    item = self.currScreen.items.GeneralTab.items.PublicServer
    if not IsPKInstalled() then
      PMENU.DisableItem("PublicServer")
    end
  end
end
function PainMenu:HideTabGroup(group, name)
  local i, o = next(group.items, nil)
  while i do
    PMENU.SetItemVisibility(i, false)
    if o.type == MenuItemTypes.ControlCfg then
      local m, n = next(o.keys, nil)
      while m do
        PMENU.SetItemVisibility(n[2], false)
        m, n = next(o.keys, m)
      end
    end
    i, o = next(group.items, i)
  end
  PMENU.SetItemVisibility(name, false)
end
function PainMenu:ApplySettings(all)
  if self.currScreen == nil then
    return
  end
  if all == nil then
    all = false
  end
  local i, o = next(self.currScreen.items, nil)
  while i do
    if (not o.applyRequired or all == true) and o.option ~= "" then
      if o.type == MenuItemTypes.Checkbox then
        PainMenu:ApplyCheckbox(o, i)
      elseif o.type == MenuItemTypes.SimpleKeyConf then
        PainMenu:ApplySimpleKeyConf(o, i)
      elseif o.type == MenuItemTypes.TextButtonEx then
        PainMenu:ApplyTextButtonEx(o, i)
      elseif o.type == MenuItemTypes.NumRange then
        PainMenu:ApplyNumRange(o, i)
      elseif o.type == MenuItemTypes.Slider then
        PainMenu:ApplySlider(o, i)
      elseif o.type == MenuItemTypes.ControlCfg then
        PainMenu:ApplyControlConfig(o, i)
      elseif o.type == MenuItemTypes.SliderImage then
        PainMenu:ApplySlider(o, i)
      elseif o.type == MenuItemTypes.TextEdit or o.type == MenuItemTypes.Password then
        PainMenu:ApplyTextEdit(o, i)
      elseif o.type == MenuItemTypes.NumEdit then
        PainMenu:ApplyNumEdit(o, i)
      elseif o.type == MenuItemTypes.ImageButtonEx then
        PainMenu:ApplyImageButtonEx(o, i)
      elseif o.type == MenuItemTypes.TabGroup then
        local j, m = next(o.items, nil)
        while j do
          if (not m.applyRequired or all == true) and m.option ~= "" then
            if m.type == MenuItemTypes.Checkbox then
              PainMenu:ApplyCheckbox(m, j)
            elseif m.type == MenuItemTypes.SimpleKeyConf then
              PainMenu:ApplySimpleKeyConf(m, j)
            elseif m.type == MenuItemTypes.TextButtonEx then
              PainMenu:ApplyTextButtonEx(m, j)
            elseif m.type == MenuItemTypes.NumRange then
              PainMenu:ApplyNumRange(m, j)
            elseif m.type == MenuItemTypes.Slider then
              PainMenu:ApplySlider(m, j)
            elseif m.type == MenuItemTypes.ControlCfg then
              PainMenu:ApplyControlConfig(m, j)
            elseif m.type == MenuItemTypes.SliderImage then
              PainMenu:ApplySlider(m, j)
            elseif m.type == MenuItemTypes.TextEdit or m.type == MenuItemTypes.Password then
              PainMenu:ApplyTextEdit(m, j)
            elseif m.type == MenuItemTypes.NumEdit then
              PainMenu:ApplyNumEdit(m, j)
            end
          end
          j, m = next(o.items, j)
        end
      end
    end
    i, o = next(self.currScreen.items, i)
  end
  if Cfg.ServerFPS < 30 then
    Cfg.ServerFPS = 30
  end
  if Cfg.ServerFPS > 120 then
    Cfg.ServerFPS = 120
  end
  Cfg:Save()
end
function PainMenu:ApplyVideoSettings()
  WORLD.SetDrawDynLights(Cfg.DynamicLights)
  R3D.ApplyVideoSettings(Cfg.Resolution, Cfg.Fullscreen, Cfg.Gamma, Cfg.Brightness, Cfg.Contrast, Cfg.Shadows, Cfg.TextureQuality, Cfg.WeatherEffects, Cfg.ViewWeaponModel, Cfg.TextureFiltering, Cfg.DynamicLights, Cfg.Projectors, Cfg.Coronas, Cfg.Decals, Cfg.DecalsStay)
  if Lev ~= nil then
    Lev:ReloadSky(nil)
    Lev:ReloadDetailMaps()
    WORLD.SetFarClipDist(Lev.FarClipDist * (Cfg.ClipPlane + 100) / 200)
    local f = Lev.Fog
    WORLD.SetupFog(f.Mode, f.Start * (Cfg.ClipPlane + 100) / 200, f.End * (Cfg.ClipPlane + 100) / 200, f.Density, f.Color:Compose())
  end
  HUD.SetTransparency(Cfg.HUDTransparency)
  R3D.SetTexFiltering()
end
function PainMenu:ApplyAudioSettings(all)
  local master = PMENU.GetSliderValue("MasterVolume")
  local music = PMENU.GetSliderValue("MusicVolume")
  local ambient = PMENU.GetSliderValue("AmbientVolume")
  local sfx = PMENU.GetSliderValue("SfxVolume")
  SOUND.ApplySoundSettings(master, 100, sfx, Cfg.SpeakersSetup, Cfg.SoundPan, Cfg.ReverseStereo, Cfg.SoundProvider3D)
  Cfg.SoundProvider3D = SOUND.GetCurrent3DSoundProviderName()
  if all then
    SOUND.StreamSetVolume(0, ambient)
    SOUND.StreamSetVolume(1, music)
    CSound.EnableAmbients(Cfg.AmbientSounds)
  end
  Cfg:Save()
end
function PainMenu:ApplyControlSettings()
  INP.LoadBindings()
  MOUSE.SetSensitivity(Cfg.MouseSensitivity)
  MOUSE.SetWheelSensitivity(4 - Cfg.WheelSensitivity)
  MOUSE.SetInverse(Cfg.InvertMouse)
  MOUSE.SetSmooth(Cfg.SmoothMouse)
  Cfg:Save()
end
function PainMenu:UpdateWheelSensitivity()
  local sens = PMENU.GetSliderValue("WheelSensitivity")
  Cfg.WheelSensitivity = sens
  MOUSE.SetWheelSensitivity(4 - Cfg.WheelSensitivity)
end
function PainMenu:ApplyCheckbox(item, name)
  if not string.find(name, "AutoGenerated_") then
    if PMENU.IsItemChecked(name) then
      Cfg[item.option] = item.valueOn
    else
      Cfg[item.option] = item.valueOff
    end
  elseif PMENU.IsItemChecked(name) then
    Cfg[item.option][item.index] = item.valueOn
  else
    Cfg[item.option][item.index] = item.valueOff
  end
end
function PainMenu:ApplySimpleKeyConf(item, name)
  if string.find(name, "AutoGenerated_") then
    Cfg[item.option][item.index] = PMENU.GetSimpleKey(name)
  end
end
function PainMenu:ApplyImageButtonEx(item, name)
  Cfg[item.option] = PMENU.GetImageButtonExValue(name) + 1
end
function PainMenu:ApplyTextButtonEx(item, name)
  Cfg[item.option] = item.values[item.currValue]
  if name ~= "ConnectionSpeed" then
    return
  end
  PainMenu_ConnectionSpeedPreset(item.values[item.currValue])
end
function PainMenu_ConnectionSpeedPreset(num)
  if not num then
    return
  end
  local data = PainMenu.ConnectionSpeedPresets[num]
  if not data then
    return
  end
  local i, o = next(data, nil)
  while i do
    if type(o) ~= "table" then
      Cfg[i] = o
    else
      for n = 1, table.getn(o) do
        Cfg[i][n] = o[n]
      end
    end
    i, o = next(data, i)
  end
end
function PainMenu:ApplyNumRange(item, name)
  Cfg[item.option] = PMENU.GetNumRangeValue(name)
end
function PainMenu:ApplyTextEdit(item, name)
  if name == "CDKey" then
    cdkey = PMENU.GetTextEditValue(name)
    if cdkey ~= "****" then
      PMENU.SaveCDKey(cdkey)
    end
  elseif name == "PlayerName" then
    local val = PMENU.GetTextEditValue(name)
    if val ~= "" then
      Console:Cmd_NAME(val)
    end
  elseif string.find(name, "AutoGenerated_") then
    Cfg[item.option][item.index] = PMENU.GetTextEditValue(name)
  else
    Cfg[item.option] = PMENU.GetTextEditValue(name)
  end
end
function PainMenu:ApplyNumEdit(item, name)
  Cfg[item.option] = tonumber(PMENU.GetTextEditValue(name))
end
function PainMenu:ApplySlider(item, name)
  if PMENU.IsSliderFloat(name) then
    Cfg[item.option] = PMENU.GetSliderValue(name) / 100
  else
    Cfg[item.option] = PMENU.GetSliderValue(name)
  end
end
function PainMenu:ApplyControlConfig(item, name)
  local i, o = next(item.keys, nil)
  while i do
    Cfg[o[2]] = PMENU.GetPrimaryKey(o[2])
    Cfg[o[3]] = PMENU.GetAlternateKey(o[2])
    i, o = next(item.keys, i)
  end
end
function PainMenu:SaveWeaponConfig()
  Cfg.BestWeapons1 = {}
  Cfg.BestWeapons2 = {}
  Cfg.WeaponPriority = {}
  local wpn = PMENU.GetListItems("PickupOrder")
  local n = 1
  for i = 1, table.getn(wpn) do
    if PMENU.GetListSeparatorPos("PickupOrder") == i - 1 then
      Cfg.WeaponPriority[n] = 0
      Cfg.WeaponPriority[n + 1] = PainMenu:FindWeapon(wpn[i])
      n = n + 1
    else
      Cfg.WeaponPriority[n] = PainMenu:FindWeapon(wpn[i])
    end
    n = n + 1
  end
  if PMENU.GetListSeparatorPos("PickupOrder") == table.getn(wpn) then
    Cfg.WeaponPriority[n] = 0
  end
  local cus = PMENU.GetListItems("Custom1Order")
  n = 1
  for i = 1, table.getn(cus) do
    if PMENU.GetListSeparatorPos("Custom1Order") == i - 1 then
      Cfg.BestWeapons1[n] = 0
      Cfg.BestWeapons1[n + 1] = PainMenu:FindWeapon(cus[i])
      n = n + 1
    else
      Cfg.BestWeapons1[n] = PainMenu:FindWeapon(cus[i])
    end
    n = n + 1
  end
  if PMENU.GetListSeparatorPos("Custom1Order") == table.getn(cus) then
    Cfg.BestWeapons1[n] = 0
  end
  cus = PMENU.GetListItems("Custom2Order")
  n = 1
  for i = 1, table.getn(cus) do
    if PMENU.GetListSeparatorPos("Custom2Order") == i - 1 then
      Cfg.BestWeapons2[n] = 0
      Cfg.BestWeapons2[n + 1] = PainMenu:FindWeapon(cus[i])
      n = n + 1
    else
      Cfg.BestWeapons2[n] = PainMenu:FindWeapon(cus[i])
    end
    n = n + 1
  end
  if PMENU.GetListSeparatorPos("Custom2Order") == table.getn(cus) then
    Cfg.BestWeapons2[n] = 0
  end
  Cfg:Save()
end
function PainMenu:SwitchFire(i)
  if Cfg.SwitchFire[i] then
    Cfg.SwitchFire[i] = false
  else
    Cfg.SwitchFire[i] = true
  end
  PainMenu:FixFireSwitchTable()
end
function PainMenu:FixFireSwitchTable()
  if Cfg.SwitchFire[1] then
    PMENU.SetItemText("Primary1", TXT.Weapons.Killer)
    PMENU.SetItemText("Secondary1", TXT.Weapons.Pain)
  else
    PMENU.SetItemText("Primary1", TXT.Weapons.Pain)
    PMENU.SetItemText("Secondary1", TXT.Weapons.Killer)
  end
  if Cfg.SwitchFire[2] then
    PMENU.SetItemText("Primary2", TXT.Weapons.Freezer)
    PMENU.SetItemText("Secondary2", TXT.Weapons.Shotgun)
  else
    PMENU.SetItemText("Primary2", TXT.Weapons.Shotgun)
    PMENU.SetItemText("Secondary2", TXT.Weapons.Freezer)
  end
  if Cfg.SwitchFire[3] then
    PMENU.SetItemText("Primary3", TXT.Weapons.GranadeLauncher)
    PMENU.SetItemText("Secondary3", TXT.Weapons.Stakegun)
  else
    PMENU.SetItemText("Primary3", TXT.Weapons.Stakegun)
    PMENU.SetItemText("Secondary3", TXT.Weapons.GranadeLauncher)
  end
  if Cfg.SwitchFire[4] then
    PMENU.SetItemText("Primary4", TXT.Weapons.Minigun)
    PMENU.SetItemText("Secondary4", TXT.Weapons.RocketLauncher)
  else
    PMENU.SetItemText("Primary4", TXT.Weapons.RocketLauncher)
    PMENU.SetItemText("Secondary4", TXT.Weapons.Minigun)
  end
  if Cfg.SwitchFire[5] then
    PMENU.SetItemText("Primary5", TXT.Weapons.Shurikens)
    PMENU.SetItemText("Secondary5", TXT.Weapons.Electro)
  else
    PMENU.SetItemText("Primary5", TXT.Weapons.Electro)
    PMENU.SetItemText("Secondary5", TXT.Weapons.Shurikens)
  end
  if Cfg.SwitchFire[6] then
    PMENU.SetItemText("Primary6", TXT.Weapons.FlameThrower)
    PMENU.SetItemText("Secondary6", TXT.Weapons.Rifle)
  else
    PMENU.SetItemText("Primary6", TXT.Weapons.Rifle)
    PMENU.SetItemText("Secondary6", TXT.Weapons.FlameThrower)
  end
  if Cfg.SwitchFire[7] then
    PMENU.SetItemText("Primary7", TXT.Weapons.Heater)
    PMENU.SetItemText("Secondary7", TXT.Weapons.BoltGun)
  else
    PMENU.SetItemText("Primary7", TXT.Weapons.BoltGun)
    PMENU.SetItemText("Secondary7", TXT.Weapons.Heater)
  end
  if Cfg.SwitchFire[8] then
    PMENU.SetItemText("Primary8", TXT.Weapons.Hellgun)
    PMENU.SetItemText("Secondary8", TXT.Weapons.PhantomBlades)
  else
    PMENU.SetItemText("Primary8", TXT.Weapons.PhantomBlades)
    PMENU.SetItemText("Secondary8", TXT.Weapons.Hellgun)
  end
  if Cfg.SwitchFire[9] then
    PMENU.SetItemText("Primary9", TXT.Weapons.Railgun)
    PMENU.SetItemText("Secondary9", TXT.Weapons.Devastator)
  else
    PMENU.SetItemText("Primary9", TXT.Weapons.Devastator)
    PMENU.SetItemText("Secondary9", TXT.Weapons.Railgun)
  end
end
function PainMenu:RefreshServerList()
  PMENU.RefreshServerList("ServerList")
end
function PainMenu:StopServerList()
  PMENU.StopServerList("ServerList")
end
function PainMenu:StartMultiplayerServer()
  local playerName = Cfg.PlayerName
  local passwd = ""
  local map = PMENU.GetSelectedMap("MapSelect")
  local speed = 1
  local port = Cfg.ServerPort
  local public = Cfg.PublicServer
  if map == "" then
    return
  end
  if PMENU.StartServer(playerName, passwd, map, speed, port, "", public) then
    PMENU.Activate(false)
    MOUSE.Show(false)
    NET.LoadMapOnServer(map)
  end
end
function PainMenu:JoinServer(public, spectator)
  self.playerName = Cfg.PlayerName
  self.passwd = ""
  self.speed = 1
  self.host = PMENU.GetSelectedServerIP()
  self.port = PMENU.GetSelectedServerPort()
  self.public = public
  self.spectator = spectator
  spectator = spectator or false
  MPCfg.Spectator = spectator
  PMENU.Activate(false)
  Game:Print("Connecting to: " .. self.host .. ", port: " .. self.port)
  local res = PMENU.JoinServer(self.playerName, self.passwd, self.speed, self.host, self.port, self.public, self.spectator)
  if res == false then
    Game:Print("Cannot join server " .. self.host)
    PainMenu:ShowInfo("Cannot connect to server " .. self.host, "PainMenu:BackToLastScreen()")
  end
end
function PainMenu:ReJoinServer()
  if not self.playerName then
    return
  end
  Game:Print("Connecting to: " .. self.host .. ", port: " .. self.port)
  local passwd = PMENU.GetTextEditValue("Password")
  PMENU.Activate(false)
  local res = PMENU.JoinServer(self.playerName, passwd, self.speed, self.host, self.port, self.public, self.spectator)
  if res == false then
    Game:Print("Cannot join server " .. self.host)
    PainMenu:ShowInfo("Cannot connect to server " .. self.host, "PainMenu:BackToLastScreen()")
  end
end
function PainMenu:Disconnect()
  if Game.GMode == GModes.SingleGame or Game:IsServer() then
    return
  end
  NET.Disconnect()
  Game:NewLevel("NoName", "", "", 0.3)
  WORLD.Release()
  Game.GameInProgress = false
  Game.LevelStarted = false
  PMENU.DisableItem("Disconnect")
  PMENU.DisableItem("BackButton")
  PMENU.SetItemVisibility("Disconnect")
  PMENU.SetItemVisibility("BackButton")
end
function PainMenu:AddServerToFavorites()
  local ip = PMENU.GetSelectedServerIP()
  local port = PMENU.GetSelectedServerPort()
  local exists = false
  local host = ip .. ":" .. port
  for i, v in self.favServers, nil, nil do
    if v == host then
      exists = true
      break
    end
  end
  if exists == false then
    table.insert(self.favServers, host)
  end
  PainMenu:SaveFavoriteServers()
end
function PainMenu:RemoveServerFromFavorites()
  local ip = PMENU.GetSelectedServerIP()
  local port = PMENU.GetSelectedServerPort()
  local host = ip .. ":" .. port
  for i, v in self.favServers, nil, nil do
    if v == host then
      table.remove(self.favServers, i)
      break
    end
  end
  PainMenu:SaveFavoriteServers()
  PainMenu:RefreshServerList()
end
function PainMenu:ReadFavoriteServers()
  self.favServers = {}
  local f = io.open("favorites.ini", "r")
  if not f then
    return
  end
  local ip = f:read("*l")
  while ip do
    table.insert(self.favServers, ip)
    ip = f:read("*l")
  end
  io.close(f)
end
function PainMenu:SaveFavoriteServers()
  local f = io.open("favorites.ini", "w")
  for i, v in self.favServers, nil, nil do
    f:write(v .. "\n")
  end
  io.close(f)
end
function PainMenu:AddFavorites()
  for i, v in self.favServers, nil, nil do
    local pos = string.find(v, ":")
    if pos then
      local ip = string.sub(v, 0, pos - 1)
      local port = string.sub(v, pos + 1)
      Game:Print("IP: " .. ip .. ", port: " .. port)
      PMENU.AddServerToList(ip, port)
    end
  end
end
function PainMenu:SaveMapsOnServer()
  PainMenu:UpdateMapTable("MapSelect", Cfg.GameMode)
  self.mapsOnServer = {}
  Cfg.ServerMaps = {}
  local tmp_tab = PMENU.GetMapsOnServer()
  for i = 1, table.getn(tmp_tab) do
    self.mapsOnServer[i] = tmp_tab[i]
    Cfg.ServerMaps[i] = tmp_tab[i]
  end
  Cfg:Save()
end
function PainMenu:UpdateMapTable(name, mode)
  Game:Print("UpdateMapTable to mode: " .. mode)
  Game:Print("Last mode: " .. self.lastMPMode)
  if self.lastMPMode == "Free For All" then
    self.mapsOnServerFFA = {}
    Cfg.ServerMapsFFA = {}
  elseif self.lastMPMode == "Team Deathmatch" then
    self.mapsOnServerTDM = {}
    Cfg.ServerMapsTDM = {}
  elseif self.lastMPMode == "Voosh" then
    self.mapsOnServerVSH = {}
    Cfg.ServerMapsVSH = {}
  elseif self.lastMPMode == "The Light Bearer" then
    self.mapsOnServerTLB = {}
    Cfg.ServerMapsTLB = {}
  elseif self.lastMPMode == "Capture The Flag" then
    self.mapsOnServerCTF = {}
    Cfg.ServerMapsCTF = {}
  elseif self.lastMPMode == "People Can Fly" then
    self.mapsOnServerPCF = {}
    Cfg.ServerMapsPCF = {}
  elseif self.lastMPMode == "Duel" then
    self.mapsOnServerDUE = {}
    Cfg.ServerMapsDUE = {}
  elseif self.lastMPMode == "Last Man Standing" then
    self.mapsOnServerLMS = {}
    Cfg.ServerMapsLMS = {}
  end
  local tmp_tab = PMENU.GetMapsOnServer()
  for i = 1, table.getn(tmp_tab) do
    local val = tmp_tab[i]
    if self.lastMPMode == "Free For All" then
      self.mapsOnServerFFA[i] = val
      Cfg.ServerMapsFFA[i] = val
    elseif self.lastMPMode == "Team Deathmatch" then
      self.mapsOnServerTDM[i] = val
      Cfg.ServerMapsTDM[i] = val
    elseif self.lastMPMode == "Voosh" then
      self.mapsOnServerVSH[i] = val
      Cfg.ServerMapsVSH[i] = val
    elseif self.lastMPMode == "The Light Bearer" then
      self.mapsOnServerTLB[i] = val
      Cfg.ServerMapsTLB[i] = val
    elseif self.lastMPMode == "Capture The Flag" then
      self.mapsOnServerCTF[i] = val
      Cfg.ServerMapsCTF[i] = val
    elseif self.lastMPMode == "People Can Fly" then
      self.mapsOnServerPCF[i] = val
      Cfg.ServerMapsPCF[i] = val
    elseif self.lastMPMode == "Duel" then
      self.mapsOnServerDUE[i] = val
      Cfg.ServerMapsDUE[i] = val
    elseif self.lastMPMode == "Last Man Standing" then
      self.mapsOnServerLMS[i] = val
      Cfg.ServerMapsLMS[i] = val
    end
  end
  PMENU.UpdateMapTable(name, mode)
  tmp_tab = {}
  if mode == "Free For All" then
    tmp_tab = self.mapsOnServerFFA
  elseif mode == "Team Deathmatch" then
    tmp_tab = self.mapsOnServerTDM
  elseif mode == "Voosh" then
    tmp_tab = self.mapsOnServerVSH
  elseif mode == "The Light Bearer" then
    tmp_tab = self.mapsOnServerTLB
  elseif mode == "Capture The Flag" then
    tmp_tab = self.mapsOnServerCTF
  elseif mode == "People Can Fly" then
    tmp_tab = self.mapsOnServerPCF
  elseif mode == "Duel" then
    tmp_tab = self.mapsOnServerDUE
  elseif mode == "Last Man Standing" then
    tmp_tab = self.mapsOnServerLMS
  end
  self.mapsOnServer = {}
  Cfg.ServerMaps = {}
  PMENU.RemoveAllMapsFromServer(name)
  for i = 1, table.getn(tmp_tab) do
    PMENU.AddMapToServer(name, tmp_tab[i])
    self.mapsOnServer[i] = tmp_tab[i]
    Cfg.ServerMaps[i] = tmp_tab[i]
  end
  self.lastMPMode = mode
  Cfg.GameMode = mode
  Cfg:Save()
end
function PainMenu:BackToLastScreen()
  if self.lastScreen == "server" then
    PainMenu:ActivateScreen(CreateServerMenu)
  else
    PainMenu:ActivateScreen(InternetGameMenu)
  end
end
function PainMenu_MultiplayerErrorCallback(mtype, desc)
  if IsDedicatedServer() then
    if mtype ~= MultiplayerErrorTypes.Information then
      MsgBox(desc)
    end
    Game.LevelStarted = false
    return
  end
  if mtype == MultiplayerErrorTypes.Information then
    CONSOLE.Print(desc)
  elseif mtype == MultiplayerErrorTypes.Disconnected then
    Game:NewLevel("NoName", "", "", 0.3)
    WORLD.Release()
    Game.LevelStarted = false
    PMENU.ShowMenu()
    PainMenu:ShowInfo(desc, "PainMenu:BackToLastScreen()")
  elseif mtype == MultiplayerErrorTypes.BadCDKey then
    Game:NewLevel("NoName", "", "", 0.3)
    WORLD.Release()
    Game.LevelStarted = false
    PMENU.ShowMenu()
    PainMenu:ShowInfo(desc, "PainMenu:ActivateScreen(PlayerOptions)")
  elseif mtype == MultiplayerErrorTypes.BadPassword then
    Game.LevelStarted = false
    PMENU.ShowMenu()
    PainMenu:AskForPassword(desc, "PainMenu:ReJoinServer()", "PainMenu:BackToLastScreen()")
  end
end
function PainMenu:PrintMapsOnServer()
  local tmp_tab = PMENU.GetMapsOnServer()
  for i = 1, table.getn(tmp_tab) do
    Game:Print(tmp_tab[i])
  end
end
function PainMenu:AddPlayerModelItem(name, item)
  PMENU.AddPlayerModel(name)
  PainMenu:ChangePlayerModel(MPModels[Cfg.PlayerModel])
end
function PainMenu:RenderPlayerModel(name)
  if not self.playerModel then
    return
  end
  local x, y, z = CAM.GetPos()
  local rx, ry, rz = CAM.GetRotation()
  self.cameraPos = {
    x,
    y,
    z
  }
  self.cameraRot = {
    rx,
    ry,
    rz
  }
  CAM.SetPos(0, 5, 19)
  CAM.LookAt(-9.5, 1, 0)
  CAM.UpdateViewport()
  ENTITY.SetPosition(self.playerModel, 0, 0, 0)
  ENTITY.SetOrientation(self.playerModel, 0.7)
  ENTITY.SetPosition(self.playerLight, -2, 6, 2)
  if not Game:IsServer() and Game.GMode == GModes.SingleGame then
    WORLD.AdvanceFrameCounter()
    ENTITY.Tick(self.playerModel, INP.GetTimeDelta())
  end
  R3D.SetCameraFOV(90)
  ENTITY.ResetLights(self.playerModel)
  ENTITY.AddLight(self.playerModel, self.playerLight)
  ENTITY.Draw(self.playerModel)
  CAM.SetTransform(self.cameraPos[1], self.cameraPos[2], self.cameraPos[3], self.cameraRot[1], self.cameraRot[2], self.cameraRot[3])
  CAM.UpdateViewport()
end
function PainMenu:ReleasePlayerModel(name)
  Game:BrightSkin(self.playerModel, true, Cfg.Team)
  WORLD.AmbientColor(self.ambient[1], self.ambient[2], self.ambient[3], self.ambient[4])
  if self.playerModel then
    WORLD.RemoveEntity(self.playerModel)
    ENTITY.Release(self.playerModel)
  end
  self.playerModel = nil
  if self.playerLight then
    WORLD.RemoveEntity(self.playerLight)
    ENTITY.Release(self.playerLight)
  end
  self.playerLight = nil
  WORLD.DeleteDelayedEntities()
end
function PainMenu:ReloadBrightskins()
  if Game.GMode == GModes.SingleGame then
    return
  end
  for i, o in Game.PlayerStats, nil, nil do
    Game:BrightSkin(o._Entity, true, o.Team)
  end
end
function PainMenu:ChangePlayerModel(model)
  if self.playerModel or self.playerLight then
    PainMenu:ReleasePlayerModel("PlayerModel")
  end
  model = model or "player"
  Game:Print("Model change " .. model)
  self.playerModel = ENTITY.Create(ETypes.Model, model, "player_menu", 0.6)
  WORLD.AddEntity(self.playerModel, true)
  MDL.SetAnim(self.playerModel, "run", true)
  Game:BrightSkin(self.playerModel, false, Cfg.Team)
  if not self.playerModel then
    PainMenu:ReleasePlayerModel("PlayerModel")
    return
  end
  self.playerLight = ENTITY.Create(ETypes.Light, "Script", "player_menu_light")
  if not self.playerLight then
    PainMenu:ReleasePlayerModel("PlayerModel")
    return
  end
  LIGHT.Setup(self.playerLight, 2, Color:New(255, 255, 255, 0):Compose(), 0, 1, 0, 1)
  LIGHT.SetFalloff(self.playerLight, 2, 10, 90)
  LIGHT.SetDynamicFlag(self.playerLight, false)
  WORLD.AddEntity(self.playerLight, true)
  local e = self.playerModel
  MDL.SetMeshVisibility(e, "Cylinder01Shape", false)
  MDL.SetMeshVisibility(e, "stake", false)
  MDL.SetMeshVisibility(e, "rl", false)
  MDL.SetMeshVisibility(e, "ASG_bodyShape", false)
  MDL.SetMeshVisibility(e, "pCylinderShape1", false)
  MDL.SetMeshVisibility(e, "pCylinderShape2", false)
  MDL.SetMeshVisibility(e, "polySurfaceShape450", false)
  MDL.SetMeshVisibility(e, "polySurfaceShape455", false)
  MDL.SetMeshVisibility(e, "polySurfaceShape431", false)
  MDL.SetMeshVisibility(e, "polySurfaceShape1391", false)
  local r, g, b, l = WORLD.GetAmbientColor()
  self.ambient = {
    r,
    g,
    b,
    l
  }
  WORLD.AmbientColor(200, 200, 200, 0)
  ENTITY.SetAmbient(e, true, 200, 200, 200)
end
function PainMenu:ReloadWeaponsTextures()
  if not Player then
    return
  end
  for i = 1, 11 do
    if Player.Weapons[i] and Player.Weapons[i].ReloadTextures then
      Player.Weapons[i]:ReloadTextures()
    end
  end
end
function PainMenu:CheckWeaponSpecular()
  --_profiler.UpdateWeaponSpecular()
  if not self.currScreen then
    return
  end
  if self.currScreen ~= VideoOptions then
    return
  end
  if PMENU.IsItemChecked("WeaponNormalMap") then
    Cfg.WeaponSpecular = true
  else
    Cfg.WeaponSpecular = false
  end
end
function PainMenu_PrintGameVersion()
  local w, h = R3D.ScreenSize()
  HUD.SetFont("timesbd", 16)
  local ver = "Version: " .. PK_VERSION
  local pkr = "Reload Version: " .. RELOAD_VERSION
  local tw = HUD.GetTextWidth(ver)
  HUD.PrintXY(w - tw - 66 * w / 1024, 20 * h / 768, ver, "timesbd", 240, 240, 240, 16)
  HUD.PrintXY(w - tw - 150 * w / 1024, 40 * h / 768, pkr, "timesbd", 200, 200, 200, 16)
  HUD.PrintXY(w - tw - 40 * w / 1024, 730 * h / 768, PainMenu:GetOSTime(), "timesbd", 200, 200, 200, 17)
end
function PainMenu:SignAPact(mode, addon, altlevels)
  WORLD.SwitchToState(2)
  if not Game then
    PainMenu:ActivateScreen(NewGameMenu)
  end
  local ask = false
  local add = "false"
  local od = "false"
  if addon then
    add = "true"
  end
  if altlevels then
    od = "true"
  end
  if not mode or mode == 1 then
    if Game.GameInProgress then
      PainMenu:AskYesNo(Languages.Texts[686], "Game.GameInProgress = false; Game.LevelStarted = false; Game:ClearLevelsStats(false); PainMenu:SignAPact(2," .. add .. "," .. od .. ")", "PainMenu:ActivateScreen(GameMenu)")
    else
      PainMenu:SignAPact(2, addon, altlevels)
    end
  else
    for i = 1, table.getn(Game.CardsAvailable) do
      if Game.CardsAvailable[i] == true and i > 24 and (addon or Game.AddOn) then
        ask = true
      end
    end
    if not ask and Levels[1][1] and Game.LevelsStats[Levels[1][1][1]] and Game.LevelsStats[Levels[1][1][1]].Finished == true then
      ask = true
    end
    if not ask and Game.CardsAvailable[1] then
      ask = true
    end
    if ask then
      PainMenu:AskYesNo(Languages.Texts[636], "Game.AddOn = " .. add .. "; Game.PK_Other_Mods_Levels = " .. od .. "; Game.GameInProgress = false; Game.LevelStarted = false; if Game then Game.AddOn = " .. add .. "; Game.PK_Other_Mods_Levels = " .. od .. "; Game:ClearLevelsStats(true) end; PainMenu:ActivateScreen(NewGameMenu)", "Game.AddOn = " .. add .. "; Game.PK_Other_Mods_Levels = " .. od .. "; Game.GameInProgress = false; Game.LevelStarted = false; PainMenu:ActivateScreen(NewGameMenu)")
    else
      Game.GameInProgress = false
      Game.LevelStarted = false
      Game.AddOn = addon
      Game.PK_Other_Mods_Levels = altlevels
      PainMenu:ActivateScreen(NewGameMenu)
    end
  end
end
function PainMenu:AskReturnToMap()
  if not Game.LevelStarted then
    PMENU.SwitchToMap()
  else
    PainMenu:AskYesNo(Languages.Texts[687], " DeathPlayer = 0; Game.LevelStarted = false; PMENU.SwitchToMap()", "PainMenu:ActivateScreen(MainMenu)")
    if Player then
      Player:FreeBlockedObjects()
    end
    Game.PlayerMoney = Game.PlayerMoney - Game.PlayerMoneyFound
    if Game.PlayerMoney < 0 then
      Game.PlayerMoney = 0
    end
  end
  Game.BlockProfile = false
end
function PainMenu:ResetCheats()
  GOD = false
  if not Game then
    return
  end
  if Player then
    Player.HasWeaponModifier = false
    Player._WeaponModifierCounter = 0
  end
end
function PainMenu:SelectDifficulty(mode)
  if Cfg.MenuMusic then
    SOUND.StreamPause(3)
  end
  Game:Print("SoundTrack: " .. self.movSndTrack)
  if not Game.AddOn then
    if not Game.PK_Other_Mods_Levels then
      PMENU.PlayMovie("../Data/Movies/intro.bik", self.movSndTrack)
    end
  else
    PMENU.PlayMovie("../Data/Movies/booh_intro.bik", self.movSndTrack)
  end
  local profile = Game:GetProfile()
  if profile then
    profile.Difficulty = mode
    profile.NewGameStarted = true
  end
  PlayerProfile:Save(Cfg.CurrentProfile, profile)
  if Cfg.MenuMusic then
    SOUND.StreamResume(3)
  end
  Game:ClearLevelsStats(false)
  PainMenu:ResetCheats()
  Game.GameInProgress = true
  Game.LevelStarted = false
  Game.Difficulty = mode
  Trader.GameStage = 0
  if Game.Difficulty == 4 then
    Game.LastPlayerHP = nil
    Game.PlayerMoney = 0
    MBOARD.SetCashCheat(0)
    for i = 1, table.getn(Game.CardsAvailable) do
      Game.CardsSelected[i] = false
    end
  end
  PMENU.MapReset()
  PMENU.SwitchToMap()
end
function PainMenu:CheckCDInDrive()
  local path
  local f = 3
  if f == 1 then
    path = GetDriveLetter()
  elseif f == 2 then
    path = LabelOk()
  else
    path = GetCDLetter()
  end
  if path then
    local file = FS.FindFiles(path .. "painkiller.ico", 1, 0)
    if not file[1] then
      file = FS.FindFiles(path .. "autorun.inf", 1, 0)
    end
    if not file[1] then
      file = FS.FindFiles(path .. "painkiller.003", 1, 0)
    end
    if not file[1] then
      file = FS.FindFiles(path .. "PainkillerSetup.003", 1, 0)
    end
    if file[1] then
      Game:Print("CD found in: " .. path)
      return true
    else
      return false
    end
  else
    return false
  end
end
function PainMenu:ShowNoCDWarning()
  if not PainMenu:CheckCDInDrive() then
    PainMenu:AskNoCDInDrive(TXT.Menu.InsertCD, "PainMenu:ShowNoCDWarning()", "Exit()")
  else
    PainMenu:ActivateScreen(MainMenu)
  end
end
MenuMusicTable = {
  menustream = {
    "painkiller-mp-sacred",
    "Reload_Music/Reload_MenuMusic_1",
    "Reload_Music/Reload_MenuMusic_2",
    "Reload_Music/Reload_MenuMusic_3",
    "Reload_Music/Reload_MenuMusic_4"
  }
}
function StartMenuMusic()
  if Game and Game._menumusic then
    local tab = MenuMusicTable.menustream
    tab = tab or MenuMusicTable.menustream
    if not tab then
      Game:Print("menuMusicTable is empty")
      return
    end
    if table.getn(tab) < 1 then
      return
    end
    local music = tab[math.random(1, table.getn(tab))]
    if not music then
      Game:Print("[2] menuMusicTable is empty")
      return
    end
    SOUND.StreamLoad(3, music)
    SOUND.StreamPlay(3, true)
    SOUND.StreamSetVolume(3, Cfg.MusicVolume)
    Game._menumusic = true
  end
end
function StopMenuMusic()
  if Game._menumusic == true then
    SOUND.StreamPause(3)
    SOUND.StreamDelete(3)
    Game._menumusic = false
  end
end
function PainMenu:MenuMusicOff()
  if self.currScreen == nil then
    return
  end
  Cfg.MenuMusic = musmenu
  local musmenu = PMENU.IsItemChecked("MenuMusic")
  PainMenu.MenuMusic = musmenu
  Cfg.MenuMusic = musmenu
  if Cfg.MenuMusic == true then
    Game._menumusic = true
    SOUND.StreamResume(3)
    if not Game.LevelStarted then
      StartMenuMusic()
    end
  else
    Game._menumusic = false
    SOUND.StreamPause(3)
  end
end
function PainMenu:MenuMusicVolume()
  if self.currScreen == nil then
    return
  end
  local screen = self.currScreen
  local musicvol = PMENU.GetSliderValue("MenuMusicVolume") / 1
  Cfg.MenuMusicVolume = musicvol
  SOUND.StreamSetVolume(3, Cfg.MenuMusicVolume)
  Cfg:Save()
end
function PainMenu:ResetGameStats()
  local profile = Game:GetProfile()
  PlayerProfile:ResetStats(profile)
  PlayerProfile:Save(Cfg.CurrentProfile, profile)
end
function PainMenu:DeleteProfile()
  local profile = PMENU.GetSelectedSGSlot("ProfileList")
  if profile then
    local yes_action = string.format("PlayerProfile:Delete('%s'); PainMenu:ActivateScreen(ProfileMenu)", profile)
    PainMenu:AskYesNo(TXT.Menu.DeleteProfile .. ": " .. profile .. ". " .. TXT.Menu.DeleteProfileConfirm, yes_action, "PainMenu:ActivateScreen(ProfileMenu)")
  end
end
function PainMenu:ResetProfile()
  local yes_action = string.format("PainMenu:ResetGameStats(); PainMenu:ActivateScreen(ProfileMenu)")
  PainMenu:AskYesNo(Languages.Texts[1358], yes_action, "PainMenu:ActivateScreen(ProfileMenu)")
end
function PainMenu:FirstTimeCreateProfile()
  if Cfg.CurrentProfile == "" then
    return
  end
  if not PlayerProfile:Create(Cfg.CurrentProfile) then
  else
    PainMenu:ApplySettings()
    PainMenu:ActivateScreen(MainMenu)
  end
end
function PainMenu:SelectProfile(profile)
  local profile = PMENU.GetSelectedSGSlot("ProfileList")
  if profile then
    local yes_action = string.format("Cfg.CurrentProfile = '%s' ; Game:SetProfile(Cfg.CurrentProfile); PainMenu:ActivateScreen(ProfileMenu)", profile)
    PainMenu:AskYesNo(TXT.Menu.SelectProfile .. ": " .. profile, yes_action, "PainMenu:ActivateScreen(ProfileMenu)")
  end
end
function PainMenu:GetCurrentProfileTxt()
  local txt = TXT.Menu.PlayerCurrentProfile .. ": " .. Cfg.CurrentProfile
  return txt
end
function PainMenu:GetUnlockedAchievementsNumberTxt()
  Hud:CalculateAchievements()
  local txt = TXT.Menu.PlayerUnlockAchievements .. ": " .. tostring(Hud.CompleteAchievements) .. "/" .. tostring(Hud.AllAchievements)
  if Hud.CompleteAchievements == Hud.AllAchievements then
    PainMenu.currScreen.items.UnlockedAchievments.textColor = R3D.RGBA(240, 128, 0, 255)
  else
    PainMenu.currScreen.items.UnlockedAchievments.textColor = PainMenu.currScreen.items.UnlockedAchievments.deftextColor
  end
  return txt
end
function PainMenu:GetOSTime()
  local ostime = Languages.Texts[1060] .. ": " .. string.format(tostring(os.date("%H:%M")))
  return ostime
end
function PainMenu:GetSelectedProfileTxt()
  return Cfg.CurrentProfile
end
function PainMenu:OnProfileListAction()
  local idx = PMENU.GetDoubleClickedIndex("ProfileList")
  local profile_name = PMENU.GetSelectedSGSlot("ProfileList")
  if idx > 0 then
    if profile_name ~= Cfg.CurrentProfile then
      self:SelectProfile()
    end
  else
    if profile_name == "Profiles" then
      return
    end
    self:UpdateStatsList()
    local profile_name = PMENU.GetSelectedSGSlot("ProfileList")
    if profile_name == "Default" then
      PMENU.DisableItem("DeleteProfile")
    else
      PMENU.EnableItem("DeleteProfile")
    end
    PMENU.PlaySound("menu/menu/back-light-on")
  end
end
function PainMenu:UpdateStatsList()
  local profile = PlayerProfile:LoadProfile(Cfg.CurrentProfile)
  if profile then
    local diff = {
      TXT.Menu.Daydream,
      TXT.Menu.Insomnia,
      TXT.Menu.Nightmare,
      TXT.Menu.Trauma,
      TXT.Menu.Painkiller
    }
    local diff_idx = 1
    if profile.Difficulty then
      diff_idx = profile.Difficulty + 1
    end
    PMENU.SetItemText("StatsDfficultyValue", diff[diff_idx])
    local val = profile.GameplayTime
    val = val or 0
    local min = math.abs(val / 60)
    local sec = math.mod(val, 60)
    local hour = math.floor(min / 60)
    min = min - hour * 60
    local str
    str = string.format("%02d", hour) .. ":" .. string.format("%02d", min) .. ":" .. string.format("%02d", sec)
    PMENU.SetItemText("StatsGameplayTimeValue", str)
    val = profile.EnemiesKilled
    val = val or 0
    PMENU.SetItemText("StatsEnemiesKilledValue", val)
    val = profile.SoulsCollected
    val = val or 0
    PMENU.SetItemText("StatsSoulsCollectedValue", val)
    val = profile.GoldFound
    val = val or 0
    PMENU.SetItemText("StatsGoldFoundValue", val)
    val = profile.ArmorsFound
    val = val or 0
    PMENU.SetItemText("StatsArmorsFoundValue", val)
    val = profile.HolyItemsFound
    val = val or 0
    PMENU.SetItemText("StatsHolyItemsFoundValue", val)
    val = profile.AmmoFound
    val = val or 0
    PMENU.SetItemText("StatsAmmoFoundValue", val)
    val = profile.ObjectsDestroyed
    val = val or 0
    PMENU.SetItemText("StatsObjectsDestroyedValue", val)
    val = profile.SecretsFound
    val = val or 0
    PMENU.SetItemText("StatsSecretsFoundValue", val)
    val = profile.ShotsNum
    val = val or 0
    PMENU.SetItemText("StatsShotsNumValue", val)
    val = profile.ComboNum
    val = val or 0
    PMENU.SetItemText("StatsComboNumValue", val)
    val = profile.PlayerDeaths
    val = val or 0
    PMENU.SetItemText("StatsPlayerDeathsValue", val)
    val = profile.KilledInDemonMode
    val = val or 0
    PMENU.SetItemText("StatsKilledInDemonModeValue", val)
    val = profile.DemonMorphCount
    val = val or 0
    PMENU.SetItemText("StatsDemonMorphCountValue", val)
    val = profile.JumpsNum
    val = val or 0
    PMENU.SetItemText("StatsJumpsNumValue", val)
    val = profile.GoldenCardsUseCount
    val = val or 0
    PMENU.SetItemText("StatsGoldenCardsUseCountValue", val)
    val = profile.NrOfHeadshot
    val = val or 0
    PMENU.SetItemText("StatsNrOfHeadshotValue", val)
    val = profile.NrOfPinnedofWall
    val = val or 0
    PMENU.SetItemText("StatsNrOfPinnedofWallValue", val)
    val = profile.NrOfDamagePoints
    val = val or 0
    PMENU.SetItemText("StatsNrOfDamagePointsValue", val)
    val = profile.NrOfAltarGoldSpent
    val = val or 0
    PMENU.SetItemText("StatsNrOfAltarGoldSpentValue", val)
    val = profile.NrOfCplLevel
    val = val or 0
    PMENU.SetItemText("StatsNrOfCplLevelValue", val)
    val = profile.NrOfCplNoDmGLevl
    val = val or 0
    PMENU.SetItemText("StatsNrOfCplNoDmGLevlValue", val)
    val = profile.NrOfFiveStarsLevl
    val = val or 0
    PMENU.SetItemText("StatsNrOfFiveStarsLevlValue", val)
    val = profile.NrOfGib
    val = val or 0
    PMENU.SetItemText("StatsNrOfGibValue", val)
    val = profile.NrOfGibFrozen
    val = val or 0
    PMENU.SetItemText("StatsNrOfGibFrozenValue", val)
    val = profile.NrOfJumpKill
    val = val or 0
    PMENU.SetItemText("StatsNrOfJumpKillValue", val)
    val = profile.SaveGameNum
    val = val or 0
    PMENU.SetItemText("StatsSaveGameNumValue", val)
    val = profile.LoadGameNum
    val = val or 0
    PMENU.SetItemText("StatsLoadGameNumValue", val)
    val = profile_name
    val = val or "Default"
    PMENU.SetItemText("SelectedProfileValue", val)
  end
end
function PainMenu:OnEnterProfileName()
  local new_profile_name = PMENU.GetTextEditValue("ProfileName")
  if not PlayerProfile:Create(new_profile_name) then
    PainMenu:ShowInfo(Languages.Texts[1363], "PainMenu:ActivateScreen(CreateNewProfile)")
  else
    new_profile_name = string.gsub(new_profile_name, "[/\\.]", "")
    if new_profile_name == "" or new_profile_name == "Profiles" then
      PainMenu:ShowInfo(Languages.Texts[1363], "PainMenu:ActivateScreen(CreateNewProfile)")
      return
    end
    Cfg.CurrentProfile = new_profile_name
    Game:SetProfile(Cfg.CurrentProfile)
    PainMenu:ActivateScreen(ProfileMenu)
  end
end
function PainMenu:MenuMouseHover()
  if PMENU.Active() then
    if not PainMenu.ItemUnderMouse then
      PainMenu.HoveredItem = "none"
    end
    PainMenu.ItemUnderMouse = nil
    local Menu = PainMenu.mainScreen
    if PainMenu.currScreen then
      Menu = PainMenu.currScreen
    end
    for k, v in Menu.items, nil, nil do
      if PainMenu:CheckIfItemUnderMouse(k, v) then
        PainMenu.ItemUnderMouse = true
        break
      end
    end
  end
end
function PainMenu:CheckIfItemUnderMouse(i, o)
  HUD.SetFont(self.fontBig, o.fontBigSize)
  local ScreenWidth, ScreenHeight = R3D.ScreenSize()
  local TextWidth = math.ceil(HUD.GetTextWidth(o.text) * 1024 / ScreenWidth)
  local TextHeight = math.ceil(HUD.GetTextHeight(o.text) * 768 / ScreenHeight)
  local MX, MY = MOUSE.GetPos()
  MX = math.ceil(MX * 1024 / ScreenWidth)
  MY = math.ceil(MY * 768 / ScreenHeight)
  local TopLeft = {X = 0, Y = 0}
  local BottomRight = Clone(TopLeft)
  TopLeft.X = o.x
  if 0 > o.x then
    TopLeft.X = (1024 - TextWidth) / 2
  end
  TopLeft.Y = o.y
  if 0 > o.y then
    TopLeft.Y = (768 - TextHeight) / 2
  end
  BottomRight.X = o.x + TextWidth
  if 0 > o.x then
    BottomRight.X = (1024 + TextWidth) / 2
  end
  BottomRight.Y = o.y + TextHeight
  if 0 > o.y then
    BottomRight.Y = (768 + TextHeight) / 2
  end
  if o.type == MenuItemTypes.ImageButton then
    local mw, mh = 88, 88
    BottomRight.X = o.x + mw
    BottomRight.Y = o.y + mh
  end
  if MX > TopLeft.X and MX < BottomRight.X and MY > TopLeft.Y and MY < BottomRight.Y then
    if self.HoveredItem ~= tostring(i) then
      self.HoveredItem = tostring(i)
      self.LastHoveredItem = self.HoveredItem
      self:PopUpAchievementDescription(self.HoveredItem)
    end
    return true
  else
    if self.HoveredItem == "none" and self.HoveredItem ~= self.LastHoveredItem then
      self.LastHoveredItem = "none"
      self:PopUpAchievementDescription("none")
    end
    return false
  end
end
PainMenu.AchvmntsDescItems = {
  Achievement1 = function()
    PMENU.SetItemVisibility("Achievement1Text", true)
    PainMenu.ActiveAchvmnt = "Achievement1Text"
  end,
  Achievement2 = function()
    PMENU.SetItemVisibility("Achievement2Text", true)
    PainMenu.ActiveAchvmnt = "Achievement2Text"
  end,
  Achievement3 = function()
    PMENU.SetItemVisibility("Achievement3Text", true)
    PainMenu.ActiveAchvmnt = "Achievement3Text"
  end,
  Achievement4 = function()
    PMENU.SetItemVisibility("Achievement4Text", true)
    PainMenu.ActiveAchvmnt = "Achievement4Text"
  end,
  Achievement5 = function()
    PMENU.SetItemVisibility("Achievement5Text", true)
    PainMenu.ActiveAchvmnt = "Achievement5Text"
  end,
  Achievement6 = function()
    PMENU.SetItemVisibility("Achievement6Text", true)
    PainMenu.ActiveAchvmnt = "Achievement6Text"
  end,
  Achievement7 = function()
    PMENU.SetItemVisibility("Achievement7Text", true)
    PainMenu.ActiveAchvmnt = "Achievement7Text"
  end,
  Achievement8 = function()
    PMENU.SetItemVisibility("Achievement8Text", true)
    PainMenu.ActiveAchvmnt = "Achievement8Text"
  end,
  Achievement9 = function()
    PMENU.SetItemVisibility("Achievement9Text", true)
    PainMenu.ActiveAchvmnt = "Achievement9Text"
  end,
  Achievement10 = function()
    PMENU.SetItemVisibility("Achievement10Text", true)
    PainMenu.ActiveAchvmnt = "Achievement10Text"
  end,
  Achievement11 = function()
    PMENU.SetItemVisibility("Achievement11Text", true)
    PainMenu.ActiveAchvmnt = "Achievement11Text"
  end,
  Achievement12 = function()
    PMENU.SetItemVisibility("Achievement12Text", true)
    PainMenu.ActiveAchvmnt = "Achievement12Text"
  end,
  Achievement13 = function()
    PMENU.SetItemVisibility("Achievement13Text", true)
    PainMenu.ActiveAchvmnt = "Achievement13Text"
  end,
  Achievement14 = function()
    PMENU.SetItemVisibility("Achievement14Text", true)
    PainMenu.ActiveAchvmnt = "Achievement14Text"
  end,
  Achievement15 = function()
    PMENU.SetItemVisibility("Achievement15Text", true)
    PainMenu.ActiveAchvmnt = "Achievement15Text"
  end,
  Achievement16 = function()
    PMENU.SetItemVisibility("Achievement16Text", true)
    PainMenu.ActiveAchvmnt = "Achievement16Text"
  end,
  Achievement17 = function()
    PMENU.SetItemVisibility("Achievement17Text", true)
    PainMenu.ActiveAchvmnt = "Achievement17Text"
  end,
  Achievement18 = function()
    PMENU.SetItemVisibility("Achievement18Text", true)
    PainMenu.ActiveAchvmnt = "Achievement18Text"
  end,
  Achievement19 = function()
    PMENU.SetItemVisibility("Achievement19Text", true)
    PainMenu.ActiveAchvmnt = "Achievement19Text"
  end,
  Achievement20 = function()
    PMENU.SetItemVisibility("Achievement20Text", true)
    PainMenu.ActiveAchvmnt = "Achievement20Text"
  end,
  Achievement21 = function()
    PMENU.SetItemVisibility("Achievement21Text", true)
    PainMenu.ActiveAchvmnt = "Achievement21Text"
  end,
  Achievement22 = function()
    PMENU.SetItemVisibility("Achievement22Text", true)
    PainMenu.ActiveAchvmnt = "Achievement22Text"
  end,
  Achievement23 = function()
    PMENU.SetItemVisibility("Achievement23Text", true)
    PainMenu.ActiveAchvmnt = "Achievement23Text"
  end,
  Achievement24 = function()
    PMENU.SetItemVisibility("Achievement24Text", true)
    PainMenu.ActiveAchvmnt = "Achievement24Text"
  end,
  Achievement25 = function()
    PMENU.SetItemVisibility("Achievement25Text", true)
    PainMenu.ActiveAchvmnt = "Achievement25Text"
  end,
  Achievement26 = function()
    PMENU.SetItemVisibility("Achievement26Text", true)
    PainMenu.ActiveAchvmnt = "Achievement26Text"
  end,
  Achievement27 = function()
    PMENU.SetItemVisibility("Achievement27Text", true)
    PainMenu.ActiveAchvmnt = "Achievement27Text"
  end,
  Achievement28 = function()
    PMENU.SetItemVisibility("Achievement28Text", true)
    PainMenu.ActiveAchvmnt = "Achievement28Text"
  end,
  Achievement29 = function()
    PMENU.SetItemVisibility("Achievement29Text", true)
    PainMenu.ActiveAchvmnt = "Achievement29Text"
  end,
  Achievement30 = function()
    PMENU.SetItemVisibility("Achievement30Text", true)
    PainMenu.ActiveAchvmnt = "Achievement30Text"
  end,
  Achievement31 = function()
    PMENU.SetItemVisibility("Achievement31Text", true)
    PainMenu.ActiveAchvmnt = "Achievement31Text"
  end,
  Achievement32 = function()
    PMENU.SetItemVisibility("Achievement32Text", true)
    PainMenu.ActiveAchvmnt = "Achievement32Text"
  end,
  Achievement33 = function()
    PMENU.SetItemVisibility("Achievement33Text", true)
    PainMenu.ActiveAchvmnt = "Achievement33Text"
  end,
  Achievement34 = function()
    PMENU.SetItemVisibility("Achievement34Text", true)
    PainMenu.ActiveAchvmnt = "Achievement34Text"
  end,
  Achievement35 = function()
    PMENU.SetItemVisibility("Achievement35Text", true)
    PainMenu.ActiveAchvmnt = "Achievement35Text"
  end,
  Achievement36 = function()
    PMENU.SetItemVisibility("Achievement36Text", true)
    PainMenu.ActiveAchvmnt = "Achievement36Text"
  end,
  Achievement37 = function()
    PMENU.SetItemVisibility("Achievement37Text", true)
    PainMenu.ActiveAchvmnt = "Achievement37Text"
  end,
  Achievement38 = function()
    PMENU.SetItemVisibility("Achievement38Text", true)
    PainMenu.ActiveAchvmnt = "Achievement38Text"
  end,
  Achievement39 = function()
    PMENU.SetItemVisibility("Achievement39Text", true)
    PainMenu.ActiveAchvmnt = "Achievement39Text"
  end,
  Achievement40 = function()
    PMENU.SetItemVisibility("Achievement40Text", true)
    PainMenu.ActiveAchvmnt = "Achievement40Text"
  end,
  Achievement41 = function()
    PMENU.SetItemVisibility("Achievement41Text", true)
    PainMenu.ActiveAchvmnt = "Achievement41Text"
  end,
  Achievement42 = function()
    PMENU.SetItemVisibility("Achievement42Text", true)
    PainMenu.ActiveAchvmnt = "Achievement42Text"
  end,
  Achievement43 = function()
    PMENU.SetItemVisibility("Achievement43Text", true)
    PainMenu.ActiveAchvmnt = "Achievement43Text"
  end,
  Achievement44 = function()
    PMENU.SetItemVisibility("Achievement44Text", true)
    PainMenu.ActiveAchvmnt = "Achievement44Text"
  end,
  Achievement45 = function()
    PMENU.SetItemVisibility("Achievement45Text", true)
    PainMenu.ActiveAchvmnt = "Achievement45Text"
  end,
  Achievement46 = function()
    PMENU.SetItemVisibility("Achievement46Text", true)
    PainMenu.ActiveAchvmnt = "Achievement46Text"
  end,
  Achievement47 = function()
    PMENU.SetItemVisibility("Achievement47Text", true)
    PainMenu.ActiveAchvmnt = "Achievement47Text"
  end,
  Achievement48 = function()
    PMENU.SetItemVisibility("Achievement48Text", true)
    PainMenu.ActiveAchvmnt = "Achievement48Text"
  end,
  Achievement49 = function()
    PMENU.SetItemVisibility("Achievement49Text", true)
    PainMenu.ActiveAchvmnt = "Achievement49Text"
  end,
  Achievement50 = function()
    PMENU.SetItemVisibility("Achievement50Text", true)
    PainMenu.ActiveAchvmnt = "Achievement50Text"
  end,
  Achievement51 = function()
    PMENU.SetItemVisibility("Achievement51Text", true)
    PainMenu.ActiveAchvmnt = "Achievement51Text"
  end,
  Achievement52 = function()
    PMENU.SetItemVisibility("Achievement52Text", true)
    PainMenu.ActiveAchvmnt = "Achievement52Text"
  end,
  Achievement53 = function()
    PMENU.SetItemVisibility("Achievement53Text", true)
    PainMenu.ActiveAchvmnt = "Achievement53Text"
  end,
  Achievement54 = function()
    PMENU.SetItemVisibility("Achievement54Text", true)
    PainMenu.ActiveAchvmnt = "Achievement54Text"
  end,
  Achievement55 = function()
    PMENU.SetItemVisibility("Achievement55Text", true)
    PainMenu.ActiveAchvmnt = "Achievement55Text"
  end,
  Achievement56 = function()
    PMENU.SetItemVisibility("Achievement56Text", true)
    PainMenu.ActiveAchvmnt = "Achievement56Text"
  end,
  Achievement57 = function()
    PMENU.SetItemVisibility("Achievement57Text", true)
    PainMenu.ActiveAchvmnt = "Achievement57Text"
  end,
  Achievement58 = function()
    PMENU.SetItemVisibility("Achievement58Text", true)
    PainMenu.ActiveAchvmnt = "Achievement58Text"
  end,
  Achievement59 = function()
    PMENU.SetItemVisibility("Achievement59Text", true)
    PainMenu.ActiveAchvmnt = "Achievement59Text"
  end,
  Achievement60 = function()
    PMENU.SetItemVisibility("Achievement60Text", true)
    PainMenu.ActiveAchvmnt = "Achievement60Text"
  end,
  Achievement61 = function()
    PMENU.SetItemVisibility("Achievement61Text", true)
    PainMenu.ActiveAchvmnt = "Achievement61Text"
  end,
  Achievement62 = function()
    PMENU.SetItemVisibility("Achievement62Text", true)
    PainMenu.ActiveAchvmnt = "Achievement62Text"
  end,
  Achievement63 = function()
    PMENU.SetItemVisibility("Achievement63Text", true)
    PainMenu.ActiveAchvmnt = "Achievement63Text"
  end,
  Achievement64 = function()
    PMENU.SetItemVisibility("Achievement64Text", true)
    PainMenu.ActiveAchvmnt = "Achievement64Text"
  end,
  Achievement65 = function()
    PMENU.SetItemVisibility("Achievement65Text", true)
    PainMenu.ActiveAchvmnt = "Achievement65Text"
  end,
  Achievement66 = function()
    PMENU.SetItemVisibility("Achievement66Text", true)
    PainMenu.ActiveAchvmnt = "Achievement66Text"
  end,
  Achievement67 = function()
    PMENU.SetItemVisibility("Achievement67Text", true)
    PainMenu.ActiveAchvmnt = "Achievement67Text"
  end,
  Achievement68 = function()
    PMENU.SetItemVisibility("Achievement68Text", true)
    PainMenu.ActiveAchvmnt = "Achievement68Text"
  end,
  Achievement69 = function()
    PMENU.SetItemVisibility("Achievement69Text", true)
    PainMenu.ActiveAchvmnt = "Achievement69Text"
  end,
  Achievement70 = function()
    PMENU.SetItemVisibility("Achievement70Text", true)
    PainMenu.ActiveAchvmnt = "Achievement70Text"
  end,
  Achievement71 = function()
    PMENU.SetItemVisibility("Achievement71Text", true)
    PainMenu.ActiveAchvmnt = "Achievement71Text"
  end,
  Achievement72 = function()
    PMENU.SetItemVisibility("Achievement72Text", true)
    PainMenu.ActiveAchvmnt = "Achievement72Text"
  end,
  Achievement73 = function()
    PMENU.SetItemVisibility("Achievement73Text", true)
    PainMenu.ActiveAchvmnt = "Achievement73Text"
  end,
  Achievement74 = function()
    PMENU.SetItemVisibility("Achievement74Text", true)
    PainMenu.ActiveAchvmnt = "Achievement74Text"
  end,
  Achievement75 = function()
    PMENU.SetItemVisibility("Achievement75Text", true)
    PainMenu.ActiveAchvmnt = "Achievement75Text"
  end,
  Achievement76 = function()
    PMENU.SetItemVisibility("Achievement76Text", true)
    PainMenu.ActiveAchvmnt = "Achievement76Text"
  end,
  Achievement77 = function()
    PMENU.SetItemVisibility("Achievement77Text", true)
    PainMenu.ActiveAchvmnt = "Achievement77Text"
  end,
  Achievement78 = function()
    PMENU.SetItemVisibility("Achievement78Text", true)
    PainMenu.ActiveAchvmnt = "Achievement78Text"
  end,
  Achievement79 = function()
    PMENU.SetItemVisibility("Achievement79Text", true)
    PainMenu.ActiveAchvmnt = "Achievement79Text"
  end,
  Achievement80 = function()
    PMENU.SetItemVisibility("Achievement80Text", true)
    PainMenu.ActiveAchvmnt = "Achievement80Text"
  end,
  Achievement81 = function()
    PMENU.SetItemVisibility("Achievement81Text", true)
    PainMenu.ActiveAchvmnt = "Achievement81Text"
  end,
  Achievement82 = function()
    PMENU.SetItemVisibility("Achievement82Text", true)
    PainMenu.ActiveAchvmnt = "Achievement82Text"
  end,
  Achievement83 = function()
    PMENU.SetItemVisibility("Achievement83Text", true)
    PainMenu.ActiveAchvmnt = "Achievement83Text"
  end,
  Achievement84 = function()
    PMENU.SetItemVisibility("Achievement84Text", true)
    PainMenu.ActiveAchvmnt = "Achievement84Text"
  end,
  Achievement85 = function()
    PMENU.SetItemVisibility("Achievement85Text", true)
    PainMenu.ActiveAchvmnt = "Achievement85Text"
  end,
  Achievement86 = function()
    PMENU.SetItemVisibility("Achievement86Text", true)
    PainMenu.ActiveAchvmnt = "Achievement86Text"
  end,
  Achievement87 = function()
    PMENU.SetItemVisibility("Achievement87Text", true)
    PainMenu.ActiveAchvmnt = "Achievement87Text"
  end,
  Achievement88 = function()
    PMENU.SetItemVisibility("Achievement88Text", true)
    PainMenu.ActiveAchvmnt = "Achievement88Text"
  end,
  Achievement89 = function()
    PMENU.SetItemVisibility("Achievement89Text", true)
    PainMenu.ActiveAchvmnt = "Achievement89Text"
  end,
  Achievement90 = function()
    PMENU.SetItemVisibility("Achievement90Text", true)
    PainMenu.ActiveAchvmnt = "Achievement90Text"
  end,
  Achievement103 = function()
    PMENU.SetItemVisibility("Achievement103Text", true)
    PainMenu.ActiveAchvmnt = "Achievement103Text"
  end,
  Achievement104 = function()
    PMENU.SetItemVisibility("Achievement104Text", true)
    PainMenu.ActiveAchvmnt = "Achievement104Text"
  end,
  Achievement105 = function()
    PMENU.SetItemVisibility("Achievement105Text", true)
    PainMenu.ActiveAchvmnt = "Achievement105Text"
  end,
  Achievement112 = function()
    PMENU.SetItemVisibility("Achievement112Text", true)
    PainMenu.ActiveAchvmnt = "Achievement112Text"
  end,
  Achievement113 = function()
    PMENU.SetItemVisibility("Achievement113Text", true)
    PainMenu.ActiveAchvmnt = "Achievement113Text"
  end,
  Achievement114 = function()
    PMENU.SetItemVisibility("Achievement114Text", true)
    PainMenu.ActiveAchvmnt = "Achievement114Text"
  end,
  Achievement121 = function()
    PMENU.SetItemVisibility("Achievement121Text", true)
    PainMenu.ActiveAchvmnt = "Achievement121Text"
  end,
  Achievement122 = function()
    PMENU.SetItemVisibility("Achievement122Text", true)
    PainMenu.ActiveAchvmnt = "Achievement122Text"
  end,
  Achievement123 = function()
    PMENU.SetItemVisibility("Achievement123Text", true)
    PainMenu.ActiveAchvmnt = "Achievement123Text"
  end
}
function PainMenu:PopUpAchievementDescription(Name)
  PMENU.SetItemVisibility(tostring(PainMenu.ActiveAchvmnt), false)
  local fn = self.AchvmntsDescItems[Name]
  if fn then
    fn()
  end
end
