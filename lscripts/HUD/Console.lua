Console = {}

function Console:Cmd_SHOWWEAPON(enable)
  enable = tonumber(enable)
  if enable == nil then
    CONSOLE.AddMessage("showweapon 0/1  (disables/enables weapon rendering)")
  end
  if enable == 1 then
    Cfg.ViewWeaponModel = true
  end
  if enable == 0 then
    Cfg.ViewWeaponModel = false
  end
end

function Console:Cmd_CLEAR()
  for i = 0, 99 do
    CONSOLE.AddMessage(" ")
  end
end

function Console:Cmd_BIND(params, silent)
  if not params or params == "" then
    if not silent then
      CONSOLE.AddMessage("usage: bind key command")
    end
    return
  end
  local i = string.find(params, " ", 1, true)
  i = i or string.len(params) + 1
  local key = string.sub(params, 1, i - 1)
  params = Trim(string.sub(params, i))
  i = string.find(params, " ", 1, true)
  i = i or string.len(params) + 1
  local cmd = string.sub(params, 1, i - 1)
  if not (params and params ~= "" and key) or key == "" then
    if not silent then
      CONSOLE.AddMessage("usage: bind key command")
    end
    return
  end
  if not Console["Cmd_" .. string.upper(cmd)] then
    if not silent then
      CONSOLE.AddMessage("Unknown command: " .. cmd)
    end
    return
  end
  local keyOrig = key
  if key == "[" then
    key = "LBracket"
  elseif key == "]" then
    key = "RBracket"
  elseif key == ";" then
    key = "Semicolon"
  elseif key == "'" then
    key = "Quote"
  elseif key == "-" then
    key = "Minus"
  elseif key == "=" then
    key = "Plus"
  elseif key == "\\" then
    key = "BSlash"
  elseif key == "~" then
    key = "Tilde"
  elseif key == "," then
    key = "Comma"
  elseif key == "." then
    key = "Period"
  elseif key == "/" then
    key = "Slash"
  elseif string.upper(key) == "NUMPAD*" then
    key = "NumpadMulti"
  elseif string.upper(key) == "NUMPAD+" then
    key = "NumpadAdd"
  elseif string.upper(key) == "NUMPAD-" then
    key = "NumpadSub"
  elseif string.upper(key) == "NUMPAD." then
    key = "NumpadDec"
  elseif string.upper(key) == "NUMPAD/" then
    key = "NumpadDiv"
  end
  local engName = INP.GetEngNameByShortName(key)
  if engName == "None" then
    if not silent then
      CONSOLE.AddMessage("Unknown key: " .. keyOrig)
    end
    return
  end
  Cfg_ClearKeyBinding(engName)
  INP.BindKeyCommand(string.upper(key), "Console:OnCommand('\\\\" .. params .. "')")
  Cfg["Bind_" .. string.upper(key)] = params
end

function Console:Cmd_SETMAXFPS(val)
  if val == nil then
    CONSOLE.AddMessage("Give a new value after this command to change maxfps.")
    CONSOLE.AddMessage("Give a 0 to remove the limit.")
    return
  end
  val = tonumber(val)
  if val then
    WORLD.SetMaxFPS(val)
    if Game.GMode == GModes.MultiplayerClient then
      Cfg.MaxFpsMP = val
    end
  end
end

function Console:Cmd_MSENSITIVITY(val)
  val = tonumber(val)
  if val == nil then
    CONSOLE.AddMessage("msensitivity value  (sets mouse sensitivity)")
  elseif type(val) == "number" and val < 201 and 0 <= val then
    Cfg.MouseSensitivity = val
    MOUSE.SetSensitivity(Cfg.MouseSensitivity)
  end
  CONSOLE.AddMessage("current mouse sensitivity:  " .. Cfg.MouseSensitivity)
end

function Console:Cmd_MSMOOTH(enable)
  enable = tonumber(enable)
  if enable == nil then
    CONSOLE.AddMessage("msmooth value  (enables smooth mouse)")
  end
  if enable == 1 then
    Cfg.SmoothMouse = true
  end
  if enable == 0 then
    Cfg.SmoothMouse = false
  end
  MOUSE.SetSmooth(Cfg.SmoothMouse)
  if Cfg.SmoothMouse then
    CONSOLE.AddMessage("smooth mouse is enabled")
  else
    CONSOLE.AddMessage("smooth mouse is disabled")
  end
