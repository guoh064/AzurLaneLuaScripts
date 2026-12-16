local slot1, slot7, slot0_0
slot0_0 = class("ChapterConst")
slot0_0.ExitFromChapter = 0
slot0_0.ExitFromMap = 1
slot0_0.TypeLagacy = 1
slot0_0.TypeRange = 2
slot0_0.TypeTransport = 3
slot0_0.TypeMainSub = 4
slot0_0.TypeExtra = 5
slot0_0.TypeSpHunt = 7
slot0_0.TypeSpBomb = 8
slot0_0.TypeDefence = 10
slot0_0.TypeDOALink = 11
slot0_0.TypeMultiStageBoss = 12
slot0_0.TypeChapterSixteen = 13
slot0_0.SubjectPlayer = 1
slot0_0.SubjectChampion = 2
slot0_0.MaxRow = 10
slot0_0.MaxColumn = 20
slot0_0.MaxStep = 10000
slot0_0.AttachNone = 0
slot0_0.AttachBorn = 1
slot0_0.AttachBox = 2
slot0_0.AttachSupply = 3
slot0_0.AttachElite = 4
slot0_0.AttachAmbush = 5
slot0_0.AttachEnemy = 6
slot0_0.AttachTorpedo_Enemy = 7
slot0_0.AttachBoss = 8
slot0_0.AttachStory = 9
slot0_0.AttachAreaBoss = 11
slot0_0.AttachChampion = 12
slot0_0.AttachTorpedo_Fleet = 14
slot0_0.AttachChampionPatrol = 15
slot0_0.AttachBorn_Sub = 16
slot0_0.AttachTransport = 17
slot0_0.AttachTransport_Target = 18
slot0_0.AttachChampionSub = 19
slot0_0.AttachOni = 20
slot0_0.AttachOni_Target = 21
slot0_0.AttachBomb_Enemy = 24
slot0_0.AttachBarrier = 25
slot0_0.AttachHugeSupply = 26
slot0_0.AttachLandbase = 100
slot0_0.AttachEnemyTypes = {
	slot0_0.AttachEnemy,
	slot0_0.AttachAmbush,
	slot0_0.AttachElite,
	slot0_0.AttachBoss,
	slot0_0.AttachAreaBoss,
	slot0_0.AttachBomb_Enemy,
	slot0_0.AttachChampion
}

slot0_0.IsEnemyAttach = function(slot0)
	return table.contains(slot0_0.AttachEnemyTypes, slot0)
end

slot0_0.IsBossCell = function(slot0)
	local slot1
	if slot0.attachment == slot0_0.AttachBoss then
		return true
	end

	if not slot0_0.IsEnemyAttach(slot0.attachment) then
		return false
	end

	slot1 = pg.expedition_data_template[slot0.attachmentId]

	if not slot1 then
		return
	end

	return slot1.type == slot0_0.ExpeditionTypeBoss or slot1.type == slot0_0.ExpeditionTypeMulBoss
end

slot0_0.GetDestroyFX = function(slot0)
	local slot1
	slot1 = pg.expedition_data_template[slot0.attachmentId]

	if not slot1 or slot1.SLG_destroy_FX == "" then
		return "huoqiubaozha"
	else
		return slot1.SLG_destroy_FX
	end
end

