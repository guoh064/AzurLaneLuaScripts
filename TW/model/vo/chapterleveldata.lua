local slot0_0, slot1_0, slot2_0
slot0_0 = import(".Chapter")

slot0_0.update = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot7, slot9, slot10, slot13, slot20, slot6_1, slot8_1
	assert(slot1.id == slot0_1.id, "章节ID不一致, 无法更新数据")

	slot0_1.active = true
	slot0_1.dueTime = slot1.time
	slot0_1.activeTime = slot1.start_time
	slot0_1.loopFlag = slot1.loop_flag
	slot0_1.modelCount = slot1.model_act_count
	slot0_1.roundIndex = slot1.round
	slot0_1.subAutoAttack = slot1.is_submarine_auto_attack
	slot0_1.barriers = 0
	slot0_1.pathFinder = OrientedPathFinding.New({}, ChapterConst.MaxRow, ChapterConst.MaxColumn)
	slot0_1.wallAssets = {}

	if slot0_1:getConfig("wall_prefab") and #slot0_1:getConfig("wall_prefab") > 0 then
		slot5 = "wall_prefab"

		for slot5, slot6_1 in ipairs(slot0_1:getConfig(slot5)) do
			slot0_1.wallAssets[slot6_1[1] .. "_" .. slot6_1[2]] = slot6_1
		end
	end

	slot0_1.winConditions = {}
	slot2 = slot0_1:getConfig("win_condition")

	assert(slot2, "Assure Chapter's WIN Conditions is not empty")

	for slot6_1, slot7 in pairs(slot2) do
		table.insert(slot0_1.winConditions, {
			type = slot7[1],
			param = slot7[2]
		})
	end

	slot0_1.loseConditions = {}
	slot3 = slot0_1:getConfig("lose_condition")

	assert(slot3, "Assure Chapter's LOSE Conditions is not empty")

	for slot7, slot8_1 in pairs(slot3) do
		table.insert(slot0_1.loseConditions, {
			type = slot8_1[1],
			param = slot8_1[2]
		})
	end

	slot0_1.theme = ChapterTheme.New(slot0_1:getConfig("theme"))
	slot5 = slot1.cell_flag_list
	slot6_1 = slot0_1:getConfig("float_items")
	slot7 = slot0_1:getConfig("grids")
	slot0_1.cells = {}
	slot0_1.cellAttachments = {}

	slot8_1 = function(slot0)
		local slot1, slot3
		slot1 = ChapterCell.Line2Name(slot0.pos.row, slot0.pos.column)

		if slot0.item_type == ChapterConst.AttachStory and slot0.item_data == ChapterConst.StoryTrigger then
			if slot0_1.cellAttachments[slot1] then
				warning("Multi Cell Attachemnts in one cell " .. slot0.pos.row .. " " .. slot0.pos.column)
			end

			slot0_1.cellAttachments[slot1] = ChapterCell.New(slot0)
			slot0 = {
				item_id = 0,
				item_data = 0,
				item_flag = 0,
				pos = {
					row = slot0.pos.row,
					column = slot0.pos.column
				},
				item_type = ChapterConst.AttachNone
			}
		end

		if not slot0_1.cells[slot1] or slot0_1.cells[slot1].attachment == ChapterConst.AttachNone then
			local slot2_2
			slot2_2 = ChapterCell.New(slot0)

			if slot2_2.attachment == ChapterConst.AttachOni_Target or slot2_2.attachment == ChapterConst.AttachOni then
				slot2_2.attachment = ChapterConst.AttachNone
			end

			slot3 = _.detect(slot6_1, function (slot0)
				return slot0[1] == slot2_2.row and slot0[2] == slot2_2.column
			end)

			if slot3 then
				slot2_2.item = slot3[3]
				slot2_2.itemOffset = Vector2(slot3[4], slot3[5])
			end

			slot0_1.cells[slot1] = slot2_2

			return slot2_2
		end
	end

	_.each(slot1.cell_list, function (slot0)
		slot8_1(slot0)
	end)
	_.each(slot7, function (slot0)
		local slot2
		slot2 = slot0_1.cells[ChapterCell.Line2Name(slot0[1], slot0[2])]
		slot2 = slot2 or slot8_1({
			pos = {
				row = slot0[1],
				column = slot0[2]
			},
			item_type = ChapterConst.AttachNone
		})

		slot2:SetWalkable(slot0[3])
	end)

	slot0_1.cellsCount = #underscore.values(slot0_1.cells)

	if slot0_1:IsFogStage() then
		slot0_1.fleetVisibleStore = {}
		slot0_1.cellsVisibleCount = 0

		for slot12, slot13 in pairs(slot0_1.cells) do
			slot13:InitVisible()
		end
	end

	slot9 = Vector2(ChapterConst.MaxRow, ChapterConst.MaxColumn)
	slot0_1.indexMax = Vector2(-ChapterConst.MaxRow, -ChapterConst.MaxColumn)
	slot0_1.indexMin = slot9
	slot10 = slot7

	_.each(slot10, function (slot0)
		slot0_1.indexMin.x = math.min(slot0_1.indexMin.x, slot0[1])
		slot0_1.indexMin.y = math.min(slot0_1.indexMin.y, slot0[2])
		slot0_1.indexMax.x = math.max(slot0_1.indexMax.x, slot0[1])
		slot0_1.indexMax.y = math.max(slot0_1.indexMax.y, slot0[2])
	end)
	_.each(slot5 or {}, function (slot0)
		local slot1, slot2
		slot1 = ChapterCell.Line2Name(slot0.pos.row, slot0.pos.column)
		slot2 = slot0_1.cells[slot1]

		assert(slot2, "Attach cellFlaglist On NIL Cell " .. slot1)

		if slot2 then
			slot2:updateFlagList(slot0)
		end
	end)

	slot0_1.buff_list = {}

	if slot1.buff_list then
		for slot12, slot13 in ipairs(slot1.buff_list) do
			slot0_1.buff_list[slot12] = slot13
		end
	end

	slot0_1.operationBuffList = {}

	for slot12, slot13 in ipairs(slot1.operation_buff) do
		slot0_1.operationBuffList[#slot0_1.operationBuffList + 1] = slot13
	end

	slot9 = slot0_1:getNpcShipByType()
	slot0_1.fleets = {}
	slot13 = slot1.support_group_list

	for slot13, slot14 in pairs({
		[FleetType.Normal] = slot1.main_group_list,
		[FleetType.Submarine] = slot1.submarine_group_list,
		[FleetType.Support] = slot13
	}) do
		for slot18, slot19 in ipairs(slot14) do
			slot20 = ChapterFleet.New(setmetatable({
				fleetType = slot13
			}, {
				__index = slot19
			}), slot9)

			slot20:setup(slot0_1)
			table.insert(slot0_1.fleets, slot20)
		end
	end

	table.sort(slot0_1.fleets, CompareFuncs({
		function (slot0)
			return slot0.id
		end
	}))

	if slot1.escort_list then
		for slot13, slot14 in ipairs(slot1.escort_list) do
			slot0_1.fleets[#slot0_1.fleets + 1] = ChapterTransportFleet.New(slot14, #slot0_1.fleets + 1)
		end
	end

	slot0_1.findex = 0
	slot0_1.findex = slot0_1:getNextValidIndex()

	if slot0_1.findex == 0 then
		slot0_1.findex = 1
	end

	slot0_1.champions = {}

	if slot1.ai_list then
		for slot13, slot14 in ipairs(slot1.ai_list) do
			if slot14.item_flag ~= 1 then
				slot0_1:mergeChampion(ChapterChampionPackage.New(slot14), true)
			end
		end
	end

	slot0_1.airDominanceStatus = nil
	slot0_1.extraFlagList = {}

	for slot13, slot14 in ipairs(slot1.extra_flag_list) do
		table.insert(slot0_1.extraFlagList, slot14)
	end

	slot0_1.defeatEnemies = slot1.kill_count or 0
	slot0_1.BaseHP = slot1.chapter_hp or 0
	slot0_1.orignalShipCount = slot1.init_ship_count or 0
	slot0_1.combo = slot1.continuous_kill_count or 0
	slot0_1.scoreHistory = {}

	for slot13 = ys.Battle.BattleConst.BattleScore.D, ys.Battle.BattleConst.BattleScore.S do
		slot0_1.scoreHistory[slot13] = 0
	end

	if slot1.battle_statistics then
		for slot13, slot14 in ipairs(slot1.battle_statistics) do
			slot0_1.scoreHistory[slot14.id] = slot14.count
		end
	end

	slot10 = {}

	if slot1.chapter_strategy_list then
		for slot14, slot15 in ipairs(slot1.chapter_strategy_list) do
			slot10[slot15.id] = slot15.count
		end
	end

	slot0_1.strategies = slot10
	slot0_1.duties = {}

	if #slot1.fleet_duties > 0 then
		_.each(slot1.fleet_duties, function (slot0)
			slot0_1.duties[slot0.key] = slot0.value
		end)
	end

	slot0_1.moveStep = slot1.move_step_count or 0
	slot0_1.activateAmbush = not slot0_1:isLoop() and slot0_1:GetWillActiveAmbush()
end

slot0_0.retreat = function(slot0, slot1, slot2, slot3)
	if slot1 then
		slot0.todayDefeatCount = slot0.todayDefeatCount + 1

		slot0:updateTodayDefeatCount()

		if slot2 == 1 and slot3 and slot3 > 0 then
			getProxy(ChapterAutoProxy):UpdateRecord(ChapterAutoProxy.TYPE.SLG, slot0.id, slot3)
		end
	end
end

slot0_0.CleanLevelData = function(slot0)
	slot0.active = false
	slot0.loopFlag = 0
	slot0.activeTime = nil
	slot0.dueTime = nil
	slot0.cells = nil
	slot0.fleets = nil
	slot0.findex = nil
	slot0.champions = nil
	slot0.cellAttachments = nil
	slot0.round = nil
	slot0.airDominanceStatus = nil
	slot0.loseConditions = nil
	slot0.winConditions = nil
	slot0.theme = nil
	slot0.buff_list = nil
	slot0.operationBuffList = nil
	slot0.modelCount = nil
	slot0.roundIndex = nil
	slot0.subAutoAttack = nil
	slot0.barriers = nil
	slot0.pathFinder = nil
	slot0.wallAssets = nil
	slot0.strategies = nil
	slot0.duties = nil
	slot0.indexMax = nil
	slot0.indexMin = nil
	slot0.extraFlagList = nil
	slot0.defeatEnemies = nil
	slot0.BaseHP = nil
	slot0.orignalShipCount = nil
	slot0.combo = nil
	slot0.scoreHistory = nil
end

slot0_0.__index = function(slot0, slot1)
	local slot2
	if slot1 == "fleet" then
		slot2 = rawget(slot0, "fleets")

		if not slot2 then
			return nil
		end

		return slot2[rawget(slot0, "findex")]
	end

	return rawget(slot0, slot1) or slot0_0[slot1]
end

slot0_0.GetActiveFleet = function(slot0)
	if not slot0.fleets then
		return nil
	end

	return slot0.fleets[slot0.findex]
end

slot0_0.getFleetById = function(slot0, slot1_1)
	return _.detect(slot0.fleets, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.getChapterSupportFleet = function(slot0)
	return table.Find(slot0.fleets, function (slot0, slot1)
		return slot1:getFleetType() == FleetType.Support
	end)
end

slot0_0.getFleetByShipVO = function(slot0, slot1)
	slot2 = slot1.id
	slot3 = nil

	for slot7, slot8 in ipairs(slot0.fleets) do
		if slot8:getShip(slot2) then
			slot3 = slot8

			break
		end
	end

	return slot3
end

slot0_0.getRound = function(slot0)
	return slot0.roundIndex % 2
end

slot0_0.getRoundNum = function(slot0)
	return math.floor(slot0.roundIndex / 2)
end

slot0_0.IncreaseRound = function(slot0)
	slot0.roundIndex = slot0.roundIndex + 1
end

slot0_0.existMoveLimit = function(slot0)
	return slot0:getConfig("is_limit_move") == 1 or slot0:existOni() or slot0:isPlayingWithBombEnemy()
end

slot0_0.getChapterCell = function(slot0, slot1, slot2)
	return Clone(slot0.cells[ChapterCell.Line2Name(slot1, slot2)])
end

slot0_0.GetRawChapterCell = function(slot0, slot1, slot2)
	return slot0.cells[ChapterCell.Line2Name(slot1, slot2)]
end

slot0_0.FilterCell = function(slot0, slot1)
	return table.Checkout(slot0.cells, slot1)
end

slot0_0.findChapterCell = function(slot0, slot1, slot2)
	for slot6, slot7 in pairs(slot0.cells) do
		if slot7.attachment == slot1 and (not slot2 or slot7.attachmentId == slot2) then
			return slot7
		end
	end

	return nil
end

slot0_0.findChapterCells = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in pairs(slot0.cells) do
		if slot8.attachment == slot1 and (not slot2 or slot8.attachmentId == slot2) then
			table.insert(slot3, slot8)
		end
	end

	return slot3
end

slot0_0.GetBossCell = function(slot0)
	return table.Find(slot0.cells, function (slot0, slot1)
		return ChapterConst.IsBossCell(slot1)
	end)
end

slot0_0.mergeChapterCell = function(slot0, slot1, slot2)
	local slot4, slot6
	slot4 = slot0.cells[ChapterCell.Line2Name(slot1.row, slot1.column)]
	slot5 = slot4 == nil or slot4.attachment ~= slot1.attachment or slot4.attachmentId ~= slot1.attachmentId

	if slot4 then
		slot4.attachment = slot1.attachment
		slot4.attachmentId = slot1.attachmentId
		slot4.flag = slot1.flag
		slot4.data = slot1.data
		slot1 = slot4
	end

	if not slot2 and slot5 and ChapterConst.NeedMarkAsLurk(slot1) then
		slot1.trait = ChapterConst.TraitLurk
	end

	if ChapterConst.IsBossCell(slot1) then
		slot6 = slot0:getChampionIndex(slot1.row, slot1.column)

		if slot6 then
			table.remove(slot0.champions, slot6)
		end
	end

	slot0:updateChapterCell(slot1)
end

slot0_0.updateChapterCell = function(slot0, slot1)
	slot0.cells[ChapterCell.Line2Name(slot1.row, slot1.column)] = Clone(slot1)
end

slot0_0.clearChapterCell = function(slot0, slot1, slot2)
	slot4 = slot0.cells[ChapterCell.Line2Name(slot1, slot2)]
	slot4.attachment = ChapterConst.AttachNone
	slot4.attachmentId = 0
	slot4.flag = ChapterConst.CellFlagActive
	slot4.data = 0
	slot4.trait = ChapterConst.TraitNone
end

slot0_0.GetChapterCellAttachemnts = function(slot0)
	return slot0.cellAttachments
end

slot0_0.GetRawChapterAttachemnt = function(slot0, slot1, slot2)
	return slot0.cellAttachments[ChapterCell.Line2Name(slot1, slot2)]
end

slot0_0.getShips = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each(slot0.fleets, function (slot0)
		_.each(slot0:getShips(true), function (slot0)
			table.insert(slot1_1, Clone(slot0))
		end)
	end)

	return slot1_1
end

slot0_0.getNextValidIndex = function(slot0)
	for slot4 = slot0.findex + 1, #slot0.fleets do
		if slot0.fleets[slot4]:getFleetType() == FleetType.Normal and slot0.fleets[slot4]:isValid() then
			return slot4
		end
	end

	for slot4 = 1, slot0.findex - 1 do
		if slot0.fleets[slot4]:getFleetType() == FleetType.Normal and slot0.fleets[slot4]:isValid() then
			return slot4
		end
	end

	return 0
end

slot0_0.getAmbushRate = function(slot0, slot1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = slot0:getConfig("investigation_ratio")
	slot5 = slot4 / (slot4 + slot1:getInvestSums()) / 4
	slot6 = _.detect(slot0:getConfig("ambush_ratio_extra"), function (slot0)
		return slot0[1] == slot2_1.row and slot0[2] == slot2_1.column
	end)
	slot7 = _.detect(slot0:getConfig("ambush_ratio_extra"), function (slot0)
		return #slot0 == 1
	end)
	slot6 = slot6 and slot6[3] / 10000 or 0
	slot8 = slot7 and slot7[1] / 10000
	slot6 = slot6 + (slot8 or 0)
	slot8 = 0.05 + slot5 * math.max(slot1.step - 1, 0) + slot6

	if slot6 == 0 then
		slot8 = slot8 - slot1:getEquipAmbushRateReduce()
	end

	return math.clamp(slot8, 0, 1)
end

slot0_0.getAmbushDodge = function(slot0, slot1)
	local slot3, slot5, slot6, slot2_1
	slot2_1 = slot1.line
	slot3 = slot1:getDodgeSums()
	slot5 = slot3 / (slot3 + slot0:getConfig("avoid_ratio"))
	slot6 = _.detect(slot0:getConfig("ambush_ratio_extra"), function (slot0)
		return slot0[1] == slot2_1.row and slot0[2] == slot2_1.column
	end)

	if (slot6 and slot6[3] / 10000 or 0) == 0 then
		slot5 = slot5 + slot1:getEquipDodgeRateUp()
	end

	return math.clamp(slot5, 0, 1)
end

slot0_0.inWartime = function(slot0)
	return slot0.dueTime and pg.TimeMgr.GetInstance():GetServerTime() < slot0.dueTime
end

slot0_0.inActTime = function(slot0)
	local slot1, slot2, slot3
	slot2 = slot0
	slot1 = slot0.GetBindActID(slot2)

	if slot1 == 0 then
		slot2 = true

		return slot2
	end

	if slot1 then
		slot2 = getProxy(ActivityProxy)
		slot3 = slot2
		slot2 = slot2.getActivityById(slot3, slot1)
	end

	return slot2 and not slot2:isEnd()
end

slot0_0.getRemainTime = function(slot0)
	return slot0.dueTime and math.max(slot0.dueTime - pg.TimeMgr.GetInstance():GetServerTime() - 1, 0) or 0
end

slot0_0.getStartTime = function(slot0)
	return math.max(slot0.dueTime - slot0:getConfig("time"), 0)
end

slot0_0.GetWillActiveAmbush = function(slot0)
	local slot1_1
	if not slot0:existAmbush() then
		return false
	end

	slot1_1 = slot0:getConfig("avoid_require")

	return not _.any(slot0.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Normal and slot1_1 <= slot0:getInvestSums(true)
	end)
end

slot0_0.findPath = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot16
	slot4 = {}

	for slot8 = 0, ChapterConst.MaxRow - 1 do
		slot4[slot8] = slot4[slot8] or {}

		for slot12 = 0, ChapterConst.MaxColumn - 1 do
			slot4[slot8][slot12] = slot4[slot8][slot12] or {}
			slot13 = PathFinding.PrioForbidden
			slot14 = ChapterConst.ForbiddenAll
			slot16 = slot0.cells[ChapterCell.Line2Name(slot8, slot12)]

			if slot16 and slot16:IsWalkable() then
				slot13 = PathFinding.PrioNormal

				if slot0:considerAsObstacle(slot1, slot16.row, slot16.column) then
					slot13 = PathFinding.PrioObstacle
				end

				slot14 = (slot1 ~= ChapterConst.SubjectPlayer or slot16.forbiddenDirections) and ChapterConst.ForbiddenNone
			end

			slot4[slot8][slot12].forbiddens = slot14
			slot4[slot8][slot12].priority = slot13
		end
	end

	if slot1 == ChapterConst.SubjectPlayer then
		for slot9, slot10 in ipairs(slot0:getCoastalGunArea()) do
			slot4[slot10.row][slot10.column].priority = math.max(slot4[slot10.row][slot10.column].priority, PathFinding.PrioObstacle)
		end
	end

	slot5 = slot4[slot3.row]
	slot5 = slot5 and slot4[slot3.row][slot3.column]

	if slot5 then
		slot5.priority = slot0:considerAsStayPoint(slot1, slot3.row, slot3.column) and PathFinding.PrioNormal or PathFinding.PrioObstacle
	end

	slot0.pathFinder.cells = slot4

	return slot0.pathFinder:Find(slot2, slot3)
end

slot0_0.FindBossPath = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot17, slot18
	slot3 = ChapterConst.SubjectPlayer
	slot4 = {}

	for slot8 = 0, ChapterConst.MaxRow - 1 do
		slot4[slot8] = slot4[slot8] or {}

		for slot12 = 0, ChapterConst.MaxColumn - 1 do
			slot4[slot8][slot12] = slot4[slot8][slot12] or {}
			slot13 = PathFinding.PrioForbidden
			slot14 = ChapterConst.ForbiddenAll
			slot15 = nil
			slot17 = slot0.cells[ChapterCell.Line2Name(slot8, slot12)]

			if slot17 and slot17:IsWalkable() then
				slot13 = PathFinding.PrioNormal

				if slot0:considerAsObstacle(slot3, slot17.row, slot17.column) then
					slot13 = PathFinding.PrioObstacle
				end

				slot18 = slot0:GetEnemy(slot17.row, slot17.column)

				if slot18 then
					slot13 = PathFinding.PrioNormal
					slot15 = not ChapterConst.IsBossCell(slot18)
				end

				slot14 = slot17.forbiddenDirections
			end

			slot4[slot8][slot12].forbiddens = slot14
			slot4[slot8][slot12].priority = slot13
			slot4[slot8][slot12].isEnemy = slot15
		end
	end

	for slot9, slot10 in ipairs(slot0:getCoastalGunArea()) do
		slot4[slot10.row][slot10.column].priority = math.max(slot4[slot10.row][slot10.column].priority, PathFinding.PrioObstacle)
	end

	slot6 = slot4[slot2.row]
	slot6 = slot6 and slot4[slot2.row][slot2.column]

	if slot6 then
		slot6.priority = slot0:considerAsStayPoint(slot3, slot2.row, slot2.column) and PathFinding.PrioNormal or PathFinding.PrioObstacle
	end

	return OrientedWeightPathFinding.StaticFind(slot4, ChapterConst.MaxRow, ChapterConst.MaxColumn, slot1, slot2)
end

slot0_0.getWaveCount = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = 0

	for slot5, slot6_1 in pairs(slot0.cells) do
		if slot6_1.attachment == ChapterConst.AttachEnemy and underscore.detect(slot0:getConfig("grids"), function (slot0)
			if slot0[1] == slot6_1.row and slot0[2] == slot6_1.column and (slot0[4] == ChapterConst.AttachElite or slot0[4] == ChapterConst.AttachEnemy) then
				return true
			end

			return false
		end) then
			slot1 = slot1 + 1
		end
	end

	slot2 = 0
	slot3 = pg.chapter_group_refresh[slot0.id]

	if slot3 then
		slot4 = 1

		while true do
			slot5 = false

			for slot9, slot10 in ipairs(slot3.enemy_refresh) do
				slot2 = slot2 + (slot10[slot4] or 0)
				slot5 = slot5 or tobool(slot10[slot4])
			end

			if slot1 <= slot2 then
				return slot4
			end

			slot4 = slot4 + 1

			if not slot5 then
				break
			end
		end
	else
		slot5 = slot0:getConfig("elite_refresh")

		for slot9, slot10 in pairs(slot0:getConfig("enemy_refresh")) do
			slot2 = slot2 + slot10

			if slot9 <= #slot5 then
				slot2 = slot2 + slot5[slot9]
			end

			if slot1 <= slot2 then
				return slot9
			end
		end
	end

	return 1
end

slot0_0.IsFinalBossRefreshed = function(slot0)
	return tobool(slot0:findChapterCell(ChapterConst.AttachBoss))
end

slot0_0.getFleetAmmo = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getShipAmmo()
	slot3 = slot1:getFleetType()

	if slot3 == FleetType.Normal then
		slot2 = slot2 + slot0:getConfig("ammo_total")
	elseif slot3 == FleetType.Submarine then
		slot2 = slot2 + slot0:getConfig("ammo_submarine")
	else
		assert(false, "invalide operation.")
	end

	return slot2, slot1.restAmmo
end

slot0_0.GetInteractableStrategies = function(slot0)
	local slot1, slot3, slot4, slot5
	slot1 = _.filter(slot0.fleet:getStrategies(), function (slot0)
		local slot1, slot2
		slot2 = slot0.id
		slot1 = pg.strategy_data_template[slot2]

		return slot1 and slot1.type ~= ChapterConst.StgTypeBindFleetPassive
	end)

	table.insert(slot1, 1, {
		id = slot0.fleet:getFormationStg()
	})

	slot3 = slot0.fleet:getOwnedSpecialForms()

	if #slot3 > 0 then
		slot4 = slot0.fleet:getStoredSpecialFormStg()
		slot5 = nil

		table.insert(slot1, {
			isSpecialFormSlot = true,
			id = slot4 ~= 0 and slot0.fleet:ownsSpecialFormTrigger(slot4) and slot4 or slot0.fleet:getUsableSpecialForms()[1] or slot3[1]
		})
	end

	if slot0:GetSubmarineFleet() then
		table.insert(slot1, 3, {
			id = ChapterConst.StrategyHuntingRange
		})
		table.insert(slot1, 4, {
			id = ChapterConst.StrategySubAutoAttack
		})
		table.insert(slot1, 5, {
			id = ChapterConst.StrategySubTeleport
		})
	end

	slot5 = slot0:getChapterSupportFleet()

	if slot5 then
		table.insertto(slot1, _.filter(slot5:getStrategies(), function (slot0)
			local slot1, slot2
			slot2 = slot0.id
			slot1 = pg.strategy_data_template[slot2]

			return slot1 and slot1.type == ChapterConst.StgTypeBindSupportConsume
		end))
	end

	if #slot0.strategies > 0 then
		for slot9, slot10 in pairs(slot0.strategies) do
			table.insert(slot1, {
				id = slot9,
				count = slot10
			})
		end
	end

	return slot1
end

slot0_0.getFleetStates = function(slot0_1, slot1)
	local slot3, slot4, slot6, slot8, slot9, slot10, slot11, slot13, slot2_1, slot12_1
	slot2_1 = {}
	slot3, slot4 = slot0_1:getFleetAmmo(slot1)

	if ChapterConst.AmmoRich <= slot4 then
		table.insert(slot2_1, ChapterConst.StrategyAmmoRich)
	elseif slot4 <= ChapterConst.AmmoPoor then
		table.insert(slot2_1, ChapterConst.StrategyAmmoPoor)
	end

	slot10 = function(slot0)
		return slot0.id
	end

	table.insertto(slot2_1, underscore.map(underscore.filter(slot1:getStrategies(), function (slot0)
		local slot1, slot2
		slot2 = slot0.id
		slot1 = pg.strategy_data_template[slot2]

		return slot1 and slot1.type == ChapterConst.StgTypeBindFleetPassive and slot0.count > 0
	end), slot10))

	slot6 = slot1:getActiveFormationStg()

	for slot10, slot11 in ipairs(slot1.stgIds) do
		slot12_1 = pg.strategy_data_template[slot11]

		if slot12_1 and slot12_1.type == ChapterConst.StgTypeForm then
			table.insert(slot2_1, slot6)
		else
			table.insert(slot2_1, slot11)
		end
	end

	for slot11, slot12_1 in ipairs(slot0_1:getConfig("chapter_strategy")) do
		table.insert(slot2_1, slot12_1)
	end

	if slot0_1:IsFogStage() then
		table.insert(slot2_1, slot0_1:GetFogStageStrategy())
	end

	if OPEN_AIR_DOMINANCE and slot0_1:getConfig("air_dominance") > 0 then
		table.insert(slot2_1, slot0_1:getAirDominanceStg())
	end

	for slot11, slot12_1 in ipairs(slot0_1:getExtraFlags()) do
		table.insert(slot2_1, ChapterConst.Status2Stg[slot12_1])
	end

	slot8 = slot0_1:getOperationBuffDescStg()

	if slot8 then
		table.insert(slot2_1, slot8)
	end

	underscore.each(slot0_1.buff_list, function (slot0)
		if ChapterConst.Buff2Stg[slot0] then
			table.insert(slot2_1, ChapterConst.Buff2Stg[slot0])
		end
	end)

	slot9 = getProxy(ActivityProxy):getActivityById(ActivityConst.YUMIA_EXPEDITION_BUFF_ACT_ID)

	if slot9 and not slot9:isEnd() then
		slot10, slot11 = unpack(getGameset("yumia_buff_mapping")[2])
		slot12_1 = {}

		for slot16 = 1, #slot10 do
			slot12_1[slot10[slot16]] = slot11[slot16]
		end

		slot13 = underscore.filter(slot9:GetBuffList(), function (slot0)
			return slot0:isActivate() and slot0:checkChaper(slot0_1.id)
		end)

		table.sort(slot13, CompareFuncs({
			function (slot0)
				return slot0.id
			end
		}))
		underscore.each(slot13, function (slot0)
			if slot12_1[slot0.id] then
				table.insert(slot2_1, slot12_1[slot0.id])
			end
		end)
	end

	return slot2_1
end

slot0_0.GetShowingStrategies = function(slot0)
	return _.filter(slot0:getFleetStates(slot0.fleet), function (slot0)
		local slot1
		slot1 = pg.strategy_data_template[slot0]

		return slot1 and slot1.icon ~= ""
	end)
end

slot0_0.getAirDominanceStg = function(slot0)
	slot1, slot2 = slot0:getAirDominanceValue()

	return ChapterConst.AirDominance[slot2].StgId
end

slot0_0.getAirDominanceValue = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = 0

	for slot6, slot7 in pairs(slot0.fleets) do
		if slot7:isValid() and (slot7:getFleetType() == FleetType.Normal or slot7:getFleetType() == FleetType.Submarine) then
			slot1 = slot1 + slot7:getFleetAirDominanceValue()
			slot2 = slot2 + slot7:getAntiAircraftSums()
		end
	end

	return slot1, calcAirDominanceStatus(slot1, slot0:getConfig("air_dominance"), slot2), slot0.airDominanceStatus
end

slot0_0.setAirDominanceStatus = function(slot0, slot1)
	slot0.airDominanceStatus = slot1
end

slot0_0.updateExtraFlags = function(slot0, slot1, slot2)
	slot3 = false

	for slot7, slot8 in ipairs(slot2) do
		for slot12, slot13 in ipairs(slot0.extraFlagList) do
			if slot13 == slot8 then
				table.remove(slot0.extraFlagList, slot12)

				slot3 = true

				break
			end
		end
	end

	for slot7, slot8 in ipairs(slot1) do
		if not table.contains(slot0.extraFlagList, slot8) then
			table.insert(slot0.extraFlagList, 1, slot8)

			slot3 = true
		end
	end

	return slot3
end

slot0_0.getExtraFlags = function(slot0)
	return slot0.extraFlagList
end

slot0_0.UpdateBuffList = function(slot0, slot1)
	if not slot1 then
		return
	end

	for slot5, slot6 in ipairs(slot1) do
		if not _.include(slot0.buff_list, slot6) then
			table.insert(slot0.buff_list, slot6)
		end
	end
end

slot0_0.getFleetBattleBuffs = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = table.shallowCopy(slot0_1.buff_list)

	_.each(slot0_1:getFleetStates(slot1_1), function (slot0)
		local slot1, slot2, slot3
		slot1 = pg.strategy_data_template[slot0]
		slot2 = slot1.buff_id

		if slot2 == 0 then
			return
		end

		if slot1.buff_type == ChapterConst.StrategyBuffTypeOnlyBoss then
			slot3 = slot0_1:GetEnemy(slot1_1.line.row, slot1_1.line.column)

			if slot3 and not ChapterConst.IsBossCell(slot3) then
				return
			end
		end

		table.insert(slot2_1, slot2)
	end)
	table.insertto(slot2_1, slot0_1:GetCellEventByKey("attach_buff", slot1_1.line.row, slot1_1.line.column) or {})
	_.each(slot0_1:GetWeather(), function (slot0)
		local slot1
		slot1 = pg.weather_data_template[slot0].effect_args

		if type(slot1) == "table" and slot1.buff and slot1.buff > 0 then
			table.insert(slot2_1, slot1.buff)
		end
	end)

	return slot2_1, slot0_1:buildBattleBuffList(slot1_1)
end

slot0_0.GetStageFlags = function(slot0)
	return slot0:GetCellEventByKey("stage_flags", slot0.fleet.line.row, slot0.fleet.line.column) or {}
end

slot0_0.GetCellEventByKey = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = slot0.cells[ChapterCell.Line2Name(slot2 or slot0.fleet.line.row, slot3 or slot0.fleet.line.column)]

	if not slot5 then
		return
	end

	return slot0_0.GetEventTemplateByKey(slot1, slot5.attachmentId)
end

slot0_0.GetEventTemplateByKey = function(slot0, slot1)
	local slot2, slot3
	slot2 = pg.map_event_template[slot1]

	if not slot2 then
		return
	end

	slot3 = nil

	for slot7, slot8 in ipairs(slot2.effect) do
		if slot8[1] == slot0 then
			for slot12 = 2, #slot8 do
				table.insert(slot3 or {}, slot8[slot12])
			end
		end
	end

	return slot3
end

slot0_0.buildBattleBuffList = function(slot0, slot1)
	local slot2, slot5, slot12, slot17, slot18
	slot2 = {}
	slot3, slot4 = slot0:triggerSkill(slot1, FleetSkill.TypeBattleBuff)

	if slot3 and #slot3 > 0 then
		slot5 = {}

		for slot9, slot10 in ipairs(slot3) do
			slot12 = slot1:findCommanderBySkillId(slot4[slot9].id)
			slot5[slot12] = slot5[slot12] or {}

			table.insert(slot5[slot12], slot10)
		end

		for slot9, slot10 in pairs(slot5) do
			table.insert(slot2, {
				slot9,
				slot10
			})
		end
	end

	for slot9, slot10 in pairs(slot1:getCommanders()) do
		for slot15, slot16 in ipairs(slot10:getTalents()) do
			slot17 = slot16:getBuffsAddition()

			if #slot17 > 0 then
				slot18 = nil

				for slot22, slot23 in ipairs(slot2) do
					if slot23[1] == slot10 then
						slot18 = slot23[2]

						break
					end
				end

				if not slot18 then
					slot18 = {}

					table.insert(slot2, {
						slot10,
						slot18
					})
				end

				for slot22, slot23 in ipairs(slot17) do
					table.insert(slot18, slot23)
				end
			end
		end
	end

	return slot2
end

slot0_0.updateShipHp = function(slot0, slot1, slot2)
	slot0.fleet:updateShipHp(slot1, slot2)
end

slot0_0.updateFleetShipHp = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot0.fleets) do
		slot7:updateShipHp(slot1, slot2)

		if slot7.id ~= slot0.fleet.id then
			slot7:clearShipHpChange()
		end
	end
end

slot0_0.DealDMG2Fleets = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.fleets) do
		slot6:DealDMG2Ships(slot1)
	end
end

slot0_0.getDragExtend = function(slot0)
	local slot2, slot3, slot4, slot5
	slot1 = slot0.theme
	slot2 = 99999999
	slot3 = 99999999
	slot4 = 0
	slot5 = 0

	for slot9, slot10 in pairs(slot0.cells) do
		if slot10.row < slot2 then
			slot2 = slot10.row
		end

		if slot4 < slot10.row then
			slot4 = slot10.row
		end

		if slot10.column < slot3 then
			slot3 = slot10.column
		end

		if slot5 < slot10.column then
			slot5 = slot10.column
		end
	end

	slot6 = (slot5 + slot3) * 0.5
	slot7 = (slot4 + slot2) * 0.5
	slot8 = slot1.cellSize + slot1.cellSpace

	return math.max((slot6 - slot3 + 1) * slot8.x, 0), math.max((slot5 - slot6 + 1) * slot8.x, 0), math.max((slot7 - slot2 + 1) * slot8.y, 0), math.max((slot4 - slot7 + 1) * slot8.y, 0)
end

slot0_0.getPoisonArea = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = slot0.theme.cellSize + slot0.theme.cellSpace

	for slot7, slot8 in pairs(slot0.cells) do
		if slot8:checkHadFlag(ChapterConst.FlagPoison) then
			slot9 = math.floor((slot8.column - slot0.indexMin.y) * slot3.x * slot1)
			slot11 = math.floor((slot8.row - slot0.indexMin.x) * slot3.y * slot1)
			slot2[slot7] = {
				x = slot9,
				y = slot11,
				w = math.ceil((slot8.column - slot0.indexMin.y + 1) * slot3.x * slot1) - slot9,
				h = math.ceil((slot8.row - slot0.indexMin.x + 1) * slot3.y * slot1) - slot11
			}
		end
	end

	return slot2
end

slot0_0.selectFleets = function(slot0, slot1)
	local slot2, slot4, slot5, slot6, slot8, slot12, slot3_1
	slot2 = Clone(slot1)
	slot2 = slot2 or {}
	slot3_1 = getProxy(FleetProxy):GetRegularFleets()

	for slot7 = #slot2, 1, -1 do
		slot8 = slot3_1[slot2[slot7]]

		if not slot8 or not slot8:isUnlock() or slot8:isLegalToFight() ~= true then
			table.remove(slot2, slot7)
		end
	end

	slot4 = {
		[FleetType.Normal] = _.filter(slot2, function (slot0)
			return slot3_1[slot0]:getFleetType() == FleetType.Normal
		end),
		[FleetType.Submarine] = _.filter(slot2, function (slot0)
			return slot3_1[slot0]:getFleetType() == FleetType.Submarine
		end)
	}
	slot5 = slot0:getConfig("group_num")
	slot6 = slot0:getConfig("submarine_num")

	for slot10 = #slot4[FleetType.Normal], slot5 + 1, -1 do
		table.remove(slot4[FleetType.Normal], slot10)
	end

	for slot10 = #slot4[FleetType.Submarine], slot6 + 1, -1 do
		table.remove(slot4[FleetType.Submarine], slot10)
	end

	for slot10, slot11 in pairs(slot4) do
		if #slot11 == 0 then
			slot12 = 0

			if slot10 == FleetType.Normal then
				slot12 = slot5
			elseif slot10 == FleetType.Submarine then
				slot12 = slot6
			end

			for slot16, slot17 in pairs(slot3_1) do
				if slot12 <= #slot11 then
					break
				end

				if slot17 and slot17:getFleetType() == slot10 and slot17:isUnlock() and slot17:isLegalToFight() == true then
					table.insert(slot11, slot16)
				end
			end
		end
	end

	slot2 = {}

	for slot10, slot11 in ipairs(slot4) do
		for slot15, slot16 in ipairs(slot11) do
			table.insert(slot2, slot16)
		end
	end

	return slot2
end

slot0_0.GetDefaultFleetIndex = function(slot0)
	return slot0:selectFleets(getProxy(ChapterProxy):GetLastFleetIndex())
end

slot0_0.getMaxColumnByRow = function(slot0, slot1)
	local slot2
	slot2 = -1

	for slot6, slot7 in pairs(slot0.cells) do
		if slot7.row == slot1 then
			slot2 = math.max(slot2, slot7.column)
		end
	end

	return slot2
end

slot0_0.getFleet = function(slot0, slot1_1, slot2_1, slot3_1)
	return _.detect(slot0.fleets, function (slot0)
		return slot0.line.row == slot2_1 and slot0.line.column == slot3_1 and (not slot1_1 or slot0:getFleetType() == slot1_1) and slot0:isValid()
	end) or _.detect(slot0.fleets, function (slot0)
		return slot0.line.row == slot2_1 and slot0.line.column == slot3_1 and (not slot1_1 or slot0:getFleetType() == slot1_1)
	end)
end

slot0_0.getFleetIndex = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:getFleet(slot1, slot2, slot3)

	if slot4 then
		return table.indexof(slot0.fleets, slot4)
	end
end

slot0_0.getOni = function(slot0)
	return _.detect(slot0.champions, function (slot0)
		return slot0.attachment == ChapterConst.AttachOni
	end)
end

slot0_0.getChampion = function(slot0, slot1_1, slot2_1)
	return _.detect(slot0.champions, function (slot0)
		return slot0.row == slot1_1 and slot0.column == slot2_1
	end)
end

slot0_0.getChampionIndex = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getChampion(slot1, slot2)

	if not slot3 then
		return
	end

	return table.indexof(slot0.champions, slot3)
end

slot0_0.getChampionVisibility = function(slot0, slot1, slot2, slot3)
	assert(slot1, "chapter champion not exist.")

	return slot1.flag == ChapterConst.CellFlagActive
end

slot0_0.mergeChampion = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getChampionIndex(slot1.row, slot1.column)

	if slot3 then
		slot0.champions[slot3] = slot1

		return true
	else
		if not slot2 then
			slot1.trait = ChapterConst.TraitLurk
		end

		table.insert(slot0.champions, slot1)

		return false
	end
end

slot0_0.RemoveChampion = function(slot0, slot1)
	local slot2
	slot2 = table.indexof(slot0.champions, slot1)

	if slot2 then
		table.remove(slot0.champions, slot2)
	end
end

slot0_0.considerAsObstacle = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:getChapterCell(slot2, slot3)

	if not slot4 or not slot4:IsWalkable() then
		return true
	end

	if slot0:existBarrier(slot2, slot3) then
		return true
	end

	if slot1 == ChapterConst.SubjectPlayer then
		if slot4.flag == ChapterConst.CellFlagActive then
			if ChapterConst.IsEnemyAttach(slot4.attachment) then
				return true
			end

			if slot4.attachment == ChapterConst.AttachBox then
				slot5 = pg.box_data_template[slot4.attachmentId]

				assert(slot5, "box_data_template not exist: " .. slot4.attachmentId)

				if slot5.type == ChapterConst.BoxTorpedo then
					return true
				end
			end

			if slot4.attachment == ChapterConst.AttachStory then
				return true
			end
		end

		if slot0:existVisibleChampion(slot2, slot3) then
			return true
		end
	elseif slot1 == ChapterConst.SubjectChampion and slot0:existFleet(FleetType.Normal, slot2, slot3) then
		return true
	end

	return false
end

slot0_0.considerAsStayPoint = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0:getChapterCell(slot2, slot3)

	if not slot4 or not slot4:IsWalkable() then
		return false
	end

	if slot0:existBarrier(slot2, slot3) then
		return false
	end

	if slot1 == ChapterConst.SubjectPlayer then
		if slot4.flag == ChapterConst.CellFlagActive and slot4.attachment == ChapterConst.AttachStory then
			return true
		end

		if slot4.attachment == ChapterConst.AttachLandbase and pg.land_based_template[slot4.attachmentId] and pg.land_based_template[slot4.attachmentId].type == ChapterConst.LBHarbor then
			return false
		end

		if slot0:existFleet(FleetType.Normal, slot2, slot3) then
			return false
		end

		if slot0:existOni(slot2, slot3) then
			return false
		end

		if slot0:existBombEnemy(slot2, slot3) then
			return false
		end
	elseif slot1 == ChapterConst.SubjectChampion then
		if slot4.flag ~= ChapterConst.CellFlagDisabled and slot4.attachment ~= ChapterConst.AttachNone then
			return false
		end

		slot5 = slot0:getChampion(slot2, slot3)

		if slot5 and slot5.flag ~= ChapterConst.CellFlagDisabled then
			return false
		end
	end

	return true
end

slot0_0.existAny = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:getChapterCell(slot1, slot2)

	if slot3.attachment ~= ChapterConst.AttachNone and slot3.flag == ChapterConst.CellFlagActive then
		return true
	end

	if slot0:existFleet(nil, slot1, slot2) then
		return true
	end

	slot4 = slot0:getChampion(slot1, slot2)

	if slot4 and slot4.flag ~= ChapterConst.CellFlagDisabled then
		return true
	end
end

slot0_0.existBarrier = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0:getChapterCell(slot1, slot2)

	if slot3.attachment == ChapterConst.AttachBox and slot3.flag == ChapterConst.CellFlagActive and pg.box_data_template[slot3.attachmentId].type == ChapterConst.BoxBarrier then
		return true
	end

	if slot3.attachment == ChapterConst.AttachStory and slot3.flag == ChapterConst.CellFlagTriggerActive and pg.map_event_template[slot3.attachmentId].type == ChapterConst.StoryObstacle then
		return true
	end

	slot4 = slot0:getChampion(slot1, slot2)

	if slot4 and slot4.flag ~= ChapterConst.CellFlagDisabled then
		slot5 = pg.expedition_data_template[slot4.attachmentId]

		if slot5 and slot5.type == ChapterConst.ExpeditionTypeUnTouchable then
			return true
		end
	end

	return false
end

slot0_0.GetEnemy = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:getChapterCell(slot1, slot2)

	if slot3 and slot3.flag == ChapterConst.CellFlagActive and ChapterConst.IsEnemyAttach(slot3.attachment) then
		return slot3
	end

	slot4 = slot0:getChampion(slot1, slot2)

	if slot4 and slot4.flag ~= ChapterConst.CellFlagDisabled then
		return slot4
	end
end

slot0_0.existEnemy = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot1 == ChapterConst.SubjectPlayer then
		slot4 = slot0:GetEnemy(slot2, slot3)

		if slot4 then
			slot5 = nil

			return true, (not isa(slot4, ChapterCell) or slot4.attachment) and ChapterConst.AttachChampion
		end
	elseif slot1 == ChapterConst.SubjectChampion and (slot0:existFleet(FleetType.Normal, slot2, slot3) or slot0:existFleet(FleetType.Transport, slot2, slot3)) then
		return true
	end
end

slot0_0.existFleet = function(slot0, slot1_1, slot2_1, slot3_1)
	if _.any(slot0.fleets, function (slot0)
		return slot0.line.row == slot2_1 and slot0.line.column == slot3_1 and (not slot1_1 or slot0:getFleetType() == slot1_1) and slot0:isValid()
	end) then
		return true
	end
end

slot0_0.existVisibleChampion = function(slot0, slot1, slot2)
	local slot3, slot4
	slot4 = slot0
	slot3 = slot0.getChampion(slot4, slot1, slot2)

	return slot3 and slot0:getChampionVisibility(slot3)
end

slot0_0.existAlly = function(slot0, slot1_1)
	return _.any(slot0.fleets, function (slot0)
		return slot0.id ~= slot1_1.id and slot0.line.row == slot1_1.line.row and slot0.line.column == slot1_1.line.column and slot0:isValid()
	end)
end

slot0_0.existOni = function(slot0, slot1_1, slot2_1)
	return _.any(slot0.champions, function (slot0)
		return slot0.attachment == ChapterConst.AttachOni and slot0.flag == ChapterConst.CellFlagActive and (not slot1_1 or slot1_1 == slot0.row) and (not slot2_1 or slot2_1 == slot0.column)
	end)
end

slot0_0.existBombEnemy = function(slot0, slot1, slot2)
	local slot3
	if slot1 and slot2 then
		slot3 = slot0:getChapterCell(slot1, slot2)

		return slot3.attachment == ChapterConst.AttachBomb_Enemy and slot3.flag == ChapterConst.CellFlagActive
	end

	for slot6, slot7 in pairs(slot0.cells) do
		if slot7.attachment == ChapterConst.AttachBomb_Enemy and slot7.flag == ChapterConst.CellFlagActive and (not slot1 or slot1 == slot7.row) and (not slot2 or slot2 == slot7.column) then
			return true
		end
	end

	return false
end

slot0_0.isPlayingWithBombEnemy = function(slot0)
	for slot4, slot5 in pairs(slot0.cells) do
		if slot5.attachment == ChapterConst.AttachBomb_Enemy then
			return true
		end
	end

	return false
end

slot0_0.existCoastalGunNoMatterLiveOrDead = function(slot0)
	for slot4, slot5 in pairs(slot0.cells) do
		if slot5.attachment == ChapterConst.AttachLandbase then
			slot6 = pg.land_based_template[slot5.attachmentId]

			assert(slot6, "land_based_template not exist: " .. slot5.attachmentId)

			if slot6.type == ChapterConst.LBCoastalGun then
				return true
			end
		end
	end

	return false
end

slot1_0 = {
	{
		1,
		0
	},
	{
		-1,
		0
	},
	{
		0,
		1
	},
	{
		0,
		-1
	}
}

slot0_0.calcWalkableCells = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot8, slot15, slot5_1, slot6_1, slot7_1, slot9_1, slot10_1
	slot5_1 = {}

	for slot9_1 = 0, ChapterConst.MaxRow - 1 do
		if not slot5_1[slot9_1] then
			slot5_1[slot9_1] = {}
		end

		for slot13 = 0, ChapterConst.MaxColumn - 1 do
			slot15 = slot0_1.cells[ChapterCell.Line2Name(slot9_1, slot13)]
			slot5_1[slot9_1][slot13] = slot15 and slot15:IsWalkable()
		end
	end

	slot6_1 = {}

	if slot1_1 == ChapterConst.SubjectPlayer then
		for slot11_1, slot12 in ipairs(slot0_1:getCoastalGunArea()) do
			slot6_1[slot12.row .. "_" .. slot12.column] = true
		end
	end

	slot7_1 = {}
	slot8 = slot0_1:GetRawChapterCell(slot2_1, slot3_1)

	if not slot8 then
		return slot7_1
	end

	slot9_1 = {
		{
			step = 0,
			row = slot2_1,
			column = slot3_1,
			forbiddens = slot8.forbiddenDirections
		}
	}
	slot10_1 = {}

	while #slot9_1 > 0 do
		local slot11_1
		slot11_1 = table.remove(slot9_1, 1)

		table.insert(slot10_1, slot11_1)
		_.each(slot1_0, function (slot0)
			local slot2, slot1_2
			slot1_2 = {
				row = slot11_1.row + slot0[1],
				column = slot11_1.column + slot0[2],
				step = slot11_1.step + 1
			}
			slot2 = slot0_1:GetRawChapterCell(slot1_2.row, slot1_2.column)

			if not slot2 then
				return
			end

			slot1_2.forbiddens = slot2.forbiddenDirections

			if slot1_2.step <= slot4_1 and not OrientedPathFinding.IsDirectionForbidden(slot11_1, slot0[1], slot0[2]) and not (_.any(slot9_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end) or _.any(slot10_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end)) and slot5_1[slot1_2.row][slot1_2.column] then
				table.insert(slot7_1, slot1_2)

				if not slot0_1:existEnemy(slot1_1, slot1_2.row, slot1_2.column) and not slot0_1:existBarrier(slot1_2.row, slot1_2.column) and not slot6_1[slot1_2.row .. "_" .. slot1_2.column] then
					table.insert(slot9_1, slot1_2)
				end
			end
		end)
	end

	slot7_1 = _.filter(slot7_1, function (slot0)
		return slot0.row == slot2_1 and slot0.column == slot3_1 or slot0_1:considerAsStayPoint(slot1_1, slot0.row, slot0.column)
	end)

	return slot7_1
end

slot0_0.calcAreaCells = function(slot0, slot1, slot2, slot3_1, slot4_1)
	local slot15, slot5_1, slot6_1, slot7_1, slot8_1
	slot5_1 = {}

	for slot9_1 = 0, ChapterConst.MaxRow - 1 do
		if not slot5_1[slot9_1] then
			slot5_1[slot9_1] = {}
		end

		for slot13 = 0, ChapterConst.MaxColumn - 1 do
			slot15 = slot0.cells[ChapterCell.Line2Name(slot9_1, slot13)]
			slot5_1[slot9_1][slot13] = slot15 and slot15:IsWalkable()
		end
	end

	slot6_1 = {}
	slot7_1 = {
		{
			step = 0,
			row = slot1,
			column = slot2
		}
	}
	slot8_1 = {}

	while #slot7_1 > 0 do
		local slot9_1
		slot9_1 = table.remove(slot7_1, 1)

		table.insert(slot8_1, slot9_1)
		_.each(slot1_0, function (slot0)
			local slot1_2
			slot1_2 = {
				row = slot9_1.row + slot0[1],
				column = slot9_1.column + slot0[2],
				step = slot9_1.step + 1
			}

			if slot1_2.row >= 0 and slot1_2.row < ChapterConst.MaxRow and slot1_2.column >= 0 and slot1_2.column < ChapterConst.MaxColumn and slot1_2.step <= slot4_1 and not (_.any(slot7_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end) or _.any(slot8_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end)) then
				table.insert(slot7_1, slot1_2)

				if slot5_1[slot1_2.row][slot1_2.column] and slot3_1 <= slot1_2.step then
					table.insert(slot6_1, slot1_2)
				end
			end
		end)
	end

	return slot6_1
end

slot0_0.calcSquareBarrierCells = function(slot0, slot1, slot2, slot3)
	local slot4, slot13, slot14, slot15
	slot4 = {}

	for slot8 = -slot3, slot3 do
		for slot12 = -slot3, slot3 do
			slot13 = slot1 + slot8
			slot14 = slot2 + slot12
			slot15 = slot0:getChapterCell(slot13, slot14)

			if slot15 and slot15:IsWalkable() and (slot0:existBarrier(slot13, slot14) or not slot0:existAny(slot13, slot14)) then
				table.insert(slot4, {
					row = slot13,
					column = slot14
				})
			end
		end
	end

	return slot4
end

slot0_0.checkAnyInteractive = function(slot0)
	local slot2
	slot1 = slot0.fleet.line
	slot2 = slot0:getChapterCell(slot1.row, slot1.column)
	slot3 = false

	if slot0.fleet:getFleetType() == FleetType.Normal then
		if slot0:existEnemy(ChapterConst.SubjectPlayer, slot2.row, slot2.column) then
			if slot0:getRound() == ChapterConst.RoundPlayer then
				slot3 = true
			end
		elseif slot2.attachment == ChapterConst.AttachAmbush or slot2.attachment == ChapterConst.AttachBox then
			if slot2.flag ~= ChapterConst.CellFlagDisabled then
				slot3 = true
			end
		elseif slot2.attachment == ChapterConst.AttachStory then
			slot3 = slot2.flag == ChapterConst.CellFlagActive
		elseif slot2.attachment == ChapterConst.AttachSupply and slot2.attachmentId > 0 then
			slot4, slot5 = slot0:getFleetAmmo(slot0.fleet)

			if slot5 < slot4 then
				slot3 = true
			end
		elseif slot2.attachment == ChapterConst.AttachBox and slot2.flag ~= ChapterConst.CellFlagDisabled then
			slot3 = true
		end
	end

	return slot3
end

slot0_0.getQuadCellPic = function(slot0, slot1)
	local slot3
	slot2 = nil

	if slot1.trait == ChapterConst.TraitLurk then
		-- Nothing
	elseif slot1.flag == ChapterConst.CellFlagActive and ChapterConst.IsEnemyAttach(slot1.attachment) and slot1.flag == ChapterConst.CellFlagActive then
		slot2 = "cell_enemy"
	elseif slot1.attachment == ChapterConst.AttachBox and slot1.flag == ChapterConst.CellFlagActive then
		slot3 = pg.box_data_template[slot1.attachmentId]

		assert(slot3, "box_data_template not exist: " .. slot1.attachmentId)

		if slot3.type == ChapterConst.BoxDrop or slot3.type == ChapterConst.BoxStrategy or slot3.type == ChapterConst.BoxSupply or slot3.type == ChapterConst.BoxEnemy then
			slot2 = "cell_box"
		elseif slot3.type == ChapterConst.BoxTorpedo then
			slot2 = "cell_enemy"
		elseif slot3.type == ChapterConst.BoxBarrier then
			slot2 = "cell_green"
		end
	elseif slot1.attachment == ChapterConst.AttachStory then
		if slot1.flag == ChapterConst.CellFlagTriggerActive then
			slot3 = pg.map_event_template[slot1.attachmentId].grid_color
			slot2 = slot3 and #slot3 > 0 and slot3 or nil
		end
	elseif slot1.attachment == ChapterConst.AttachSupply and slot1.attachmentId > 0 then
		slot2 = "cell_box"
	elseif slot1.attachment == ChapterConst.AttachTransport_Target then
		slot2 = "cell_box"
	elseif slot1.attachment == ChapterConst.AttachLandbase then
		slot3 = pg.land_based_template[slot1.attachmentId]

		if slot3 and (slot3.type == ChapterConst.LBHarbor or slot3.type == ChapterConst.LBDock) then
			slot2 = "cell_box"
		end
	end

	return slot2
end

slot0_0.getMapShip = function(slot0, slot1)
	local slot3
	slot2 = nil

	if slot1:isValid() and not _.detect(slot1:getShips(false), function (slot0)
		return slot0.isNpc and slot0.hpRant > 0
	end) then
		slot3 = slot1:getFleetType()

		if slot3 == FleetType.Normal then
			slot2 = slot1:getShipsByTeam(TeamType.Main, false)[1]
		elseif slot3 == FleetType.Submarine then
			slot2 = slot1:getShipsByTeam(TeamType.Submarine, false)[1]
		end
	end

	return slot2
end

slot0_0.getStrikeAnimShip = function(slot0, slot1, slot2_1)
	return underscore.detect(slot1:getShips(false), function (slot0)
		return slot0:GetMapStrikeAnim() == slot2_1
	end)
end

slot0_0.GetSubmarineFleet = function(slot0)
	return table.Find(slot0.fleets, function (slot0, slot1)
		return slot1:getFleetType() == FleetType.Submarine and slot1:isValid()
	end)
end

slot0_0.getStageCell = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:getChampion(slot1, slot2)

	if slot3 and slot3.flag ~= ChapterConst.CellFlagDisabled then
		return slot3
	end

	slot4 = slot0:getChapterCell(slot1, slot2)

	if slot4 and slot4.flag ~= ChapterConst.CellFlagDisabled then
		return slot4
	end
end

slot0_0.getStageId = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:getChampion(slot1, slot2)

	if slot3 and slot3.flag ~= ChapterConst.CellFlagDisabled then
		return slot3.id
	end

	slot4 = slot0:getChapterCell(slot1, slot2)

	if slot4 and slot4.flag ~= ChapterConst.CellFlagDisabled then
		return slot4.attachmentId
	end
end

slot0_0.getStageExtraAwards = function(slot0)
end

slot0_0.GetExtraCostRate = function(slot0)
	local slot1, slot2, slot8
	slot1 = 1
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.operationBuffList) do
		slot8 = pg.benefit_buff_template[slot7]
		slot2[#slot2 + 1] = slot8

		if slot8.benefit_type == slot0_0.OPERATION_BUFF_TYPE_COST then
			slot1 = slot1 + slot8.benefit_effect * 0.01
		end
	end

	return math.max(1, slot1), slot2
end

slot0_0.getFleetCost = function(slot0, slot1, slot2)
	if slot0:getPlayType() == ChapterConst.TypeExtra then
		return {
			gold = 0,
			oil = 0
		}, {
			gold = 0,
			oil = 0
		}
	end

	slot3, slot4 = slot1:getCost()
	slot4.oil = math.clamp(slot0:GetLimitOilCost(slot1:getFleetType() == FleetType.Submarine, slot2) - slot3.oil, 0, slot4.oil)
	slot6 = slot0:GetExtraCostRate()

	for slot10, slot11 in ipairs({
		slot3,
		slot4
	}) do
		for slot15, slot16 in pairs(slot11) do
			slot11[slot15] = slot11[slot15] * slot6
		end
	end

	return slot3, slot4
end

slot0_0.isOverFleetCost = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0:GetLimitOilCost(slot1:getFleetType() == FleetType.Submarine, slot2)
	slot4 = 0
	slot8 = slot1

	for slot8, slot9 in ipairs({
		slot1.getCost(slot8)
	}) do
		slot4 = slot4 + slot9.oil
	end

	slot5 = slot0:GetExtraCostRate()

	return slot3 < slot4, slot3 * slot5, slot4 * slot5
end

slot0_0.writeBack = function(slot0, slot1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot14, slot15, slot3_1
	slot3_1 = slot0.fleet

	slot4 = function(slot0)
		local slot1
		slot1 = slot2_1.statistics[slot0.id]

		if not slot1 then
			return
		end

		slot0.hpRant = slot1.bp
	end

	for slot8, slot9 in pairs(slot3_1.ships) do
		slot4(slot9)
	end

	slot5 = slot3_1:getStoredSpecialFormStg()

	if slot5 ~= 0 and not slot3_1:getSpecialFormFrozen() and slot3_1:ownsSpecialFormTrigger(slot5) and not slot3_1:canActivateSpecialForm(slot5) then
		slot3_1:setSpecialFormFrozen(true)

		slot6 = pg.strategy_data_template[slot3_1:getFormationStg()]
		slot3_1.pendingSpecialFormOffTipName = slot6 and slot6.name or ""
		slot9 = ChapterProxy
		slot8 = getProxy(slot9)
		slot9 = slot8 and slot8:getActiveChapter()

		if slot9 then
			slot8:updateChapter(slot9, ChapterConst.DirtyStrategy)
		end
	end

	if not slot2_1.skipAmmo then
		slot3_1.restAmmo = math.max(slot3_1.restAmmo - 1, 0)
	end

	_.each(_.filter(slot3_1:getStrategies(), function (slot0)
		local slot1, slot2
		slot2 = slot0.id
		slot1 = pg.strategy_data_template[slot2]

		return slot1 and slot1.type == ChapterConst.StgTypeBindFleetPassive and slot0.count > 0
	end), function (slot0)
		slot3_1:consumeOneStrategy(slot0.id)
	end)

	if slot2_1.statistics.submarineAid then
		slot7 = slot0:GetSubmarineFleet()

		if slot7 and not slot7:inHuntingRange(slot3_1.line.row, slot3_1.line.column) then
			slot7:consumeOneStrategy(ChapterConst.StrategyCallSubOutofRange)
		end

		if slot7 then
			for slot11, slot12 in pairs(slot7.ships) do
				slot4(slot12)
			end

			slot7.restAmmo = math.max(slot7.restAmmo - 1, 0)
		end
	end

	slot0:UpdateComboHistory(slot2_1.statistics._battleScore)

	if slot1 then
		slot7, slot8 = nil
		slot9 = slot0:getChampion(slot3_1.line.row, slot3_1.line.column)

		if slot9 then
			slot9:Iter()

			slot7 = slot9.attachment
			slot8 = slot9.attachmentId

			if slot9.flag == ChapterConst.CellFlagDisabled then
				slot0:RemoveChampion(slot9)
			end
		else
			slot10 = slot0:getChapterCell(slot3_1.line.row, slot3_1.line.column)
			slot7 = slot10.attachment
			slot8 = slot10.attachmentId

			if slot7 == ChapterConst.AttachEnemy or slot7 == ChapterConst.AttachBoss then
				slot10.flag = ChapterConst.CellFlagDisabled

				slot0:updateChapterCell(slot10)
			else
				slot0:clearChapterCell(slot10.row, slot10.column)
			end
		end

		assert(slot7, "attachment can not be nil.")

		if slot7 == ChapterConst.AttachEnemy or slot7 == ChapterConst.AttachElite or slot7 == ChapterConst.AttachChampion then
			if not slot9 or slot9.flag == ChapterConst.CellFlagDisabled then
				slot10 = _.detect(slot0.achieves, function (slot0)
					return slot0.type == ChapterConst.AchieveType2
				end)

				if slot10 then
					slot10.count = slot10.count + 1
				end
			end
		elseif slot7 == ChapterConst.AttachBoss then
			slot10 = _.detect(slot0.achieves, function (slot0)
				return slot0.type == ChapterConst.AchieveType1
			end)

			if slot10 then
				slot10.count = slot10.count + 1
			end
		end

		if slot0:CheckChapterWin() then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_KILL_BOSS)
		end

		slot10 = false

		if slot9 and slot9.flag == ChapterConst.CellFlagDisabled or (slot2_1.system ~= SYSTEM_SCENARIO_SUB_STRIKE or false) and slot7 ~= ChapterConst.AttachBox then
			slot3_1.defeatEnemies = slot3_1.defeatEnemies + 1

			if slot7 ~= ChapterConst.AttachAmbush and slot0:IsFogStage() then
				slot3_1.visibleLevel = slot3_1.visibleLevel + 1

				slot3_1:UpdateVisible()
			end

			slot0.defeatEnemies = slot0.defeatEnemies + 1
			slot11 = pg.expedition_data_template[slot8]

			if not slot0:isLoop() and slot11 and slot11.type == ChapterConst.ExpeditionTypeMulBoss then
				local slot13_1
				slot12 = pg.chapter_model_multistageboss[slot0.id].guild_buff
				slot13_1 = slot3_1:GetStatusStrategy()

				_.each(slot12, function (slot0)
					if not table.contains(slot13_1, slot0) then
						table.insert(slot13_1, slot0)
					end
				end)

				slot14 = slot0:getNextValidIndex()

				if slot14 > 0 then
					slot15 = slot0.fleets[slot14]
					slot13_1 = slot15:GetStatusStrategy()

					_.each(slot12, function (slot0)
						table.removebyvalue(slot13_1, slot0)
					end)
				end
			end

			slot12 = getProxy(ChapterProxy)

			slot12:RecordLastDefeatedEnemy(slot0.id, {
				score = slot2_1.statistics._battleScore,
				line = {
					row = slot3_1.line.row,
					column = slot3_1.line.column
				},
				attachment = slot7,
				attachmentId = slot8
			})
		end
	end
end

slot0_0.CleanCurrentEnemy = function(slot0)
	local slot2, slot3
	slot2 = slot0.fleet.line
	slot3 = nil
	slot3 = slot0:getChampion(slot2.row, slot2.column)

	if slot3 then
		slot3:Iter()

		if slot3.flag == ChapterConst.CellFlagDisabled then
			slot0:RemoveChampion(slot3)
		end

		return
	end

	if slot0:getChapterCell(slot2.row, slot2.column).attachment == ChapterConst.AttachEnemy then
		slot0:clearChapterCell(slot2.row, slot2.column)

		return
	end
end

slot0_0.UpdateProgressAfterSkipBattle = function(slot0)
	slot0:writeBack(true, {
		skipAmmo = true,
		statistics = {
			_battleScore = ys.Battle.BattleConst.BattleScore.S
		}
	})
end

slot0_0.UpdateProgressOnRetreat = function(slot0_1)
	local slot2, slot4
	_.each(slot0_1.achieves, function (slot0_2)
		local slot2
		if slot0_2.type == ChapterConst.AchieveType3 then
			if _.all(_.values(slot0_1.cells), function (slot0)
				if slot0.attachment == ChapterConst.AttachEnemy or slot0.attachment == ChapterConst.AttachElite or slot0.attachment == ChapterConst.AttachBox and pg.box_data_template[slot0.attachmentId].type == ChapterConst.BoxEnemy then
					return slot0.flag == ChapterConst.CellFlagDisabled
				end

				return true
			end) and _.all(slot0_1.champions, function (slot0)
				return slot0.flag == ChapterConst.CellFlagDisabled
			end) then
				slot0_2.count = slot0_2.count + 1
			end
		elseif slot0_2.type == ChapterConst.AchieveType4 then
			if slot0_1.orignalShipCount <= slot0_2.config then
				slot0_2.count = slot0_2.count + 1
			end
		elseif slot0_2.type == ChapterConst.AchieveType5 then
			slot2 = slot0_1

			if not _.any(slot2:getShips(), function (slot0)
				return slot0:getShipType() == slot0_2.config
			end) then
				slot0_2.count = slot0_2.count + 1
			end
		elseif slot0_2.type == ChapterConst.AchieveType6 then
			slot0_2.count = math.max((slot0_1.scoreHistory[0] or 0) + (slot0_1.scoreHistory[1] or 0) <= 0 and slot0_1.combo or 0, slot0_2.count or 0)
		end
	end)

	if slot0_1.progress == 100 then
		slot0_1.passCount = slot0_1.passCount + 1
	end

	slot2 = math.min(slot0_1.progress + slot0_1:getConfig("progress_boss"), 100)
	slot0_1.progress = slot2

	if slot0_1.progress < 100 and slot2 >= 100 then
		getProxy(ChapterProxy):RecordJustClearChapters(slot0_1.id, true)
	end

	slot0_1.defeatCount = slot0_1.defeatCount + 1
	slot4 = getProxy(ChapterProxy):getMapById(slot0_1:getConfig("map")):getMapType()

	if slot4 == Map.ELITE then
		pg.TrackerMgr.GetInstance():Tracking(TRACKING_HARD_CHAPTER, slot0_1.id)
	elseif slot4 == Map.SCENARIO then
		if slot0_1.progress == 100 and slot0_1.passCount == 0 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_HIGHEST_CHAPTER, slot0_1.id)
		end

		if slot0_1.defeatCount == 1 then
			if slot0_1.id == 304 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_3_4)
			elseif slot0_1.id == 404 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_4_4)
			elseif slot0_1.id == 504 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_5_4)
			elseif slot0_1.id == 604 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_6_4)
			elseif slot0_1.id == 1204 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_12_4)
			elseif slot0_1.id == 1301 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_1)
			elseif slot0_1.id == 1302 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_2)
			elseif slot0_1.id == 1303 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_3)
			elseif slot0_1.id == 1304 then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_FIRST_PASS_13_4)
			end
		end
	end
