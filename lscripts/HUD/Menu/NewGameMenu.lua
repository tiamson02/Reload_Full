__DiFFStartY = 180
__DiFFStartLineDiff = 80
--=====================================
function __DiFFGetNextY(id)
	return __DiFFStartY + __DiFFStartLineDiff * id
end

NewGameMenu =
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

--	backAction = "PainMenu:ActivateScreen(MainMenu)",
	backAction = "if not IsPKInstalled() then PainMenu:ActivateScreen(MainMenu) elseif not IsBooHInstalled() then PainMenu:ActivateScreen(MainMenu) else PainMenu:ActivateScreen(GameMenu) end",

	items		=
	{
		DifficultyBorder =
		{
			type = MenuItemTypes.Border,
			x = 280,
			y = 120,
			width = 464,
			height = 60,
		},
		
		Difficulty =
		{
			type = MenuItemTypes.StaticText,
			text = TXT.Menu.SelectDiffLevel,
			x	 = -1,
			y	 = 144,
			action = "",
			useItemBG = false,
			fontBigSize = 26,
			fontBigTex = "",
			textColor	= R3D.RGBA( 255, 255, 255, 255 ),
		},

--[[		Daydream =
		{
			text = TXT.Menu.Daydream,
			desc = TXT.MenuDesc.Daydream,
			x	 = -1,
			y	 = __DiFFGetNextY(0),
			action = "PainMenu:ShowWarning( Languages.Texts[920], 'PainMenu:SelectDifficulty(0)', 'PainMenu:ActivateScreen(NewGameMenu)', 'ShowDaydreamWarning', Languages.Texts[470] )",
			sndLightOn = "menu/menu/option-light-on_main",
			warning = true,
		},]]--
		
		Insomnia =
		{
			text = TXT.Menu.Insomnia,
			desc = TXT.MenuDesc.Insomnia,
			x	 = -1,
			y	 = __DiFFGetNextY(1),
			action = "PainMenu:ShowWarning( Languages.Texts[921], 'PainMenu:SelectDifficulty(1)', 'PainMenu:ActivateScreen(NewGameMenu)', 'ShowInsomniaWarning', Languages.Texts[470] )",
			sndLightOn = "menu/menu/option-light-on_main",
			warning = true,
		},

		Nightmare =
		{
			text = TXT.Menu.Nightmare,
			desc = TXT.MenuDesc.Nightmare,
			x	 = -1,
			y	 = __DiFFGetNextY(2),
			action = "PainMenu:ShowWarning( Languages.Texts[922], 'PainMenu:SelectDifficulty(2)', 'PainMenu:ActivateScreen(NewGameMenu)', 'ShowNightmareWarning', Languages.Texts[470] )",
			sndLightOn = "menu/menu/option-light-on_main",
			warning = true,
		},
		
		Trauma =
		{
			text = TXT.Menu.Trauma,
			desc = TXT.MenuDesc.Trauma,
			x	 = -1,
			y	 = __DiFFGetNextY(3),
			action = "PainMenu:ShowWarning( Languages.Texts[923], 'PainMenu:SelectDifficulty(3)', 'PainMenu:ActivateScreen(NewGameMenu)', 'ShowTraumaWarning', Languages.Texts[470] )",
			sndLightOn = "menu/menu/option-light-on_main2",
			warning = true,
		},

		Painkiller =
		{
			text = TXT.Menu.Painkiller,
			desc = TXT.MenuDesc.Painkiller,
			x	 = -1,
			y	 = __DiFFGetNextY(4),
			underMouseColor = R3D.RGBA( 255, 50, 30, 255 ),
			descColor	= R3D.RGB( 255, 50, 30),
			action = "PainMenu:ShowWarning( Languages.Texts[919], 'PainMenu:SelectDifficulty(4)', 'PainMenu:ActivateScreen(NewGameMenu)', 'ShowPainkillerWarning', Languages.Texts[470] )",
			sndLightOn = "menu/menu/option-light-on_main3",
			warning = true,
		},
	}
}