slot0_0.Story = 1
slot0_0.StoryObstacle = 2
slot0_0.StoryTrigger = 3
slot0_0.EventTeleport = 4
slot0_0.CellFlagActive = 0
slot0_0.CellFlagDisabled = 1
slot0_0.CellFlagAmbush = 2
slot0_0.CellFlagTriggerActive = 3
slot0_0.CellFlagTriggerDisabled = 4
slot0_0.CellFlagDiving = 5
slot0_0.EvtType_Poison = 1
slot0_0.EvtType_AdditionalFloor = 2
slot0_0.FlagBanaiAirStrike = 4
slot0_0.FlagPoison = 5
slot0_0.FlagLava = 10
slot0_0.FlagNightmare = 9
slot0_0.FlagMissleAiming = 12
slot0_0.FlagWeatherNight = 101
slot0_0.FlagWeatherFog = 102
slot0_0.FlagWeatherFogVisible = 103
slot0_0.ActType_Poison = 1
slot0_0.ActType_SubmarineHunting = 2
slot0_0.ActType_TargetDown = 3
slot0_0.ActType_Expel = 4
slot0_0.BoxBarrier = 0
slot0_0.BoxDrop = 1
slot0_0.BoxStrategy = 2
slot0_0.BoxAirStrike = 4
slot0_0.BoxEnemy = 5
slot0_0.BoxSupply = 6
slot0_0.BoxTorpedo = 7
slot0_0.BoxBanaiDamage = 8
slot0_0.BoxLavaDamage = 9
slot0_0.LBIdle = 0
slot0_0.LBCoastalGun = 1
slot0_0.LBHarbor = 2
slot0_0.LBDock = 3
slot0_0.LBAntiAir = 4
slot0_0.LBFogLightBase = 5
slot0_0.LBIDAirport = 13
slot0_0.RoundPlayer = 0
slot0_0.RoundEnemy = 1
slot0_0.AIEasy = 1
slot0_0.AIStayAround = 2
slot0_0.AIPatrol = 3
slot0_0.AIProtect = 4
slot0_0.AIDog = 5
slot0_0.StgTypeForm = 1
slot0_0.StgTypeConsume = 2
slot0_0.StgTypeConst = 3
slot0_0.StgTypePassive = 4
slot0_0.StgTypeBindChapter = 5
slot0_0.StgTypeBindFleetPassive = 6
slot0_0.StgTypeBindSupportConsume = 7
slot0_0.StgTypeStatus = 10
slot0_0.StgTypeSpecialForm = 11
slot0_0.StrategyAmmoRich = 10001
slot0_0.StrategyAmmoPoor = 10002
slot0_0.StrategyHuntingRange = -1
slot0_0.StrategySubAutoAttack = -2
slot0_0.StrategyFormSignleLine = 1
slot0_0.StrategyFormDoubleLine = 2
slot0_0.StrategyFormCircular = 3
slot0_0.StrategyRepair = 4
slot0_0.StrategyExchange = 9
slot0_0.StrategyCallSubOutofRange = 10
slot0_0.StrategySubTeleport = 11
slot0_0.StrategySonarDetect = 12
slot0_0.StrategyMissileStrike = 18
slot0_0.StrategyAirSupport = 1000
slot0_0.StrategyExpel = 1001
slot0_0.StrategyAirSupportFoe = 94
slot0_0.StrategyAirSupportFriendly = 95
slot0_0.StrategyIntelligenceRecorded = 96
slot0_0.StrategyBuffTypeNormal = 0
slot0_0.StrategyBuffTypeOnlyBoss = 1
slot0_0.StrategyForms = {
	slot0_0.StrategyFormSignleLine,
	slot0_0.StrategyFormDoubleLine,
	slot0_0.StrategyFormCircular
}
slot0_0.StrategyPresents = {
	slot0_0.StrategyRepair
}
slot0_0.QuadStateFrozen = 1
slot0_0.QuadStateNormal = 2
slot0_0.QuadStateBarrierSetting = 3
slot0_0.QuadStateTeleportSub = 4
slot0_0.QuadStateMissileStrike = 5
slot0_0.QuadStateAirSuport = 6
slot0_0.QuadStateExpel = 7
slot0_0.PlaneName = "plane"
slot0_0.LineCross = 2
slot0_0.CellEaseOutAlpha = 0.01
slot0_0.CellNormalColor = Color.white
slot0_0.CellTargetColor = Color.green
slot0_0.ChildItem = "item"
slot0_0.ChildAttachment = "attachment"
slot0_0.TraitNone = 0
slot0_0.TraitLurk = 1
slot0_0.TraitVirgin = 2

