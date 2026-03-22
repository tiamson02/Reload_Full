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

ProfileMenuList2 = {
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
    StatsJumpsNum = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfJump,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(0),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsJumpsNumValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(0),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsGoldenCardsUseCount = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.GoldenCardsUseCount,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(1),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsGoldenCardsUseCountValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(1),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfHeadshot = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfHeadshot,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(2),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfHeadshotValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(2),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfPinnedofWall = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfPinnedofWall,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(3),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfPinnedofWallValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(3),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfDamagePoints = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfDamagePoints,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(4),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfDamagePointsValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(4),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfCplLevel = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfCplLevel,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(5),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfCplLevelValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(5),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfFiveStarsLevl = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfFiveStarsLevl,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(6),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfFiveStarsLevlValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(6),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfCplNoDmGLevl = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfCplNoDmGLevl,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(7),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfCplNoDmGLevlValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(7),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfAltarGoldSpent = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfAltarGoldSpent,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(8),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfAltarGoldSpentValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(8),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfGib = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfGib,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(9),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfGibValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(9),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfGibFrozen = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfGibFrozen,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(10),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfGibFrozenValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(10),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfJumpKill = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfJumpKill,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(11),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsNrOfJumpKillValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(11),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsLoadGameNum = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfLoadGame,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(12),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsLoadGameNumValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(12),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsSaveGameNum = {
      type = MenuItemTypes.StaticText,
      text = TXT.PlayerProfile.NrOfSaveGame,
      desc = "",
      action = "",
      x = 370,
      y = __ProfileGetNextY(13),
      fontBigSize = __GetFontValue(),
      textColor = R3D.RGBA(240, 240, 240, 255),
      align = MenuAlign.Left,
      useItemBG = false
    },
    StatsSaveGameNumValue = {
      type = MenuItemTypes.StaticText,
      desc = "",
      action = "",
      x = __ProfileGetStartXValue,
      y = __ProfileGetNextY(13),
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
      x = 370,
      y = 645,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenu)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha"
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
      x = 480,
      y = 645,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenuList2)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(190, 190, 190, 255)
    },
    Choose_menu = {
      type = MenuItemTypes.StaticText,
      text = "*",
      x = 470,
      y = 643,
      action = "",
      fontBigSize = 55,
      align = MenuAlign.Center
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
      align = MenuAlign.Center,
      x = 820,
      y = 645,
      fontBigSize = 24,
      warning = true,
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
