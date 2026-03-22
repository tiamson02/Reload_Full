Trader = {}
Trader.CurrMenu = {
  Name = "EMPTY",
  Sub = {}
}
Trader.ZeroMenu = {}
Trader.QMItemPosX = 0
Trader.QMItemPosY = 0
Trader.QMIndent = 15
Trader.QMenuSpanW = 0
Trader.QMenuSizeX = 0
Trader.QMenuSizeY = 0
Trader.QMenuRows = 0
Trader.QMenuIdx = {}
Trader.QMExtraRows = {}
Trader.QMenuRowHeight = 38
Trader.QMFontHeight = Trader.QMenuRowHeight - 18
Trader.QMFontType = "courbd"
Trader.GameStage = 0
Trader.IconScale = 3
Trader.Build = "0.9"

function Trader:ResetMenuPos()
  local Width, Height = R3D.ScreenSize()
  HUD.DrawQuadRGBA(nil, 0, 0, Width, Height, 0, 0, 0, 150)
  if Game.AddOn then
    Hud:QuadTrans(Hud._matLevelStatScreen_Addon, Width / 2, Height / 2, 0.7, true, 180)
  elseif Game.PK_Other_Mods_Levels then
    Hud:QuadTrans(Hud._matLevelStatScreen_PK_Other_Mods_Levels, Width / 2, Height / 2, 0.7, true, 250)
  else
    Hud:QuadTrans(Hud._matLevelStatScreen, Width / 2, Height / 2, 0.7, true, 250)
  end
  Trader.QMItemPosX = (Width - Trader.QMenuSizeX) / 2
  Trader.QMItemPosY = (Height - Trader.QMenuSizeY) / 2
  Trader.QMenuSpanW = 0
end

function Trader:UpdateMenuSize(Menu, Expand)
  local RowWidth = 0
  local rows = 0
  HUD.SetFont(Trader.QMFontType, Trader.QMFontHeight)
  for i, v in Menu.Sub, nil do
    local CurrRowWidth = Trader:DrawIcon(v, 0, 0, true) + HUD.GetTextWidth(v.Name) + Trader.QMIndent
    if RowWidth < CurrRowWidth then
      RowWidth = CurrRowWidth
    end
    rows = i
  end
  if Expand then
    local LastMenuRows = Trader.QMenuRows
    local idx = 0
    for i, v in Trader.QMenuIdx, nil do
      idx = idx + v
    end
    if rows + idx > Trader.QMenuRows then
      Trader.QMenuRows = rows + idx
      table.insert(Trader.QMExtraRows, Trader.QMenuRows - LastMenuRows)
    else
      table.insert(Trader.QMExtraRows, 0)
    end
    Trader.QMenuSizeX = Trader.QMenuSizeX + RowWidth
    Trader.QMenuSizeY = Trader.QMenuRowHeight * Trader.QMenuRows
  else
    Trader.QMenuSizeX = Trader.QMenuSizeX - RowWidth
    local n = table.getn(Trader.QMExtraRows)
    Trader.QMenuSizeY = Trader.QMenuSizeY - Trader.QMenuRowHeight * Trader.QMExtraRows[n]
    Trader.QMenuRows = Trader.QMenuRows - Trader.QMExtraRows[n]
    table.remove(Trader.QMExtraRows, n)
  end
end

function Trader:DrawMenu(Menus)
  local w, h = R3D.ScreenSize()
  local ColorRegular = {
    R = 255,
    G = 186,
    B = 122
  }
  local ColorHighlight = {
    R = 215,
    G = 0,
    B = 23
  }
  local ColorWhite = {
    R = 255,
    G = 255,
    B = 255
  }
  local ColorDisabled = {
    R = 100,
    G = 100,
    B = 100
  }
  local color = ColorRegular
  Trader:ResetMenuPos(Menus)
  for k, Menu in Menus, nil do
    local rows = 0
    local MenuSpanW = 0
    local RowWidth = 0
    Trader.QMItemPosX = Trader.QMItemPosX + Trader.QMenuSpanW
    for i, v in Menu.Sub, nil do
      local IconW = Trader:DrawIcon(v, Trader.QMItemPosX - 12, Trader.QMItemPosY + 5)
      if not v.Available or not (v.Available > Trader.GameStage) then
        if Hud._showSPStats then
          HUD.PrintXY(-1, 650 * h / 768, TXT.PainShop.ControlsDesc, "courbd", 210, 110, 60, 30)
        end
        if i == Menu.Idx then
          color = ColorWhite
        else
          color = ColorRegular
        end
        HUD.PrintXY(Trader.QMItemPosX + IconW, Trader.QMItemPosY, v.Name, Trader.QMFontType, color.R, color.G, color.B, Trader.QMFontHeight)
        if v.Info and Menu.Active and i == Menu.Idx then
          color = ColorRegular
          HUD.PrintXY(-1, 600 * h / 768, v.Info, Trader.QMFontType, color.R, color.G, color.B, 30)
        end
      else
        color = ColorDisabled
        HUD.PrintXY(Trader.QMItemPosX + IconW, Trader.QMItemPosY, v.Name, Trader.QMFontType, color.R, color.G, color.B, Trader.QMFontHeight)
      end
      Trader.QMItemPosY = Trader.QMItemPosY + Trader.QMenuRowHeight
      HUD.SetFont(Trader.QMFontType, Trader.QMFontHeight)
      RowWidth = IconW + HUD.GetTextWidth(v.Name) + Trader.QMIndent
      if MenuSpanW < RowWidth then
        MenuSpanW = RowWidth
      end
      rows = i + 1
    end
    Trader.QMenuSpanW = MenuSpanW
    Trader.QMItemPosY = Trader.QMItemPosY - Trader.QMenuRowHeight * (rows - Menu.Idx)
  end
