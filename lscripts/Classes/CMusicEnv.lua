CMusicEnv = 
{
    _IsME = true,
	ABoxColor = Color:New(190,210,180,0),
	ABoxLineColor = Color:New(255,255,0,0),
    Music = 
    {
        Ambient = {},
        AmbientOverwrite = false,
        Battle = {},
        BattleOverwrite = false,
    },

    s_Editor = {
        ["Music.Ambient.[new]"]  = { "BrowseEdit",  {"*.mp3", "data\\music\\",true} },
        ["Music.Battle.[new]"]   = { "BrowseEdit",  {"*.mp3", "data\\music\\",true} },
    },
    _Class = "CMusicEnv"
}
Inherit(CMusicEnv,CBox) 

function CMusicEnv:OnApply()
end