end

slot0_0.UpdateComboHistory = function(slot0, slot1)
	local slot2
	slot2 = getProxy(ChapterProxy)

	slot2:RecordComboHistory(slot0.id, {
		scoreHistory = Clone(slot0.scoreHistory),
		combo = Clone(slot0.combo)
	})

	slot0.scoreHistory = slot0.scoreHistory or {}
	slot0.scoreHistory[slot1] = (slot0.scoreHistory[slot1] or 0) + 1

	if slot1 <= ys.Battle.BattleConst.BattleScore.C then
		slot0.combo = 0
	else
		slot0.combo = (slot0.combo or 0) + 1
	end
end

slot0_0.GetWinConditions = function(slot0)
	return slot0.winConditions
end

slot0_0.GetLoseConditions = function(slot0)
	return slot0.loseConditions
end

slot0_0.CheckChapterWin = function(slot0)
	local slot2, slot3, slot10
	slot2 = false
	slot3 = ChapterConst.ReasonVictory

	for slot7, slot8 in pairs(slot0:GetWinConditions()) do
		local slot9_1
		if slot8.type == 1 then
			local slot10_1
			slot10_1 = 0

			_.each(slot0:findChapterCells(ChapterConst.AttachBoss), function (slot0)
				if slot0 and slot0.flag == ChapterConst.CellFlagDisabled then
					slot10_1 = slot10_1 + 1
				end
			end)

			slot2 = slot2 or slot8.param <= slot10_1
		elseif slot8.type == 2 then
			slot2 = slot2 or slot8.param <= slot0:GetDefeatCount()
		elseif slot8.type == 3 then
			slot9_1 = slot0:CheckTransportState()
			slot2 = slot2 or slot9_1 == 1
		elseif slot8.type == 4 then
			slot2 = slot2 or slot8.param < slot0:getRoundNum()
		elseif slot8.type == 5 then
			slot9_1 = slot8.param
			slot10 = _.any(slot0.champions, function (slot0)
				local slot1
				slot1 = slot0.attachmentId == slot9_1

				for slot5, slot6 in pairs(slot0.idList) do
					slot1 = slot1 or slot6 == slot9_1
				end

				return slot1 and slot0.flag ~= ChapterConst.CellFlagDisabled
			end) or _.any(slot0.cells, function (slot0)
				local slot2
				slot2 = slot9_1

				return slot0.attachmentId == slot2 and slot0.flag ~= ChapterConst.CellFlagDisabled
			end)
			slot2 = slot2 or not slot10
		elseif slot8.type == 6 then
			local slot9_1_1
			slot9_1_1 = slot8.param
			slot10 = _.any(slot0.fleets, function (slot0)
				return slot0:getFleetType() == FleetType.Normal and slot0:isValid() and slot0.line.row == slot9_1_1[1] and slot0.line.column == slot9_1_1[2]
			end)
			slot2 = slot2 or slot10
		end

		if slot2 then
			break
		end
	end

	return slot2, slot3