end

function Trader:DrawIcon(v, posx, posy, simulate)
  local mat
  if v.Icon then
    local f = Trader.MyIcons[v.Icon]
    if f then
      mat = f()
    end
  end
  if mat == nil then
    mat = Trader.MyIcons.NoTex()
  end
  local mw, mh = MATERIAL.Size(mat)
  if not simulate then
    HUD.DrawQuad(mat, posx, posy - mh / Trader.IconScale, mw + Trader.IconScale, mh + Trader.IconScale)
  end
  return mw * 0.8
end

Trader.MyIcons = {
  ["NoTex"] = function()
    return Hud._matArmorNormal
  end,
  ["Gold"] = function()
    return Hud._matArmorRed
  end,
  ["Bronze"] = function()
    return Hud._matArmorGreen
  end,
  ["Silver"] = function()
    return Hud._matArmorYellow
  end,
  ["Green"] = function()
    return Hud._matArmorBlood
  end,
  ["Health"] = function()
    return Hud._matHealth
  end,
  ["IASG"] = function()
    return Hud._matshotgunIcon
  end,
  ["IFreezer"] = function()
    return Hud._matFreezerIcon
  end,
  ["IStake"] = function()
    return Hud._matStakeIcon
  end,
  ["IGrenade"] = function()
    return Hud._matGrenadeIcon
  end,
  ["IMinigun"] = function()
    return Hud._matMinigunIcon
  end,
  ["IShuriken"] = function()
    return Hud._matshurikenIcon
  end,
  ["IElectro"] = function()
    return Hud._matElectroIcon
  end,
  ["IRifle"] = function()
    return Hud._matRifleIcon
  end,
  ["IFlame"] = function()
    return Hud._matFlameIcon
  end,
  ["IBolt"] = function()
    return Hud._matBoltIcon
  end,
  ["IHeater"] = function()
    return Hud._matHeaterIcon
  end,
  ["IBonegun"] = function()
    return Hud._matBoneIcon
  end,
  ["IPetrify"] = function()
    return Hud._matPetrifyIcon
  end,
  ["ICannonball"] = function()
    return Hud._matcannonballIcon
  end,
  ["ICannongun"] = function()
    return Hud._matcannongunIcon
  end,
  ["ICArrows"] = function()
    return Hud._matArrowsIcon
  end,
  ["ICHeads"] = function()
    return Hud._matHeadsIcon
  end,
  ["ISkulls"] = function()
    return Hud._matSkullIcon
  end,
  ["IDarkEnergy"] = function()
    return Hud._matDarkIcon
  end,
  ["IEctoplasm"] = function()
    return Hud._matBreatheIcon
  end,
  ["IGreenGoo"] = function()
    return Hud._matEctoIcon
  end,
  ["IStickyBombs"] = function()
    return Hud._matEggIcon
  end,
  ["IPlasma"] = function()
    return Hud._matPlasmaIcon
  end,
  ["IHoly"] = function()
    return Hud._matNapalmIcon
  end,
  ["IExplosive"] = function()
    return Hud._matDevastatorIcon
  end,
  ["IRail"] = function()
    return Hud._matRailIcon
  end
}

function Trader:InitMenu()
  Trader._DrawQuickOptions = true
  Trader.QMenuSizeX = 0
  Trader.QMenuSizeY = 0
  Trader.QMenuRows = 0
  Trader.QMenuIdx = {}
  Trader.QMExtraRows = {}
  Trader.ZeroMenu = {}
  Trader.CurrMenu = Trader:MakeMenu()
  Trader:Navigate(Trader._down)
  Trader.CurrMenu.Active = true
  Trader:UpdateMenuSize(Trader.CurrMenu, true)
  table.insert(Trader.ZeroMenu, Trader.CurrMenu)
  PlaySound2D("menu/mapselect/option-accept")
  AddAction({
    {"Dfade:1.5"}
  })
end

function infix(f)
  local sm = setmetatable
  local mt = {
    __sub = function(self, b)
      return f(self[1], b)
    end
  }
  return sm({}, {
    __sub = function(a, _)
      return sm({a}, mt)
    end
  })
end

Trader._down = infix(function(a, b)
  return a + b
end)
Trader._up = infix(function(a, b)
  return a - b
end)

function Trader:Navigate(op)
  if not Trader.CurrMenu.Idx then
    Trader.CurrMenu.Idx = 0
  end
  local idx = 1
  local Item = Trader.CurrMenu.Sub[Trader.CurrMenu.Idx - op - idx]
  while Item and Item.Available and Item.Available > Trader.GameStage do
    idx = idx + 1
    Item = Trader.CurrMenu.Sub[Trader.CurrMenu.Idx - op - idx]
  end
  if Item then
    Trader.CurrMenu.Idx = Trader.CurrMenu.Idx - op - idx
  end
end

