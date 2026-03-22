__Pr3MenuStartLineX = 400
__Pr3MenuStartY = 137
__Pr3MenuStartLineDiff = 49

function __Pr3MenuGetNextY(id)
  return __Pr3MenuStartY + __Pr3MenuStartLineDiff * id
end

__Pr3SMenuStartLineX = 695
__Pr3SMenuStartY = 125
__Pr3SMenuStartLineDiff = 63

function __Pr3SMenuGetNextY(id)
  return __Pr3SMenuStartY + __Pr3SMenuStartLineDiff * id
end

ProfileMenuList3 = {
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
  savebackAction = "PainMenu:ApplySettings(true); PlayerProfile:Save(Cfg.CurrentProfile,Game:GetProfile()); PainMenu:ActivateScreen(ProfileMenu)",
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
      width = 345,
      height = 520
    },
    ProfileInfoBorder2 = {
      type = MenuItemTypes.Border,
      x = 695,
      y = 110,
      width = 310,
      height = 520
    },
    BulletTimeDeath = {
      type = MenuItemTypes.Checkbox,
      text = TXT.Menu.BulletTimeDeath,
      desc = TXT.MenuDesc.BulletTimeDeathDesc,
      option = "BulletTimeDeath",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(0),
      action = "PainMenu:ApplySettings(true)",
      align = MenuAlign.Left,
      warning = true
    },
    HUDMod = {
      type = MenuItemTypes.Checkbox,
      text = "HUDMod",
      desc = TXT.MenuDesc.HUDMod,
      option = "HUDMod",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(1),
      action = "PainMenu:ApplySettings(true)",
      align = MenuAlign.Left,
      warning = true
    },
    FlashBlood = {
      type = MenuItemTypes.Checkbox,
      text = "FlashBlood",
      desc = Languages.Texts[885],
      option = "FlashBlood",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(2),
      action = "PainMenu:ApplySettings(true)",
      align = MenuAlign.Left,
      warning = true
    },
    DisableDeathAnimations = {
      type = MenuItemTypes.Checkbox,
      text = "DisableDeathAnimations",
      desc = Languages.Texts[887],
      option = "DisableDeathAnimations",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(3),
      action = "PainMenu:ApplySettings(true)",
      align = MenuAlign.Left,
      warning = true
    },
    NoWeaponRecoil = {
      type = MenuItemTypes.Checkbox,
      text = "NoWeaponRecoil",
      desc = Languages.Texts[940],
      option = "NoWeaponRecoil",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(4),
      action = "",
      align = MenuAlign.Left,
      warning = true
    },
    DisableElement2 = {
      type = MenuItemTypes.Checkbox,
      text = "???",
      desc = "",
      option = "",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(5),
      action = "",
      align = MenuAlign.Left,
      warning = true,
      disabled = 1
    },
    DisableElement3 = {
      type = MenuItemTypes.Checkbox,
      text = "???",
      desc = "",
      option = "",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(6),
      action = "",
      align = MenuAlign.Left,
      warning = true,
      disabled = 1
    },
    DisableElement4 = {
      type = MenuItemTypes.Checkbox,
      text = "???",
      desc = "",
      option = "",
      valueOn = true,
      valueOff = false,
      x = __Pr3SMenuStartLineX,
      y = __Pr3SMenuGetNextY(7),
      action = "",
      align = MenuAlign.Left,
      warning = true,
      disabled = 1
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
    PainkillerIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Painkiller",
      image = "HUD/weapons/Weapon_icons/painkiller_open",
      imageUnder = "HUD/weapons/Weapon_icons/painkiller_open",
      imagePressed = "HUD/weapons/Weapon_icons/painkiller_open",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(0) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    PainkillerSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "Painkiller Skin",
      desc = Languages.Texts[911],
      option = "WeaponSkin_Painkiller",
      values = {
        "Original",
        "Blood",
        "ROE",
        "PKHD"
      },
      visible = {
        "Original",
        "Blood",
        "ROE Skin",
        "PKHD"
      },
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(0),
      action = "",
      warning = true,
      fontBigSize = 24,
      disabled = 1
    },
    ShotgunIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Shotgun",
      image = "HUD/weapons/Weapon_icons/i_shotgun",
      imageUnder = "HUD/weapons/Weapon_icons/i_shotgun",
      imagePressed = "HUD/weapons/Weapon_icons/i_shotgun",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(1) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    FreezerIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Freezer",
      image = "HUD/weapons/Weapon_icons/i_freezer",
      imageUnder = "HUD/weapons/Weapon_icons/i_freezer",
      imagePressed = "HUD/weapons/Weapon_icons/i_freezer",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(2) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    ShotgunSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "ShotGun Skin",
      desc = Languages.Texts[912],
      option = "WeaponSkin_Shotgun",
      values = {"Black", "Original"},
      visible = {"Black", "Original"},
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(1),
      action = "",
      warning = true,
      fontBigSize = 24,
      disabled = 1
    },
    FreezerMode = {
      type = MenuItemTypes.TextButtonEx,
      text = "Freezer Mode",
      desc = Languages.Texts[901],
      option = "WeaponMode_Freezer",
      values = {
        "IceBullet",
        "IceBall",
        "IceRound"
      },
      visible = {
        "IceBullet",
        "IceBall",
        "IceRound"
      },
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(2),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    StakeIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Stakegun",
      image = "HUD/weapons/Weapon_icons/i_stake",
      imageUnder = "HUD/weapons/Weapon_icons/i_stake",
      imagePressed = "HUD/weapons/Weapon_icons/i_stake",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(3) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    StakeGunSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "StakeGun Skin",
      desc = Languages.Texts[913],
      option = "WeaponSkin_StakeGun",
      values = {"Original", "Rust"},
      visible = {"Original", "Rust"},
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(3),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    MinigunIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Minigun",
      image = "HUD/weapons/Weapon_icons/i_minigun",
      imageUnder = "HUD/weapons/Weapon_icons/i_minigun",
      imagePressed = "HUD/weapons/Weapon_icons/i_minigun",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(4) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    MiniGunRLSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "MiniGunRL Skin",
      desc = Languages.Texts[914],
      option = "WeaponSkin_MiniGunRL",
      values = {"Original", "PKHD"},
      visible = {"Original", "PKHD"},
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(4),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    ShurikenIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "DriverElectro",
      image = "HUD/weapons/Weapon_icons/i_shuriken",
      imageUnder = "HUD/weapons/Weapon_icons/i_shuriken",
      imagePressed = "HUD/weapons/Weapon_icons/i_shuriken",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(5) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    DriverELSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "DriverEL Skin",
      desc = Languages.Texts[915],
      option = "WeaponSkin_DriverElectro",
      values = {"Original", "FearFactor"},
      visible = {"Original", "FearFactor"},
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(5),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    PlazmagunIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Plazmagun",
      image = "HUD/weapons/Weapon_icons/i_Fantom_blade",
      imageUnder = "HUD/weapons/Weapon_icons/i_Fantom_blade",
      imagePressed = "HUD/weapons/Weapon_icons/i_Fantom_blade",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(6) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    NapalmIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Plasma Grenade",
      image = "HUD/weapons/Weapon_icons/i_napalmgun",
      imageUnder = "HUD/weapons/Weapon_icons/i_napalmgun",
      imagePressed = "HUD/weapons/Weapon_icons/i_napalmgun",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(7) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    HellGunSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "HellGun Skin",
      desc = Languages.Texts[916],
      option = "WeaponSkin_HellGun",
      values = {"Alpha", "Metalic"},
      visible = {"Alpha", "Metalic"},
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(6),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    HellGunFire = {
      type = MenuItemTypes.TextButtonEx,
      text = "HellGunFireType",
      desc = Languages.Texts[903],
      option = "WeaponMode_HellGun",
      values = {
        "Plasma",
        "ElectroPlasma"
      },
      visible = {
        "Plasma",
        "ElectroPlasma"
      },
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(7),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    DevastatorIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Devastator",
      image = "HUD/weapons/Weapon_icons/i_Devastator",
      imageUnder = "HUD/weapons/Weapon_icons/i_Devastator",
      imagePressed = "HUD/weapons/Weapon_icons/i_Devastator",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(8) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    RailgunIcon = {
      type = MenuItemTypes.ImageButton,
      text = "",
      desc = "Railgun",
      image = "HUD/weapons/Weapon_icons/i_railgun",
      imageUnder = "HUD/weapons/Weapon_icons/i_railgun",
      imagePressed = "HUD/weapons/Weapon_icons/i_railgun",
      x = __Pr3MenuStartLineX - 45,
      y = __Pr3MenuGetNextY(9) - 9,
      action = "",
      warning = true,
      disabled = 1
    },
    DevastatorSkin = {
      type = MenuItemTypes.TextButtonEx,
      text = "Devastator Skin",
      desc = Languages.Texts[917],
      option = "WeaponSkin_Devastator",
      values = {
        "Metalic",
        "Classic",
        "Old"
      },
      visible = {
        "Metalic",
        "Classic",
        "Old"
      },
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(8),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
    },
    RailgunMode = {
      type = MenuItemTypes.TextButtonEx,
      text = "Railgun Mode",
      desc = Languages.Texts[904],
      option = "WeaponMode_Railgun",
      values = {"SpiralRail", "FireRail"},
      visible = {"SpiralRail", "FireRail"},
      x = __Pr3MenuStartLineX,
      y = __Pr3MenuGetNextY(9),
      fontBigSize = 24,
      action = "",
      warning = true,
      disabled = 1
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
      x = 580,
      y = 645,
      warning = true,
      action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(ProfileMenuList3)",
      sndAccept = "menu/magicboard/card-take",
      sndLightOn = "",
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(190, 190, 190, 255)
    },
    Choose_menu = {
      type = MenuItemTypes.StaticText,
      text = "*",
      x = 570,
      y = 643,
      action = "",
      fontBigSize = 55,
      align = MenuAlign.Center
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
