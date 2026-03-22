__MenuStartY = 180
__MenuStartLineDiff = 65
--=====================================
function __MenuGetNextY(id) 
	return __MenuStartY + __MenuStartLineDiff * id
end
--===================================
MainMenu =
{
	firstTimeShowItems = 80,

	bgStartFrame = { 120, 243, 267 },
	bgEndFrame   = { 180, 266, 291 },

	textColor	= R3D.RGBA( 255, 255, 255, 255 ),		-- RGB цвет, прозрачность
	disabledColor   = R3D.RGBA( 155, 155, 155, 255 ),	-- RGB цвет, прозрачность
	
--	fontBig = "BREME_16",

	fontBigTex  = "HUD/font_texturka_alpha",
	fontSmallTex  = "HUD/font_texturka_alpha",
	descColor	= R3D.RGB( 255, 255, 255 ),

	useItemBG = true,
	fontBigSize	= 42,

	items		=
	{
		ContinueGame =
		{
			text = TXT.Menu.ContinueGame,
			desc = TXT.MenuDesc.ContinueGame,
			x	 = -1,
			y	 = __MenuGetNextY(0),
            		action = "PainMenu:LoadLastSave()",
			sndLightOn = "menu/menu/option-light-on_main",
			inMenuOnly = true,
		},

		LoadLastCheckpoint =
		{
			text = TXT.Menu.LoadLastCheckpoint,
			desc = TXT.MenuDesc.ContinueGame,
			x	 = -1,
			y	 = __MenuGetNextY(0),
            		action = "PainMenu:LoadLastSave()",
			sndLightOn = "menu/menu/option-light-on_main",
			inGameOnly = true,
			fontBigSize	= 39,
		},

		SignAPact =
		{
			text = TXT.Menu.SignAPact,
			desc = TXT.MenuDesc.SignAPact,
			x	 = -1,
			y	 = __MenuGetNextY(1),
			action = "PainMenu:ActivateScreen(GameMenu)",
			sndLightOn = "menu/menu/option-light-on_main",
			warning = true,
		},
		
		LoadGame =
		{
			text = TXT.Menu.LoadGame,
			desc = TXT.MenuDesc.LoadGame,
			x	 = -1,
			y	 = __MenuGetNextY(2),
			action = "PainMenu:ActivateScreen(LoadSaveMenu)",
			sndLightOn = "menu/menu/option-light-on_main2",
			warning = true,
		},

		ProfileMenu =
		{
			text = TXT.Menu.PlayerProfile,
			desc = TXT.PlayerProfile.ProfileDesc,
			x	 = -1,
			y	 = __MenuGetNextY(3),
			action = "PainMenu:ActivateScreen(ProfileMenu)",
			sndLightOn = "menu/menu/option-light-on_main3",
			warning = true,
			disabled = 1,
		},

		Options =
		{
			text = TXT.Menu.Options,
			desc = TXT.MenuDesc.Options,
			x	 = -1,
			y	 = __MenuGetNextY(4),
			action = "PainMenu:ActivateScreen(OptionsMenu)",
			sndLightOn = "menu/menu/option-light-on_main4",
			warning = true,
		},
		
		Quit =
		{
			text = TXT.Menu.Quit,
			desc = TXT.MenuDesc.Quit,
			x	 = -1,
			y	 = __MenuGetNextY(5),
			action = "Exit()",
			sndLightOn = "menu/menu/option-light-on_main5",
			warning = true,
		},
		
		BackButton =
		{
			text = TXT.Menu.Return,
			desc = TXT.MenuDesc.Return,
			textColor	= R3D.RGBA( 255, 255, 255, 255 ),
			x	 = 72,
			y	 = 660,
			fontBigSize = 36,
			align = MenuAlign.Left,
			inGameOnly = 1,
			action = "PMENU.ResumeSounds(); PMENU.ReturnToGame(); PainMenu:ReloadBrightskins()",
			useItemBG = false,
			warning = true,
		},

		BackToMap =
		{
			text = TXT.Menu.ReturnToMap,
			desc = TXT.MenuDesc.ReturnToMap,
			textColor	= R3D.RGBA( 255, 255, 255, 255 ),
			x	 = 952,
			y	 = 660,
			fontBigSize = 36,
			align = MenuAlign.Right,
			inGameOnly = 1,
			action = "PainMenu:AskReturnToMap()",
			useItemBG = false,
			warning = true,
		},
		
		Disconnect =
		{
			text = TXT.Menu.Disconnect,
			desc = TXT.MenuDesc.Disconnect,
			textColor = R3D.RGBA( 255, 255, 255, 255 ),
			x	 = 952,
			y	 = 660,
			fontBigSize = 36,
			align = MenuAlign.Right,
			inGameOnly = 1,
			action = "PainMenu:Disconnect()",
			useItemBG = false,
			warning = true,
		},

		Credits =
		{
			text = TXT.Menu.Credits,
			desc = TXT.MenuDesc.Credits,
			textColor	= R3D.RGBA( 255, 255, 255, 255 ),
			x	 = -1,
			y	 = 610,
			align = MenuAlign.Right,
			fontBigSize = 36,
			action = "if not IsPKInstalled() then PainMenu:Disconnect(); PMENU.ShowCredits(true) elseif not IsBooHInstalled() then PainMenu:Disconnect(); PMENU.ShowCredits(false) else PainMenu:ActivateScreen(CreditsMenu) end",
			useItemBG = false,
			warning = true,
		}
	}
}