slot0_0.NeedMarkAsLurk = function(slot0)
	local slot1
	if slot0.flag ~= ChapterConst.CellFlagActive then
		return false
	end

	if slot0.attachment == slot0_0.AttachBox then
		slot1 = pg.box_data_template[slot0.attachmentId]

		assert(slot1, "box_data_template not exist: " .. slot0.attachmentId)

		if slot1.type == slot0_0.BoxStrategy and pg.strategy_data_template[slot1.effect_id].type == ChapterConst.StgTypeBindFleetPassive then
			return nil
		end

		return slot1.type == slot0_0.BoxDrop or slot1.type == slot0_0.BoxStrategy or slot1.type == slot0_0.BoxSupply or slot1.type == slot0_0.BoxEnemy
	elseif slot0_0.IsBossCell(slot0) then
		return true
	elseif slot0.attachment == slot0_0.AttachAmbush then
		return false
	elseif slot0_0.IsEnemyAttach(slot0.attachment) then
		return true
	end
end

slot0_0.NeedEasePathCell = function(slot0)
	local slot1
	if slot0.attachment == slot0_0.AttachNone then
		return true
	elseif slot0.attachment == slot0_0.AttachAmbush then
		if slot0.flag ~= ChapterConst.CellFlagActive then
			return true
		end
	elseif slot0.attachment == slot0_0.AttachEnemy or slot0.attachment == slot0_0.AttachElite then
		if slot0.flag == ChapterConst.CellFlagDisabled then
			return true
		end
	elseif slot0.attachment == slot0_0.AttachSupply and slot0.attachmentId <= 0 then
		return true
	elseif slot0.attachment == slot0_0.AttachBox then
		slot1 = pg.box_data_template[slot0.attachmentId]

		assert(slot1, "box_data_template not exist: " .. slot0.attachmentId)

		if slot1.type == slot0_0.BoxAirStrike or slot1.type == slot0_0.BoxTorpedo then
			return true
		elseif (slot1.type == slot0_0.BoxDrop or slot1.type == slot0_0.BoxStrategy or slot1.type == slot0_0.BoxEnemy or slot1.type == slot0_0.BoxSupply) and slot0.flag == ChapterConst.CellFlagDisabled then
			return true
		end
	elseif slot0.attachment == slot0_0.AttachStory then
		if slot0.flag ~= ChapterConst.CellFlagActive and (slot0.flag ~= ChapterConst.CellFlagTriggerActive or slot0.data ~= slot0_0.StoryObstacle) then
			return true
		end
	elseif slot0.attachment == slot0_0.AttachBarrier then
		return true
	end

	return false
end

slot0_0.NeedClearStep = function(slot0)
	local slot1
	if slot0.attachment == slot0_0.AttachAmbush and slot0.flag == ChapterConst.CellFlagAmbush then
		return true
	end

	if slot0.attachment == slot0_0.AttachBox then
		slot1 = pg.box_data_template[slot0.attachmentId]

		assert(slot1, "box_data_template not exist: " .. slot0.attachmentId)

		if slot1.type == slot0_0.BoxAirStrike then
			return true
		end
	end

	return false
end

slot0_0.AchieveType1 = 1
slot0_0.AchieveType2 = 2
slot0_0.AchieveType3 = 3
slot0_0.AchieveType4 = 4
slot0_0.AchieveType5 = 5
slot0_0.AchieveType6 = 6

slot0_0.IsAchieved = function(slot0)
	local slot1
	slot1 = false

	return (slot0.type == slot0_0.AchieveType4 or slot0.type == slot0_0.AchieveType5) and slot0.count >= 1 or slot0.config <= slot0.count
end

slot0_0.GetAchieveDesc = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = false
	slot3 = _.detect(slot1.achieves, function (slot0)
		return slot0.type == slot0_1
	end)

	if slot3.type == slot0_0.AchieveType1 then
		return "Defeat flagship"
	elseif slot3.type == slot0_0.AchieveType2 then
		return string.format("Defeat escort fleet（%d/%d）", math.min(slot3.count, slot3.config), slot3.config)
	elseif slot3.type == slot0_0.AchieveType3 then
		return "Defeat all enemies"
	elseif slot3.type == slot0_0.AchieveType4 then
		return string.format("Deployed ships≤ %d", slot3.config)
	elseif slot3.type == slot0_0.AchieveType5 then
		return string.format("XX not deployed", ShipType.Type2Name(slot3.config))
	elseif slot3.type == slot0_0.AchieveType6 then
		return "Clear with a Full Combo"
	end

	return slot2
end

