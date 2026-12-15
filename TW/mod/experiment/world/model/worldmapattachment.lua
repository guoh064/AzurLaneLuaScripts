local slot0_0
slot0_0 = class("WorldMapAttachment", import("...BaseEntity"))
slot0_0.Fields = {
	config = "table",
	dataop = "number",
	buffList = "table",
	type = "number",
	row = "number",
	data = "number",
	column = "number",
	flag = "number",
	effects = "table",
	triggered = "boolean",
	hp = "number",
	finishMark = "number",
	id = "number",
	lurk = "boolean"
}
slot0_0.EventUpdateFlag = "WorldMapAttachment.EventUpdateFlag"
slot0_0.EventUpdateData = "WorldMapAttachment.EventUpdateData"
slot0_0.EventUpdateLurk = "WorldMapAttachment.EventUpdateLurk"
slot0_0.TypeBox = 2
slot0_0.TypeEnemy = 6
slot0_0.TypeBoss = 8
slot0_0.TypeArtifact = 10
slot0_0.TypeEnemyAI = 12
slot0_0.TypeFleet = 13
slot0_0.TypeTransportFleet = 17
slot0_0.TypeEvent = 22
slot0_0.TypeTrap = 23
slot0_0.TypePort = -1
slot0_0.SortOrder = {
	[slot0_0.TypeArtifact] = -99,
	[slot0_0.TypeTrap] = -1,
	[slot0_0.TypePort] = 0,
	[slot0_0.TypeEvent] = 1,
	[slot0_0.TypeBox] = 2,
	[slot0_0.TypeEnemy] = 3,
	[slot0_0.TypeEnemyAI] = 4,
	[slot0_0.TypeBoss] = 5,
	[slot0_0.TypeTransportFleet] = 6
}

slot0_0.IsEnemyType = function(slot0)
	return slot0 == slot0_0.TypeEnemy or slot0 == slot0_0.TypeEnemyAI or slot0 == slot0_0.TypeBoss
end

slot0_0.IsHPEnemyType = function(slot0)
	return slot0 == slot0_0.TypeEnemyAI or slot0 == slot0_0.TypeBoss
end

slot0_0.IsFakeType = function(slot0)
	return slot0 == slot0_0.TypePort
end

slot0_0.IsInteractiveType = function(slot0)
	return slot0_0.IsEnemyType(slot0) or slot0 == slot0_0.TypeEvent or slot0 == slot0_0.TypeBox
end

slot0_0.MakeFakePort = function(slot0, slot1, slot2)
	local slot3
	slot3 = WPool:Get(WorldMapAttachment)

	slot3:Setup({
		item_data = 0,
		item_flag = 0,
		pos = {
			row = slot0,
			column = slot1
		},
		item_type = slot0_0.TypePort,
		item_id = slot2,
		buff_list = {},
		effect_list = {}
	})

	return slot3
end

slot0_0.IsClientType = function(slot0)
	return slot0 > 1000
end

