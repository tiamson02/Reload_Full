FirstTimeLanguageScreen =
{
	bgStartFrame = { 120, 243, 268 },
	bgEndFrame   = { 180, 267, 291 },

	firstTimeShowItems = 80,
	
	textColor	= R3D.RGBA( 240, 240, 240, 255 ),
	disabledColor = R3D.RGBA( 155, 155, 155, 255 ),
	
	fontBigTex  = "HUD/font_texturka_alpha",
	fontSmallTex  = "HUD/font_texturka_alpha",
	descColor	= R3D.RGB( 255, 255, 255 ),
	background	= "HUD/ReloadMenu_Options",

	items		=
	{
		FTLangBorder =
		{
			type = MenuItemTypes.Border,
			x = 270,
			y = 123,
			width = 480,
			height = 60,
		},
		
		Lang_description =
		{
			type = MenuItemTypes.StaticText,
			text = Languages.Texts[1099],
			x	 = -1,
			y	 = 140,
			action = "",
			useItemBG = false,
			fontBigSize = 26,
			fontBigTex = "",
			textColor	= R3D.RGBA( 255, 255, 255, 255 ),
		},

		Set_Ru_Lang =
		{
			type = MenuItemTypes.ImageButton,
			text = "",
			desc = Languages.Texts[1097],
			x = 210,
			y = 320,
			action = "Cfg.Language = 'russian'; PainMenu:ApplySettings(true); Exit()",
			image = "HUD/Hud_multi/Specials/Image_Lang_Ru_static",
			imageUnder = "HUD/Hud_multi/Specials/Image_Lang_Ru_undermouse",
			imagePressed = "HUD/Hud_multi/Specials/Image_Lang_Ru_undermouse",
		},

		Set_Eng_Lang =
		{
			type = MenuItemTypes.ImageButton,
			text = "",
			desc = Languages.Texts[1096],
			x = 570,
			y = 320,
			action = "Cfg.Language = 'english'; PainMenu:ApplySettings(true); Exit()",
			image = "HUD/Hud_multi/Specials/Image_Lang_Eng_static",
			imageUnder = "HUD/Hud_multi/Specials/Image_Lang_Eng_undermouse",
			imagePressed = "HUD/Hud_multi/Specials/Image_Lang_Eng_undermouse",
		},

		SkipChooseLang =
		{
			text = Languages.Texts[1100],
			desc = Languages.Texts[1098],
			x	 = 50,
			y	 = 660,
			fontBigSize = 40,
			action = "PainMenu:ApplySettings(true); PainMenu:ActivateScreen(MainMenu); CONSOLE.AddMessage(Languages.Texts[1095],R3D.RGB(250,250,250))",
			sndLightOn = "menu/menu/option-light-on_main",
		},
	}
}