slot0_0.OpRetreat = 0
slot0_0.OpMove = 1
slot0_0.OpBox = 2
slot0_0.OpAmbush = 4
slot0_0.OpStrategy = 5
slot0_0.OpRepair = 6
slot0_0.OpSupply = 7
slot0_0.OpEnemyRound = 8
slot0_0.OpSubState = 9
slot0_0.OpStory = 10
slot0_0.OpBarrier = 16
slot0_0.OpSubTeleport = 19
slot0_0.OpPreClear = 30
slot0_0.OPSubStrike = 31
slot0_0.OpRequest = 49
slot0_0.OpSwitch = 98
slot0_0.OpSkipBattle = 99
slot0_0.DirtyAchieve = 1
slot0_0.DirtyFleet = 2
slot0_0.DirtyAttachment = 4
slot0_0.DirtyStrategy = 8
slot0_0.DirtyChampion = 16
slot0_0.DirtyAutoAction = 32
slot0_0.DirtyCellFlag = 64
slot0_0.DirtyBase = 128
slot0_0.DirtyChampionPosition = 256
slot0_0.DirtyFloatItems = 512
slot0_0.DirtyWeather = 1024
slot0_0.KizunaJammingEngage = 1
slot0_0.KizunaJammingDodge = 2
slot0_0.StatusDay = 3
slot0_0.StatusNight = 4
slot0_0.StatusAirportOutControl = 5
slot0_0.StatusAirportUnderControl = 6
slot0_0.StatusSunrise = 7
slot0_0.StatusSunset = 8
slot0_0.StatusMaze1 = 9
slot0_0.StatusMaze2 = 10
slot0_0.StatusMaze3 = 11
slot0_0.StatusDPM_KASTHA_FOE = 12
slot0_0.StatusDPM_KASTHA_FRIEND = 13
slot0_0.StatusDPM_PANYIA_FOE = 14
slot0_0.StatusDPM_PANYIA_FRIEND = 15
slot0_0.StatusDPM_MRD_FOE = 16
slot0_0.StatusDPM_MRD_FRIEND = 17
slot0_0.StatusDPM_VITA_FOE = 18
slot0_0.StatusDPM_VITA_FRIEND = 19
slot0_0.StatusLIGHTHOUSEACTIVE = 20
slot0_0.StatusSSSSSyberSquadSupportIdle = 21
slot0_0.StatusSSSSSyberSquadSupportActive = 22
slot0_0.StatusSSSSKaijuSupportIdle = 23
slot0_0.StatusSSSSKaijuSupportActive = 24
slot0_0.StatusMissile1 = 30
slot0_0.StatusMissile2 = 31
slot0_0.StatusMissile3 = 32
slot0_0.StatusMissileInit = 33
slot0_0.StatusMissile1B = 34
slot0_0.StatusMissile2B = 35
slot0_0.StatusMissile3B = 36
slot0_0.StatusMissileInitB = 37
slot0_0.StatusMaoxiv3 = 38
slot0_0.StatusGonghai = 39
slot0_0.StatusGonghai = 40
slot0_0.StatusGonghai = 41
slot0_0.StatusMusashiGame1 = 42
slot0_0.StatusMusashiGame2 = 43
slot0_0.StatusMusashiGame3 = 44
slot0_0.StatusMusashiGame4 = 45
slot0_0.StatusMusashiGame5 = 46
slot0_0.StatusMusashiGame6 = 47
slot0_0.StatusMusashiGame7 = 48
slot0_0.StatusMusashiGame8 = 49
slot0_0.StatusSupportSubmarineFinish = 104
slot0_0.Status2Stg = setmetatable({}, {
	__index = function (slot0, slot1)
		local slot2, slot3
		slot2 = pg.chapter_status_effect[slot1]
		slot3 = slot2 and slot2.strategy or 0

		return slot3 ~= 0 and slot3 or nil
	end
})
slot0_0.Buff2Stg = {}

slot1 = function(slot0, slot1)
	if slot1.buff_id == 0 then
		return
	end

	slot0_0.Buff2Stg[slot1.buff_id] = slot0
end

slot0_0.SpecialFormations = {}

