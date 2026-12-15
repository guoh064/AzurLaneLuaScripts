local slot0_0
slot0_0 = class("WorldConst")
slot0_0.Debug = false

slot0_0.Print = function(...)
	if slot0_0.Debug then
		warning(...)
	end
end

slot0_0.DebugPrintAttachmentCell = function(slot0, slot1)
	if not slot0_0.Debug then
		return
	end

	warning(slot0)

	for slot5, slot6 in pairs(slot1) do
		warning(slot5, #slot6.attachmentList)

		for slot10, slot11 in ipairs(slot6.attachmentList) do
			warning(slot11:DebugPrint())
		end
	end
end

slot0_0.DefaultAtlas = 1

slot0_0.GetProgressAtlas = function(slot0)
	return slot0_0.DefaultAtlas
end

slot0_0.MaxRow = 30
slot0_0.MaxColumn = 30
slot0_0.LineCross = 2
slot0_0.ActionIdle = "normal"
slot0_0.ActionMove = "move"
slot0_0.ActionDrag = "tuozhuai"
slot0_0.ActionYun = "yun"
slot0_0.ActionVanish = "vanish"
slot0_0.ActionAppear = "appear"
slot0_0.AutoFightLoopCountLimit = 25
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
	[99.0] = 99
}
slot0_0.ResourceID = 3002
slot0_0.SwitchPlainingItemId = 120
slot0_0.ReqName = {
	"OpReqMoveFleet",
	"OpReqBox",
	nil,
	nil,
	nil,
	nil,
	nil,
	"OpReqRound",
	"OpReqSub",
	"OpReqEvent",
	nil,
	"OpReqDiscover",
	"OpReqTransport",
	"OpReqRetreat",
	nil,
	nil,
	nil,
	"OpReqTask",
	nil,
	"OpReqMaintenance",
	"OpReqVision",
	nil,
	"OpReqRedeploy",
	nil,
	"OpReqPressingMap",
	"OpReqJumpOut",
	"OpReqEnterPort",
	"OpReqCatSalvage",
	"OpReqSwitchFleet",
	[99.0] = "OpReqSkipBattle"
}

for slot4, slot5 in pairs(slot0_0.ReqName) do
	slot0_0[slot5] = slot4
end

slot0_0.OpActionFleetMove = -100
slot0_0.OpActionAttachmentMove = -101
slot0_0.OpActionAttachmentAnim = -102
slot0_0.OpActionNextRound = -103
slot0_0.OpActionEventOp = -104
slot0_0.OpActionMoveStep = -105
slot0_0.OpActionUpdate = -106
slot0_0.OpActionFleetAnim = -107
slot0_0.OpActionEventEffect = -108
slot0_0.OpActionTaskGoto = -109
slot0_0.OpActionCameraMove = -110
slot0_0.OpActionTrapGravityAnim = -111
slot0_0.RoundPlayer = 0
slot0_0.RoundElse = 1
slot0_0.DirNone = 0
slot0_0.DirUp = 1
slot0_0.DirRight = 2
slot0_0.DirDown = 3
slot0_0.DirLeft = 4

slot0_0.DirToLine = function(slot0)
	if slot0 == slot0_0.DirNone then
		return {
			row = 0,
			column = 0
		}
	elseif slot0 == slot0_0.DirUp then
		return {
			row = -1,
			column = 0
		}
	elseif slot0 == slot0_0.DirRight then
		return {
			row = 0,
			column = 1
		}
	elseif slot0 == slot0_0.DirDown then
		return {
			row = 1,
			column = 0
		}
	elseif slot0 == slot0_0.DirLeft then
		return {
			row = 0,
			column = -1
		}
	else
		assert(false, "without this dir " .. slot0)
	end
end

slot0_0.DefaultMapOffset = Vector3(0, -1000, -1000)

slot0_0.InFOVRange = function(slot0, slot1, slot2, slot3, slot4)
	slot4 = slot4 or slot0_0.GetFOVRadius()

	return (slot0 - slot2) * (slot0 - slot2) + (slot1 - slot3) * (slot1 - slot3) <= slot4 * slot4
end

slot0_0.GetFOVRadius = function()
	return pg.gameset.world_move_initial_view.key_value
end

slot0_0.IsRookieMap = function(slot0_1)
	return _.any(pg.gameset.world_guide_map_list.description, function (slot0)
		return slot0_1 == slot0
	end)
