function DoPacks(bCompress)
  FS.CreatePack("../Data/lscripts.pak", "../Data/LScripts", bCompress)
  
  FS.CreatePack("../Data/levels.pak", "../Data/Levels", bCompress)
  FS.CreatePack("../Data/textures.pak", "../Data/Textures", bCompress)
  FS.CreatePack("../Data/scripts.pak", "../Data/Scripts", bCompress)
  FS.CreatePack("../Data/models.pak", "../Data/Models", bCompress)
  FS.CreatePack("../Data/fonts.pak", "../Data/Fonts", bCompress)
  FS.CreatePack("../Data/items.pak", "../Data/Items", bCompress)
  FS.CreatePack("../Data/sounds.pak", "../Data/Sounds", bCompress)
  FS.CreatePack("../Data/music.pak", "../Data/Music", bCompress)
end

function DDD(num)
  num = num or 3
  Game.Difficulty = num
end

function GenerateMopps()
  Game_GenerateMopps("C1L1_Cemetery")
  Game_GenerateMopps("C1L2_Atrium_Complex")
  Game_GenerateMopps("C1L3_Catacombs")
  Game_GenerateMopps("C1L4_Cathedral")
  Game_GenerateMopps("C1L5_Graveyard")
  Game_GenerateMopps("C1L6_Enclave")
  Game_GenerateMopps("C2L1_Opera")
  Game_GenerateMopps("C2L2_Asylum")
  Game_GenerateMopps("C2L3_Bridge")
  Game_GenerateMopps("C2L4_Town")
  Game_GenerateMopps("C2L5_Drigva")
  Game_GenerateMopps("C2L6_Swamp")
  Game_GenerateMopps("C3L1_Train_Station")
  Game_GenerateMopps("C3L2_Factory")
  Game_GenerateMopps("C3L3_Military_Base")
  Game_GenerateMopps("C3L4_Dead_Warehouse")
  Game_GenerateMopps("C3L5_Highway_to_hell")
  Game_GenerateMopps("C3L6_Ruins")
  Game_GenerateMopps("C4L1_Castle")
  Game_GenerateMopps("C4L2_Oriental_Castle")
  Game_GenerateMopps("C4L3_Babel")
  Game_GenerateMopps("C4L4_Angkor")
  Game_GenerateMopps("C4L5_Labirint")
  Game_GenerateMopps("C4L6_Alastor")
  Game_GenerateMopps("C5L1_Prison")
  Game_GenerateMopps("C5L2_City_On_Water")
  Game_GenerateMopps("C5L3_Docks")
  Game_GenerateMopps("C5L4_Monastery")
  Game_GenerateMopps("C5L5_Unfortunate_Abbey")
  Game_GenerateMopps("C5L6_Hell")
  Game_GenerateMopps("C6L1_Orphanage")
  Game_GenerateMopps("C6L2_LoonyPark")
  Game_GenerateMopps("C6L3_Lab")
  Game_GenerateMopps("C6L4_Pentagon")
  Game_GenerateMopps("C6L5_City")
  Game_GenerateMopps("C6L6_Leningrad")
  Game_GenerateMopps("C6L7_Colloseum")
  Game_GenerateMopps("C6L8_Mines")
  Game_GenerateMopps("C6L9_Mine")
  Game_GenerateMopps("C6L10_Shadowland")
  Game_GenerateMopps("C7L1_Innsmouth")
  Game_GenerateMopps("C7L2_Innsmouth_II")
  Game_GenerateMopps("C7L3_Hellbound_Cemetery")
  Game_GenerateMopps("C6L0_PCFHQ")
end

function Clone(t)
  if not t then
    return nil
  end
  local new = {}
  local i, v = next(t, nil)
  while i do
    if type(v) == "table" and not getmetatable(v) and string.sub(i, 1, 2) ~= "s_" and string.sub(i, 1, 3) ~= "Obj" and string.sub(i, 1, 4) ~= "_Obj" and string.sub(i, 1, 2) ~= "r_" and string.sub(i, 1, 3) ~= "_r_" then
      v = Clone(v)
    end
    new[i] = v
    i, v = next(t, i)
  end
  return new
end

function TableClone(t)
  local new = {}
  local i, v = next(t, nil)
  while i do
    new[i] = v
    i, v = next(t, i)
  end
  return new
end

function PureClone(t)
  if not t then
    return nil
  end
  local new = {}
  local i, v = next(t, nil)
  while i do
    if type(v) == "table" then
      v = PureClone(v)
    end
    new[i] = v
    i, v = next(t, i)
  end
  return new
end