for slot5, slot6 in ipairs(pg.strategy_data_template.all) do
	slot7 = pg.strategy_data_template[slot6]

	slot1(slot6, slot7)

	if slot7.type == slot0_0.StgTypeSpecialForm then
		slot0_0.SpecialFormations[slot6] = slot7.arg or {}
	end
end

slot0_0.HpGreen = 3000

slot0_0.GetAmbushDisplay = function(slot0)
	slot1, slot2 = nil

	if not slot0 then
		slot1 = pg.gametip.ambush_display_0.tip
		slot2 = Color.New(0.9607843137254902, 0.3764705882352941, 0.2823529411764706)
	elseif slot0 <= 0 then
		slot1 = pg.gametip.ambush_display_1.tip
		slot2 = Color.New(0.6627450980392157, 0.9607843137254902, 0.2823529411764706)
	elseif slot0 < 0.1 then
		slot1 = pg.gametip.ambush_display_2.tip
		slot2 = Color.New(0.6627450980392157, 0.9607843137254902, 0.2823529411764706)
	elseif slot0 < 0.2 then
		slot1 = pg.gametip.ambush_display_3.tip
		slot2 = Color.New(0.6627450980392157, 0.9607843137254902, 0.2823529411764706)
	elseif slot0 < 0.33 then
		slot1 = pg.gametip.ambush_display_4.tip
		slot2 = Color.New(0.984313725490196, 0.788235294117647, 0.21568627450980393)
	elseif slot0 < 0.5 then
		slot1 = pg.gametip.ambush_display_5.tip
		slot2 = Color.New(0.9607843137254902, 0.3764705882352941, 0.2823529411764706)
	else
		slot1 = pg.gametip.ambush_display_6.tip
		slot2 = Color.New(0.9607843137254902, 0.3764705882352941, 0.2823529411764706)
	end

	return slot1, slot2
end

slot0_0.ShipMoveAction = "move"
slot0_0.ShipIdleAction = "normal"
slot0_0.ShipSwimAction = "swim"
slot0_0.ShipStepDuration = 0.5
slot0_0.ShipStepQuickPlayScale = 0.5
slot0_0.ShipMoveTailLength = 2

slot0_0.GetRepairParams = function()
	return 1, 3, 100
end

slot0_0.GetShamRepairParams = function()
	return 1, 3, 100
end