end

function Console:Cmd_FOV(val)
  val = tonumber(val)
  prevfov = Cfg.FOV
  if val == nil then
    CONSOLE.AddMessage("fov value  (sets camera's FOV)")
  elseif type(val) == "number" then
    Cfg.FOV = val
    PainMenu.cameraFOV = val
  end
  R3D.SetCameraFOV(Cfg.FOV)
  CONSOLE.AddMessage("current fov:  " .. Cfg.FOV .. "  Previous value was: - " .. prevfov)
end

function Console:Cmd_CAMERAINTERPOLATION(enable)
  enable = tonumber(enable)
  if enable == nil then
    CONSOLE.AddMessage("camerainterpolation 0/1  (disables/enables camera interpolation for MP clients)")
  end
  if enable == 1 then
    Cfg.CameraInterpolation = true
  end
  if enable == 0 then
    Cfg.CameraInterpolation = false
  end
  CAM.EnableInterpolation(Cfg.CameraInterpolation)
  if Cfg.CameraInterpolation then
    CONSOLE.AddMessage("camera interpolation is enabled")
  else
    CONSOLE.AddMessage("camera interpolation is disabled")
  end
end

function Console:Cmd_EXIT()
  Exit()
end

function Console:Cmd_QUIT()
  Exit()
end

function Console:Cmd_CROSSHAIR(val)
  val = tonumber(val)
  if val == nil then
    CONSOLE.AddMessage("crosshair value [1-32] (changes crosshair)")
  elseif type(val) == "number" and val <= 32 and 0 < val then
    Cfg.Crosshair = val
    Cfg:Save()
  end
  CONSOLE.AddMessage("current crosshair:  " .. Cfg.Crosshair)
end

function Console:Cmd_HUDSIZE(val)
  val = tonumber(val)
  if val == nil then
    CONSOLE.AddMessage("hudsize value  (sets HUD size)")
  elseif type(val) == "number" then
    if 3 < val then
      Cfg.HUDSize = 3
    elseif val <= 0 then
      Cfg.HUDSize = 0.1
    else
      Cfg.HUDSize = val
    end
  end
  CONSOLE.AddMessage("current HUD size:  " .. Cfg.HUDSize)
end

function Console:Cmd_SPEEDMETER(enable)
  enable = tonumber(enable)
  if enable == nil then
    CONSOLE.AddMessage("shows speed meter [1/0]")
  end
  if enable == 1 then
    Tweak.PlayerMove.ShowSpeedmeter = true
  end
  if enable == 0 then
    Tweak.PlayerMove.ShowSpeedmeter = false
  end
  if Tweak.PlayerMove.ShowSpeedmeter then
    CONSOLE.AddMessage("current state: on")
  else
    CONSOLE.AddMessage("current state: off")
  end
end

function Console:Cmd_POS(x, y, z)
  x = tonumber(x)
  y = tonumber(y)
  z = tonumber(z)
  if x then
    GX = x
  end
  if y then
    GY = y
  end
  if z then
    GZ = z
  end
  CONSOLE.AddMessage(GX .. " " .. GY .. " " .. GZ)
end

function Console:Cmd_ROT(x, y, z)
  x = tonumber(x)
  y = tonumber(y)
  z = tonumber(z)
  if x then
    GAX = x
  end
  if y then
    GAY = y
  end
  if z then
    GAZ = z
  end
  CONSOLE.AddMessage(GAX .. " " .. GAY .. " " .. GAZ)
end

function Console:Cmd_WEAPONSPECULAR(enable)
  enable = tonumber(enable)
  if enable == nil then
    CONSOLE.AddMessage("enables weapon specular [1/0]")
  end
  if enable == 1 then
    Cfg.WeaponSpecular = true
  end
  if enable == 0 then
    Cfg.WeaponSpecular = false
  end
  PainMenu:ReloadWeaponsTextures()
end

function Console:Cmd_SHOWFPS(show)
  show = tonumber(show)
  if show == nil then
    CONSOLE.AddMessage("enables FPS display [1/0]")
    return
  end
  if show == 1 then
    Hud._showFPS = true
    Cfg.ShowFPS = true
  end
  if show == 0 then
    Hud._showFPS = false
    Cfg.ShowFPS = false
  end