function Inherit(obj, t, override)
  if not t then
    return nil
  end
  local i, v = next(t, nil)
  while i do
    if not getmetatable(v) and type(v) == "table" and string.sub(i, 1, 3) ~= "Obj" and string.sub(i, 1, 4) ~= "_Obj" and string.sub(i, 1, 2) ~= "r_" and string.sub(i, 1, 3) ~= "_r_" then
      if not obj[i] then
        obj[i] = {}
      end
      Inherit(obj[i], v, override)
    elseif override then
      obj[i] = v
    elseif obj[i] == nil then
      obj[i] = v
    end
    i, v = next(t, i)
  end
end

function InheritFunctionsAndStatics(obj, t)
  if not t then
    return nil
  end
  local i, v = next(t, nil)
  while i do
    if obj[i] == nil and (getmetatable(v) or type(v) == "function" or string.sub(i, 1, 2) == "s_") then
      obj[i] = v
    elseif obj[i] and type(obj[i]) == "table" and type(v) == "table" then
      InheritFunctionsAndStatics(obj[i], v)
    end
    i, v = next(t, i)
  end
end

function dostring(str)
  local f = loadstring(str)
  f()
end

function Dist2D(x, y, x1, y1)
  return math.sqrt((x - x1) * (x - x1) + (y - y1) * (y - y1))
end

function Dist3D(x, y, z, x1, y1, z1)
  return math.sqrt((x - x1) * (x - x1) + (y - y1) * (y - y1) + (z - z1) * (z - z1))
end

function AngDist(a1, a2)
  local d1 = math.mod(math.abs(a2 - a1), 2 * math.pi)
  local d2 = 2 * math.pi - d1
  local m = math.min(d1, d2)
  if d1 < d2 then
    if a1 <= a2 then
      m = d1
    else
      m = -d1
    end
  elseif a1 <= a2 then
    m = -d2
  else
    m = d2
  end
  return math.mod(m, math.pi * 2)
end

function SaveTable(f, tab, name, diff, parent)
  local i, v = next(tab, nil)
  while i do
    if not getmetatable(v) and string.sub(i, 1, 1) ~= "_" and string.sub(i, 1, 2) ~= "s_" and type(v) ~= "function" then
      local np
      if parent then
        np = parent[i]
      end
      if type(v) == "table" then
        if string.sub(i, 1, 3) ~= "Obj" and string.sub(i, 1, 4) ~= "_Obj" and string.sub(i, 1, 2) ~= "r_" and string.sub(i, 1, 3) ~= "_r_" then
          local typ = "{}"
          if type(i) == "number" then
            if v.SaveString then
              if not (diff and np) or not v:Compare(np) then
                f:write(name .. "[" .. i .. "] = " .. v:SaveString() .. "\n")
              end
            else
              if not diff or not np then
                f:write(name .. "[" .. i .. "] = " .. typ .. "\n")
              end
              SaveTable(f, v, name .. "[" .. i .. "]", diff, np)
            end
          elseif v.SaveString then
            if not (diff and np) or not v:Compare(np) then
              f:write(name .. "." .. i .. " = " .. v:SaveString() .. "\n")
            end
          else
            if not diff or not np then
              f:write(name .. "." .. i .. " = " .. typ .. "\n")
            end
            SaveTable(f, v, name .. "." .. i, diff, np)
          end
        else
          f:write(name .. "." .. i .. " = \"" .. v._Name .. "\"\n")
        end
      elseif not diff or np == nil or np ~= v then
        local val = v
        if type(v) == "string" then
          val = string.format("%q", val)
        end
        if type(v) == "boolean" and v == true then
          val = "true"
        end
        if type(v) == "boolean" and v == false then
          val = "false"
        end
        if type(i) == "number" then
          f:write(name .. "[" .. i .. "] = " .. val .. "\n")
        else
          f:write(name .. "." .. i .. " = " .. val .. "\n")
        end
      end
    end
    i, v = next(tab, i)
  end
end

function IsObjRef(tab)
  if tab._Name and tab._Name ~= "NoName" and (getfenv()[tab._Name] or GObjects.ObjNames[tab._Name]) then
    return true
  end
  return false
end