end

slot0_0.GetRealmRookieId = function(slot0)
	assert(slot0 and slot0 > 0)

	return unpack(pg.gameset.world_default_entrance.description[slot0])
end

slot0_0.ParseConfigDir = function(slot0, slot1)
	if slot0 == -1 then
		return WorldConst.DirUp
	elseif slot0 == 1 then
		return WorldConst.DirDown
	elseif slot1 == -1 then
		return WorldConst.DirLeft
	elseif slot1 == 1 then
		return WorldConst.DirRight
	end

	assert(false)
end

slot0_0.Pos2FogRes = function(slot0, slot1)
	return "miwu0" .. slot0 % 3 * 3 + slot1 % 3 + 1
end

slot0_0.TerrainStreamRes = {
	"yangliu_shang",
	"yangliu_you",
	"yangliu_xia",
	"yangliu_zuo"
}
slot0_0.TerrainWindRes = {
	"longjuanfeng_shang",
	"longjuanfeng_you",
	"longjuanfeng_xia",
	"longjuanfeng_zuo"
}
slot0_0.TerrainPoisonRes = {
	"poison01",
	"poison02"
}

slot0_0.GetTerrainEffectRes = function(slot0, slot1, slot2)
	local slot3
	if slot0 == WorldMapCell.TerrainStream then
		slot3 = slot0_0.TerrainStreamRes[slot1]

		return "world/object/" .. slot3, slot3
	elseif slot0 == WorldMapCell.TerrainWind then
		slot3 = slot0_0.TerrainWindRes[slot1]

		return "world/object/" .. slot3, slot3
	elseif slot0 == WorldMapCell.TerrainIce then
		return "world/object/ice", "ice"
	elseif slot0 == WorldMapCell.TerrainPoison then
		slot3 = slot0_0.TerrainPoisonRes[slot2]

		return "world/object/" .. slot3, slot3
	end

	assert(false)
end

slot0_0.GetWindEffect = function()
	return "world/object/longjuanfeng", "longjuanfeng"
end

slot0_0.GetBuffEffect = function(slot0)
	return "ui/" .. slot0, slot0
end

slot0_0.PoisonEffect = "san_low"

slot0_0.ArrayEffectOrder = function(slot0, slot1)
	slot2 = {}

	table.insertto(slot2, slot0:GetComponentsInChildren(typeof(Renderer), true):ToTable())
	table.insertto(slot2, slot0:GetComponentsInChildren(typeof(Canvas), true):ToTable())

	for slot8, slot9 in ipairs(slot2) do
		slot9.sortingOrder = slot9.sortingOrder + slot1
	end
end

slot0_0.Flag16Max = 65535
slot0_0.LOEffectA = 1
slot0_0.LOQuad = 1000
slot0_0.LOEffectB = 1001
slot0_0.LOItem = 2000
slot0_0.LOEffectC = 2001
slot0_0.LOCell = 3000
slot0_0.LOFleet = 3001
slot0_0.LOTop = 4000
slot0_0.WindScale = {
	0.5,
	0.5,
	0.75,
	0.75,
	1
}

slot0_0.GetWindScale = function(slot0)
	local slot1
	slot1 = slot0 and slot0_0.WindScale[slot0]
	slot1 = slot1 or 1

	return Vector3(slot1, slot1, slot1)
end

slot0_0.BaseMoveDuration = 0.35

slot0_0.GetTerrainMoveStepDuration = function(slot0)
	slot0_0.MoveStepDuration = slot0_0.MoveStepDuration or {
		[WorldMapCell.TerrainNone] = slot0_0.BaseMoveDuration,
		[WorldMapCell.TerrainWind] = slot0_0.BaseMoveDuration / 2,
		[WorldMapCell.TerrainStream] = slot0_0.BaseMoveDuration / 2,
		[WorldMapCell.TerrainIce] = slot0_0.BaseMoveDuration / 2,
		[WorldMapCell.TerrainFog] = slot0_0.BaseMoveDuration,
		[WorldMapCell.TerrainFire] = slot0_0.BaseMoveDuration,
		[WorldMapCell.TerrainPoison] = slot0_0.BaseMoveDuration
	}

	return slot0_0.MoveStepDuration[slot0]
end