slot0_0.EffectEventStory = 2
slot0_0.EffectEventTeleport = 3
slot0_0.EffectEventDrop = 7
slot0_0.EffectEventShipBuff = 8
slot0_0.EffectEventGuide = 13
slot0_0.EffectEventDropTreasure = 14
slot0_0.EffectEventBlink1 = 16
slot0_0.EffectEventBlink2 = 17
slot0_0.EffectEventAchieveCarry = 18
slot0_0.EffectEventConsumeCarry = 19
slot0_0.EffectEventTeleportEvent = 20
slot0_0.EffectEventConsumeItem = 24
slot0_0.EffectEventStoryOption = 27
slot0_0.EffectEventFleetShipHP = 30
slot0_0.EffectEventProgress = 32
slot0_0.EffectEventTeleportBack = 37
slot0_0.EffectEventDeleteTask = 40
slot0_0.EffectEventGlobalBuff = 44
slot0_0.EffectEventMapClearFlag = 45
slot0_0.EffectEventBrokenClean = 48
slot0_0.EffectEventCatSalvage = 49
slot0_0.EffectEventAddWorldBossFreeCount = 50
slot0_0.EffectSideText = 52
slot0_0.EffectEventFOV = 1001
slot0_0.EffectEventCameraMove = 1002
slot0_0.EffectEventShakePlane = 1003
slot0_0.EffectEventFlash = 1004
slot0_0.EffectEventHelp = 1005
slot0_0.EffectEventShowMapMark = 1006
slot0_0.EffectEventReturn2World = 1007
slot0_0.EffectEventStoryOptionClient = 1009
slot0_0.EffectEventShowPort = 1010
slot0_0.EffectEventSound = 1011
slot0_0.EffectEventHelpLayer = 1012
slot0_0.EffectEventMsgbox = 1013
slot0_0.EffectEventStoryBattle = 1014
slot0_0.CompassTypeNone = 0
slot0_0.CompassTypeBattle = 1
slot0_0.CompassTypeExploration = 2
slot0_0.CompassTypeTask = 3
slot0_0.CompassTypeBoss = 4
slot0_0.CompassTypeGuidePost = 5
slot0_0.CompassTypeTaskTrack = 6
slot0_0.CompassTypePort = 7
slot0_0.CompassTypeSalvage = 8
slot0_0.CompassTypeFile = 9
slot0_0.SpEventHaibao = 1
slot0_0.SpEventFufen = 2
slot0_0.SpEventEnemy = 3
slot0_0.SpEventConsumeItem = 4