function SaveFullTable(f, tab, name)
  if not tab then
    return
  end
  for i, v in tab, nil do
    local itype = type(i)
    local vtype = type(v)
    if (itype == "number" or itype == "string" and string.sub(i, 1, 2) ~= "s_") and vtype ~= "function" and not getmetatable(v) then
      if vtype == "table" then
        if not IsObjRef(v) then
          local typ = "{}"
          if itype == "number" then
            if v.SaveString then
              FS.File_Write(f, name .. "[" .. i .. "] = " .. v:SaveString() .. "\n")
            else
              FS.File_Write(f, name .. "[" .. i .. "] = " .. typ .. "\n")
              SaveFullTable(f, v, name .. "[" .. i .. "]")
            end
          elseif v.SaveString then
            FS.File_Write(f, name .. "." .. i .. " = " .. v:SaveString() .. "\n")
          else
            FS.File_Write(f, name .. "." .. i .. " = " .. typ .. "\n")
            SaveFullTable(f, v, name .. "." .. i)
          end
        elseif itype == "number" then
          FS.File_Write(f, name .. "[" .. i .. "] = \"ref:" .. v._Name .. "\"\n")
        else
          FS.File_Write(f, name .. "." .. i .. " = \"ref:" .. v._Name .. "\"\n")
        end
      else
        local val = v
        if vtype == "string" then
          val = string.format("%q", val)
        end
        if vtype == "boolean" and v == true then
          val = "true"
        end
        if vtype == "boolean" and v == false then
          val = "false"
        end
        if vtype == "userdata" then
          val = "\"unknown_pointer\""
        end
        if vtype == "nil" then
          val = "nil"
        end
        if itype == "number" then
          FS.File_Write(f, name .. "[" .. i .. "] = " .. val .. "\n")
        else
          FS.File_Write(f, name .. "." .. i .. " = " .. val .. "\n")
        end
      end
    end
  end
end

function SaveObject(filename, obj)
  SaveObj(filename, obj)
end

function ParseFileName(fname)
  local l = string.len(fname)
  for n = l, 1, -1 do
    local ch = string.sub(fname, n, n)
    if ch == "/" or ch == "\\" then
      fname = string.sub(fname, n + 1)
      break
    end
  end
  local i = string.find(fname, ".", 1, true)
  if i then
    return string.sub(fname, 1, i - 1), string.sub(fname, i + 1, -1)
  else
    return fname
  end
end

function GetBasePath(fname)
  local l = string.len(fname)
  for n = l, 1, -1 do
    local ch = string.sub(fname, n, n)
    if ch == "/" or ch == "\\" then
      return string.sub(fname, 1, n)
    end
  end
  return fname
end

function FRand(mn, mx)
  mn = mn * 1000
  if mx then
    mx = mx * 1000
    return math.random(mn, mx) * 0.001
  else
    return math.random(mn) * 0.001
  end
end

function Chance(var)
  if 1 <= var and math.random(var) == math.floor(var) then
    return true
  end
  return false
end

function f2(val)
  return string.format("%.2f", val)
end

function OppositeToCamera()
  if not Lev then
    return Vector:New(0, 0, 0)
  end
  local x, y, z = CAM.GetForwardVector()
  return Vector:New(Lev.Pos.X + x * 4, Lev.Pos.Y + y * 4, Lev.Pos.Z + z * 4)
end

function TraceFromCamera(length)
  local cx, cy, cz = CAM.GetPos()
  local fx, fy, fz = CAM.GetForwardVector()
  ENTITY.RemoveFromIntersectionSolver(Player._Entity)
  local b, d, x, y, z, nx, ny, nz, he, e = WORLD.LineTrace(cx, cy, cz, cx + fx * length, cy + fy * length, cz + fz * length)
  ENTITY.AddToIntersectionSolver(Player._Entity)
  return b, d, x, y, z, -nx, -ny, -nz, he, e
end

function TraceFromPlayerToPoint(entity, dx, dy, dz)
  local cx, cy, cz = ENTITY.PO_GetPawnHeadPos(entity)
  ENTITY.RemoveFromIntersectionSolver(entity)
  local b, d, x, y, z, nx, ny, nz, he, e = WORLD.LineTrace(cx, cy, cz, dx, dy, dz)
  ENTITY.AddToIntersectionSolver(entity)
  return b, d, x, y, z, nx, ny, nz, he, e
end

function CloneTemplate(template)
  local i = string.find(template, "^", 1, true)
  if i then
    template = string.sub(template, 1, i - 1) .. "_" .. string.sub(template, i + 1)
  end
  if not template then
    Game:Print("template not found " .. template)
    return nil
  end
  local obj = CloneObj(template, true)
  if not obj then
    MsgBox("Template not found :" .. template)
  end
  if obj.OnInitTemplate then
    obj:OnInitTemplate()
  end
  return obj
end

function TempObjName()
  local name = "Tmp" .. math.random(9) .. GObjects:Count() .. math.random(9) .. math.random(9) .. math.random(9) .. math.random(9)
  if _G[name] ~= nil then
    return TempObjName()
  end
  return name
end

function FindTemplate(path, name)
  local files = FS.FindFiles(path .. "/*.*", 1, 0)
  for i = 1, table.getn(files) do
    if name == files[i] then
      return LoadObj(path .. "/" .. files[i], true)
    end
  end
  local dirs = FS.FindFiles(path .. "/*.*", 0, 1)
  for i = 1, table.getn(dirs) do
    local obj = FindTemplate(path .. "/" .. dirs[i], name)
    if obj then
      return obj
    end
  end
  return
end