end

slot0_0.CheckChapterLose = function(slot0)
	local slot2, slot4, slot9
	slot2 = false
	slot3 = ChapterConst.ReasonDefeat

	for slot7, slot8 in pairs(slot0:GetLoseConditions()) do
		if slot8.type == 1 then
			slot9 = _.any(slot0.fleets, function (slot0)
				return slot0:getFleetType() == FleetType.Normal and slot0:isValid()
			end)
			slot2 = slot2 or not slot9
		elseif slot8.type == 2 then
			slot2 = slot2 or slot0.BaseHP <= 0

			if slot2 then
				slot3 = ChapterConst.ReasonDefeatDefense or slot3
			end
		end

		if slot2 then
			break
		end
	end

	if slot0:getPlayType() == ChapterConst.TypeTransport then
		slot4 = slot0:CheckTransportState()
		slot2 = slot2 or slot4 == -1
	end

	return slot2, slot3
end

slot0_0.CheckChapterWillWin = function(slot0)
	if slot0:existOni() or slot0:isPlayingWithBombEnemy() then
		return true
	end

	if slot0:CheckChapterWin() then
		return true
	end
end

slot0_0.triggerSkill = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = _.filter(slot1_1:findSkills(slot2), function (slot0_2)
		return _.any(slot0_2:GetTriggers(), function (slot0)
			return slot0[1] == FleetSkill.TriggerInSubTeam and slot0[2] == 1
		end) == (slot1_1:getFleetType() == FleetType.Submarine) and _.all(slot0_2:GetTriggers(), function (slot0)
			return slot0_1:triggerCheck(slot1_1, slot0_2, slot0)
		end)
	end)

	return _.reduce(slot3, nil, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1:GetType()
		slot3 = slot1:GetArgs()

		if slot2 == FleetSkill.TypeMoveSpeed or slot2 == FleetSkill.TypeHuntingLv or slot2 == FleetSkill.TypeTorpedoPowerUp then
			return (slot0 or 0) + slot3[1]
		elseif slot2 == FleetSkill.TypeAmbushDodge or slot2 == FleetSkill.TypeAirStrikeDodge then
			return math.max(slot0 or 0, slot3[1])
		elseif slot2 == FleetSkill.TypeAttack or slot2 == FleetSkill.TypeStrategy then
			slot0 = slot0 or {}

			table.insert(slot0, slot3)

			return slot0
		elseif slot2 == FleetSkill.TypeBattleBuff then
			slot0 = slot0 or {}

			table.insert(slot0, slot3[1])

			return slot0
		end
	end), slot3
