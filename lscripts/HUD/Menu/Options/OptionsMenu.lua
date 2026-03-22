OptionsMenu =
{
	bgStartFrame = { 120, 243, 268 },
	bgEndFrame   = { 180, 267, 291 },

	firstTimeShowItems = 80,

	backAction = "PainMenu:ActivateScreen(MainMenu)",
	
	textColor	= R3D.RGBA( 240, 240, 240, 255 ),		-- RGB цвет, прозрачность
	disabledColor   = R3D.RGBA( 155, 155, 155, 255 ),	-- RGB цвет, прозрачность
	
	fontBigTex  = "HUD/font_texturka_alpha",
	fontSmallTex  = "HUD/font_texturka_alpha",
	descColor	= R3D.RGB( 255, 255, 255 ),
	
	useItemBG = true,
	background	= "HUD/ReloadMenu_Settings",

	items =
	{
		ConfigureControls =
		{
			text = TXT.Menu.Controls,
			desc = TXT.MenuDesc.Controls,
			x	 = -1,
			y	 = 230,
			action = "PainMenu:ActivateScreen(ControlsConfig)",
			warning = true,
		},
		
		ConfigureHUD =
		{
			text = TXT.Menu.HUD,
			desc = TXT.MenuDesc.HUD,
			x	 = -1,
			y	 = 310,
			action = "PainMenu:ActivateScreen(HUDConfig)",
			warning = true,
		},

		SoundOptions =
		{
			text = TXT.Menu.Sound,
			desc = TXT.MenuDesc.Sound,
			x	 = -1,
			y	 = 390,
			action = "PainMenu:ActivateScreen(SoundOptions)",
			warning = true,
		},

		VideoOptions =
		{
			text = TXT.Menu.Video,
			desc = TXT.MenuDesc.Video,
			x	 = -1,
			y	 = 470,
			action = "PainMenu:ActivateScreen(VideoOptions)",
			warning = true,
		},

		
	}
}