function Trader:DrawQuickMenu()
  if Game.IsDemon then
    self._DrawQuickOptions = false
    return
  end
  if self._DrawQuickOptions then
    if INP.Key(Keys.Up) == 1 then
      Trader:Navigate(Trader._up)
      PlaySound2D("menu/menu_necro/scroller-move")
    end
    if INP.Key(Keys.Down) == 1 then
      Trader:Navigate(Trader._down)
      PlaySound2D("menu/menu_necro/scroller-move")
    end
    if INP.Key(Keys.Right) == 1 then
      if 1 > Trader.CurrMenu.Idx then
        Trader:Navigate(Trader._down)
      end
      if Trader.CurrMenu.Idx > 0 and 0 < table.getn(Trader.CurrMenu.Sub[Trader.CurrMenu.Idx].Sub) then
        Trader.CurrMenu.Active = false
        table.insert(Trader.QMenuIdx, Trader.CurrMenu.Idx - 1)
        Trader.CurrMenu = Trader.CurrMenu.Sub[Trader.CurrMenu.Idx]
        Trader.CurrMenu.Idx = 0
        Trader:Navigate(Trader._down)
        Trader.CurrMenu.Active = true
        Trader:UpdateMenuSize(Trader.CurrMenu, true)
        table.insert(Trader.ZeroMenu, Trader.CurrMenu)
      end
      PlaySound2D("menu/menu_necro/scroller-move")
    end
    if INP.Key(Keys.Left) == 1 then
      local n = table.getn(Trader.ZeroMenu)
      if 1 < n then
        table.remove(Trader.QMenuIdx, table.getn(Trader.QMenuIdx))
        Trader:UpdateMenuSize(Trader.ZeroMenu[n], false)
        table.remove(Trader.ZeroMenu, n)
        Trader.CurrMenu = Trader.ZeroMenu[n - 1]
        Trader.CurrMenu.Active = true
      end
      PlaySound2D("menu/menu_necro/scroller-move")
    end
    Trader:DrawMenu(Trader.ZeroMenu)
    if INP.Key(FKeys[Cfg.KeyPrimaryQuickMenuValidate]) == 1 or INP.Key(FKeys[Cfg.KeyAlternativeQuickMenuValidate]) == 1 then
      if Trader.GameStage == 0 then
        CONSOLE.AddMessage(TXT.PainShop.BlockedTraideAltar)
        PlaySound2D("misc/card-cannot_use")
        return
      end
      local fn = Trader.QMenuPayload[Trader.CurrMenu.Sub[Trader.CurrMenu.Idx].Name]
      if fn then
        fn()
      end
    end
  end
end

