NewProfile = {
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
  background = "HUD/ReloadMenu_Profile",
  fontBigSize = 36,
  items = {
    PlayerBorder = {
      type = MenuItemTypes.Border,
      x = 240,
      y = 240,
      width = 480,
      height = 120
    },
    ProfileName = {
      type = MenuItemTypes.TextEdit,
      text = TXT.Menu.NewPlayerProfile .. ":",
      desc = TXT.MenuDesc.NewPlayerProfile,
      option = "CurrentProfile",
      x = 300,
      y = 280,
      action = "",
      maxLength = 16,
      warning = true
    },
    Create = {
      text = TXT.Menu.Refresh,
      desc = TXT.MenuDesc.Refresh,
      x = -1,
      y = 660,
      action = "PainMenu:FirstTimeCreateProfile();",
      fontBigSize = 36,
      fontBigTex = "HUD/font_texturka_alpha",
      fontSmallTex = "HUD/font_texturka_alpha",
      textColor = R3D.RGBA(255, 255, 255, 255),
      descColor = R3D.RGB(255, 255, 255),
      sndAccept = "menu/magicboard/card-take",
      warning = true
    }
  }
}