end

slot0_0.triggerCheck = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5_1, slot5_1_1
	slot4 = slot3_1[1]

	if slot4 == FleetSkill.TriggerDDHead then
		slot5_1 = slot1_1:getShipsByTeam(TeamType.Vanguard, false)

		return #slot5_1 > 0 and ShipType.IsTypeQuZhu(slot5_1[1]:getShipType())
	elseif slot4 == FleetSkill.TriggerVanCount then
		slot5_1 = slot1_1:getShipsByTeam(TeamType.Vanguard, false)

		return slot3_1[2] <= #slot5_1 and #slot5_1 <= slot3_1[3]
	elseif slot4 == FleetSkill.TriggerShipCount then
		slot5_1 = _.filter(slot1_1:getShips(false), function (slot0)
			return table.contains(slot3_1[2], slot0:getShipType())
		end)

		return slot3_1[3] <= #slot5_1 and #slot5_1 <= slot3_1[4]
	elseif slot4 == FleetSkill.TriggerAroundEnemy then
		slot5_1 = {
			row = slot1_1.line.row,
			column = slot1_1.line.column
		}

		return _.any(_.values(slot0_1.cells), function (slot0)
			local slot1, slot2, slot3
			slot1 = slot0_1:GetEnemy(slot0.row, slot0.column)

			if not slot1 then
				return
			end

			slot2 = pg.expedition_data_template[slot1.attachmentId]

			if not slot2 then
				return
			end

			slot3 = slot2.type

			return ManhattonDist(slot5_1, {
				row = slot0.row,
				column = slot0.column
			}) <= slot3_1[2] and (type(slot3_1[3]) == "number" and slot3_1[3] == slot3 or type(slot3_1[3]) == "table" and table.contains(slot3_1[3], slot3))
		end)
	elseif slot4 == FleetSkill.TriggerNekoPos then
		slot5_1_1 = slot1_1:findCommanderBySkillId(slot2.id)

		for slot9, slot10 in pairs(slot1_1:getCommanders()) do
			if slot5_1_1.id == slot10.id and slot9 == slot3_1[2] then
				return true
			end
		end
	elseif slot4 == FleetSkill.TriggerAroundLand then
		slot5_1_1 = {
			row = slot1_1.line.row,
			column = slot1_1.line.column
		}

		return _.any(_.values(slot0_1.cells), function (slot0)
			return not slot0:IsWalkable() and ManhattonDist(slot5_1_1, {
				row = slot0.row,
				column = slot0.column
			}) <= slot3_1[2]
		end)
	elseif slot4 == FleetSkill.TriggerAroundCombatAlly then
		local slot5_1_2
		slot5_1_2 = {
			row = slot1_1.line.row,
			column = slot1_1.line.column
		}

		return _.any(slot0_1.fleets, function (slot0)
			return slot1_1.id ~= slot0.id and slot0:getFleetType() == FleetType.Normal and slot0_1:existEnemy(ChapterConst.SubjectPlayer, slot0.line.row, slot0.line.column) and ManhattonDist(slot5_1_2, {
				row = slot0.line.row,
				column = slot0.line.column
			}) <= slot3_1[2]
		end)
	elseif slot4 == FleetSkill.TriggerInSubTeam then
		return true
	else
		assert(false, "invalid trigger type: " .. slot4)
	end