slot0_0.DebugPrint = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	if slot0.type == slot0_0.TypeEvent then
		slot1 = {}
		slot2 = pg.world_event_data[slot0.id].effect
		slot3 = ""
		slot4 = {}
		slot5 = 1
		slot6 = 1

		while slot6 <= #slot2 do
			slot7 = slot0.effects[#slot0.effects - slot5 + 1]
			slot8 = slot2[#slot2 - slot6 + 1]

			if slot7 == slot8 then
				table.insert(slot4, 1, slot7)

				slot6 = slot6 + 1
				slot5 = slot5 + 1
			elseif not slot7 then
				table.insert(slot4, 1, setColorStr(slot8, COLOR_GREEN))

				slot6 = slot6 + 1
			else
				slot9 = pg.world_effect_data[slot8].effect_type

				if slot9 == 27 or slot9 == 35 or slot9 == 36 or slot9 == 53 then
					table.insert(slot4, 1, setColorStr(slot7, COLOR_BLUE))

					slot5 = slot5 + 1
				else
					table.insert(slot4, 1, setColorStr(slot7, COLOR_RED))

					slot6 = slot6 + 1
					slot5 = slot5 + 1
				end
			end
		end

		slot10 = ", "
		slot3 = slot3 .. table.concat(slot4, slot10)

		for slot10, slot11 in ipairs(slot0.config.event_op) do
			if slot10 <= #slot0.config.event_op - slot0.dataop then
				table.insert(slot1, setColorStr(slot11, COLOR_GREEN))
			else
				table.insert(slot1, slot11)
			end
		end

		return string.format([=[
事件  [id: %d]  [%s]  [位置: %d, %d]  [flag: %s]  [data: %d]  [感染值：%s]  [自动优先级：%s] 
     [effect: %s] 
     [effect_op: %s] 
     [buff: %s]]=], slot0.id, slot0.config.name, slot0.row, slot0.column, slot0.flag, slot0.data, setColorStr(slot0.config.infection_value, COLOR_RED), setColorStr(slot0.config.auto_pri, COLOR_YELLOW), slot3, table.concat(slot1, ", "), table.concat(slot0.buffList, ", "))
	elseif slot0_0.IsEnemyType(slot0.type) then
		return string.format("敌人  [id: %s]  [%s]  [类型 %s]  [位置: %s, %s]  [flag: %s]  [data: %s]  [buff: %s]", slot0.id, slot0.config.name, slot0.type, slot0.row, slot0.column, tostring(slot0.flag), tostring(slot0.data), table.concat(slot0.buffList, ", "))
	elseif slot0.type == slot0_0.TypeTrap then
		return string.format("陷阱  [id: %s]  [%s]  [位置: %s, %s]  [flag: %s]  [data: %s]", slot0.id, slot0.config.name, slot0.row, slot0.column, tostring(slot0.flag), tostring(slot0.data))
	elseif slot0.type == slot0_0.TypeFleet then
		return string.format("舰队  [id: %s]  [%s]  [位置: %s, %s]  [flag: %s]  [data: %s]", slot0.id, "我方舰队", slot0.row, slot0.column, tostring(slot0.flag), tostring(slot0.data))
	elseif slot0.type == slot0_0.TypeArtifact then
		return string.format("场景物件  [id: %s]  [位置: %s, %s]  [flag: %s]  [data: %s]  [buff: %s]", slot0.id, slot0.row, slot0.column, tostring(slot0.flag), tostring(slot0.data), table.concat(slot0.buffList, ", "))
	end
end

slot0_0.Setup = function(slot0, slot1)
	slot0.row = slot1.pos.row
	slot0.column = slot1.pos.column
	slot0.type = slot1.item_type
	slot0.id = slot1.item_id
	slot0.flag = slot1.item_flag
	slot0.data = slot1.item_data
	slot0.effects = underscore.to_array(slot1.effect_list)
	slot0.buffList = underscore.to_array(slot1.buff_list)
	slot0.hp = slot1.boss_hp

	slot0:InitConfig()
	slot0:InitData()
end

slot0_0.InitConfig = function(slot0)
	if slot0.type == slot0_0.TypeBox then
		slot0.config = pg.box_data_template[slot0.id]

		assert(slot0.config, "box_data_template not exist: " .. slot0.id)
	elseif slot0_0.IsEnemyType(slot0.type) then
		slot0.config = pg.expedition_data_template[slot0.id]

		assert(slot0.config, "expedition_data_template not exist: " .. slot0.id)
	elseif slot0.type == slot0_0.TypeEvent then
		slot0.config = pg.world_event_data[slot0.id]

		assert(slot0.config, "world_event_data not exist: " .. slot0.id)
	elseif slot0.type == slot0_0.TypePort then
		slot0.config = pg.world_port_data[slot0.id]

		assert(slot0.config, "world_port_data not exist: " .. slot0.id)
	elseif slot0.type == slot0_0.TypeTransportFleet then
		slot0.config = pg.friendly_data_template[slot0.id]

		assert(slot0.config, "friendly_data_template not exist: " .. slot0.id)
	elseif slot0.type == slot0_0.TypeTrap then
		slot0.config = pg.world_trap_data[slot0.id]

		assert(slot0.config, "world_trap_data not exist: " .. slot0.id)
	elseif slot0.type == slot0_0.TypeArtifact then
		slot0.config = pg.world_event_data[slot0.id]

		assert(slot0.config, "with out this atrifact: " .. slot0.id)
	end
end

slot0_0.InitData = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		slot0.dataop = #slot0.config.event_op
	end
end

slot0_0.IsAlive = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return true
	elseif slot0_0.IsEnemyType(slot0.type) then
		return slot0.flag ~= 1 and slot0.data ~= 0
	elseif slot0.type == slot0_0.TypeTransportFleet then
		return slot0:GetHP() > 0
	elseif slot0.type == slot0_0.TypeArtifact then
		return false
	end

	return slot0.flag ~= 1
end

slot0_0.IsVisible = function(slot0)
	local slot1
	slot1 = not slot0.lurk

	if slot0.type == slot0_0.TypeEvent then
		slot1 = slot1 and slot0.config.discover_type == 2
	elseif slot0_0.IsEnemyType(slot0.type) then
		slot1 = slot1 and slot0:IsAlive()
	end

	return slot1
end

slot0_0.IsFloating = function(slot0)
	return slot0.type == slot0_0.TypeEvent and slot0.config.icontype == 1 or slot0.type == slot0_0.TypeBox
end

slot0_0.UpdateFlag = function(slot0, slot1)
	if slot0.flag ~= slot1 then
		slot0.flag = slot1

		slot0:DispatchEvent(slot0_0.EventUpdateFlag)
	end
end

slot0_0.UpdateData = function(slot0, slot1, slot2)
	slot0.data = slot1

	if slot0.type == slot0_0.TypeEvent then
		slot0.effects = underscore.to_array(slot2)
	end

	slot0:DispatchEvent(slot0_0.EventUpdateData)
end

slot0_0.UpdateLurk = function(slot0, slot1)
	if slot0.lurk ~= slot1 then
		slot0.lurk = slot1

		slot0:DispatchEvent(slot0_0.EventUpdateLurk)
	end
end

slot0_0.UpdateDataOp = function(slot0, slot1)
	slot0.dataop = slot1
end

slot0_0.GetEventEffect = function(slot0)
	local slot1, slot2
	slot2 = slot0.type == slot0_0.TypeEvent

	assert(slot2, string.format("type error:%d", slot0.type))

	slot1 = slot0.effects[1]

	return slot1 and pg.world_effect_data[slot1]
end

slot0_0.GetEventEffects = function(slot0)
	assert(slot0.type == slot0_0.TypeEvent, string.format("type error:%d", slot0.type))

	return _.map(slot0.effects, function (slot0)
		return pg.world_effect_data[slot0]
	end)
end

slot0_0.RemainOpEffect = function(slot0)
	return slot0.dataop > 0
end

slot0_0.GetOpEffect = function(slot0)
	slot1 = slot0.config.event_op
	slot2 = slot1[#slot1 - slot0.dataop + 1]

	assert(pg.world_effect_data[slot2], "world_effect_data not exist: " .. slot2)

	return pg.world_effect_data[slot2]
end

slot0_0.GetBattleStageId = function(slot0)
	assert(slot0_0.IsEnemyType(slot0.type))

	return slot0.id
end

slot0_0.GetLimitDamageLevel = function(slot0)
	return pg.world_expedition_data[slot0:GetBattleStageId()].morale_limit
end

slot0_0.ShouldMarkAsLurk = function(slot0)
	return slot0.type == slot0_0.TypeEvent and slot0.config.visuality == 1 and slot0.config.discover_type == 2
end

slot0_0.CanLeave = function(slot0)
	if slot0_0.IsEnemyType(slot0.type) then
		return false
	elseif slot0.type == slot0_0.TypeEvent or slot0.type == slot0_0.TypeTrap then
		return WorldConst.GetObstacleConfig(slot0.config.obstacle, "leave")
	else
		return true
	end
end

slot0_0.CanArrive = function(slot0)
	if slot0.type == slot0_0.TypeEvent or slot0.type == slot0_0.TypeTrap then
		return WorldConst.GetObstacleConfig(slot0.config.obstacle, "arrive")
	else
		return true
	end
end

slot0_0.CanPass = function(slot0)
	if slot0_0.IsEnemyType(slot0.type) then
		return false
	elseif slot0.type == slot0_0.TypeEvent or slot0.type == slot0_0.TypeTrap then
		return WorldConst.GetObstacleConfig(slot0.config.obstacle, "pass")
	else
		return true
	end
end

slot0_0.IsAvatar = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		if slot0:GetReplaceDisplayEnemyConfig() then
			return false
		end

		return math.floor(slot0.config.enemyicon / 2) == 1
	elseif slot0_0.IsEnemyType(slot0.type) then
		return slot0.config.icon_type == 2
	end

	return false
end

slot0_0.IsSign = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return slot0.config.is_guide == 1
	end

	return false
end

slot0_0.IsBoss = function(slot0)
	return slot0_0.IsEnemyType(slot0.type) and WorldConst.EnemySize[slot0.config.type] == 99
end

slot0_0.GetBuffList = function(slot0)
	return underscore.map(slot0.buffList, function (slot0)
		slot1 = WorldBuff.New()

		slot1:Setup({
			floor = 1,
			id = slot0
		})

		return slot1
	end)
end

slot0_0.UpdateBuffList = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetWeaknessBuffId()
	slot0.buffList = slot1

	if slot2 ~= slot0:GetWeaknessBuffId() then
		slot3 = slot2 and {
			anim = "WorldWeaknessUpgradeWindow",
			hp = slot0:GetMaxHP()
		}

		return slot3 or {
			anim = "WorldWeaknessDiscoverWindow",
			hp = slot0:GetMaxHP()
		}
	end
end

slot0_0.GetWeaknessBuffId = function(slot0)
	local slot5, slot6, slot1_1
	if not slot0_0.IsEnemyType(slot0.type) then
		return
	end

	slot1_1 = {}
	slot6 = slot0
	slot5 = slot0.GetBattleStageId(slot6)

	underscore.each(underscore.flatten(pg.world_expedition_data[slot5].weak_list), function (slot0)
		slot1_1[slot0] = true
	end)

	for slot5, slot6 in ipairs(slot0.buffList) do
		if slot1_1[slot6] then
			return slot6
		end
	end
end

slot0_0.GetBattleLuaBuffs = function(slot0)
	local slot1_1
	slot1_1 = {}

	underscore.each(slot0:GetBuffList(), function (slot0)
		if slot0.config.lua_id > 0 then
			table.insert(slot1_1, slot0.config.lua_id)
		end
	end)

	return slot1_1
end

slot0_0.GetCompassType = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return slot0.config.compass_index
	elseif slot0_0.IsEnemyType(slot0.type) then
		if slot0:IsBoss() then
			return slot0_0.CompassTypeBoss
		else
			return slot0_0.CompassTypeBattle
		end
	elseif slot0.type == slot0_0.TypeBox then
		return slot0_0.CompassTypeExploration
	elseif slot0.type == slot0_0.TypePort then
		return slot0_0.CompassTypePort
	end
end

slot0_0.GetSpEventType = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return slot0.config.special_enemy
	end
end

slot0_0.GetDeviation = function(slot0)
	local slot1
	if slot0.type == slot0_0.TypeEvent or slot0.type == slot0_0.TypeArtifact then
		slot1 = slot0.config

		return Vector2(slot1.deviation[1], slot1.deviation[2])
	end

	return Vector2.zero
end

slot0_0.GetScale = function(slot0, slot1)
	local slot2
	slot2 = 1

	if slot0.type == slot0_0.TypeEvent then
		if slot0.config.scale == 0 then
			return Vector3.one
		else
			slot2 = slot0.config.scale / 100
		end
	elseif slot0_0.IsEnemyType(slot0.type) then
		slot2 = 0.4 * slot0.config.scale / 100
	elseif slot0.type == slot0_0.TypeTrap and slot0.id == 200 then
		slot1 = slot1 or slot0.data
		slot2 = slot2 * (slot1 + slot1 - 1)
	end

	return Vector3(slot2, slot2, slot2)
end

slot0_0.GetModelOrder = function(slot0)
	if slot0.type == slot0_0.TypeTrap then
		return WorldConst.LOEffectC
	end

	return WorldConst.LOCell
end

slot0_0.GetMillor = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return slot0.config.enemyicon % 2 == 1
	elseif slot0_0.IsEnemyType(slot0.type) then
		return true
	end

	return false
end

slot0_0.GetDirType = function(slot0)
	if slot0:GetSpEventType() == slot0_0.SpEventFufen then
		return WorldConst.DirType4
	else
		return WorldConst.DirType2
	end
end

slot0_0.GetReplaceDisplayEnemyConfig = function(slot0)
	assert(slot0.type == slot0_0.TypeEvent)

	return pg.expedition_data_template[slot0.config.expedition_icon]
end

slot0_0.GetDebugName = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return "event_" .. slot0.id
	elseif slot0.type == slot0_0.TypeBox then
		return "box_" .. slot0.id
	elseif slot0_0.IsEnemyType(slot0.type) then
		return "enemy_" .. slot0.id
	elseif slot0.type == slot0_0.TypeTransportFleet then
		return "transport_" .. slot0.id
	elseif slot0.type == slot0_0.TypeTrap then
		return "trap_" .. slot0.id
	elseif slot0.type == slot0_0.TypePort then
		return "port_" .. slot0.id
	end
end

slot0_0.IsTriggered = function(slot0)
	return slot0.triggered
end

slot0_0.IsScannerAttachment = function(slot0)
	return slot0_0.IsEnemyType(slot0.type) and 4 or slot0.type == slot0_0.TypeTrap and 3 or slot0.type == slot0_0.TypeEvent and slot0.config.is_scanevent > 0 and 2 or slot0.type == slot0_0.TypePort and 1
end

slot0_0.SetHP = function(slot0, slot1)
	local slot2, slot3, slot7
	if slot0_0.IsHPEnemyType(slot0.type) then
		slot2 = slot0.hp

		if slot0:IsPeriodEnemy() then
			slot3 = nowWorld()
			slot2 = math.min(slot2, slot3:GetHistoryLowestHP(slot0.id))

			slot3:SetHistoryLowestHP(slot0.id, slot1)
		end

		slot3 = {}
		slot7 = slot0

		for slot7, slot8 in ipairs(pg.world_expedition_data[slot0.GetBattleStageId(slot7)].phase_story) do
			if slot8[1] < slot2 and slot1 <= slot8[1] then
				table.insert(slot3, {
					hp = slot8[1],
					story = slot8[2]
				})
			end
		end

		slot0.hp = slot1

		return slot3
	else
		return {}
	end
end

slot0_0.GetHP = function(slot0)
	if slot0.type == slot0_0.TypeTransportFleet then
		return slot0.data
	elseif slot0_0.IsHPEnemyType(slot0.type) then
		return slot0.hp
	end
end

slot0_0.GetMaxHP = function(slot0)
	if slot0.type == slot0_0.TypeTransportFleet then
		return slot0.config.hp
	elseif slot0_0.IsHPEnemyType(slot0.type) then
		return 10000
	end
end

slot0_0.GetArtifaceInfo = function(slot0)
	local slot1
	slot1 = slot0.config

	assert(slot0.type == slot0_0.TypeArtifact, "type error from id: " .. slot0.id)
	assert(math.floor(slot1.enemyicon / 2) == 2, "enemyicon error from id: " .. slot0.id)

	return {
		slot0.row,
		slot0.column,
		slot1.icon
	}
end

slot0_0.GetVisionRadius = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return slot0.config.event_sight
	else
		return -1
	end
end

slot0_0.GetRadiationBuffs = function(slot0)
	if slot0.type == slot0_0.TypeEvent then
		return slot0.config.map_buff
	else
		return {}
	end
end

slot0_0.IsAttachmentFinish = function(slot0)
	return slot0.finishMark == slot0.data
end

slot0_0.GetEventAutoPri = function(slot0)
	assert(slot0.type == slot0_0.TypeEvent, "type error from id: " .. slot0.id)

	return slot0.config.auto_pri
end

slot0_0.IsPeriodEnemy = function(slot0)
	local slot1, slot2
	assert(slot0_0.IsHPEnemyType(slot0.type), string.format("enemy %d type %d error", slot0.id, slot0.type))

	slot2 = slot0.id
	slot1 = pg.world_expedition_data[slot2]

	return slot1 and slot1.phase_limit == 1
end

return slot0_0