slot0_0.UIEaseDuration = 0.5
slot0_0.UIEaseFasterDuration = 0.3
slot0_0.ModelSpine = 1
slot0_0.ModelPrefab = 2
slot0_0.ResBoxPrefab = "boxprefab/"
slot0_0.ResChapterPrefab = "chapter/"
slot0_0.DirType1 = 1
slot0_0.DirType2 = 2
slot0_0.DirType4 = 4

slot0_0.CalcModelPosition = function(slot0, slot1)
	return Vector3((slot0.config.area_pos[1] - slot1.x / 2) / PIXEL_PER_UNIT, 0, (slot0.config.area_pos[2] - slot1.y / 2) / PIXEL_PER_UNIT)
end

slot0_0.BrokenBuffId = pg.gameset.world_death_buff.key_value
slot0_0.MoveLimitBuffId = pg.gameset.world_move_buff_desc.key_value
slot0_0.DamageBuffList = pg.gameset.world_buff_morale.description

slot0_0.ExtendPropertiesRatesFromBuffList = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		assert(slot6.class == WorldBuff)

		if slot6:IsValid() then
			for slot10, slot11 in ipairs(slot6.config.buff_attr) do
				assert(slot6.config.percent[slot10] == 1)

				slot0[slot11] = defaultValue(slot0[slot11], 1) * (10000 + slot6.config.buff_effect[slot10] * slot6:GetFloor()) / 10000
			end
		end
	end
end

slot0_0.AppendPropertiesFromBuffList = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		assert(slot7.class == WorldBuff)

		if slot7:IsValid() then
			for slot11, slot12 in ipairs(slot7.config.buff_attr) do
				if slot7.config.percent[slot11] == 1 then
					slot1[slot12] = defaultValue(slot1[slot12], 0) + slot7.config.buff_effect[slot11] * slot7:GetFloor()
				else
					slot0[slot12] = defaultValue(slot0[slot12], 0) + slot7.config.buff_effect[slot11] * slot7:GetFloor()
				end
			end
		end
	end

	for slot6, slot7 in pairs(slot1) do
		slot1[slot6] = 1 + slot7 / 10000
	end
end

slot0_0.TaskTypeSubmitItem = 2
slot0_0.TaskTypeArrivePort = 6
slot0_0.TaskTypeFleetExpansion = 7
slot0_0.TaskTypePressingMap = 12
slot0_0.FleetRedeploy = 1
slot0_0.FleetExpansion = 2
slot0_0.QuadBlinkDuration = 1
slot0_0.QuadSpriteWhite = "cell_white"
slot0_0.TransportDisplayNormal = 0
slot0_0.TransportDisplayGuideEnable = 1
slot0_0.TransportDisplayGuideDanger = 2
slot0_0.TransportDisplayGuideForbid = 3

slot0_0.CalcRelativeRectPos = function(slot0_1, slot1, slot2, slot3)
	local slot8, slot9, slot10, slot15, slot4_1, slot5_1, slot6_1, slot7_1
	slot4_1 = slot2.x + slot1.width / 2
	slot5_1 = slot2.x + slot2.width - slot1.width / 2
	slot6_1 = slot2.y + slot1.height / 2
	slot7_1 = slot2.y + slot2.height - slot1.height / 2

	slot8 = function(slot0)
		return slot4_1 <= slot0.x and slot0.x <= slot5_1 and slot6_1 <= slot0.y and slot0.y <= slot7_1
	end

	slot9 = 10
	slot10 = Quaternion.Euler(0, 0, slot9)

	for slot14 = slot3, 0, -50 do
		slot15 = Vector3(slot14, 0, 0)

		for slot19 = 360 / slot9, 1, -1 do
			slot15 = slot10 * slot15

			if slot8(slot0_1 + slot15) then
				return slot0_1 + slot15
			end
		end
	end

	return _.min({
		Vector2(slot4_1, slot6_1),
		Vector2(slot4_1, slot7_1),
		Vector2(slot5_1, slot7_1),
		Vector2(slot5_1, slot6_1)
	}, function (slot0)
		return Vector2.Distance(slot0, slot0_1)
	end)
end

slot0_0.GetMapIconState = function(slot0)
	if slot0 == 1 then
		return "normal"
	elseif slot0 == 2 then
		return "danger"
	elseif slot0 == 3 then
		return "danger"
	else
		assert(false, "config error:" .. slot0)
	end