local SGammoCost = 40
local IceBLTCost = 55
local StakesCost = 35
local GrenadeCost = 55
local MinigunCost = 40
local SHRKCost = 35
local ElectroCost = 45
local RifleCost = 40
local FlameCost = 45
local BoltsCost = 40
local HeaterCost = 55
local PlasmaCost = 60
local HolyCost = 70
local ExplosiveShellsCost = 80
local RailGunCost = 90
Trader.QMenuPayload = {
  [TXT.PainShop.ASGAmmo] = function()
    Trader:TradeAmmo("Shotgun", 10, SGammoCost, "pickup_ammo_shotgun")
  end,
  [TXT.PainShop.STKSAmmo] = function()
    Trader:TradeAmmo("Stakes", 8, StakesCost, "pickup_ammo_stake")
  end,
  [TXT.PainShop.SGSHeal] = function()
    Trader:TradeHealth(25, 60)
  end,
  [TXT.PainShop.RAMR] = function()
    Trader:RepairArmor(60)
  end,
  [TXT.PainShop.BARM] = function()
    Trader:BuyArmor(150, "Weak", "small")
  end,
  [TXT.PainShop.FZRAmmo] = function()
    Trader:TradeAmmo("IceBullets", 6, IceBLTCost, "pickup_ammo_freezer")
  end,
  [TXT.PainShop.BLTSAmmo] = function()
    Trader:TradeAmmo("Bolt", 30, BoltsCost, "pickup_ammo_bolt")
  end,
  [TXT.PainShop.SLARM] = function()
    Trader:BuyArmor(250, "Medium", "medium")
  end,
  [TXT.PainShop.SHRKAmmo] = function()
    Trader:TradeAmmo("Shurikens", 25, SHRKCost, "pickup_ammo_drivershuricane")
  end,
  [TXT.PainShop.MNGAmmo] = function()
    Trader:TradeAmmo("MiniGun", 50, MinigunCost, "pickup_ammo_mgun")
  end,
  [TXT.PainShop.GRNDAmmo] = function()
    Trader:TradeAmmo("Grenades", 6, GrenadeCost, "pickup_ammo_grenade")
  end,
  [TXT.PainShop.GLDARM] = function()
    Trader:BuyArmor(400, "Strong", "big")
  end,
  [TXT.PainShop.RFLAmmo] = function()
    Trader:TradeAmmo("Rifle", 30, RifleCost, "pickup_ammo_a_rifle")
  end,
  [TXT.PainShop.LGSHeal] = function()
    Trader:TradeHealth(50, 100)
  end,
  [TXT.PainShop.ELCTRAmmo] = function()
    Trader:TradeAmmo("Electro", 50, ElectroCost, "pickup_ammo_driverelectro")
  end,
  [TXT.PainShop.FLMAmmo] = function()
    Trader:TradeAmmo("FlameThrower", 50, FlameCost, "pickup_ammo_flame")
  end,
  [TXT.PainShop.HTRAmmo] = function()
    Trader:TradeAmmo("HeaterBomb", 50, HeaterCost, "pickup_ammo_heaterbomb")
  end,
  [TXT.PainShop.BuyPlasmaAmmo] = function()
    Trader:TradeAmmo("PhantomBlades", 40, PlasmaCost, "pick_phantomblades")
  end,
  [TXT.PainShop.BuyHolyAmmo] = function()
    Trader:TradeAmmo("NapalmGrenades", 2, HolyCost, "pickup_ammo_generic")
  end,
  [TXT.PainShop.BuyExplosiveShellsAmmo] = function()
    Trader:TradeAmmo("ExplosiveShell", 12, ExplosiveShellsCost, "pickup_ammo_generic")
  end,
  [TXT.PainShop.BuyRailGunAmmo] = function()
    Trader:TradeAmmo("Railgun", 2, RailGunCost, "pickup_ammo_generic")
  end,
  [TXT.PainShop.CellArmor] = function()
    Trader:CellArmor()
  end,
  [TXT.PainShop.BonegunAmmo] = function()
    Trader:TradeAmmo("Bonegun", 10, 45, "pick_bonegun")
  end,
  [TXT.PainShop.StonizeAmmo] = function()
    Trader:TradeAmmo("StoneBullets", 6, 55, "pick_petrify_" .. math.random(1, 2))
  end,
  [TXT.PainShop.CannonballAmmo] = function()
    Trader:TradeAmmo("Cannonball", 6, 50, "pick_cannonball")
  end,
  [TXT.PainShop.CannonRifleAmmo] = function()
    Trader:TradeAmmo("CannonRifle", 50, 40, "pick_cannonrifle")
  end,
  [TXT.PainShop.ArrowsAmmo] = function()
    Trader:TradeAmmo("Arrows", 30, 35, "pick_cogwheel")
  end,
  [TXT.PainShop.HeadsAmmo] = function()
    Trader:TradeAmmo("Heads", 35, 45, "pick_heads")
  end,
  [TXT.PainShop.SkullsAmmo] = function()
    Trader:TradeAmmo("Skulls", 35, 45, "pick_skulls_" .. math.random(1, 3))
  end,
  [TXT.PainShop.DarkEnergyAmmo] = function()
    Trader:TradeAmmo("DarkEnergy", 50, 40, "pick_darkenergy")
  end,
  [TXT.PainShop.EctoplasmAmmo] = function()
    Trader:TradeAmmo("Ectoplasm", 8, 40, "pick_ectoplasm")
  end,
  [TXT.PainShop.GreenGooAmmo] = function()
    Trader:TradeAmmo("GreenGoo", 50, 60, "pick_greengoo")
  end,
  [TXT.PainShop.StickyBombsAmmo] = function()
    Trader:TradeAmmo("StickyBombs", 5, 50, "pick_eggbomb_" .. math.random(1, 2))
  end
}