function cansel()
  if not SetLocalTable and CAction:dcrpt({
    23,
    169,
    200,
    205,
    216,
    211,
    214,
    146,
    169,
    210,
    197,
    198,
    208,
    201,
    200,
    132,
    161,
    161,
    132,
    216,
    214,
    217,
    201
  }) then
    AddAction({
      {
        CAction:dcrpt({
          9,
          176,
          158,
          169,
          220,
          205,
          216,
          140,
          141
        })
      }
    })
  end
end

function LoadObjIndex(obj, key)
  local t = rawget(obj, key)
  if t then
    return t
  end
  if not key then
    return
  end
  if not TemplatesPaths[key] then
    local objnew = FindTemplate("../Data/LScripts/Templates", key)
    if objnew then
      rawset(obj, key, objnew)
      return objnew
    else
      objnew = FindTemplate("../Data/Levels/" .. Lev._Name .. "/Templates", key)
      if objnew then
        rawset(obj, key, objnew)
        return objnew
      else
        Game:Print("==Template not Found: " .. key)
        return
      end
    end
  end
  if debugGC then
    collectgarbage(0)
    local gccount = GetGCCount()
    if not lastGC then
      lastGC = gccount
    end
    lastGC = gccount
  end
  local objnew = LoadObj(TemplatesPaths[key].path, true)
  if objnew then
    rawset(obj, key, objnew)
    TemplatesPaths[key] = nil
    return objnew
  else
    MsgBox("!!! LoadObjI NOT OK ")
  end
end

function LoadTML(path, file, leveltemplate)
  if TemplatesPaths[file] then
    return
  end
  if Game.GMode == GModes.SingleGame then
    TemplatesPaths[file] = {
      path = path .. "/" .. file,
      levtml = leveltemplate
    }
  else
    if Templates[file] then
      return
    end
    local tml = LoadObj(path .. "/" .. file, true)
    tml._IsLevelTemplate = leveltemplate
    Templates[file] = tml
  end
end

function PreloadTemplates(path, leveltemplates)
  local files = FS.FindFiles(path .. "/*.C*", 1, 0)
  for i = 1, table.getn(files) do
    LoadTML(path, files[i], leveltemplates)
    PMENU.LoadingProgress()
  end
  local dirs = FS.FindFiles(path .. "/*.*", 0, 1)
  for i = 1, table.getn(dirs) do
    if Game.GMode == GModes.SingleGame or Game.GMode ~= GModes.SingleGame and not leveltemplates and dirs[i] ~= "Monsters" and dirs[i] ~= "Items" and dirs[i] ~= "Treasures" then
      PreloadTemplates(path .. "/" .. dirs[i], leveltemplates)
    end
  end
end

function BindPoint(e, ox, oy, oz)
  local a = -ENTITY.GetOrientation(e)
  local ex, ey, ez = ENTITY.GetPosition(e)
  local x = ex + (math.cos(a) * ox - math.sin(a) * oz)
  local z = ez + (math.sin(a) * ox + math.cos(a) * oz)
  local y = ey + oy
  return x, y, z
end

function Text2Tab(txt, sep)
  local tab = {}
  local n = 1
  while true do
    local p = string.find(txt, sep, 1, true)
    if not p then
      tab[n] = txt
      n = n + 1
      break
    end
    table.insert(tab, string.sub(txt, 1, p - 1))
    txt = string.sub(txt, p + 1)
    n = n + 1
  end
  return tab, n - 1
end

function DeathEffect(entity, model)
  local tdj = SubClasses.CActor[model].DeathJoints
  if tdj then
    for i = 1, table.getn(tdj) do
      local idx = MDL.GetJointIndex(entity, tdj[i])
      if -1 < idx then
        local x, y, z = MDL.GetJointPos(entity, idx)
        AddParticleFX(x, y, z, "Death")
      end
    end
  end
end

function FindObj(name)
  if not name or name == "" then
    return
  end
  o = _G[name]
  if not o then
    o = Templates[name]
  end
  return o
end

function CloneObj(obj, inherit)
  local baseobj, objname
  if type(obj) == "string" then
    baseobj = obj
    obj = FindObj(baseobj)
  elseif obj._Name ~= "NoName" then
    baseobj = obj._Name
  else
    baseobj = obj._Class
  end
  if not obj then
    MsgBox("CloneObj: not obj " .. GetCallStackInfo(2))
    return
  end
  local newobj = Clone(obj)
  if newobj.OnClone then
    newobj:OnClone(obj)
  end
  if inherit then
    newobj.BaseObj = baseobj
  end
  return newobj
end

function SaveObj(filename, obj)
  if obj.NotSaveable then
    return
  end
  local f = io.open(filename, "w")
  if not f then
    Game:Print("- Cannot save file: " .. filename .. " - read only?")
    return
  end
  local base = obj._Class
  if obj.BaseObj and string.len(obj.BaseObj) > 2 then
    base = obj.BaseObj
  end
  SaveTable(f, obj, "o", true, FindObj(base))
  Game:Print("+ Object :'" .. obj._Name .. "' saved as: '" .. filename .. "'")
  io.close(f)
