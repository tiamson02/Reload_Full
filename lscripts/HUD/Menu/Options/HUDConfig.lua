HUDConfig =
{
	bgStartFrame = { 120, 243, 268 },
	bgEndFrame   = { 180, 267, 291 },

	fontBigSize = 36,
	fontSmallTex	= "HUD/font_texturka_alpha",

	backAction = "PainMenu:ApplySettings(true); HUD.SetTransparency(Cfg.HUDTransparency); PainMenu:ActivateScreen(OptionsMenu)",
	applyAction = "PainMenu:ApplySettings(true); PMENU.SetItemVisibility('ApplyButton',false); PainMenu:AskYesNo(Languages.Texts[197], 'Exit()', 'PainMenu:ActivateScreen(HUDConfig)' )",

	background	= "HUD/ReloadMenu_Options",

	items =
	{
		HUDBorder =
		{
			type = MenuItemTypes.Border,
			x = 30,
			y = 90,
			width = 960,
			height = 165,
		},

		HeadBob =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.HeadBob,
			desc = TXT.MenuDesc.HeadBob,
			option = "HeadBob",
			minValue = 0,
			maxValue = 100,
			x	 = 75,
			y	 = 110,
			sliderWidth = 380,
			sliderCtrlWidth = 850,
			action = "",
			warning = true,
		},
		
		HUDTransparency =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.HUDTransparency,
			desc = TXT.MenuDesc.HUDTransparency,
			option = "HUDTransparency",
			minValue = 0,
			maxValue = 100,
			x	 = 75,
			y	 = 160,
			sliderWidth = 380,
			sliderCtrlWidth = 850,
			action = "",
			warning = true,
		},
		

		HUDSize =
		{
			type = MenuItemTypes.TextButtonEx,
			text = TXT.Menu.HUDSize,
			desc = TXT.MenuDesc.HUDSize,
			option = "HUDSize",
			values = { 0.7, 0.8, 0.9 },
			visible = { TXT.Menu.Small, TXT.Menu.Normal, TXT.Menu.Large },
			x	 = 75,
			y	 = 205,
			action = "",
			align = MenuAlign.None,
			warning = true,
		},

		Language =
		{
			type = MenuItemTypes.TextButtonEx,
			text = TXT.Menu.GameLang,
			desc = TXT.MenuDesc.GameLang,
			option = "Language",
			values = { "russian", "english" },
			visible = { TXT.Menu.GameLangRus, TXT.Menu.GameLangEng },
			x	 = 650,
			y	 = 205,
			action = "",
			warning = true,
			applyRequired = true,
		},

		CrosshairBorder =
		{
			type = MenuItemTypes.Border,
			x = 30,
			y = 290,
			width = 960,
			height = 340,
		},

		CrossImage =
		{
			type = MenuItemTypes.SliderImage,
			text = TXT.Menu.Crosshair,
			desc = TXT.MenuDesc.Crosshair,
			option = "Crosshair",
			minValue = 1,
			maxValue = 32,
			x	 = 75,
			y	 = 320,
			sliderWidth = 500,
			sliderCtrlWidth = 850,
			warning = true,
			action = "",
			images =
			{
				"HUD/crosshair", "HUD/crossy/cross1", "HUD/crossy/cross2", "HUD/crossy/cross3",
				"HUD/crossy/cross4", "HUD/crossy/cross5", "HUD/crossy/cross6", "HUD/crossy/cross7",
				"HUD/crossy/cross8", "HUD/crossy/cross9", "HUD/crossy/cross91", "HUD/crossy/cross92",
				"HUD/crossy/cross93", "HUD/crossy/cross94", "HUD/crossy/cross95", "HUD/crossy/cross96",
				"HUD/crossy/cross97", "HUD/crossy/cross98", "HUD/crossy/cross99", "HUD/crossy/cross991",
				"HUD/crossy/cross992", "HUD/crossy/cross993", "HUD/crossy/cross994", "HUD/crossy/cross995",
				"HUD/crossy/cross996", "HUD/crossy/cross997", "HUD/crossy/cross998", "HUD/crossy/cross999",
				"HUD/crossy/cross9991", "HUD/crossy/cross9992", "HUD/crossy/cross9993", "HUD/crossy/cross9994"
			}
		},
		
		CrosshairTrans =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.CrosshairTrans,
			desc = TXT.MenuDesc.CrosshairTrans,
			option = "CrosshairTrans",
			minValue = 0,
			maxValue = 100,
--			isFloat = true,
			x	 = 75,
			y	 = 380,
			sliderWidth = 500,
			sliderCtrlWidth = 850,
			action = "",
			warning = true,
		},
		
		CrosshairR =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.CrosshairR,
			desc = TXT.MenuDesc.CrosshairR,
			option = "CrosshairR",
			minValue = 0,
			maxValue = 255,
			x	 = 75,
			y	 = 440,
			sliderWidth = 500,
			sliderCtrlWidth = 850,
			action = "",
			warning = true,
		},
		
		CrosshairG =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.CrosshairG,
			desc = TXT.MenuDesc.CrosshairG,
			option = "CrosshairG",
			minValue = 0,
			maxValue = 255,
			x	 = 75,
			y	 = 500,
			sliderWidth = 500,
			sliderCtrlWidth = 850,
			action = "",
			warning = true,
		},
		
		CrosshairB =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.CrosshairB,
			desc = TXT.MenuDesc.CrosshairB,
			option = "CrosshairB",
			minValue = 0,
			maxValue = 255,
			x	 = 75,
			y	 = 560,
			sliderWidth = 500,
			sliderCtrlWidth = 850,
			action = "",
			warning = true,
		},
	}
}