end

slot2_0 = {
	{
		1,
		0
	},
	{
		-1,
		0
	},
	{
		0,
		1
	},
	{
		0,
		-1
	}
}

slot0_0.checkOniState = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:getOni()

	assert(slot1_1, "oni not exist.")

	if _.all(slot2_0, function (slot0)
		local slot1, slot2
		slot1 = {
			slot1_1.row + slot0[1],
			slot1_1.column + slot0[2]
		}

		if slot0_1:existFleet(FleetType.Normal, slot1[1], slot1[2]) then
			return true
		end

		slot2 = slot0_1:getChapterCell(slot1[1], slot1[2])

		if not slot2 or not slot2:IsWalkable() then
			return true
		end

		if slot0_1:existBarrier(slot2.row, slot2.column) then
			return true
		end
	end) then
		return 1
	end

	if _.any(slot0_1:getOniChapterInfo().escape_grids, function (slot0)
		return slot0[1] == slot1_1.row and slot0[2] == slot1_1.column
	end) then
		return 2
	end
end

slot0_0.onOniEnter = function(slot0)
	for slot4, slot5 in pairs(slot0.cells) do
		slot5.attachment = ChapterConst.AttachNone
		slot5.attachmentId = nil
		slot5.flag = nil
		slot5.data = nil
	end

	slot0.champions = {}
	slot0.modelCount = slot0:getOniChapterInfo().special_item
	slot0.roundIndex = 0