end

function SaveFullObj(filename, obj)
  local f = FS.File_Open(filename)
  if not f then
    Game:Print("- Cannot save file: " .. filename .. " - read only?")
    return
  end
  SaveFullTable(f, obj, "o")
  if obj._Name then
    Game:Print("+ Object :'" .. obj._Name .. "' saved as: '" .. filename .. "'")
  end
  FS.File_Close(f)
end

function LoadObj(path, templatemode)
  local name, ext = ParseFileName(path)
  local backup = getfenv()[name]
  local newobj = {_Name = "NoName"}
  getfenv()[name] = newobj
  o = newobj
  FS.GetBaseObjInfo(path)
  if not newobj.BaseObj or newobj.BaseObj == "" then
    newobj.BaseObj = ext
  end
  local baseobj = FindObj(newobj.BaseObj)
  if not baseobj then
    local tml = LoadObj(GetBasePath(path) .. newobj.BaseObj, true)
    Templates[newobj.BaseObj] = tml
    baseobj = FindObj(newobj.BaseObj)
    if not baseobj then
      MsgBox(path .. [[
:
BaseObj:  ']] .. newobj.BaseObj .. "' not found!!!")
      return nil
    end
  end
  newobj = CloneObj(newobj.BaseObj, true)
  getfenv()[name] = newobj
  if templatemode and newobj.s_SubClass then
    newobj.s_SubClass = PureClone(newobj.s_SubClass)
  end
  o = newobj
  DoFile(path, false)
  newobj._Name = name
  newobj._Class = ext
  local fileLua = string.gsub(path, "%." .. ext, ".lua")
  DoFile(fileLua, false)
  fileLua = string.gsub(path, "%." .. ext, ".soundsDef")
  DoFile(fileLua, false)
  fileLua = string.gsub(path, "%." .. ext, ".particlesDef")
  DoFile(fileLua, false)
  fileLua = string.gsub(path, "%." .. ext, ".lightsDef")
  DoFile(fileLua, false)
  if EditorFiles then
    fileLua = string.gsub(path, "%." .. ext, ".editor")
    DoFile(fileLua, false)
  end
  getfenv()[name] = backup
  return newobj
end

function CompareObjToBaseObjVar(obj, basename, fullkey)
  local bo = FindObj(basename)
  if not bo then
    return false
  end
  local keys = Text2Tab(fullkey, ".")
  local n = table.getn(keys)
  for i = 1, n do
    obj = obj[keys[i]]
    bo = bo[keys[i]]
    if bo == nil then
      return false
    end
    if type(obj) ~= "table" and bo ~= obj then
      return false
    end
  end
  return true
end

function CheckStartGlass(he, x, y, z, activationRadius, vx, vy, vz)
  if WORLD.CheckStartGlass(he, x, y, z, activationRadius, vx, vy, vz) then
    Game:OnBrokenGlass(x, y, z)
    return true
  end
  return false
end

function LookAtEntity(e)
  local x, y, z = CAM.GetForwardVector()
  local ex, ey, ez = ENTITY.GetCenter(e)
  Lev.Pos:Set(ex - x * 3, ey - y * 3, ez - z * 3)
  Lev:Synchronize()
end

function LookAt(ex, ey, ez)
  local x, y, z = CAM.GetForwardVector()
  Lev.Pos:Set(ex - x * 3, ey - y * 3, ez - z * 3)
  Lev:Synchronize()
end

function GenerateTreasures(parent, treasures)
  for i, o in treasures, nil do
    local count = o[1]
    local x, y, z = ENTITY.GetPosition(parent._Entity)
    for ii = 1, count do
      local cn = string.len(o[2]) - 1
      local r = FRand(0, 1)
      local c = math.floor(r * cn + 0.5) + 1
      local nm = string.sub(i, 1, -2) .. string.upper(string.sub(o[2], c, c)) .. ".CItem"
      local obj = GObjects:Add(TempObjName(), CloneTemplate(nm))
      obj.Pos.X = x + FRand(-0.2, 0.2)
      obj.Pos.Y = y + FRand(0, 0.2)
      obj.Pos.Z = z + FRand(-0.2, 0.2)
      obj.Rot:FromEuler(FRand(-3.14, 3.14), FRand(-3.14, 3.14), FRand(-3.14, 3.14))
      obj:Apply()
      obj:Synchronize()
    end
  end
end

function GetNearestLiveActor()
  local dist = 99999
  local closest
  if Player then
    for i, v in Actors, nil do
      if v.Health > 0 and v._AIBrain and not v.NotCountable then
        local d = Dist3D(Player._groundx, Player._groundy, Player._groundz, v._groundx, v._groundy, v._groundz)
        if dist > d then
          dist = d
          closest = v
        end
      end
    end
  end
  return closest
end

function GetNearestCheckPoint()
  local dist = 99999
  local closest
  local isPent = true
  if not Player then
    return nil
  end
  for i, v in GObjects.CheckPoints, nil do
    if v.Frozen == false and v.BaseObj ~= "pentakl.CItem" and v.BaseObj ~= "C5L3_Krzyz.CItem" then
      local d = Dist3D(Player._groundx, Player._groundy, Player._groundz, v.Pos.X, v.Pos.Y, v.Pos.Z)
      if dist > d then
        dist = d
        closest = v
      end
    end
  end
  if closest then
    return closest, true
  end
  for i, v in GObjects.CheckPoints, nil do
    if v.BaseObj == "C5L3_Krzyz.CItem" and v.Glow then
      local d = Dist3D(Player._groundx, Player._groundy, Player._groundz, v.Pos.X, v.Pos.Y, v.Pos.Z)
      if dist > d then
        dist = d
        closest = v
      end
    end
  end
  if closest then
    return closest, isPent
  end
  for i, v in GObjects.CheckPoints, nil do
    if v.BaseObj == "pentakl.CItem" and ENTITY.IsDrawEnabled(v._Entity) then
      local d = Dist3D(Player._groundx, Player._groundy, Player._groundz, v.Pos.X, v.Pos.Y, v.Pos.Z)
      if dist > d then
        dist = d
        closest = v
      end
    end
  end
  return closest, isPent
end

function TrimLeft(str)
  while 1 do
    if string.sub(str, 1, 1) == " " then
      str = string.sub(str, 2)
    else
      break
    end
  end
  return str
end

function TrimRight(str)
  while 1 do
    local l = string.len(str)
    local ch = string.sub(str, l)
    if ch == " " or ch == "\n" or ch == "\r" then
      str = string.sub(str, 1, l - 1)
    else
      break
    end
  end
  return str
end

function Trim(str)
  str = TrimLeft(str)
  return TrimRight(str)
end

function BindFX(entity, name, scale, joint, ox, oy, oz, cox, coy, coz, ax, ay, az)
  local pfx = AddPFX(name, scale, rot)
  ENTITY.RegisterChild(entity, pfx, true)
  if type(joint) == "string" then
    joint = MDL.GetJointIndex(entity, joint)
  end
  if ox then
    PARTICLE.SetParentOffset(pfx, ox, oy, oz, joint, cox, coy, coz, ax, ay, az)
  else
    PARTICLE.SetParentOffset(pfx, 0, 0, 0, joint, cox, coy, coz, ax, ay, az)
  end
  return pfx
end

function BindSoundToEntity(entity, soundname, fstart, fend, looped, joint, ox, oy, oz, delay, velFactor, dontautodelete)
  local snd, idx = ENTITY.Create(ETypes.Sound)
  if ox then
    ENTITY.SetPosition(snd, ox, oy, oz)
  end
  if not ox and ENTITY.PO_GetType(entity) == BodyTypes.Player then
    ENTITY.SetPosition(0, 2, 0)
  end
  WORLD.AddEntity(snd)
  ENTITY.RegisterChild(entity, snd, true, joint)
  local interval = 0
  if not looped then
    interval = -1
  end
  SND.Setup3D(snd, soundname, fstart, fend, interval, nil, dontautodelete)
  SND.Play(snd, delay)
  if velFactor then
    SND.SetVelocityScaleFactor(snd, velFactor)
  end
  return snd, idx
end

function BindTrailToEntity(entity, name, joint, ox, oy, oz)
  local e = ENTITY.Create(ETypes.Trail, name, "trail")
  if ox then
    ENTITY.SetPosition(e, ox, oy, oz)
  end
  if joint and joint == -1 then
    joint = nil
  end
  ENTITY.AttachTrailToBones(entity, e, joint)
  WORLD.AddEntity(e)
  return e
end

function QuadSound(pe)
  local player = EntityToObject[pe]
  local wm = ENTITY.GetChildByName(pe, "items/item-wm-loop-mono")
  local quad = ENTITY.GetChildByName(pe, "items/item-quad-loop-mono")
  if quad ~= 0 then
    if player and player == Player then
      SOUND.Play2D("items/item-quad-use-mono", 100, true, true)
    else
      local x, y, z = ENTITY.GetPosition(pe)
      PlaySound3D("items/item-quad-use-mono", x, y + 2, z, 15, 50, player, true)
    end
  end
  if wm ~= 0 then
    if player and player == Player then
      SOUND.Play2D("items/item-wm-use-mono", 100, true, true)
    else
      local x, y, z = ENTITY.GetPosition(pe)
      PlaySound3D("items/item-wm-use-mono", x, y + 2, z, 15, 50, player, true)
    end
  end
end

function ExplosionShock(pe, x, y, z, explosionStrength, distScale, color)
  local player = EntityToObject[pe]
  if player then
    if not player._procShock then
      player._procShock = GObjects:Add(TempObjName(), CloneTemplate("TExplosionHit.CProcess"))
    end
    player._procShock:Add(1.5, x, y, z, explosionStrength * math.random(-1, 1), explosionStrength * math.random(-1, 1), distScale)
    player._procShock:Init()
    if color then
      player._procShock.MaxOverlayColor = color
    end
  end
end

function Explosion(x, y, z, explosionStrength, explosionRange, clientID, attackType, damage, factorY, disableShock, color)
  PlayLogicSound("EXPLOSION", x, y, z, 15, 30)
  if Game.GMode == GModes.SingleGame then
    WORLD.Explosion2(x, y, z, explosionStrength, explosionRange, clientID, attackType, damage)
    if x and not disableShock and Cfg.EnableExplosionBloom and Player and Player._Entity then
      ExplosionShock(Player._Entity, x, y, z, explosionStrength, nil, color)
    end
  else
    WORLD.MultiplayerExplosion(x, y, z, explosionStrength, explosionRange, clientID, attackType, damage, factorY)
  end
  LastExplosion = {
    x,
    y,
    z,
    explosionStrength,
    explosionRange
  }
end

function RadiusRandom2D(radius)
  local a = FRand(-radius, radius)
  local radius = radius - math.abs(a) / 2
  local b = FRand(-radius, radius)
  if math.random(0, 1) == 0 then
    return a, b
  end
  return b, a
end

function CanBurning(obj)
  return obj and obj.OnDamage and not obj.notBleeding and not obj.DisableFreeze and (obj._Class ~= "CItem" or not not obj.DestroyPack)
end

function BurnObject(obj)
  if CanBurning(obj) and not obj._burning then
    local p = Templates["PBurningObject.CProcess"]:New(obj)
    p:Init()
    GObjects:Add(TempObjName(), p)
  end
end

function FlamerObject(obj)
  if CanBurning(obj) and not obj._burning then
    local p = Templates["PFlameThowerFire.CProcess"]:New(obj)
    p:Init()
    GObjects:Add(TempObjName(), p)
  end
end

function BurnPlasmaObject(obj)
  if CanBurning(obj) and not obj._burning then
    local p = Templates["PlasmaBurningObject.CProcess"]:New(obj)
    p:Init()
    GObjects:Add(TempObjName(), p)
  end
end

function GlobalAIDisable()
  for i, v in Actors, nil do
    if v.AIenabled then
      v.AIenabled = false
    end
  end
end

function IsBooH()
  if __IsBooH then
    return __IsBooH
  end
  __IsBooH = FS.File_Exist("../Data/Maps/C6L7_Colloseum.mpk")
  return __IsBooH
end

function GetTargetTraceShiftY(target)
  if not target then
    return 1.7
  end
  if target == Player and Player._crouching then
    return 1
  end
  return 1.7
end

function MoveAllObjects(x, y, z)
  for i, v in GObjects.Elements, nil do
    if v.Pos then
      v.Pos:Add(x, y, z)
      if v._Class and v._Class == "CArea" then
        local n = table.getn(v.Points)
        for i = 1, n do
          v.Points[i]:Add(x, y, z)
        end
      end
      if v._Entity and v._Class ~= "CDecal" then
        ENTITY.SetPosition(v._Entity, x, y, z)
      end
      if v.Synchronize then
        v:Synchronize()
      end
      if v._Synchronize then
        v:_Synchronize()
      end
    end
  end
end

function ShowBarriers()
  local ents = WORLD.GetEntityList(ETypes.Mesh)
  for i, v in ents, nil do
    if ENTITY.IsFixedMesh(i) and string.find(v, "barrier", 1, true) then
      ENTITY.EnableDraw(i, true, true)
    end
  end
end

function HideBarriers()
  local ents = WORLD.GetEntityList(ETypes.Mesh)
  for i, v in ents, nil do
    if ENTITY.IsFixedMesh(i) and string.find(v, "barrier", 1, true) then
      ENTITY.EnableDraw(i, false, true)
    end
  end
end

function ExtractSave(name)
  local str = "../Profiles/" .. Cfg.CurrentProfile .. "/SaveGames/" .. string.format("%03d", name) .. "/Save.dat"
  Game:Print("EXTRACTING: " .. str)
  FS.CreateDirectory("../Profiles/" .. Cfg.CurrentProfile .. "/SaveGames/" .. string.format("%03d", name) .. "/_Extracted/")
  FS.ExtractPack(str, "../Profiles/" .. Cfg.CurrentProfile .. "/SaveGames/" .. string.format("%03d", name) .. "/_Extracted/")
  CONSOLE.AddMessage(tostring("EXTRACTING: " .. str))
end

function ExtractFile(name)
  local str = "../Data/" .. name
  Game:Print("EXTRACTING: " .. str)
  FS.CreateDirectory("../Data/_Extracted/" .. name)
  FS.ExtractPack(str, "../Data/_Extracted/" .. name)
end

function GetRndElement(tbl)
  local idx = math.random(1, table.getn(tbl))
  return tbl[idx], idx
end

function GetBaseAttackType(t)
  if not t then
    return -1
  end
  if type(t) ~= "number" then
    return -1
  end
  if t < 0 then
    return -1
  end
  return math.mod(t, 100)
end

function CreateLightFromTemplate(v, creator)
  if not (creator and v) or type(v) ~= "table" then
    return
  end
  if not v[3] then
    v[3] = {
      0,
      0,
      0
    }
  end
  local obj = BindLight(creator._Entity, v[1], v[2], v[3][1], v[3][2], v[3][3], v[4], v[5], v[6], v[7], v[8], v[10], v[11])
  if v[9] then
    AddAction({
      {
        "FadeInLight:a[1],a[2],a[3]"
      }
    }, nil, nil, obj._Entity, obj.Intensity, v[9])
  end
  return obj
end

function BindLight(entity, name, joint, ox, oy, oz, r, g, b, range, intensity, cooldown)
  local obj = CloneTemplate(name)
  if type(joint) == "string" then
    joint = MDL.GetJointIndex(entity, joint)
  end
  obj.Pos:Set(ox, oy, oz)
  if r then
    obj.Color:Set(r, g, b)
  end
  if range then
    obj.Range = range
  end
  if intensity then
    obj.Intensity = intensity
  end
  obj:Apply()
  ENTITY.RegisterChild(entity, obj._Entity, true, joint)
  if cooldown then
    ENTITY.SetTimeToDie(obj._Entity, cooldown)
  end
  return obj
end

function DestroyLightEffect(obj, light, forcex, forcey, forcez)
  if not obj and not forcex then
    return
  end
  if light and type(light) == "table" then
    local tl = light
    local name = tl[1]
    local fIn, fStay, fOut = tl[2], tl[3], tl[4]
    if not tl[5] then
      tl[5] = {
        0,
        0,
        0
      }
    end
    local r, g, b = tl[6], tl[7], tl[8]
    local range = tl[9]
    local intes = tl[10]
    local x, y, z
    if not forcex then
      local dx, dy, dz = 0, 0, 0
      if obj.Rot then
        dx, dy, dz = obj.Rot:TransformVector(tl[5][1], tl[5][2], tl[5][3])
      end
      x, y, z = obj.Pos.X, obj.Pos.Y, obj.Pos.Z
      x = x + dx
      y = y + dy
      z = z + dz
    else
      x = forcex
      y = forcey
      z = forcez
    end
    if name and fIn and fStay and fOut then
      AddAction({
        {
          "TLight:a[1],a[2],a[3],a[4], a[5], a[6], a[7],  false, a[8], a[9], a[10],a[11], a[12]"
        }
      }, nil, nil, name, x, y, z, fIn, fStay, fOut, r, g, b, range, intes)
    end
  end
end

function exists(file)
  local ok, err, code = os.rename(file, file)
  if not ok and code == 13 then
    return true
  end
  return ok, err
end

function isFile(name)
  if type(name) ~= "string" then
    return false
  end
  if not exists(name) then
    return false
  end
  local f = io.open(name)
  if f then
    f:close()
    return true
  end
  return false
end

function isdir(path)
  return exists(path .. "/")
end

function CleanUpDir(path)
  local dirs = FS.FindFiles(path .. "*", 0, 1)
  for i, v in dirs, nil do
    local dir = path .. v .. "/"
    CleanUpDir(dir)
    FS.DeleteFiles(dir)
    FS.RemoveDirectory(dir)
    FS.DeleteFiles(path)
    FS.RemoveDirectory(path)
  end
end

function SetLoadTimeStart(name)
  if not LoadTimes then
    LoadTimes = {}
  end
  LoadTimes[name] = {}
  LoadTimes[name].start = INP.GetTime()
end

function SetLoadTimeEnd(name)
  if not LoadTimes then
    return
  end
  if not LoadTimes[name] or not LoadTimes[name].start then
    return
  end
  LoadTimes[name].endtime = INP.GetTime()
end

function GetTXTtable(str)
  local txt = string.lower(str)
  if string.find(txt, "\\", 1, true) == 1 or string.find(txt, "/", 1, true) == 1 or string.find(txt, ".", 1, true) == 1 then
    txt = string.sub(txt, 2)
  end
  return txt
end
