EditorFiles = true
WriteLOGS = false
if IsFinalBuild() then
  EditorFiles = nil
end
HeroLoad = 1
path = "../Data/LScripts/"
DoFile(path .. "Main/Utils.lua")
DoFile(path .. "Main/Cfg.lua")
DoFile(path .. "Main/Tweak.lua")
DoFile(path .. "Main/Definitions.lua")
DoFile(path .. "Main/Network.lua")
DoFile(path .. "Main/Profiler.lua")
DoFile(path .. "Classes/Types/Vector.lua")
DoFile(path .. "Classes/Types/VectorA.lua")
DoFile(path .. "Classes/Types/Quaternion.lua")
DoFile(path .. "Classes/Types/Color.lua")
DoFile(path .. "Classes/Types/Collection.lua")
ToLoadClasses = {
  "CObject",
  "CItem",
  "CActor",
  "CPlayer",
  "CProcess",
  "CLevel",
  "CLight",
  "CBillboard",
  "CSound",
  "CArea",
  "CBox",
  "CWeapon",
  "CAcousticEnv",
  "CMusicEnv",
  "CAction",
  "CSpawnPoint",
  "CParticleFX",
  "CEnvironment"
}
for i, v in ToLoadClasses, nil do
  DoFile(path .. "Classes/" .. v .. ".lua")
  if EditorFiles then
    DoFile(path .. "Classes/" .. v .. ".editor", false)
  end
end
for i, v in ToLoadClasses, nil do
  Inherit(getfenv()[v], CObject)
end
ToLoadClasses = nil
DoFile(path .. "Classes/Ai/CAiBrain.lua")
DoFile(path .. "Classes/Entities/EMesh.lua")
DoFile(path .. "Classes/Entities/EVolumetric.lua")
DoFile(path .. "Main/GObjects.lua")
DoFile(path .. "Main/Game.lua")
DoFile(path .. "Main/GameMP.lua")
DoFile(path .. "Main/Languages.lua")
DoFile(path .. "Main/SaveGame.lua")
DoFile(path .. "Main/Cache.lua")
DoFile(path .. "Main/Pathfinder.lua")
DoFile(path .. "Main/PlayerProfile.lua")
DoFile(path .. "Main/Reload.lua")
DoFile(path .. "HUD/HUD.lua")
DoFile(path .. "HUD/Levels.lua")
DoFile(path .. "HUD/PainMenu.lua")
DoFile(path .. "HUD/MagicBoard.lua")
DoFile(path .. "HUD/Console.lua")
DoFile(path .. "HUD/ConsoleDev.lua")
if EditorFiles then
  DoFile(path .. "Editor/EWayPoints.lua")
  DoFile(path .. "Editor/EFloors.lua")
end
DoFile(path .. "Editor/Editor.lua")
DoFile(path .. "Main/WeaponDelay.lua")
DoFile(path .. "Main/Trader.lua")
