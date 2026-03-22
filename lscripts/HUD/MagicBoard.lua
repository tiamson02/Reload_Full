BoardSlots = {
  PermAll = {
    type = BoardSlotsTypes.PermAll,
    numSlots = 18,
    x_pk = {
      50,
      105,
      160,
      215,
      270,
      325,
      380,
      435,
      490,
      545,
      985,
      655,
      710,
      765,
      820,
      875,
      930,
      600
    },
    x_addon = {
      53,
      107,
      161,
      216,
      271,
      324,
      379,
      434,
      487,
      542,
      977,
      650,
      705,
      758,
      813,
      867,
      922,
      597
    },
    y_pk = 65,
    y_addon = 86,
    size_pk = {46, 74},
    size_addon = {46, 74},
    spaceWidth = 78
  },
  TimeAll = {
    type = BoardSlotsTypes.TimeAll,
    numSlots = 17,
    x_pk = {
      50,
      105,
      160,
      215,
      270,
      325,
      380,
      435,
      490,
      545,
      600,
      655,
      710,
      765,
      820,
      875,
      930
    },
    x_addon = {
      53,
      107,
      161,
      216,
      271,
      324,
      379,
      434,
      487,
      542,
      597,
      650,
      705,
      758,
      813,
      867,
      922
    },
    y_pk = 625,
    y_addon = 638,
    size_pk = {46, 74},
    size_addon = {46, 74},
    spaceWidth = 78
  },
  PermSel = {
    type = BoardSlotsTypes.PermSel,
    numSlots = 2,
    x_pk = {59, 231},
    x_addon = {59, 231},
    y_pk = 179,
    y_addon = 179,
    size_pk = {137, 227},
    size_addon = {137, 227},
    spaceWidth = 173
  },
  TimeSel = {
    type = BoardSlotsTypes.TimeSel,
    numSlots = 3,
    x_pk = {
      489,
      660,
      828
    },
    x_addon = {
      489,
      660,
      828
    },
    y_pk = 364,
    y_addon = 364,
    size_pk = {138, 228},
    size_addon = {138, 228},
    spaceWidth = 173
  }
}
MagicCards = {
  timeCards = {
    {
      texture = "HUD/Board/Cards/TC_Speed",
      bigImage = "HUD/Board/Cards/Big/TC_Speed",
      name = Languages.Texts[338],
      desc = Languages.Texts[362],
      cost = 100,
      index = 1
    },
    {
      texture = "HUD/Board/Cards/TC_Dexterity",
      bigImage = "HUD/Board/Cards/Big/TC_Dexterity",
      name = Languages.Texts[339],
      desc = Languages.Texts[363],
      cost = 600,
      index = 2
    },
    {
      texture = "HUD/Board/Cards/TC_Fury",
      bigImage = "HUD/Board/Cards/Big/TC_Fury",
      name = Languages.Texts[340],
      desc = Languages.Texts[364],
      cost = 600,
      index = 3
    },
    {
      texture = "HUD/Board/Cards/TC_Gamble",
      bigImage = "HUD/Board/Cards/Big/TC_Gamble",
      name = Languages.Texts[341],
      desc = Languages.Texts[1066],
      cost = 1200,
      index = 4
    },
    {
      texture = "HUD/Board/Cards/TC_Confusion",
      bigImage = "HUD/Board/Cards/Big/TC_Confusion",
      name = Languages.Texts[342],
      desc = Languages.Texts[366],
      cost = 900,
      index = 5
    },
    {
      texture = "HUD/Board/Cards/TC_Endurance",
      bigImage = "HUD/Board/Cards/Big/TC_Endurance",
      name = Languages.Texts[343],
      desc = Languages.Texts[367],
      cost = 500,
      index = 6
    },
    {
      texture = "HUD/Board/Cards/TC_Immunity",
      bigImage = "HUD/Board/Cards/Big/TC_Immunity",
      name = Languages.Texts[344],
      desc = Languages.Texts[368],
      cost = 1800,
      index = 7
    },
    {
      texture = "HUD/Board/Cards/TC_Double_Haste",
      bigImage = "HUD/Board/Cards/Big/TC_Double_Haste",
      name = Languages.Texts[345],
      desc = Languages.Texts[369],
      cost = 700,
      index = 8
    },
    {
      texture = "HUD/Board/Cards/TC_Steps_of_thunder",
      bigImage = "HUD/Board/Cards/Big/TC_Steps_of_thunder",
      name = Languages.Texts[1063],
      desc = Languages.Texts[1064],
      cost = 1300,
      index = 9
    },
    {
      texture = "HUD/Board/Cards/TC_Health_Stealer",
      bigImage = "HUD/Board/Cards/Big/TC_Health_Stealer",
      name = Languages.Texts[788],
      desc = Languages.Texts[798],
      cost = 2000,
      index = 10
    },
    {
      texture = "HUD/Board/Cards/TC_Time_Bonus",
      bigImage = "HUD/Board/Cards/Big/TC_Time_Bonus",
      name = Languages.Texts[348],
      desc = Languages.Texts[372],
      cost = 800,
      index = 11
    },
    {
      texture = "HUD/Board/Cards/TC_Double_Time_Bonus",
      bigImage = "HUD/Board/Cards/Big/TC_Double_Time_Bonus",
      name = Languages.Texts[349],
      desc = Languages.Texts[373],
      cost = 1500,
      index = 12
    },
    {
      texture = "HUD/Board/Cards/TC_Weapon_Modifier",
      bigImage = "HUD/Board/Cards/Big/TC_Weapon_Modifier",
      name = Languages.Texts[783],
      desc = Languages.Texts[793],
      cost = 700,
      index = 25
    },
    {
      texture = "HUD/Board/Cards/TC_Magic_Gun",
      bigImage = "HUD/Board/Cards/Big/TC_Magic_Gun",
      name = Languages.Texts[784],
      desc = Languages.Texts[838],
      cost = 1700,
      index = 26
    },
    {
      texture = "HUD/Board/Cards/TC_The_Sceptre",
      bigImage = "HUD/Board/Cards/Big/TC_The_Sceptre",
      name = Languages.Texts[841],
      desc = Languages.Texts[844],
      cost = 1400,
      index = 27
    },
    {
      texture = "HUD/Board/Cards/TC_Demon_Morph",
      bigImage = "HUD/Board/Cards/Big/TC_Demon_Morph",
      name = Languages.Texts[842],
      desc = Languages.Texts[845],
      cost = 666,
      index = 28
    },
    {
      texture = "HUD/Board/Cards/TC_Rebirth",
      bigImage = "HUD/Board/Cards/Big/TC_Rebirth",
      name = Languages.Texts[843],
      desc = Languages.Texts[846],
      cost = 1000,
      index = 29
    }
  },
  permCards = {
    {
      texture = "HUD/Board/Cards/PC_Soul_Catcher",
      bigImage = "HUD/Board/Cards/Big/PC_Soul_Catcher",
      name = Languages.Texts[350],
      desc = Languages.Texts[374],
      cost = 1500,
      index = 13
    },
    {
      texture = "HUD/Board/Cards/PC_Hellish_Armor",
      bigImage = "HUD/Board/Cards/Big/PC_Hellish_Armor",
      name = Languages.Texts[1067],
      desc = Languages.Texts[1068],
      cost = 900,
      index = 14
    },
    {
      texture = "HUD/Board/Cards/PC_Soul_Power",
      bigImage = "HUD/Board/Cards/Big/PC_Soul_Power",
      name = Languages.Texts[352],
      desc = Languages.Texts[376],
      cost = 2000,
      index = 15
    },
    {
      texture = "HUD/Board/Cards/PC_Dark_Soul",
      bigImage = "HUD/Board/Cards/Big/PC_Dark_Soul",
      name = Languages.Texts[353],
      desc = Languages.Texts[377],
      cost = 800,
      index = 16
    },
    {
      texture = "HUD/Board/Cards/PC_Blessing",
      bigImage = "HUD/Board/Cards/Big/PC_Blessing",
      name = Languages.Texts[354],
      desc = Languages.Texts[378],
      cost = 400,
      index = 17
    },
    {
      texture = "HUD/Board/Cards/PC_Vitality",
      bigImage = "HUD/Board/Cards/Big/PC_Vitality",
      name = Languages.Texts[355],
      desc = Languages.Texts[379],
      cost = 1000,
      index = 18
    },
    {
      texture = "HUD/Board/Cards/PC_Double_Ammo",
      bigImage = "HUD/Board/Cards/Big/PC_Double_Ammo",
      name = Languages.Texts[356],
      desc = Languages.Texts[380],
      cost = 1200,
      index = 19
    },
    {
      texture = "HUD/Board/Cards/PC_Double_Treasure",
      bigImage = "HUD/Board/Cards/Big/PC_Double_Treasure",
      name = Languages.Texts[357],
      desc = Languages.Texts[381],
      cost = 1800,
      index = 20
    },
    {
      texture = "HUD/Board/Cards/PC_Forgiveness",
      bigImage = "HUD/Board/Cards/Big/PC_Forgiveness",
      name = Languages.Texts[358],
      desc = Languages.Texts[382],
      cost = 1700,
      index = 21
    },
    {
      texture = "HUD/Board/Cards/PC_Ascendance",
      bigImage = "HUD/Board/Cards/Big/PC_Ascendance",
      name = Languages.Texts[1069],
      desc = Languages.Texts[1070],
      cost = 1500,
      index = 22
    },
    {
      texture = "HUD/Board/Cards/PC_Divine_Intervention",
      bigImage = "HUD/Board/Cards/Big/PC_Divine_Intervention",
      name = Languages.Texts[360],
      desc = Languages.Texts[384],
      cost = 0,
      index = 23
    },
    {
      texture = "HUD/Board/Cards/PC_Last_Breath",
      bigImage = "HUD/Board/Cards/Big/PC_Last_Breath",
      name = Languages.Texts[361],
      desc = Languages.Texts[385],
      cost = 800,
      index = 24
    },
    {
      texture = "HUD/Board/Cards/PC_Assault",
      bigImage = "HUD/Board/Cards/Big/PC_Assault",
      name = Languages.Texts[1061],
      desc = Languages.Texts[1062],
      cost = 1500,
      index = 30
    },
    {
      texture = "HUD/Board/Cards/PC_Health_Regeneration",
      bigImage = "HUD/Board/Cards/Big/PC_Health_Regeneration",
      name = Languages.Texts[789],
      desc = Languages.Texts[799],
      cost = 2000,
      index = 31
    },
    {
      texture = "HUD/Board/Cards/PC_CounterAttack",
      bigImage = "HUD/Board/Cards/Big/PC_CounterAttack",
      name = Languages.Texts[790],
      desc = Languages.Texts[800],
      cost = 1400,
      index = 32
    },
    {
      texture = "HUD/Board/Cards/PC_Fear",
      bigImage = "HUD/Board/Cards/Big/PC_Fear",
      name = Languages.Texts[791],
      desc = Languages.Texts[801],
      cost = 1400,
      index = 33
    },
    {
      texture = "HUD/Board/Cards/PC_666_Ammo",
      bigImage = "HUD/Board/Cards/Big/PC_666_Ammo",
      name = Languages.Texts[792],
      desc = Languages.Texts[802],
      cost = 700,
      index = 34
    },
    {
      texture = "HUD/Board/Cards/PC_Berserk",
      bigImage = "HUD/Board/Cards/Big/PC_Berserk",
      name = Languages.Texts[927],
      desc = Languages.Texts[928],
      cost = 1700,
      index = 35
    }
  }
}
MagicBoard = {}