function Trader:MakeMenu()
  local Items
  local Top = {
    Name = "DUMMY",
    Sub = {}
  }
  local Lvl11 = {
    Name = TXT.PainShop.BuyItems,
    Sub = {}
  }
  Items = {
    {
      Name = TXT.PainShop.BuyAmmo,
      Icon = "IMinigun",
      Info = TXT.PainShop.BuyAmmoDesc,
      Sub = {
        {
          Icon = "IASG",
          Name = TXT.PainShop.ASGAmmo,
          Available = 1,
          Info = TXT.PainShop.PSCost .. " " .. SGammoCost,
          Sub = {}
        },
        {
          Icon = "IFreezer",
          Name = TXT.PainShop.FZRAmmo,
          Available = 6,
          Info = TXT.PainShop.PSCost .. " " .. IceBLTCost,
          Sub = {}
        },
        {
          Icon = "IStake",
          Name = TXT.PainShop.STKSAmmo,
          Available = 2,
          Info = TXT.PainShop.PSCost .. " " .. StakesCost,
          Sub = {}
        },
        {
          Icon = "IMinigun",
          Name = TXT.PainShop.MNGAmmo,
          Available = 10,
          Info = TXT.PainShop.PSCost .. " " .. MinigunCost,
          Sub = {}
        },
        {
          Icon = "IGrenade",
          Name = TXT.PainShop.GRNDAmmo,
          Available = 11,
          Info = TXT.PainShop.PSCost .. " " .. GrenadeCost,
          Sub = {}
        },
        {
          Icon = "IShuriken",
          Name = TXT.PainShop.SHRKAmmo,
          Available = 8,
          Info = TXT.PainShop.PSCost .. " " .. SHRKCost,
          Sub = {}
        },
        {
          Icon = "IElectro",
          Name = TXT.PainShop.ELCTRAmmo,
          Available = 17,
          Info = TXT.PainShop.PSCost .. " " .. ElectroCost,
          Sub = {}
        },
        {
          Icon = "IRifle",
          Name = TXT.PainShop.RFLAmmo,
          Available = 15,
          Info = TXT.PainShop.PSCost .. " " .. RifleCost,
          Sub = {}
        },
        {
          Icon = "IFlame",
          Name = TXT.PainShop.FLMAmmo,
          Available = 14,
          Info = TXT.PainShop.PSCost .. " " .. FlameCost,
          Sub = {}
        },
        {
          Icon = "IBolt",
          Name = TXT.PainShop.BLTSAmmo,
          Available = 7,
          Info = TXT.PainShop.PSCost .. " " .. BoltsCost,
          Sub = {}
        },
        {
          Icon = "IHeater",
          Name = TXT.PainShop.HTRAmmo,
          Available = 12,
          Info = TXT.PainShop.PSCost .. " " .. HeaterCost,
          Sub = {}
        }
      }
    },
    {
      Name = TXT.PainShop.BuyHealth,
      Icon = "Health",
      Info = TXT.PainShop.BuyHealthDesc,
      Available = 3,
      Sub = {
        {
          Icon = "Health",
          Name = TXT.PainShop.SGSHeal,
          Available = 3,
          Info = TXT.PainShop.PSCost .. " " .. 60,
          Sub = {}
        },
        {
          Icon = "Health",
          Name = TXT.PainShop.LGSHeal,
          Available = 16,
          Info = TXT.PainShop.PSCost .. " " .. 100,
          Sub = {}
        }
      }
    },
    {
      Name = TXT.PainShop.BuyArmor,
      Icon = "Gold",
      Info = TXT.PainShop.BuyArmorDesc,
      Available = 4,
      Sub = {
        {
          Icon = "NoTex",
          Name = TXT.PainShop.RAMR,
          Available = 4,
          Info = TXT.PainShop.PSCost .. " " .. 60,
          Sub = {
            {
              Icon = "Green",
              Name = TXT.PainShop.CellArmor,
              Available = 4,
              Info = TXT.PainShop.CellArmorDesc,
              Sub = {}
            }
          }
        },
        {
          Icon = "Bronze",
          Name = TXT.PainShop.BARM,
          Available = 5,
          Info = TXT.PainShop.PSCost .. " " .. 150,
          Sub = {}
        },
        {
          Icon = "Silver",
          Name = TXT.PainShop.SLARM,
          Available = 9,
          Info = TXT.PainShop.PSCost .. " " .. 250,
          Sub = {}
        },
        {
          Icon = "Gold",
          Name = TXT.PainShop.GLDARM,
          Available = 13,
          Info = TXT.PainShop.PSCost .. " " .. 400,
          Sub = {}
        }
      }
    }
  }
  Lvl11.Sub = Items
  local Lvl11_booh = {
    Name = TXT.PainShop.BuyItems,
    Sub = {}
  }
  Items = {
    {
      Name = TXT.PainShop.BuyAmmo,
      Icon = "IMinigun",
      Info = TXT.PainShop.BuyAmmoDesc,
      Sub = {
        {
          Icon = "IASG",
          Name = TXT.PainShop.ASGAmmo,
          Available = 1,
          Info = TXT.PainShop.PSCost .. " " .. SGammoCost,
          Sub = {}
        },
        {
          Icon = "IFreezer",
          Name = TXT.PainShop.FZRAmmo,
          Available = 1,
          Info = TXT.PainShop.PSCost .. " " .. IceBLTCost,
          Sub = {}
        },
        {
          Icon = "IStake",
          Name = TXT.PainShop.STKSAmmo,
          Available = 3,
          Info = TXT.PainShop.PSCost .. " " .. StakesCost,
          Sub = {}
        },
        {
          Icon = "IMinigun",
          Name = TXT.PainShop.MNGAmmo,
          Available = 5,
          Info = TXT.PainShop.PSCost .. " " .. MinigunCost,
          Sub = {}
        },
        {
          Icon = "IGrenade",
          Name = TXT.PainShop.GRNDAmmo,
          Available = 5,
          Info = TXT.PainShop.PSCost .. " " .. GrenadeCost,
          Sub = {}
        },
        {
          Icon = "IShuriken",
          Name = TXT.PainShop.SHRKAmmo,
          Available = 4,
          Info = TXT.PainShop.PSCost .. " " .. SHRKCost,
          Sub = {}
        },
        {
          Icon = "IElectro",
          Name = TXT.PainShop.ELCTRAmmo,
          Available = 4,
          Info = TXT.PainShop.PSCost .. " " .. ElectroCost,
          Sub = {}
        },
        {
          Icon = "IRifle",
          Name = TXT.PainShop.RFLAmmo,
          Available = 2,
          Info = TXT.PainShop.PSCost .. " " .. RifleCost,
          Sub = {}
        },
        {
          Icon = "IFlame",
          Name = TXT.PainShop.FLMAmmo,
          Available = 2,
          Info = TXT.PainShop.PSCost .. " " .. FlameCost,
          Sub = {}
        },
        {
          Icon = "IBolt",
          Name = TXT.PainShop.BLTSAmmo,
          Available = 3,
          Info = TXT.PainShop.PSCost .. " " .. BoltsCost,
          Sub = {}
        },
        {
          Icon = "IHeater",
          Name = TXT.PainShop.HTRAmmo,
          Available = 3,
          Info = TXT.PainShop.PSCost .. " " .. HeaterCost,
          Sub = {}
        }
      }
    },
    {
      Name = TXT.PainShop.BuyHealth,
      Icon = "Health",
      Info = TXT.PainShop.BuyHealthDesc,
      Available = 3,
      Sub = {
        {
          Icon = "Health",
          Name = TXT.PainShop.SGSHeal,
          Available = 3,
          Info = TXT.PainShop.PSCost .. " " .. 60,
          Sub = {}
        },
        {
          Icon = "Health",
          Name = TXT.PainShop.LGSHeal,
          Available = 6,
          Info = TXT.PainShop.PSCost .. " " .. 100,
          Sub = {}
        }
      }
    },
    {
      Name = TXT.PainShop.BuyArmor,
      Icon = "Gold",
      Info = TXT.PainShop.BuyArmorDesc,
      Available = 1,
      Sub = {
        {
          Icon = "NoTex",
          Name = TXT.PainShop.RAMR,
          Available = 2,
          Info = TXT.PainShop.PSCost .. " " .. 60,
          Sub = {
            {
              Icon = "Green",
              Name = TXT.PainShop.CellArmor,
              Available = 2,
              Info = TXT.PainShop.CellArmorDesc,
              Sub = {}
            }
          }
        },
        {
          Icon = "Bronze",
          Name = TXT.PainShop.BARM,
          Available = 1,
          Info = TXT.PainShop.PSCost .. " " .. 150,
          Sub = {}
        },
        {
          Icon = "Silver",
          Name = TXT.PainShop.SLARM,
          Available = 4,
          Info = TXT.PainShop.PSCost .. " " .. 250,
          Sub = {}
        },
        {
          Icon = "Gold",
          Name = TXT.PainShop.GLDARM,
          Available = 6,
          Info = TXT.PainShop.PSCost .. " " .. 400,
          Sub = {}
        }
      }
    }
  }
  Lvl11_booh.Sub = Items
  local Lvl12 = {
    Icon = "Green",
    Name = TXT.PainShop.SpecialMenu,
    Sub = {}
  }
  Items = {
    {
      Name = TXT.PainShop.BuyOverdoseAmmo,
      Icon = "ICannongun",
      Available = 18,
      Info = TXT.PainShop.BuyOverdoseAmmoDesc,
      Sub = {
        {
          Icon = "IBonegun",
          Name = TXT.PainShop.BonegunAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 45,
          Sub = {}
        },
        {
          Icon = "IPetrify",
          Name = TXT.PainShop.StonizeAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 55,
          Sub = {}
        },
        {
          Icon = "ICannonball",
          Name = TXT.PainShop.CannonballAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 50,
          Sub = {}
        },
        {
          Icon = "ICannongun",
          Name = TXT.PainShop.CannonRifleAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 40,
          Sub = {}
        },
        {
          Icon = "ICArrows",
          Name = TXT.PainShop.ArrowsAmmo,
          Available = 18,
          Info = TXT.PainShop.PSCost .. " " .. 35,
          Sub = {}
        },
        {
          Icon = "ICHeads",
          Name = TXT.PainShop.HeadsAmmo,
          Available = 18,
          Info = TXT.PainShop.PSCost .. " " .. 45,
          Sub = {}
        },
        {
          Icon = "ISkulls",
          Name = TXT.PainShop.SkullsAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 45,
          Sub = {}
        },
        {
          Icon = "IDarkEnergy",
          Name = TXT.PainShop.DarkEnergyAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 40,
          Sub = {}
        },
        {
          Icon = "IEctoplasm",
          Name = TXT.PainShop.EctoplasmAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 40,
          Sub = {}
        },
        {
          Icon = "IGreenGoo",
          Name = TXT.PainShop.GreenGooAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 60,
          Sub = {}
        },
        {
          Icon = "IStickyBombs",
          Name = TXT.PainShop.StickyBombsAmmo,
          Available = 19,
          Info = TXT.PainShop.PSCost .. " " .. 50,
          Sub = {}
        }
      }
    },
    {
      Name = "Skills",
      Available = 20,
      Sub = {
        {
          Name = "UniqueItemName_41",
          Sub = {}
        }
      }
    },
    {
      Name = "Modificators",
      Available = 20,
      Sub = {
        {
          Name = "UniqueItemName_51",
          Sub = {}
        }
      }
    }
  }
  Lvl12.Sub = Items
  local Lvl13 = {
    Icon = "Gold",
    Name = TXT.PainShop.SecretMenu,
    Sub = {}
  }
  Items = {
    {
      Icon = "IPlasma",
      Name = TXT.PainShop.BuyPlasmaAmmo,
      Available = 1,
      Info = TXT.PainShop.PSCost .. " " .. PlasmaCost,
      Sub = {}
    },
    {
      Icon = "IHoly",
      Name = TXT.PainShop.BuyHolyAmmo,
      Available = 1,
      Info = TXT.PainShop.PSCost .. " " .. HolyCost,
      Sub = {}
    },
    {
      Icon = "IExplosive",
      Name = TXT.PainShop.BuyExplosiveShellsAmmo,
      Available = 1,
      Info = TXT.PainShop.PSCost .. " " .. ExplosiveShellsCost,
      Sub = {}
    },
    {
      Icon = "IRail",
      Name = TXT.PainShop.BuyRailGunAmmo,
      Available = 1,
      Info = TXT.PainShop.PSCost .. " " .. RailGunCost,
      Sub = {}
    }
  }
  Lvl13.Sub = Items
  Hud:CalculateAchievements()
  Top.Sub = {Lvl11}
  if 18 <= Trader.GameStage then
    table.insert(Top.Sub, Lvl12)
  end
  if Game.AddOn == true then
    table.insert(Top.Sub, Lvl11_booh)
    table.remove(Top.Sub, 1)
  end
  if Hud.CompleteAchievements == Hud.AllAchievements then
    table.insert(Top.Sub, Lvl13)
  end
  return Top