end

slot0_0.onBombEnemyEnter = function(slot0)
	for slot4, slot5 in pairs(slot0.cells) do
		slot5.attachment = ChapterConst.AttachNone
		slot5.attachmentId = nil
		slot5.flag = nil
		slot5.data = nil
	end

	slot0.champions = {}
	slot0.modelCount = 0
	slot0.roundIndex = 0
end

slot0_0.clearSubmarineFleet = function(slot0)
	for slot4 = #slot0.fleets, 1, -1 do
		if slot0.fleets[slot4]:getFleetType() == FleetType.Submarine then
			table.remove(slot0.fleets, slot4)
		end
	end
end

slot0_0.getSpAppearStory = function(slot0)
	local slot6
	if slot0:existOni() then
		for slot4, slot5 in ipairs(slot0.champions) do
			if slot5.trait == ChapterConst.TraitLurk and slot5.attachment == ChapterConst.AttachOni then
				slot6 = slot5:getConfig("appear_story")

				if slot6 and #slot6 > 0 then
					return slot6
				end
			end
		end
	elseif slot0:isPlayingWithBombEnemy() then
		for slot4, slot5 in pairs(slot0.cells) do
			if slot5.attachment == ChapterConst.AttachBomb_Enemy and slot5.trait == ChapterConst.TraitLurk then
				slot6 = pg.specialunit_template[slot5.attachmentId]

				if slot6.appear_story and #slot6.appear_story > 0 then
					return slot6.appear_story
				end
			end
		end
	end