function MagicBoard:Setup()
  MagicBoard_LoadStatus()
  local i, o = next(BoardSlots, nil)
  while i do
    local y2 = -1
    if o.y2 then
      y2 = o.y2
    end
    local numSlots = o.numSlots
    Game.CardsAvailable[23] = false
    local x = o.x_pk
    local y = o.y_pk
    local size = o.size_pk
    if Game.AddOn then
      x = o.x_addon
      y = o.y_addon
      size = o.size_addon
    end
    MBOARD.SetupSlots(o.type, numSlots, y, size[1], size[2], o.spaceWidth, y2)
    for n, m in x, nil do
      MBOARD.SetSlotPosition(o.type, n - 1, x[n])
    end
    i, o = next(BoardSlots, i)
  end
  for i, o in MagicCards.timeCards, nil do
    MBOARD.AddCard(MagicCardsTypes.Time, o.name, o.texture, o.desc, o.cost, Game.CardsAvailable[o.index], Game.CardsSelected[o.index], o.bigImage)
  end
  for i, o in MagicCards.permCards, nil do
    MBOARD.AddCard(MagicCardsTypes.Perm, o.name, o.texture, o.desc, o.cost, Game.CardsAvailable[o.index], Game.CardsSelected[o.index], o.bigImage)
  end
  local cards, cards1, cards2
  for _, v in pairs(MagicCards.permCards) do
    if rawequal(v.cost, Game.PlayerMoney) == true and Game.PlayerMoney > 0 then
      if Game.CardsAvailable[v.index] == true then
        cards = true
      end
    elseif rawequal(v.cost + 1, Game.PlayerMoney) == true and Game.PlayerMoney > 0 then
      if Game.CardsAvailable[v.index] == true then
        cards1 = true
      end
    elseif rawequal(v.cost + 2, Game.PlayerMoney) == true and Game.PlayerMoney > 0 and Game.CardsAvailable[v.index] == true then
      cards2 = true
    end
  end
  for _, v in pairs(MagicCards.timeCards) do
    if rawequal(v.cost, Game.PlayerMoney) == true and Game.PlayerMoney > 0 then
      if Game.CardsAvailable[v.index] == true then
        cards = true
      end
    elseif rawequal(v.cost + 1, Game.PlayerMoney) == true and Game.PlayerMoney > 0 then
      if Game.CardsAvailable[v.index] == true then
        cards1 = true
      end
    elseif rawequal(v.cost + 2, Game.PlayerMoney) == true and Game.PlayerMoney > 0 and Game.CardsAvailable[v.index] == true then
      cards2 = true
    end
  end
  if Game then
    if cards == true then
      Game.PlayerMoney = Game.PlayerMoney + 3
      MBOARD.SetCashCheat(Game.PlayerMoney + 3)
    elseif cards1 == true then
      Game.PlayerMoney = Game.PlayerMoney + 2
      MBOARD.SetCashCheat(Game.PlayerMoney + 2)
    elseif cards2 == true then
      Game.PlayerMoney = Game.PlayerMoney + 1
      MBOARD.SetCashCheat(Game.PlayerMoney + 1)
    end
  end
end

function MagicBoard_UpdateCardsStatus()
  for i, o in MagicCards.timeCards, nil do
    if Game.CardsAvailable[o.index] and (o.index < 35 or Game.AddOn) then
      Game.CardsSelected[o.index] = not MBOARD.IsCardInSlot(BoardSlotsTypes.TimeAll, i - 1)
    end
  end
  for i, o in MagicCards.permCards, nil do
    if Game.CardsAvailable[o.index] and (o.index < 36 or Game.AddOn) then
      Game.CardsSelected[o.index] = not MBOARD.IsCardInSlot(BoardSlotsTypes.PermAll, i - 1)
    end
  end
end

function MagicBoard_SaveStatus()
  Trader:MoneyCount()
end

function MagicBoard_LoadStatus()
  Game.MoneyCount = Game.PlayerMoney
  Game.CardsSelectedLast = Clone(Game.CardsSelected)
end