end

slot0_0.HasDangerConfirm = function(slot0)
	if slot0 == 1 then
		return false
	elseif slot0 == 2 then
		return false
	elseif slot0 == 3 then
		return true
	else
		assert(false, "config error:" .. slot0)
	end
end

slot0_0.SystemCompass = 1
slot0_0.SystemMemo = 2
slot0_0.SystemInventory = 3
slot0_0.SystemWorldBoss = 4
slot0_0.SystemCollection = 5
slot0_0.SystemSubmarine = 6
slot0_0.SystemFleetDetail = 7
slot0_0.SystemWorldInfo = 8
slot0_0.SystemRedeploy = 9
slot0_0.SystemScanner = 10
slot0_0.SystemResource = 11
slot0_0.SystemOutMap = 12
slot0_0.SystemOrderRedeploy = slot0_0.SystemRedeploy
slot0_0.SystemOrderMaintenance = 13
slot0_0.SystemOrderFOV = 15
slot0_0.SystemOrderSubmarine = slot0_0.SystemSubmarine
slot0_0.SystemResetCountDown = 16
slot0_0.SystemResetExchange = 17
slot0_0.SystemResetShop = 18
slot0_0.SystemAutoFight_1 = 19
slot0_0.SystemAutoFight_2 = 20
slot0_0.SystemAutoSwitch = 21
slot0_0.SystemDailyTask = 22

slot0_0.BuildHelpTips = function(slot0)
	local slot1
	slot1 = i18n("world_stage_help")
	slot3 = 1

	for slot7, slot8 in ipairs(pg.gameset.world_stage_help.description) do
		if slot8[1] <= slot0 then
			table.insert(slot1, slot3, {
				icon = {
					path = "",
					atlas = slot8[2]
				}
			})

			slot3 = slot3 + 1
		end
	end

	return slot1
end

slot0_0.AnimRadar = "RadarEffectUI"

slot0_0.FindStageTemplates = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(pg.world_stage_template.all) do
		slot7 = pg.world_stage_template[slot6]

		if slot7.stage_key == slot0 then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.GetRookieBattleLoseStory = function()
	return pg.gameset.world_story_special_2.description[1]
end

slot0_0.FOVMapSight = 1
slot0_0.FOVEventEffect = 2
slot0_0.GuideEnemyEnd = false

slot0_0.IsWorldGuideEnemyId = function(slot0)
	if slot0_0.GuideEnemyEnd then
		return false
	end

	return table.contains(pg.gameset.world_guide_enemy_id.description, slot0)
end

slot0_0.WorldLevelCorrect = function(slot0, slot1)
	for slot5, slot6 in ipairs(pg.gameset.world_expedition_level.description) do
		for slot10, slot11 in ipairs(slot6[1]) do
			if slot1 == slot11 then
				slot0 = slot0 + slot6[2]
			end
		end
	end

	return math.max(slot0, 1)
end

slot0_0.GetAreaFocusPos = function(slot0)
	slot1 = pg.world_regions_data[slot0].regions_pos

	return Vector2(slot1[1], slot1[2])
end

slot0_0.GetTransportBlockEvent = function()
	if not slot0_0.blockEventDic then
		slot0_0.blockEventDic = {}

		for slot3, slot4 in ipairs(pg.gameset.world_movelimit_event.description) do
			slot0_0.blockEventDic[slot4] = true
		end
	end

	return slot0_0.blockEventDic
end

slot0_0.GetTransportStoryEvent = function()
	if not slot0_0.blockStoryDic then
		slot0_0.blockStoryDic = {}

		for slot3, slot4 in ipairs(pg.gameset.world_transfer_eventlist.description) do
			slot0_0.blockStoryDic[slot4] = true
		end
	end

	return slot0_0.blockStoryDic
end

slot0_0.IsWorldHelpNew = function(slot0, slot1)
	local slot2, slot8
	if slot1 then
		PlayerPrefs.SetInt("world_help_progress", slot0)
		PlayerPrefs.Save()

		return false
	else
		slot2 = PlayerPrefs.HasKey("world_help_progress") and PlayerPrefs.GetInt("world_help_progress")
		slot2 = slot2 or 0

		if slot0 > slot2 then
			for slot6, slot7 in ipairs(pg.world_help_data.all) do
				slot8 = pg.world_help_data[slot7]

				if slot8.stage <= slot0 then
					if slot2 < slot8.stage then
						return true
					else
						for slot12, slot13 in ipairs(slot8.stage_help) do
							if slot2 < slot13[1] and slot13[1] <= slot0 then
								return true
							end
						end
					end
				end
			end
		end

		return false
	end
