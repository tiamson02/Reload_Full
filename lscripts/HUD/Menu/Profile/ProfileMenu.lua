__ProfileStartY = 130
__ProfileStartLineDiff = 30
__ProfileGetStartXValue = 855
__FontSizeValue = 22

function __ProfileGetNextY(id)
  return __ProfileStartY + __ProfileStartLineDiff * id
end

function __ProfileGetNextXValue()
  return __ProfileGetStartXValue
end

function __GetFontValue()
  return __FontSizeValue
end

ProfileMenu = {
  bgStartFrame = {
    120,
    243,
    268
  },
  bgEndFrame = {
    180,
    267,
    291
  },
  fontBigTex = "HUD/font_texturka_alpha",
  fontSmallTex = "HUD/font_texturka_alpha",
  background = "HUD/ReloadMenu_Profile",
  fontBigSize = 26,
  backAction = "PainMenu:ApplySettings(); PainMenu:ActivateScreen(MainMenu)",
  items = {
    CurrentProfile = {
      type = MenuItemTypes.StaticText,
      textFuc = "PainMenu:GetCurrentProfileTxt()",
      desc = "",
      action = "",
      x = 80,
      y = 70,
      fontBigSize = 30,
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false,
      disabled = false
    },
    ProfileMenuBorder = {
      type = MenuItemTypes.Border,
      x = 70,
      y = 410,
      width = 270,
      height = 220
    },
    ProfileInfoBorder = {
      type = MenuItemTypes.Border,
      x = 345,
      y = 110,
      width = 660,
      height = 520
    },
    StatsDfficulty = {
      type = MenuItemTypes.StaticText,
      text = TXT.SPStats.Difficulty,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(0),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsDfficultyValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(0),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsGameplayTime = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllGameplayTime,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(1),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsGameplayTimeValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(1),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsEnemiesKilled = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllMonstersKilled,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(3),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsEnemiesKilledValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(3),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsSoulsCollected = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllSoulsCollected,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(4),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsSoulsCollectedValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(4),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsGoldFound = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllGoldFound,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(5),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsGoldFoundValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(5),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsArmorsFound = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllArmorsFound,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(6),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsArmorsFoundValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(6),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsHolyItemsFound = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllHolyItems,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(7),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsHolyItemsFoundValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(7),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsAmmoFoundFound = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllAmmoFound,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(8),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsAmmoFoundValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(8),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsObjectsDestroyed = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllObjectsDestroyed,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(9),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsObjectsDestroyedValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(9),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsSecretsFound = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllSecretsFound,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(10),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsSecretsFoundValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(10),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsShotsNum = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfShot,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(11),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsShotsNumValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(11),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsComboNum = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfCombo,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(12),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsComboNumValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(12),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsPlayerDeaths = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllPlayerDeaths,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(13),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsPlayerDeathsValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(13),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsKilledInDemonMode = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllKilledInDemonMode,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(14),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsKilledInDemonModeValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(14),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsDemonMorphCount = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.AllDemonMorphCount,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(15),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsDemonMorphCountValue = {
      type = MenuItemTypes.StaticText,
      textFuc = "",
      desc = "",
      action = "",
      x = __ProfileGetNextXValue(),
      y = __ProfileGetNextY(15),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    ProfileList = {
      type = MenuItemTypes.ProfileList,
      text = "ProfileList",
      x = 90,
      y = 130,
      width = 270,
      height = 400,
      listMaxHeight = 250,
      fontBigSize = 23,
      useHeader = true,
      action = "PainMenu:OnProfileListAction()",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(255, 255, 255, 255),
      descColor = R3D.RGB(255, 255, 255),
      sndLightOn = "",
      sndAccept = ""
    },
    CreateProfile = {
      text = TXT.Menu.CreateProfile,
      desc = TXT.MenuDesc.CreateProfile,
      x = 90,
      y = 440,
      action = "PainMenu:ActivateScreen(CreateNewProfile)",
      fontBigSize = 25,
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(255, 255, 255, 255),
      descColor = R3D.RGB(255, 255, 255),
      sndAccept = "menu/magicboard/card-take",
      warning = true
    },
    DeleteProfile = {
      text = TXT.Menu.DeleteProfile,
      desc = TXT.MenuDesc.DeleteProfile,
      x = 90,
      y = 485,
      action = "PainMenu:DeleteProfile()",
      fontBigSize = 25,
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(255, 255, 255, 255),
      descColor = R3D.RGB(255, 255, 255),
      sndAccept = "menu/magicboard/card-take",
      disabledColor = R3D.RGBA(100, 100, 100, 255),
      warning = true
    },
    SelectProfile = {
      text = TXT.Menu.SelectProfile,
      desc = TXT.MenuDesc.SelectProfile,
      x = 90,
      y = 530,
      action = "PainMenu:ApplySettings(); PainMenu:SelectProfile()",
      fontBigSize = 25,
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(255, 255, 255, 255),
      descColor = R3D.RGB(255, 255, 255),
      sndAccept = "menu/magicboard/card-take",
      warning = true
    },
    ResetSelectProfile = {
      text = TXT.Menu.ResetProfile,
      desc = TXT.MenuDesc.ResetProfile,
      x = 90,
      y = 575,
      action = "PainMenu:ApplySettings(); PainMenu:ResetProfile()",
      fontBigSize = 25,
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(255, 255, 255, 255),
      descColor = R3D.RGB(255, 255, 255),
      sndAccept = "menu/magicboard/card-take",
      warning = true
    },
    ListsBorder1 = {
      type = MenuItemTypes.Border,
      x = 345,
      y = 631,
      width = 100,
      height = 50
    },
    ListsBorder1Text = {
      text = "List 1",
      desc = "",
      x = 380,
      y = 645,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenu)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(190, 190, 190, 255)
    },
    Choose_menu = {
      type = MenuItemTypes.StaticText,
      text = "*",
      x = 370,
      y = 643,
      action = "",
      fontBigSize = 55,
      align = MenuAlign.Center
    },
    ListsBorder2 = {
      type = MenuItemTypes.Border,
      x = 445,
      y = 631,
      width = 100,
      height = 50
    },
    ListsBorder2Text = {
      text = "List 2",
      desc = "",
      x = 470,
      y = 645,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenuList2)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha"
    },
    ListsBorder3 = {
      type = MenuItemTypes.Border,
      x = 545,
      y = 631,
      width = 100,
      height = 50
    },
    ListsBorder3Text = {
      text = "List 3",
      desc = "",
      x = 570,
      y = 645,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenuList3)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha"
    },
    AchievementsBorder = {
      type = MenuItemTypes.Border,
      x = 645,
      y = 631,
      width = 360,
      height = 50
    },
    AchievementsBorderText = {
      text = TXT.Achievements.Achievement_Button_Name,
      desc = "",
      x = 820,
      y = 645,
      fontBigSize = 24,
      warning = true,
      align = MenuAlign.Center,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenu_Achievements)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha"
    },
    AchievementsLeftButton = {
      text = "<<<",
      desc = "",
      disabled = 1,
      x = 700,
      y = 643,
      fontBigSize = 24,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenu_Achievements)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      disabledColor = R3D.RGBA(240, 240, 240, 255)
    },
    AchievementsRightButton = {
      text = ">>>",
      desc = "",
      disabled = 1,
      x = 910,
      y = 644,
      fontBigSize = 24,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenu_Achievements_2List)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      disabledColor = R3D.RGBA(240, 240, 240, 255)
    }
  }
}
