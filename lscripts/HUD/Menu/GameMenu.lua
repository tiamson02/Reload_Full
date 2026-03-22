GameMenu =
{
	bgStartFrame = { 120, 243, 268 },
	bgEndFrame   = { 180, 267, 291 },

	firstTimeShowItems = 80,

	textColor	= R3D.RGBA( 240, 240, 240, 255 ),
	disabledColor = R3D.RGBA( 155, 155, 155, 255 ),
	
	fontBigTex  = "HUD/font_texturka_alpha",
	fontSmallTex  = "HUD/font_texturka_alpha",
	descColor	= R3D.RGB( 255, 255, 255 ),
	background	= "HUD/ReloadMenu_Settings",

	useItemBG = true,

	backAction = "PainMenu:ActivateScreen(MainMenu)",

	items		=
	{
		GameBorder =
		{
			type = MenuItemTypes.Border,
			x = 280,
			y = 120,
			width = 464,
			height = 60,
		},
		
		Game =
		{
			type = MenuItemTypes.StaticText,
			text = TXT.Menu.SelectGame,
			x	 = -1,
			y	 = 144,
			action = "",
			useItemBG = false,
			fontBigSize = 26,
			fontBigTex = "",
			textColor	= R3D.RGBA( 255, 255, 255, 255 ),
		},

		Painkiller =
		{
			text = TXT.Menu.Painkiller,
			desc = "",
			x	 = -1,
			y	 = 270,
			fontBigSize = 45,
			action = "PainMenu:SignAPact(1,false,false)",
			sndLightOn = "menu/menu/option-light-on_main",
		},
		
		BattleOutOfHell =
		{
			text = TXT.Menu.BattleOutOfHell,
			desc = "",
			x	 = -1,
			y	 = 350,
			fontBigSize = 45,
			action = "PainMenu:SignAPact(1,true,false)",
			sndLightOn = "menu/menu/option-light-on_main",
		},

		PK_Other_Mods_Levels =
		{
			text = TXT.Menu.PK_Other_Mods_Levels,
			desc = TXT.Menu.PK_Other_Mods_LevelsDesc,
			x	 = -1,
			y	 = 430,
			fontBigSize = 45,
			warning = true,
			disabled = 1,
			action = "PainMenu:SignAPact(1,false,true)",
			sndLightOn = "menu/menu/option-light-on_main",
		},
	}
}