end

slot0_0.ParsingBuffs = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each(slot0, function (slot0)
		local slot1
		slot1 = WorldBuff.New()

		slot1:Setup({
			id = slot0.id,
			floor = slot0.stack,
			round = slot0.round,
			step = slot0.step
		})

		slot1_1[slot1.id] = slot1
	end)

	return slot1_1
end

slot0_0.CompareBuffs = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = _.extend({}, slot0)
	slot3 = {}
	slot4 = _.extend({}, slot1)

	for slot8, slot9 in pairs(slot2) do
		if slot4[slot8] then
			slot3[slot8] = slot2[slot8]
			slot2[slot8] = nil
			slot4[slot8] = nil
		end
	end

	return {
		remove = slot2,
		continue = slot3,
		add = slot4
	}
end

slot0_0.FetchWorldShip = function(slot0)
	slot1 = nowWorld():GetShip(slot0)

	assert(slot1, "world ship not exist: " .. slot0)

	return slot1
end

slot0_0.FetchShipVO = function(slot0)
	slot2 = getProxy(BayProxy):getShipById(slot0)

	assert(slot2, "ship not exist: " .. slot0)

	return slot2
end

slot0_0.FetchRawShipVO = function(slot0)
	slot2 = getProxy(BayProxy):getRawData()[slot0]

	assert(slot2, "ship not exist: " .. slot0)

	return slot2
end

slot0_0.ReqWorldCheck = function(slot0)
	local slot1
	slot1 = {}

	if nowWorld().type == World.TypeBase then
		table.insert(slot1, function (slot0_2)
			local slot1
			slot1 = pg.ConnectionMgr.GetInstance()

			slot1:Send(33000, {
				type = 0
			}, 33001, function (slot0)
				local slot1
				slot1 = getProxy(WorldProxy)

				slot1:BuildWorld(World.TypeFull)
				slot1:NetFullUpdate(slot0)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot1, slot0)
end

slot0_0.ReqWorldForServer = function()
	slot0 = pg.ConnectionMgr.GetInstance()

	slot0:Send(33000, {
		type = 1
	}, 33001, function (slot0)
	end)
end

slot0_0.ObstacleConfig = {
	[0] = 2,
	3,
	7,
	0,
	6,
	1,
	4,
	5
}
slot0_0.ObstacleType = {
	"leave",
	"arrive",
	"pass"
}

slot0_0.GetObstacleKey = function(slot0)
	return bit.lshift(1, #slot0_0.ObstacleType - table.indexof(slot0_0.ObstacleType, slot0))
end

slot0_0.GetObstacleConfig = function(slot0, slot1)
	return bit.band(slot0_0.ObstacleConfig[slot0], slot0_0.GetObstacleKey(slot1)) > 0
end

slot0_0.RangeCheck = function(slot0, slot1, slot2)
	for slot6 = slot0.row - slot1, slot0.row + slot1 do
		for slot10 = slot0.column - slot1, slot0.column + slot1 do
			if slot0_0.InFOVRange(slot0.row, slot0.column, slot6, slot10, slot1) then
				slot2(slot6, slot10)
			end
		end
	end
end

slot0_0.CheckWorldStorySkip = function(slot0)
	return table.contains(pg.gameset.world_quickmode_skiplua.description, slot0) and getProxy(SettingsProxy):GetWorldFlag("story_tips") and pg.NewStoryMgr.GetInstance():IsPlayed(slot0)
end

slot0_0.GetNShopTimeStamp = function()
	local slot1, slot2, slot3
	if not slot0_0.nShopTimestamp then
		slot1, slot2, slot3 = unpack(getGameset("world_newshop_date")[2])
		slot0_0.nShopTimestamp = pg.TimeMgr.GetInstance():Table2ServerTime({
			day = slot3,
			month = slot2,
			year = slot1,
			sec = 0,
			min = 0,
			hour = 0
		})
	end

	return slot0_0.nShopTimestamp
end

return slot0_0