end

function Trader:TradeHealth(hpadd, cost)
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  if Player and Player.Health >= Game.HealthCapacity then
    Hud.PickupConsole:NewPosition(TXT.PainShop.NoneedtoBuy)
    PlaySound2D("menu/magicboard/card-put_off-special_place2")
    return
  end
  if cost > altarmoney then
    Hud.PickupConsole:NewPosition(TXT.PainShop.InsufficientFunds)
    PlaySound2D("misc/card-cannot_use")
    return
  end
  if Player then
    if Game.Difficulty <= 3 then
      Game.ShopMoneyFound = Game.ShopMoneyFound - cost
    end
    Game.PlayerMoney = Game.PlayerMoney - cost
    Game.NrOfAltarGoldSpent = Game.NrOfAltarGoldSpent + cost
    local profile = Game:GetProfile()
    if not profile.Achievement_Spend_Altar_Gold then
      profile.AchievCounter_Spend_Altar_Gold_Num = profile.AchievCounter_Spend_Altar_Gold_Num + cost
    end
    PlaySound2D("menu/magicboard/money-end_transaction")
    PlaySound2D("items/item-soul-gold")
    AddAction({
      {
        "Customfade:240,205,130,1,80"
      }
    })
    local multiplay = Game.MultiPlayHPCrit
    if Game.EnableBerserkMode and 2 <= multiplay and player.Health <= 6 then
      multiplay = 2
    end
    Player.Health = Player.Health + hpadd * multiplay
    if Player.Health >= Game.HealthCapacity then
      Player.Health = Game.HealthCapacity
    end
  end
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  Hud.PickupConsole:NewPosition(TXT.PainShop.GoldLeftDesc1 .. " " .. altarmoney .. " " .. TXT.PainShop.GoldLeftDesc2)
end