end

slot0_0.getSpAppearGuide = function(slot0)
	local slot6
	if slot0:existOni() then
		for slot4, slot5 in ipairs(slot0.champions) do
			if slot5.trait == ChapterConst.TraitLurk and slot5.attachment == ChapterConst.AttachOni then
				slot6 = slot5:getConfig("appear_guide")

				if slot6 and #slot6 > 0 then
					return slot6
				end
			end
		end
	elseif slot0:isPlayingWithBombEnemy() then
		for slot4, slot5 in pairs(slot0.cells) do
			if slot5.attachment == ChapterConst.AttachBomb_Enemy and slot5.trait == ChapterConst.TraitLurk then
				slot6 = pg.specialunit_template[slot5.attachmentId]

				if slot6.appear_guide and #slot6.appear_guide > 0 then
					return slot6.appear_guide
				end
			end
		end
	end
end

slot0_0.CheckTransportState = function(slot0)
	local slot1, slot2
	slot1 = _.detect(slot0.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Transport
	end)

	if not slot1 then
		return -1
	end

	slot2 = slot0:findChapterCell(ChapterConst.AttachTransport_Target)

	assert(slot1, "transport fleet not exist.")
	assert(slot2, "transport target not exist.")

	if not slot1:isValid() then
		return -1
	elseif slot1.line.row == slot2.row and slot1.line.column == slot2.column and not slot0:existEnemy(ChapterConst.SubjectPlayer, slot2.row, slot2.column) then
		return 1
	else
		return 0
	end
end

