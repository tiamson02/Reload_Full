PKTexts = {
  PKRemallwepons = TXT.Cheats.PKRemallwepons,
  PKheroBelial = TXT.Cheats.PKheroBelial,
  PKheroDaniel = TXT.Cheats.PKheroDaniel,
  PKheroSimon = TXT.Cheats.PKheroSimon,
  PKheroGray = TXT.Cheats.PKheroGray,
  PKheroLoWang = TXT.Cheats.PKheroLoWang
}
function Console:Cmd_ACHIEVEMENTSTATUS()
  local profile = Game:GetProfile()
  CONSOLE.AddMessage("--======== ACHIEVEMENT COUNTERS STATISTIC ========--", R3D.RGB(10, 200, 10))
  if not profile.Achievement_CriticalHeal_Player then
    CONSOLE.AddMessage("It remains to collect golden/mega souls with than 25 health or less -  " .. 10 - profile.AchievCounter_CriticalHP_RestoredNum)
  end
  if not profile.Achievement_LeperMonk_Headshot_Kill then
    CONSOLE.AddMessage("It remains to kill leper monk in the head yet -  " .. 10 - profile.AchievCounter_LeperMonk_Headshots_Num)
  end
  if not profile.Achievement_Useless_Railgun then
    CONSOLE.AddMessage("There are still points of hits from railgun -  " .. 60 - profile.AchievCounter_RailgunAttackBosses_Num)
  end
  if not profile.Achievement_Fifteen_thousand_GameTime then
    CONSOLE.AddMessage("Gameplay Time still need is -  " .. tonumber(string.format("%.1f", 54000 / 3600 - profile.GameplayTime / 3600)) .. " hours")
  end
  if not profile.Achievement_Spend_Altar_Gold then
    CONSOLE.AddMessage("It remains to spend gold on the altars -  " .. 15000 - profile.AchievCounter_Spend_Altar_Gold_Num)
  end
  if not profile.Achievement_Collect_Secrets then
    CONSOLE.AddMessage("It remains to collect secrets -  " .. 185 - profile.AchievCounter_Collect_Secrets_Num)
  end
  if not profile.Achievement_Seven_Legions_Of_Demons then
    CONSOLE.AddMessage("Left to kill the demons -  " .. 7000 - profile.AchievCounter_Seven_Legions_Of_Demons_Num)
  end
  if not profile.Achievement_Soul_Absorber then
    CONSOLE.AddMessage("Left to absorb souls -  " .. 2500 - profile.AchievCounter_Soul_Absorber_Num)
  end
  if not profile.Achievement_Guns_Do_BAM then
    CONSOLE.AddMessage("It remains to make shots -  " .. 30000 - profile.ShotsNum)
  end
  if not profile.Achievement_Morning_Exercises then
    CONSOLE.AddMessage("It remains to make jumps -  " .. 20000 - profile.JumpsNum)
  end
  if not profile.Achievement_BulletTimeRush then
    CONSOLE.AddMessage("Left to perform BulletTimeDeaths -  " .. 800 - profile.AchievCounter_BulletTimeRush_Num)
  end
  if not profile.Achievement_Italian_deck then
    Hud:CalculateTarotCards()
    CONSOLE.AddMessage("It remains to unlock tarot cards -  " .. 20 - Hud.PlayerUnlockTarot)
  end
  if not profile.Achievement_Engulfing_Scream_Souls then
    CONSOLE.AddMessage("Absorb souls with demon scream -  " .. 333 - profile.AchievCounter_Engulfing_Scream_Souls_Num)
  end
  if not profile.Achievement_DemolitionMan then
    CONSOLE.AddMessage("Kill enemies with surrounding objects -  " .. 400 - profile.AchievCounter_DemolitionMan_Num)
  end
  if not profile.Achievement_Gibbed_Enemies then
    CONSOLE.AddMessage("Gib your enemies -  " .. 3000 - profile.AchievCounter_Gibbed_Enemies_Num)
  end
  if not profile.Achievement_Kills_With_Painkiller then
    CONSOLE.AddMessage("Kills With Painkiller -  " .. 1000 - profile.AchievCounter_Painkiller_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Shotgun then
    CONSOLE.AddMessage("Kills With Shotgun -  " .. 1500 - profile.AchievCounter_Shotgun_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_SSG then
    CONSOLE.AddMessage("Kills With SSG -  " .. 500 - profile.AchievCounter_SSG_KillCount_Num)
  end
  if not profile.Achievement_Kill_Frozen_Enemies then
    CONSOLE.AddMessage("Kill frozen enemies -  " .. 300 - profile.AchievCounter_Frozen_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Stakes then
    CONSOLE.AddMessage("Kills With stakes -  " .. 600 - profile.AchievCounter_Stakes_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_StakeGunCombo then
    CONSOLE.AddMessage("Kills With StakeGun Combo -  " .. 80 - profile.AchievCounter_StakeGunCombo_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Explosives then
    CONSOLE.AddMessage("Kills With Explosives -  " .. 1000 - profile.AchievCounter_Explosives_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_SoulGrenade then
    CONSOLE.AddMessage("Kills With SoulGrenade -  " .. 200 - profile.AchievCounter_SoulGrenade_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Minigun then
    CONSOLE.AddMessage("Kills With Minigun -  " .. 600 - profile.AchievCounter_Minigun_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_TrapMine then
    CONSOLE.AddMessage("Kills With TrapMine -  " .. 200 - profile.AchievCounter_TrapMine_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Shurikens then
    CONSOLE.AddMessage("Kills With Shurikens -  " .. 500 - profile.AchievCounter_Shurikens_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Electro then
    CONSOLE.AddMessage("Kills With Electro -  " .. 400 - profile.AchievCounter_Electro_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Rifle then
    CONSOLE.AddMessage("Kills With Rifle -  " .. 500 - profile.AchievCounter_Rifle_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_FlameThrower then
    CONSOLE.AddMessage("Kills With FlameThrower -  " .. 300 - profile.AchievCounter_FlameThrower_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_BoltGun then
    CONSOLE.AddMessage("Kills With BoltGun -  " .. 400 - profile.AchievCounter_BoltGun_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Electromagnetic then
    CONSOLE.AddMessage("Kills With Electromagnetic -  " .. 300 - profile.AchievCounter_Electromagnetic_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_HeaterBombs then
    CONSOLE.AddMessage("Kills With HeaterBombs -  " .. 400 - profile.AchievCounter_HeaterBombs_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_HellGun then
    CONSOLE.AddMessage("Kills With HellGun -  " .. 400 - profile.AchievCounter_HellGun_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_Devastator then
    CONSOLE.AddMessage("Kills With Devastator -  " .. 400 - profile.AchievCounter_Devastator_KillCount_Num)
  end
  if not profile.Achievement_Kills_With_RailGun then
    CONSOLE.AddMessage("Kills With RailGun -  " .. 300 - profile.AchievCounter_RailGun_KillCount_Num)
  end
  if not profile.Achievement_HeadShot_Master then
    CONSOLE.AddMessage("Headshots left -  " .. 250 - profile.AchievCounter_HeadShot_Master_Num)
  end
  if not profile.Achievement_Pin_Master then
    CONSOLE.AddMessage("It remains to pin enemies -  " .. 300 - profile.AchievCounter_Pin_Master_Num)
  end
  if not profile.Achievement_Fire_and_Ice then
    CONSOLE.AddMessage("It remains to burn to frozen enemies -  " .. 30 - profile.AchievCounter_Fire_and_Ice_Num)
  end
  if not profile.Achievement_TacticalRifle then
    CONSOLE.AddMessage("left to perform headshots in tactical rifle mode -  " .. 150 - profile.AchievCounter_TacticalRifle_Num)
  end
  if not profile.Achievement_Destroy_Everysing then
    CONSOLE.AddMessage("left to destroy objects -  " .. 4000 - profile.AchievCounter_Destroy_Everysing_Num)
  end
  if not profile.Achievement_Powerfull_Rocket_Killer then
    CONSOLE.AddMessage("left to kill a crowd of enemies with one rocket -  " .. 30 - profile.AchievCounter_Powerfull_Rocket_Killer_Num)
  end
  if not profile.Achievement_Five_Stars_Maniac then
    CONSOLE.AddMessage("left to complete levels with 5 stars -  " .. 15 - profile.AchievCounter_Five_Stars_Maniac_Num)
  end
  if not profile.Achievement_Double_SSG_Killer then
    CONSOLE.AddMessage("left to kill two enemies with one shot of a SSG -  " .. 30 - profile.AchievCounter_Double_SSG_KillCount_Num)
  end
  if not profile.Achievement_MiniGun_Queue then
    CONSOLE.AddMessage("It remains to kill a 5 enemies with one minigun burst -  " .. 10 - profile.AchievCounter_MiniGun_Queue_KillCount_Num)
  end
  if not profile.Achievement_Platinum_JumperKiller then
    CONSOLE.AddMessage("left to kill enemies with jumping -  " .. 3000 - profile.AchievCounter_JumpKills_Num)
  end
  if not profile.Achievement_Platinum_Player_Gold_Overflow then
    CONSOLE.AddMessage("Collect more " .. 10000 - Game.PlayerMoney .. " gold to get the achievement")
  end
  if not profile.Achievement_Platinum_PCL_Whithout_Deadths then
    CONSOLE.AddMessage("Complete levels whithout dying left -  " .. 20 - profile.AchievCounter_PCL_Wthout_Deadths_Num)
  end
  if not profile.Achievement_Platinum_Kills_With_Powerups then
    CONSOLE.AddMessage("Kill Enemies with powerup Buffs -  " .. 250 - profile.AchievCounter_Kills_With_Powerups_Num)
  end
  if profile.Achievement_CriticalHeal_Player and profile.Achievement_LeperMonk_Headshot_Kill and profile.Achievement_Useless_Railgun and profile.Achievement_Fifteen_thousand_GameTime and profile.Achievement_Spend_Altar_Gold and profile.Achievement_Collect_Secrets and profile.Achievement_Seven_Legions_Of_Demons and profile.Achievement_Soul_Absorber and profile.Achievement_Guns_Do_BAM and profile.Achievement_Morning_Exercises and profile.Achievement_BulletTimeRush and profile.Achievement_Italian_deck and profile.Achievement_Engulfing_Scream_Souls and profile.Achievement_DemolitionMan and profile.Achievement_Gibbed_Enemies and profile.Achievement_Kills_With_Painkiller and profile.Achievement_Kills_With_Shotgun and profile.Achievement_Kills_With_SSG and profile.Achievement_Kill_Frozen_Enemies and profile.Achievement_Kills_With_Stakes and profile.Achievement_Kills_With_StakeGunCombo and profile.Achievement_Kills_With_Explosives and profile.Achievement_Kills_With_SoulGrenade and profile.Achievement_Kills_With_Minigun and profile.Achievement_Kills_With_TrapMine and profile.Achievement_Kills_With_Shurikens and profile.Achievement_Kills_With_Electro and profile.Achievement_Kills_With_Rifle and profile.Achievement_Kills_With_FlameThrower and profile.Achievement_Kills_With_BoltGun and profile.Achievement_Kills_With_Electromagnetic and profile.Achievement_Kills_With_HeaterBombs and profile.Achievement_Kills_With_HellGun and profile.Achievement_Kills_With_Devastator and profile.Achievement_Kills_With_RailGun and profile.Achievement_HeadShot_Master and profile.Achievement_Pin_Master and profile.Achievement_Fire_and_Ice and profile.Achievement_TacticalRifle and profile.Achievement_Destroy_Everysing and profile.Achievement_Powerfull_Rocket_Killer and profile.Achievement_Five_Stars_Maniac and profile.Achievement_Double_SSG_Killer and profile.Achievement_MiniGun_Queue and profile.Achievement_Platinum_JumperKiller and profile.Achievement_Platinum_Player_Gold_Overflow and profile.Achievement_Platinum_PCL_Whithout_Deadths and profile.Achievement_Platinum_Kills_With_Powerups then
    CONSOLE.AddMessage("Congratulations! You have completed all cumulative achievements!", R3D.RGB(210, 110, 60))
  end
end
function Console:Cmd_CHECK_ACHIEVEMENTS()
  Hud:CalculateAchievements()
  CONSOLE.AddMessage("Complete Achievements is " .. tostring(Hud.CompleteAchievements) .. "/" .. tostring(Hud.AllAchievements))
end
function Console:Cmd_CHECK_TAROTCARDS()
  local selectedcards = 0
  local availablecards = 0
  for k, v in pairs(Game.CardsSelected) do
    if v == true then
      selectedcards = selectedcards + 1
    end
  end
  for k, v in pairs(Game.CardsAvailable) do
    if v == true then
      availablecards = availablecards + 1
    end
  end
  local allcards = table.getn(Game.CardsAvailable) - 1
  CONSOLE.AddMessage("Unlocked tarot cards in this moment is -- " .. tostring(availablecards) .. "/" .. allcards .. " -- of which is used -- " .. tostring(selectedcards))
end
function Console:Cmd_CHECK_DEATHS()
  CONSOLE.AddMessage("HeroLoad is = " .. tostring(HeroLoad))
  CONSOLE.AddMessage("Profile Deaths = " .. Game:GetProfile().PlayerDeaths)
  CONSOLE.AddMessage("Global deaths " .. tostring(DeathPlayer) .. " time(s)")
end
function Console:Cmd_PLAYRESPECTANIM(anim)
  CAction:Action_PlayRespectAnim(anim)
  CONSOLE.Activate(false)
end
function Console:Cmd_DEBUGSAVEGAME()
  SaveGame:Save(0, "Normal")
  CONSOLE.AddMessage("Debug Save Successfully Created")
end
function Console:Cmd_REMOVEALLWEAPONS()
  if Player then
    local cw = Player:GetCurWeapon()
    if cw and cw._zoom and cw._zoom > 0 then
      cw._zoom = 0
      MOUSE.SetSensitivity(Cfg.MouseSensitivity)
      R3D.SetCameraFOV(Cfg.FOV)
    end
    AddAction({
      {
        "DeleteWeapon:2"
      },
      {
        "DeleteWeapon:3"
      },
      {
        "DeleteWeapon:4"
      },
      {
        "DeleteWeapon:5"
      },
      {
        "DeleteWeapon:6"
      },
      {
        "DeleteWeapon:7"
      },
      {
        "DeleteWeapon:8"
      },
      {
        "DeleteWeapon:9"
      },
      {
        "DeleteWeapon:10"
      },
      {
        "DeleteWeapon:11"
      }
    })
    local slot = self._CurWeaponIndex
    for slot = 2, 11 do
      Player.EnabledWeapons[slot] = nil
    end
    CONSOLE.AddMessage(PKTexts.PKRemallwepons)
  end
end
function Console:Cmd_REMOVEALLARTIFACTS()
  Player.EnabledArtifacts = {
    nil,
    nil,
    nil,
    nil,
    nil,
    nil,
    nil
  }
  CONSOLE.AddMessage("All Artifacts Successfully removed")
end
function Console:Cmd_BUMPUP()
  ENTITY.SetPosition(Player._Entity, PX, PY + 1.3, PZ)
  CONSOLE.Activate(false)
end
function Console:Cmd_HEROLOAD()
  HeroLoad = HeroLoad + 1
  if HeroLoad > 5 then
    HeroLoad = 1
  end
  if HeroLoad == 1 then
    Game:LoadVoice(1)
    CONSOLE.AddMessage(PKTexts.PKheroBelial)
  elseif HeroLoad == 2 then
    Game:LoadVoice(2)
    CONSOLE.AddMessage(PKTexts.PKheroDaniel)
  elseif HeroLoad == 3 then
    Game:LoadVoice(3)
    CONSOLE.AddMessage(PKTexts.PKheroSimon)
  elseif HeroLoad == 4 then
    Game:LoadVoice(4)
    CONSOLE.AddMessage(PKTexts.PKheroGray)
  elseif HeroLoad == 5 then
    Game:LoadVoice(5)
    CONSOLE.AddMessage(PKTexts.PKheroLoWang)
  end
end
function Console:Cmd_GODMODE()
	if Game.GMode ~= GModes.SingleGame then return end
	  if GOD == true then
		GOD = false
		CONSOLE.AddMessage(TXT.Cheats.PKGodOff)
	else
		GOD = true
		CONSOLE.AddMessage(TXT.Cheats.PKGodOn)
	end
end
function Console:Cmd_ALLLEVELS()
	if Game.GMode ~= GModes.SingleGame then return end
	for i=1,table.getn(Levels) do
		for j=1,table.getn(Levels[i]) do
			Game:MakeEmptyLevelStats(Levels[i][j][1])
			Game.LevelsStats[Levels[i][j][1]].Finished = true
		end
	end
	CONSOLE.AddMessage(TXT.Cheats.PKAllLevels)
    PMENU.SwitchToMenu()
	PMENU.SwitchToMap()
end