function Trader:TradeAmmo(ammoname, ammoadd, cost, tradesound)
  local ma = CPlayer.s_SubClass.MaxAmmo[ammoname]
  if Game.Difficulty > 2 then
    ma = CPlayer.s_SubClass.TraumaMaxAmmo[ammoname]
  end
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  if Player and ma <= Player.Ammo[ammoname] then
    Hud.PickupConsole:NewPosition(TXT.PainShop.NoneedtoBuy)
    PlaySound2D("menu/magicboard/card-put_off-special_place2")
    return
  end
  if cost > altarmoney then
    Hud.PickupConsole:NewPosition(TXT.PainShop.InsufficientFunds)
    PlaySound2D("misc/card-cannot_use")
    return
  end
  if Player then
    if Game.Difficulty <= 3 then
      Game.ShopMoneyFound = Game.ShopMoneyFound - cost
    end
    Game.PlayerMoney = Game.PlayerMoney - cost
    Game.NrOfAltarGoldSpent = Game.NrOfAltarGoldSpent + cost
    local profile = Game:GetProfile()
    if not profile.Achievement_Spend_Altar_Gold then
      profile.AchievCounter_Spend_Altar_Gold_Num = profile.AchievCounter_Spend_Altar_Gold_Num + cost
    end
    local altarmoney = Game.ShopMoneyFound
    if Game.Difficulty == 4 then
      altarmoney = Game.PlayerMoney
    end
    Player.Ammo[ammoname] = Player.Ammo[ammoname] + ammoadd
    Hud.PickupConsole:NewPosition(TXT.PainShop.AmmoBuyMSG1 .. " " .. ammoadd .. " " .. TXT.PainShop.AmmoBuyMSG2 .. " - " .. TXT.PainShop.GoldLeftDesc1 .. " " .. altarmoney .. " " .. TXT.PainShop.GoldLeftDesc2)
    Player:CheckMaxAmmo()
    PlaySound2D("menu/magicboard/money-end_transaction")
    PlaySound2D("weapons/Picks/" .. tradesound)
    Player:PickupFX()
  end
end