slot0_0.getCoastalGunArea = function(slot0)
	local slot1, slot7, slot9, slot11
	slot1 = {}

	for slot5, slot6 in pairs(slot0.cells) do
		if slot6.attachment == ChapterConst.AttachLandbase and slot6.flag ~= ChapterConst.CellFlagDisabled then
			slot7 = pg.land_based_template[slot6.attachmentId]

			if slot7.type == ChapterConst.LBCoastalGun then
				slot8 = slot7.function_args
				slot9 = {
					math.abs(slot8[1]),
					math.abs(slot8[2])
				}
				slot10 = {
					Mathf.Sign(slot8[1]),
					Mathf.Sign(slot8[2])
				}
				slot11 = math.max(slot9[1], slot9[2])

				for slot15 = 1, slot11 do
					table.insert(slot1, {
						row = slot6.row + math.min(slot9[1], slot15) * slot10[1],
						column = slot6.column + math.min(slot9[2], slot15) * slot10[2]
					})
				end
			end
		end
	end

	return slot1
end

slot0_0.GetAntiAirGunArea = function(slot0)
	local slot1, slot2, slot8, slot10, slot11, slot12, slot13, slot14, slot15, slot20, slot21, slot22
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in pairs(slot0.cells) do
		if slot7.attachment == ChapterConst.AttachLandbase and slot7.flag ~= ChapterConst.CellFlagDisabled then
			slot8 = pg.land_based_template[slot7.attachmentId]

			if slot8.type == ChapterConst.LBAntiAir then
				slot10 = math.abs(slot8.function_args[1])

				slot11 = function(slot0, slot1)
					return ChapterConst.MaxColumn * slot0 + slot1
				end

				slot12 = {}
				slot13 = {}

				if slot10 > 0 then
					slot12[slot11(slot7.row, slot7.column)] = slot7
				end

				while next(slot12) do
					slot14 = next(slot12)
					slot15 = slot12[slot14]
					slot12[slot14] = nil

					if math.abs(slot15.row - slot7.row) <= slot10 and math.abs(slot15.column - slot7.column) <= slot10 then
						slot13[slot14] = slot15

						for slot19 = 1, #slot2_0 do
							slot20 = slot15.row + slot2_0[slot19][1]
							slot21 = slot15.column + slot2_0[slot19][2]
							slot22 = slot11(slot20, slot21)

							if not slot13[slot22] then
								slot12[slot22] = {
									row = slot20,
									column = slot21
								}
							end
						end
					end
				end

				for slot17, slot18 in pairs(slot13) do
					slot2[slot17] = slot18
				end
			end
		end
	end

	for slot6, slot7 in pairs(slot2) do
		table.insert(slot1, slot7)
	end

	return slot1
end

slot0_0.GetDefeatCount = function(slot0)
	return slot0.defeatEnemies
end

slot0_0.ExistDivingChampion = function(slot0)
	return _.any(slot0.champions, function (slot0)
		return slot0.flag == ChapterConst.CellFlagDiving
	end)
end

slot0_0.IsSkipPrecombat = function(slot0)
	return slot0:isLoop() and getProxy(ChapterProxy):GetSkipPrecombat()
end

slot0_0.CanActivateAutoFight = function(slot0)
	local slot1, slot2
	slot2 = slot0.id
	slot1 = pg.chapter_template_loop[slot2]

	if slot1 then
		if slot1.fightauto == 1 then
			slot2 = slot0:isLoop()

			if slot2 then
				slot2 = AutoBotCommand.autoBotSatisfied()

				if slot2 then
					if not slot0:existOni() then
						slot2 = not slot0:existBombEnemy()
					end
				end
			end
		else
			slot2 = false
		end
	end

	return slot2
end

slot0_0.IsAutoFight = function(slot0)
	return slot0:CanActivateAutoFight() and getProxy(ChapterProxy):GetChapterAutoFlag(slot0.id) == 1
end

slot0_0.getOperationBuffDescStg = function(slot0)
	for slot4, slot5 in ipairs(slot0.operationBuffList) do
		if pg.benefit_buff_template[slot5].benefit_type == Chapter.OPERATION_BUFF_TYPE_DESC then
			return slot5
		end
	end
end

slot0_0.GetOperationDesc = function(slot0)
	local slot1, slot7
	slot1 = ""

	for slot5, slot6 in ipairs(slot0.operationBuffList) do
		slot7 = pg.benefit_buff_template[slot6]

		if slot7.benefit_type == slot0_0.OPERATION_BUFF_TYPE_DESC then
			slot1 = slot7.desc

			break
		end
	end

	return slot1
end

slot0_0.GetOperationBuffList = function(slot0)
	return slot0.operationBuffList
end

slot0_0.GetAllEnemies = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.cells) do
		if ChapterConst.IsEnemyAttach(slot7.attachment) and (slot1 or slot7.flag ~= ChapterConst.CellFlagDisabled) then
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in pairs(slot0.champions) do
		if slot1 or slot7.flag ~= ChapterConst.CellFlagDisabled then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.GetFleetOfDuty = function(slot0, slot1)
	local slot8
	slot2 = nil

	for slot6, slot7 in ipairs(slot0.fleets) do
		if slot7:isValid() and slot7:getFleetType() == FleetType.Normal then
			slot8 = slot0.duties[slot7.id]
			slot8 = slot8 or 0

			if slot8 == ChapterFleet.DUTY_KILLALL or slot8 == ChapterFleet.DUTY_KILLBOSS and tobool(slot1) or slot8 == ChapterFleet.DUTY_CLEANPATH and not tobool(slot1) then
				return slot7
			end

			slot2 = slot7
		end
	end

	return slot2
end

slot0_0.GetBuffOfLinkAct = function(slot0)
	if slot0:getPlayType() == ChapterConst.TypeDOALink then
		local slot1_1
		slot1_1 = pg.gameset.doa_fever_buff.description

		return _.detect(slot0.buff_list, function (slot0)
			return table.contains(slot1_1, slot0)
		end)
	end
end

slot0_0.GetAttachmentStories = function(slot0)
	local slot2, slot3, slot9, slot10, slot11
	slot2 = 0
	slot3 = nil

	for slot7, slot8 in pairs(slot0.cellAttachments) do
		slot9 = slot0_0.GetEventTemplateByKey("mult_story", slot8.attachmentId)

		if slot9 then
			slot11 = not slot3 or table.equal(slot3, slot9[1])

			assert(slot11, "Not the same Config of Mult_story ID: " .. slot8.attachmentId)

			slot3 = slot3 or slot9[1]
			slot10 = slot0.cells[slot7]

			if slot10 and slot10.flag == ChapterConst.CellFlagDisabled then
				slot2 = slot2 + 1
			end
		end
	end

	return slot3, slot2
end

slot0_0.GetWeather = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0.cells[ChapterCell.Line2Name(slot1 or slot0.fleet.line.row, slot2 or slot0.fleet.line.column)]

	return slot4 and slot4:GetWeatherFlagList() or {}
end

slot0_0.getDisplayEnemyCount = function(slot0)
	local slot3, slot1_1, slot2_1
	slot1_1 = 0

	slot2_1 = function(slot0)
		if slot0.flag ~= ChapterConst.CellFlagDisabled then
			slot1_1 = slot1_1 + 1
		end
	end

	slot3 = {
		[ChapterConst.AttachEnemy] = slot2_1,
		[ChapterConst.AttachElite] = slot2_1,
		[ChapterConst.AttachBox] = function (slot0)
			if pg.box_data_template[slot0.attachmentId].type == ChapterConst.BoxEnemy then
				slot2_1(slot0)
			end
		end
	}

	for slot7, slot8 in pairs(slot0.cells) do
		switch(slot8.attachment, slot3, nil, slot8)
	end

	for slot7, slot8 in ipairs(slot0.champions) do
		slot2_1(slot8)
	end

	return slot1_1
end

slot0_0.getNearestEnemyCell = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = function(slot0, slot1)
		return (slot0.row - slot1.row) * (slot0.row - slot1.row) + (slot0.column - slot1.column) * (slot0.column - slot1.column)
	end

	slot2_1 = nil

	slot3_1 = function(slot0)
		if slot0.flag ~= ChapterConst.CellFlagDisabled and (not slot2_1 or slot1_1(slot0_1.fleet.line, slot0) < slot1_1(slot0_1.fleet.line, slot2_1)) then
			slot2_1 = slot0
		end
	end

	slot4 = {
		[ChapterConst.AttachEnemy] = slot3_1,
		[ChapterConst.AttachElite] = slot3_1,
		[ChapterConst.AttachBox] = function (slot0)
			if pg.box_data_template[slot0.attachmentId].type == ChapterConst.BoxEnemy then
				slot3_1(slot0)
			end
		end
	}

	for slot8, slot9 in pairs(slot0_1.cells) do
		switch(slot9.attachment, slot4, nil, slot9)
	end

	for slot8, slot9 in ipairs(slot0_1.champions) do
		slot3_1(slot9)
	end

	return slot2_1
end

slot0_0.GetRegularFleetIds = function(slot0)
	return _.map(_.filter(slot0.fleets, function (slot0)
		local slot1
		slot1 = slot0:getFleetType()

		return slot1 == FleetType.Normal or slot1 == FleetType.Submarine
	end), function (slot0)
		return slot0.fleetId
	end)
end

slot0_0.NeedSupportSubmarineStage = function(slot0)
	return slot0:IsSupportSubmarineStage() and not table.contains(slot0:getExtraFlags(), ChapterConst.StatusSupportSubmarineFinish)
end

slot0_0.UpdateCellsVisible = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot10
	if not slot0_1:IsFogStage() then
		return
	end

	slot3 = {}

	if slot0_1.fleetVisibleStore[slot1.id] then
		for slot7, slot8 in ipairs(slot0_1.fleetVisibleStore[slot1.id]) do
			slot3[slot8] = defaultValue(slot3[slot8], 0) - 1
		end
	end

	if slot1.isRetreat then
		slot0_1.fleetVisibleStore[slot1.id] = {}
	else
		slot0_1.fleetVisibleStore[slot1.id] = underscore(slot1:GetVisibleRange(slot2)):chain():map(function (slot0)
			return ChapterCell.Line2Name(slot0.row, slot0.column)
		end):filter(function (slot0)
			return tobool(slot0_1.cells[slot0])
		end):value()
	end

	for slot7, slot8 in ipairs(slot0_1.fleetVisibleStore[slot1.id]) do
		slot3[slot8] = defaultValue(slot3[slot8], 0) + 1
	end

	slot4 = {}

	for slot8, slot9 in pairs(slot3) do
		slot10 = slot0_1.cells[slot8]:IsVisible()

		if slot9 < 0 then
			slot0_1.cells[slot8]:UpdateVisible(slot1.id, false)
		elseif slot9 > 0 then
			slot0_1.cells[slot8]:UpdateVisible(slot1.id, true)
		end

		if slot10 ~= slot0_1.cells[slot8]:IsVisible() then
			slot0_1.cellsVisibleCount = slot0_1.cellsVisibleCount + (slot10 and -1 or 1)

			table.insert(slot4, slot8)
		end
	end

	return slot4
end

slot0_0.GetFogStageStrategy = function(slot0)
	slot1 = slot0.cellsVisibleCount * 100 / slot0.cellsCount
	slot2 = nil
	slot6 = "fog_visible_buff"

	for slot6, slot7 in ipairs(slot0:getConfigMiscArg(slot6)) do
		slot8, slot2 = unpack(slot7)

		if slot1 <= slot8 then
			break
		end
	end

	return slot2
end

slot0_0.retreatFleet = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in ipairs(slot0.fleets) do
		if slot7.id == slot1 then
			slot2 = table.remove(slot0.fleets, slot6)

			break
		end
	end

	if slot2 and slot2:getFleetType() == FleetType.Normal then
		slot0.findex = 1
	end

	slot2.isRetreat = true

	slot2:UpdateVisible()
end

return slot0_0