slot0_0.AmmoRich = 4
slot0_0.AmmoPoor = 0
slot0_0.ExpeditionAILair = 6
slot0_0.ExpeditionTypeMulBoss = 94
slot0_0.ExpeditionTypeUnTouchable = 97
slot0_0.ExpeditionTypeBoss = 99
slot0_0.EnemySize = {
	1,
	2,
	3,
	1,
	2,
	3,
	1,
	2,
	3,
	1,
	2,
	3,
	3,
	[96.0] = 100,
	[98.0] = 100,
	[99.0] = 99,
	[95.0] = 98,
	[97.0] = 100,
	[94.0] = 99
}
slot0_0.EnemyPreference = {
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	1,
	[96.0] = 1,
	[98.0] = 9,
	[99.0] = 99,
	[95.0] = 8,
	[97.0] = 100,
	[94.0] = 99
}
slot0_0.ShamMoneyItem = 59900
slot0_0.MarkHuntingRange = 1
slot0_0.MarkBomb = 2
slot0_0.MarkCoastalGun = 3
slot0_0.MarkEscapeGrid = 4
slot0_0.MarkBanaiAirStrike = 5
slot0_0.MarkMovePathArrow = 6
slot0_0.MarkLava = 7
slot0_0.MarkHideNight = 8
slot0_0.MarkNightMare = 9
slot0_0.ReasonVictory = 1
slot0_0.ReasonDefeat = 2
slot0_0.ReasonVictoryOni = 3
slot0_0.ReasonDefeatOni = 4
slot0_0.ReasonDefeatBomb = 5
slot0_0.ReasonOutTime = 8
slot0_0.ReasonActivityOutTime = 9
slot0_0.ReasonDefeatDefense = 10
slot0_0.ForbiddenNone = 0
slot0_0.ForbiddenRight = 1
slot0_0.ForbiddenLeft = 2
slot0_0.ForbiddenDown = 4
slot0_0.ForbiddenUp = 8
slot0_0.ForbiddenRow = 3
slot0_0.ForbiddenColumn = 12
slot0_0.ForbiddenAll = 15
slot0_0.PriorityPerRow = 100
slot0_0.PriorityMin = -10000
slot0_0.CellPriorityNone = 0 + slot0_0.PriorityMin
slot0_0.CellPriorityAttachment = 1 + slot0_0.PriorityMin
slot0_0.CellPriorityLittle = 2 + slot0_0.PriorityMin
slot0_0.CellPriorityEnemy = 3 + slot0_0.PriorityMin
slot0_0.CellPriorityFleet = 3 + slot0_0.PriorityMin
slot0_0.CellPriorityUpperEffect = 5 + slot0_0.PriorityMin
slot0_0.CellPriorityTopMark = 6 + slot0_0.PriorityMin
slot0_0.PriorityMax = 10000 + slot0_0.PriorityMin
slot0_0.LayerWeightMap = -999
slot0_0.LayerWeightMapAnimation = slot0_0.LayerWeightMap + 1
slot0_0.TemplateChampion = "tpl_champion"
slot0_0.TemplateEnemy = "tpl_enemy"
slot0_0.TemplateOni = "tpl_oni"
slot0_0.TemplateFleet = "tpl_ship"
slot0_0.TemplateSub = "tpl_sub"
slot0_0.TemplateTransport = "tpl_transport"
slot0_0.AirDominanceStrategyBuffType = 1001
slot0_0.AirDominance = {
	[0] = {
		name = pg.gametip.no_airspace_competition.tip,
		color = Color.New(1, 1, 1)
	},
	{
		name = pg.strategy_data_template[pg.gameset.air_dominance_level_5.key_value].name,
		StgId = pg.gameset.air_dominance_level_5.key_value,
		color = Color.New(0.9921568627450981, 0.4, 0.39215686274509803)
	},
	{
		name = pg.strategy_data_template[pg.gameset.air_dominance_level_4.key_value].name,
		StgId = pg.gameset.air_dominance_level_4.key_value,
		color = Color.New(0.9568627450980393, 0.5647058823529412, 0.34901960784313724)
	},
	{
		name = pg.strategy_data_template[pg.gameset.air_dominance_level_3.key_value].name,
		StgId = pg.gameset.air_dominance_level_3.key_value,
		color = Color.New(0.9568627450980393, 0.8470588235294118, 0.23921568627450981)
	},
	{
		name = pg.strategy_data_template[pg.gameset.air_dominance_level_2.key_value].name,
		StgId = pg.gameset.air_dominance_level_2.key_value,
		color = Color.New(0.7333333333333333, 0.7725490196078432, 0.2)
	},
	{
		name = pg.strategy_data_template[pg.gameset.air_dominance_level_1.key_value].name,
		StgId = pg.gameset.air_dominance_level_1.key_value,
		color = Color.New(0.615686274509804, 0.9215686274509803, 0.14901960784313725)
	}
}

slot0_0.IsAtelierMap = function(slot0)
	return slot0:getConfig("on_activity") == ActivityConst.RYZA_MAP_ACT_ID
end

slot0_0.AUTOFIGHT_STOP_REASON = {
	DOCK_OVERLOADED = 2,
	OIL_LACK = 3,
	SHIP_ENERGY_LOW = 6,
	MANUAL = 1,
	GOLD_MAX = 4,
	BATTLE_FAILED = 5,
	SETTLEMENT = 7,
	UNKNOWN = 0
}
chapter_skip_battle = PlayerPrefs.GetInt("chapter_skip_battle") or 0

switch_chapter_skip_battle = function()
	chapter_skip_battle = 1 - chapter_skip_battle

	PlayerPrefs.SetInt("chapter_skip_battle", chapter_skip_battle)
	PlayerPrefs.Save()
	pg.TipsMgr.GetInstance():ShowTips(chapter_skip_battle == 1 and "已开启战斗跳略" or "已关闭战斗跳略")
end

slot0_0.GetActivityIDByReChapterID = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(pg.re_map_template.all) do
		slot6 = pg.re_map_template[slot5]

		if table.contains(slot6.config_data, chapterID) then
			return slot6.activity_id
		end
	end

	return 0
end

return slot0_0
