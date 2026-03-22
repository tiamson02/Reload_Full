SoundOptions =
{
	bgStartFrame = { 120, 243, 268 },
	bgEndFrame   = { 180, 267, 291 },

	fontBigSize = 36,
	sliderWidth = 340,
	fontSmallTex	= "HUD/font_texturka_alpha",

	backAction = "PainMenu:ApplySettings(); PainMenu:ApplyAudioSettings(true); PainMenu:ActivateScreen(OptionsMenu)",
	applyAction = "PainMenu:ApplySettings(); PainMenu:ApplyAudioSettings(true); PainMenu:ActivateScreen(OptionsMenu)",

	background	= "HUD/ReloadMenu_Options",

	items =
	{
		VolumeBorder =
		{
			type = MenuItemTypes.Border,
			x = 100,
			y = 100,
			width = 824,
			height = 270,
		},

		MasterVolume =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.MasterVolume,
			desc = TXT.MenuDesc.MasterVolume,
			option = "MasterVolume",
			minValue = 0,
			maxValue = 100,
			x	 = 160,
			y	 = 120,
                        sliderWidth = 320,
			action = "PainMenu:ApplyAudioSettings(false)",
			warning = true,
		},

		MusicVolume =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.MusicVolume,
			desc = TXT.MenuDesc.MusicVolume,
			option = "MusicVolume",
			minValue = 0,
			maxValue = 100,
			x	 = 160,
			y	 = 170,
                        sliderWidth = 320,
			action = "PainMenu:ApplyAudioSettings(false)",
			warning = true,
		},
		
		AmbientVolume =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.AmbientVolume,
			desc = TXT.MenuDesc.AmbientVolume,
			option = "AmbientVolume",
			minValue = 0,
			maxValue = 100,
			x	 = 160,
			y	 = 220,
                        sliderWidth = 320,
			action = "PainMenu:ApplyAudioSettings(false)",
			warning = true,
		},

		SfxVolume =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.SoundVolume,
			desc = TXT.MenuDesc.SoundVolume,
			option = "SfxVolume",
			minValue = 0,
			maxValue = 100,
			x	 = 160,
			y	 = 270,
                        sliderWidth = 320,
			action = "PainMenu:ApplyAudioSettings(false)",
			warning = true,
		},

		MenuMusicVolume =
		{
			type = MenuItemTypes.Slider,
			text = TXT.Menu.MenuMusicVol,
			desc = TXT.MenuDesc.MenuMusicVolume,
			option = "MenuMusicVolume",
			minValue = 0,
			maxValue = 100,
			x	 = 160,
			y	 = 320,
                        sliderWidth = 320,
			action = "PainMenu:MenuMusicVolume();PainMenu:ApplyAudioSettings(false)",
			warning = true,
		},


		SoundBorder =
		{
			type = MenuItemTypes.Border,
			x = 100,
			y = 410,
			width = 824,
			height = 250,
		},

		SpeakersSetup =
		{
			type = MenuItemTypes.TextButtonEx,
			text = TXT.Menu.SpeakersSetup,
			desc = TXT.MenuDesc.SpeakersSetup,
			option = "SpeakersSetup",
			values = { "Two Speakers", "Headphones", "Surround", "Four Speakers", "Five-One", "Seven-One" },
			visible = { TXT.Menu.TwoSpeakers, TXT.Menu.Headphones, TXT.Menu.Surround, TXT.Menu.FourSpeakers, TXT.Menu.FiveOne, TXT.Menu.SevenOne },
			x	 = -1,
			y	 = 430,
			action = "",
			fontBigSize = 26,
			warning = true,
		},

		SoundProvider =
		{
			type = MenuItemTypes.TextButtonEx,
			text = TXT.Menu.SoundProvider,
			desc = TXT.MenuDesc.SoundProvider,
			option = "SoundProvider3D",
			values = {},
			visible = {},
			x	 = -1,
			y	 = 465,
			action = "",
			fontBigSize = 26,
			warning = true,
		},

		ReverseStereo =
		{
			type = MenuItemTypes.Checkbox,
			text = TXT.Menu.ReverseStereo,
			desc = TXT.MenuDesc.ReverseStereo,
			option = "ReverseStereo",
			valueOn = true,
			valueOff = false,
			x	 = 250,
			y	 = 500,
			action = "",
			fontBigSize = 26,
			warning = true,
		},
		
		WarninglowAmmo =
		{
			type = MenuItemTypes.Checkbox,
			text = Languages.Texts[1013],
			desc = Languages.Texts[1014],
			option = "WarninglowAmmo",
			valueOn = true,
			valueOff = false,
			x	 = 550,
			y	 = 500,
			action = "",
			fontBigSize = 26,
			warning = true,
		},

		EAXAcoustics =
		{
			type = MenuItemTypes.Checkbox,
			text = TXT.Menu.EAXAcoustics,
			desc = TXT.MenuDesc.EAXAcoustics,
			option = "EAXAcoustics",
			valueOn = true,
			valueOff = false,
			x	 = 130,
			y	 = 555,
			action = "",
			fontBigSize = 26,
			warning = true,
		},
		
		AmbientSounds =
		{
			type = MenuItemTypes.Checkbox,
			text = TXT.Menu.AmbientSounds,
			desc = TXT.MenuDesc.AmbientSounds,
			option = "AmbientSounds",
			valueOn = true,
			valueOff = false,
			x	 = 380,
			y	 = 555,
			action = "",
			fontBigSize = 26,
			warning = true,
		},

		MenuMusic =
		{
			type = MenuItemTypes.Checkbox,
			text = TXT.Menu.MenuMusicVol,
			desc = TXT.Menu.MenuMusicVol,
			option = "MenuMusic",
			valueOn = true,
			valueOff = false,
			x	 = 650,
			y	 = 555,
			action = "PainMenu:MenuMusicOff()",
			fontBigSize = 26,
			warning = true,
		},

		Chatvolume =
		{
			type = MenuItemTypes.Slider,
			text = Languages.Texts[999],
			desc = Languages.Texts[1000],
			option = "chatvolume",
			minValue = 0,
			maxValue = 100,
			x	 = 160,
			y	 = 610,
                        sliderWidth = 320,
			action = "",
			warning = true,
		},
	}
}