end

function Console:Cmd_SHOWTIMER(show)
  show = tonumber(show)
  if show == nil then
    CONSOLE.AddMessage("enables timer display [1/0]")
    return
  end
  if show == 1 then
    Hud._showTimer = true
    Cfg.ShowTimer = true
  end
  if show == 0 then
    Hud._showTimer = false
    Cfg.ShowTimer = false
  end
end

function Console:Cmd_SHOWTIMERCOUNTUP(show)
  show = tonumber(show)
  if show == nil then
    CONSOLE.AddMessage("enables timer display [1/0]")
    return
  end
  if show == 1 then
    Cfg.ShowTimerCountUp = true
  end
  if show == 0 then
    Cfg.ShowTimerCountUp = false
  end
end

function Console:OnCommand(cmd)
  local exist = false
  cmd = Trim(cmd)
  if cmd == "" then
    return
  end
  local is_cmd = false
  if string.find(cmd, "\\", 1, true) == 1 or string.find(cmd, "/", 1, true) == 1 or string.find(cmd, ".", 1, true) == 1 then
    cmd = string.sub(cmd, 2)
    is_cmd = true
  end
  local i = string.find(cmd, " ", 1, true)
  i = i or string.len(cmd) + 1
  if 2 < i and (Game.GMode == GModes.SingleGame or is_cmd == true) then
    local func = string.sub(cmd, 1, i - 1)
    func = string.upper(func)
    if Console["Cmd_" .. func] then
      if Game.GMode == GModes.MultiplayerClient and MPCfg.ClientConsoleLockdown then
        CONSOLE.AddMessage("Console is locked!")
        return
      end
      local params = string.sub(cmd, i + 1)
      local semicolon = string.find(params, ";")
      if semicolon and func ~= "BIND" then
        local part = string.sub(params, 1, semicolon)
        local second = string.sub(params, semicolon + 1)
        params = string.sub(params, 1, semicolon - 1)
        Console:OnCommand(func .. " " .. params)
        Console:OnCommand(second)
        return
      end
      local args = {}
      params = Trim(params)
      for w in string.gfind(params, "[%w~`!@#$%%^&*()%-\" _=%.%+\\|{}%[%]<>?/]+") do
        table.insert(args, w)
      end
      if func ~= "CALLVOTE" and func ~= "BIND" then
        Console["Cmd_" .. func](self, unpack(args))
      else
        Console["Cmd_" .. func](self, params)
      end
      Cfg:Save()
      return
    end
  end
  if Game.GMode == GModes.SingleGame or is_cmd == true then
    if IsDedicatedServer() then
      Console:OnPrompt(cmd)
    else
      CONSOLE.AddMessage("Unknown command: " .. cmd)
    end
  else
    cmd = string.sub(cmd, 1, 200)
    Game.SayToAll(NET.GetClientID(), cmd)
  end
end

function Console:OnPrompt(txt)
  txt = Trim(txt)
  if txt == "" then
    return
  end
  if string.find(txt, "\\", 1, true) == 1 or string.find(txt, "/", 1, true) == 1 or string.find(txt, ".", 1, true) == 1 then
    txt = string.sub(txt, 2)
  end
  txt = string.upper(txt)
  local commandlist = {}
  for a, o in self, nil do
    if type(o) == "function" then
      local i = string.find(a, "Cmd_", 1, true)
      if i and string.find(a, txt, 5, true) == 5 then
        table.insert(commandlist, string.lower(string.sub(a, 5)))
      end
    end
  end
  if 1 < table.getn(commandlist) then
    local commonPart = commandlist[1]
    CONSOLE.AddMessage(">" .. string.lower(txt))
    table.sort(commandlist, function(a, b)
      return a < b
    end)
    for i, o in commandlist, nil do
      CONSOLE.AddMessage("    " .. o)
      for j = 1, string.len(commonPart) do
        if string.sub(commonPart, j, j) ~= string.sub(o, j, j) then
          commonPart = string.sub(commonPart, 1, j - 1)
          break
        end
      end
    end
    txt = commonPart
  elseif table.getn(commandlist) == 1 then
    txt = commandlist[1] .. " "
  end
  CONSOLE.SetCurrentText("\\" .. string.lower(txt))
end