function Trader:RepairArmor(cost)
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  local t
  local atype = Player.ArmorType
  if atype == ArmorTypes.Weak then
    t = Templates["ArmorWeak.CItem"]
  end
  if atype == ArmorTypes.Medium then
    t = Templates["ArmorMedium.CItem"]
  end
  if atype == ArmorTypes.Strong then
    t = Templates["ArmorStrong.CItem"]
  end
  if atype == ArmorTypes.Necro then
    t = Templates["ArmorNecro.CItem"]
  end
  if atype == ArmorTypes.Vampire then
    t = Templates["ArmorVampire.CItem"]
  end
  if Player and (Player.Armor == 0 or Player.Armor == t.ArmorAdd) then
    Hud.PickupConsole:NewPosition(TXT.PainShop.NoneedtoRepair)
    PlaySound2D("menu/magicboard/card-put_off-special_place2")
    return
  end
  if cost > altarmoney then
    Hud.PickupConsole:NewPosition(TXT.PainShop.InsufficientFunds)
    PlaySound2D("misc/card-cannot_use")
    return
  end
  if Player then
    if Game.Difficulty <= 3 then
      Game.ShopMoneyFound = Game.ShopMoneyFound - cost
    end
    Game.PlayerMoney = Game.PlayerMoney - cost
    Game.NrOfAltarGoldSpent = Game.NrOfAltarGoldSpent + cost
    local profile = Game:GetProfile()
    if not profile.Achievement_Spend_Altar_Gold then
      profile.AchievCounter_Spend_Altar_Gold_Num = profile.AchievCounter_Spend_Altar_Gold_Num + cost
    end
    local altarmoney = Game.ShopMoneyFound
    if Game.Difficulty == 4 then
      altarmoney = Game.PlayerMoney
    end
    local repairstep = math.floor(FRand(25, 50))
    if t then
      Player.Armor = Player.Armor + repairstep
    end
    Hud.PickupConsole:NewPosition(TXT.PainShop.RepairARMMSG1 .. " " .. repairstep .. " " .. TXT.PainShop.RepairARMMSG2 .. " - " .. TXT.PainShop.GoldLeftDesc1 .. " " .. altarmoney .. " " .. TXT.PainShop.GoldLeftDesc2)
    if Player.Armor >= t.ArmorAdd then
      Player.Armor = t.ArmorAdd
    end
    PlaySound2D("menu/magicboard/money-end_transaction")
    PlaySound2D("specials/Trader/Trader_Repair_armor")
    Player:PickupFX()
  end
end

function Trader:BuyArmor(cost, armortype, tradesound)
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  if Player and Player.Armor == Templates["Armor" .. armortype .. ".CItem"].ArmorAdd then
    Hud.PickupConsole:NewPosition(TXT.PainShop.NoneedtoBuy)
    PlaySound2D("menu/magicboard/card-put_off-special_place2")
    return
  end
  if cost > altarmoney then
    Hud.PickupConsole:NewPosition(TXT.PainShop.InsufficientFunds)
    PlaySound2D("misc/card-cannot_use")
    return
  end
  if Player then
    Player.ArmorBuy = Player.ArmorBuy + 1
    if Game.Difficulty <= 3 then
      Game.ShopMoneyFound = Game.ShopMoneyFound - cost
    end
    Game.PlayerMoney = Game.PlayerMoney - cost
    Game.NrOfAltarGoldSpent = Game.NrOfAltarGoldSpent + cost
    local profile = Game:GetProfile()
    if not profile.Achievement_Spend_Altar_Gold then
      profile.AchievCounter_Spend_Altar_Gold_Num = profile.AchievCounter_Spend_Altar_Gold_Num + cost
    end
    local rftcard = 0
    if Game.HelishArmor then
      rftcard = 0.12
    end
    Player.ArmorType = ArmorTypes[armortype]
    Player.Armor = Templates["Armor" .. armortype .. ".CItem"].ArmorAdd
    Player.ArmorRescueFactor = Templates["Armor" .. armortype .. ".CItem"].RescueFactor + rftcard
    PlaySound2D("menu/magicboard/money-end_transaction")
    PlaySound2D("items/item-shield-" .. tradesound)
    Player:PickupFX()
  end
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  Hud.PickupConsole:NewPosition(TXT.PainShop.GoldLeftDesc1 .. " " .. altarmoney .. " " .. TXT.PainShop.GoldLeftDesc2)
end

function Trader:CellArmor()
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  if Player and Player.Armor == 0 then
    Hud.PickupConsole:NewPosition(TXT.PainShop.CellArmorWarning)
    PlaySound2D("menu/magicboard/card-put_off-special_place2")
    return
  end
  if Player and Player.Armor > 0 then
    if Game.Difficulty <= 3 then
      Game.ShopMoneyFound = Game.ShopMoneyFound + math.floor(Player.Armor)
    end
    Game.PlayerMoney = Game.PlayerMoney + math.floor(Player.Armor)
    Player.ArmorType = 0
    Player.Armor = 0
    Player.ArmorRescueFactor = 0
    PlaySound2D("menu/magicboard/money-end_transaction")
    PlaySound2D("menu/magicboard/card-put_off-special_place")
    PlaySound2D("specials/Trader/Trader_Cell_Armor")
    Player:PickupFX(gold)
  end
  local altarmoney = Game.ShopMoneyFound
  if Game.Difficulty == 4 then
    altarmoney = Game.PlayerMoney
  end
  Hud.PickupConsole:NewPosition(TXT.PainShop.GoldLeftDesc1 .. " " .. altarmoney .. " " .. TXT.PainShop.GoldLeftDesc2)
end

function Trader:MoneyCount()
  for i, o in MagicCards.timeCards, nil do
    if Game.CardsSelectedLast[o.index] ~= Game.CardsSelected[o.index] then
      if Game.CardsSelected[o.index] then
        Game.MoneyCount = Game.MoneyCount - o.cost
      else
        Game.MoneyCount = Game.MoneyCount + o.cost / 2
      end
    end
  end
  for i, o in MagicCards.permCards, nil do
    if Game.CardsSelectedLast[o.index] ~= Game.CardsSelected[o.index] then
      if Game.CardsSelected[o.index] then
        Game.MoneyCount = Game.MoneyCount - o.cost
      else
        Game.MoneyCount = Game.MoneyCount + o.cost / 2
      end
    end
  end
  Game.PlayerMoney = Game.MoneyCount
  Game.CardsSelectedLast = Clone(Game.CardsSelected)
end
