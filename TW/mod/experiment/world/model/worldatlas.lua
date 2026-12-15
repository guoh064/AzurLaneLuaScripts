local slot0_0
slot0_0 = class("WorldAtlas", import("...BaseEntity"))
slot0_0.Fields = {
	config = "table",
	sairenEntranceList = "table",
	entranceDic = "table",
	replaceDic = "table",
	costMapDic = "table",
	mapDic = "table",
	areaEntranceList = "table",
	achEntranceList = "table",
	pressingMapList = "table",
	markPortDic = "table",
	portEntranceList = "table",
	activeMapId = "number",
	nShopGoodsDic = "table",
	taskMarkDic = "table",
	pressingUnlcokCount = "number",
	world = "table",
	transportDic = "table",
	treasureMarkDic = "table",
	id = "number",
	activeEntranceId = "number",
	delegatedMapDic = "table",
	mapEntrance = "table"
}
slot0_0.EventUpdateProgress = "WorldAtlas.EventUpdateProgress"
slot0_0.EventUpdateActiveEntrance = "WorldAtlas.EventUpdateActiveEntrance"
slot0_0.EventUpdateActiveMap = "WorldAtlas.EventUpdateActiveMap"
slot0_0.EventAddPressingMap = "WorldAtlas.EventAddPressingMap"
slot0_0.EventAddPressingEntrance = "WorldAtlas.EventAddPressingEntrance"
slot0_0.EventUpdatePortMark = "WorldAtlas.EventUpdatePortMark"
slot0_0.EventUpdateNGoodsCount = "WorldAtlas.EventUpdateNGoodsCount"
slot0_0.ScaleShrink = 1
slot0_0.ScaleFull = 2
slot0_0.ScaleExpand = 3
slot0_0.ScaleHalf = 4
slot0_0.Scales = {
	slot0_0.ScaleShrink,
	slot0_0.ScaleHalf,
	slot0_0.ScaleFull
}

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)

	slot0.id = slot1

	assert(pg.world_expedition_data_by_map[slot0.id], "world_expedition_data_by_map missing: " .. slot0.id)

	slot0.config = pg.world_expedition_data_by_map[slot0.id]

	slot0:BuildEntranceDic()
end

slot0_0.Build = function(slot0)
	slot0.entranceDic = {}
	slot0.mapDic = {}
	slot0.taskMarkDic = {}
	slot0.treasureMarkDic = {}
	slot0.sairenEntranceList = {}
	slot0.costMapDic = {}
	slot0.delegatedMapDic = {}
	slot0.pressingMapList = {}
	slot0.transportDic = {}
	slot0.markPortDic = {}
end

slot0_0.Dispose = function(slot0)
	WPool:ReturnMap(slot0.entranceDic)
	WPool:ReturnMap(slot0.mapDic)
	slot0:Clear()
end

slot0_0.NewEntrance = function(slot0, slot1)
	slot2 = WPool:Get(WorldEntrance)

	slot2:Setup(slot1, slot0)

	slot0.entranceDic[slot1] = slot2

	return slot2
end

slot0_0.NewMap = function(slot0, slot1)
	slot2 = WPool:Get(WorldMap)

	slot2:Setup(slot1)

	slot0.mapDic[slot1] = slot2

	return slot2
end

slot0_0.BuildEntranceDic = function(slot0_1)
	local slot1_1
	slot1_1 = {
		{
			name = "step",
			field = "stage_chapter"
		},
		{
			name = "task",
			field = "task_chapter"
		},
		{
			name = "treasure",
			field = "teasure_chapter"
		}
	}
	slot0_1.mapEntrance = {}
	slot0_1.areaEntranceList = {}
	slot0_1.portEntranceList = {}
	slot0_1.achEntranceList = {}
	slot0_1.replaceDic = {
		step = {},
		task = {},
		treasure = {},
		open = {
			{},
			{}
		}
	}

	_.each(pg.world_chapter_colormask.all, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		slot1 = pg.world_chapter_colormask[slot0]

		if slot1.world ~= slot0_1.id then
			return
		end

		slot2 = slot0_1:NewEntrance(slot0)
		slot3 = slot2:GetAreaId()
		slot0_1.areaEntranceList[slot3] = slot0_1.areaEntranceList[slot3] or {}

		table.insert(slot0_1.areaEntranceList[slot3], slot0)

		if slot2:HasPort() then
			slot4 = slot2:GetPortId()
			slot0_1.portEntranceList[slot4] = slot0_1.portEntranceList[slot4] or {}

			table.insert(slot0_1.portEntranceList[slot4], slot0)
		end

		for slot7, slot8 in ipairs(slot1_1) do
			for slot12, slot13 in ipairs(slot2.config[slot8.field]) do
				if slot8.name == "step" then
					for slot17 = slot13[1], slot13[2] do
						slot0_1.replaceDic[slot8.name][slot17] = slot0_1.replaceDic[slot8.name][slot17] or {}
						slot0_1.replaceDic[slot8.name][slot17][slot0] = slot2
					end
				else
					slot0_1.replaceDic[slot8.name][slot13[1]] = slot0_1.replaceDic[slot8.name][slot13[1]] or {}
					slot0_1.replaceDic[slot8.name][slot13[1]][slot0] = slot2
				end
			end
		end

		if #slot2.config.normal_target > 0 or #slot2.config.cryptic_target > 0 then
			table.insert(slot0_1.achEntranceList, slot2)
		end

		slot4 = slot1.chapter
		slot5 = slot0_1:NewMap(slot4)
		slot0_1.mapEntrance[slot4] = slot2
		slot0_1.replaceDic.open[1][slot5.config.open_stage[1]] = slot0_1.replaceDic.open[1][slot5.config.open_stage[1]] or {}
		slot0_1.replaceDic.open[1][slot5.config.open_stage[1]][slot0] = 1
		slot0_1.replaceDic.open[2][slot5.config.open_stage[2]] = slot0_1.replaceDic.open[2][slot5.config.open_stage[2]] or {}
		slot0_1.replaceDic.open[2][slot5.config.open_stage[2]][slot0] = 1
	end)
end

slot0_0.GetEntrance = function(slot0, slot1)
	return slot0.entranceDic[slot1]
end

slot0_0.SetActiveEntrance = function(slot0, slot1)
	if slot0.activeEntranceId ~= slot1.id then
		slot0.activeEntranceId = slot1.id

		slot0:DispatchEvent(slot0_0.EventUpdateActiveEntrance, slot1)
	end
end

slot0_0.GetActiveEntrance = function(slot0)
	return slot0.activeEntranceId and slot0:GetEntrance(slot0.activeEntranceId)
end

slot0_0.GetMap = function(slot0, slot1)
	if not slot0.mapDic[slot1] then
		slot0:NewMap(slot1)
	end

	return slot0.mapDic[slot1]
end

slot0_0.SetActiveMap = function(slot0, slot1)
	if slot0.activeMapId ~= slot1.id then
		slot0.activeMapId = slot1.id

		slot0:DispatchEvent(slot0_0.EventUpdateActiveMap, slot1)
	end
end

slot0_0.GetActiveMap = function(slot0)
	return slot0.activeMapId and slot0:GetMap(slot0.activeMapId)
end

slot0_0.GetDiscoverRate = function(slot0)
	return 0
end

slot0_0.CheckMapActive = function(slot0, slot1)
	slot2 = slot0:GetMap(slot1)

	assert(slot2, "map not exist: " .. slot1)

	return slot2.active or _.any(_.values(slot0:GetPartMaps(slot1)), function (slot0)
		return slot0.active
	end)
end

slot0_0.GetAtlasPixelSize = function(slot0)
	return Vector2(slot0.config.size[1], slot0.config.size[2])
end

slot0_0.GetAchEntranceList = function(slot0)
	return slot0.achEntranceList
end

slot0_0.GetOpenEntranceDic = function(slot0, slot1)
	return slot0.replaceDic.open[nowWorld():GetRealm()][slot1] or {}
end

slot0_0.GetStepDic = function(slot0, slot1)
	return slot0.replaceDic.step[slot1] or {}
end

slot0_0.GetTaskDic = function(slot0, slot1)
	return slot0.replaceDic.task[slot1] or {}
end

slot0_0.GetTreasureDic = function(slot0, slot1)
	return slot0.replaceDic.treasure[slot1] or {}
end

slot0_0.UpdateProgress = function(slot0, slot1, slot2)
	local slot3, slot7, slot11
	slot3 = {}

	for slot7 = slot1 + 1, slot2 do
		slot11 = slot7

		for slot11 in pairs(slot0:GetOpenEntranceDic(slot11)) do
			slot3[slot11] = 1
		end
	end

	slot0:DispatchEvent(slot0_0.EventUpdateProgress, slot3)

	slot3 = {}
	slot7 = slot2

	for slot7 in pairs(slot0:GetStepDic(slot7)) do
		slot3[slot7] = 1
	end

	slot7 = slot1

	for slot7 in pairs(slot0:GetStepDic(slot7)) do
		slot3[slot7] = (slot3[slot7] or 0) - 1
	end

	for slot7, slot8 in pairs(slot3) do
		if slot8 ~= 0 then
			slot0.entranceDic[slot7]:UpdateDisplayMarks("step", slot8 > 0)
		end
	end
end

slot0_0.UpdateTask = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = slot1:isAlive()
	slot3 = (slot2 and 1 or 0) - (slot0.taskMarkDic[slot1.id] and 1 or 0)
	slot0.taskMarkDic[slot1.id] = slot2

	if slot3 == 0 then
		return
	end

	slot4 = false
	slot8 = slot1.id

	for slot8 in pairs(slot0:GetTaskDic(slot8)) do
		slot4 = true

		if slot1.config.type == 0 then
			slot0.entranceDic[slot8]:UpdateDisplayMarks("task_main", slot3 > 0)
		elseif slot1.config.type == 6 then
			slot0.entranceDic[slot8]:UpdateDisplayMarks("task_collecktion", slot3 > 0)
		else
			slot0.entranceDic[slot8]:UpdateDisplayMarks("task", slot3 > 0)
		end
	end

	slot5 = slot1:GetFollowingEntrance()

	if slot5 and not slot4 then
		if slot1.config.type == 0 then
			slot0.entranceDic[slot5]:UpdateDisplayMarks("task_following_main", slot3 > 0)
		elseif slot1.config.type == 7 then
			slot0.entranceDic[slot5]:UpdateDisplayMarks("task_following_boss", slot3 > 0)
		else
			slot0.entranceDic[slot5]:UpdateDisplayMarks("task_following", slot3 > 0)
		end
	end
end

slot0_0.UpdateTreasure = function(slot0, slot1)
	local slot2, slot4, slot5, slot6
	slot2 = nowWorld()
	slot4 = slot2:GetInventoryProxy():GetItemCount(slot1)
	slot5 = (slot4 > 0 and 1 or 0) - (slot0.treasureMarkDic[slot1] and 1 or 0)
	slot0.treasureMarkDic[slot1] = slot4 > 0

	if slot5 ~= 0 then
		slot6 = slot2:FindTreasureEntrance(slot1)

		if pg.world_item_data_template[slot1].usage_arg[1] == 1 then
			slot6:UpdateDisplayMarks("treasure_sairen", slot5 > 0)
		else
			slot6:UpdateDisplayMarks("treasure", slot5 > 0)
		end
	end
end

slot0_0.SetDelegatedMarkList = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.delegatedMapDic) do
		slot0:GetMap(slot5):UpdateDeteagtedMark(false)
	end

	slot0.delegatedMapDic = {}

	for slot5, slot6 in ipairs(slot1) do
		slot0.delegatedMapDic[slot6] = true

		slot0:GetMap(slot6):UpdateDeteagtedMark(true)
	end
end

slot0_0.SetPressingMarkList = function(slot0_1, slot1)
	local slot2_1
	_.each(slot0_1.pressingMapList, function (slot0)
		slot0_1:GetMap(slot0):UpdatePressingMark(false)
	end)

	slot2_1 = 0
	slot0_1.pressingMapList = slot1

	_.each(slot0_1.pressingMapList, function (slot0)
		local slot1
		slot0_1:GetMap(slot0):UpdatePressingMark(true)

		slot1 = slot0_1.mapEntrance[slot0]

		if slot1 and not slot1:HasPort() then
			slot2_1 = slot2_1 + 1
		end
	end)

	slot0_1.pressingUnlcokCount = slot2_1

	slot0_1:BuildTransportDic()
end

slot0_0.BuildTransportDic = function(slot0)
	slot0.transportDic = {}

	for slot4, slot5 in pairs(slot0.entranceDic) do
		if slot5:IsPressing() then
			slot0.transportDic[slot4] = true

			for slot9 in pairs(slot5.transportDic) do
				slot0.transportDic[slot9] = true
			end
		end
	end

	if nowWorld():IsReseted() then
		slot0:AddPortTransportDic()
	end
end

slot0_0.AddPortTransportDic = function(slot0)
	for slot4, slot5 in pairs(slot0.portEntranceList) do
		for slot9, slot10 in ipairs(slot5) do
			slot0.transportDic[slot10] = true
		end
	end
end

slot0_0.MarkMapTransport = function(slot0, slot1)
	local slot2
	slot2 = slot0.mapEntrance[slot1]

	if slot2 then
		slot0.transportDic[slot2.id] = true
	end
end

slot0_0.AddDelegatedMap = function(slot0, slot1)
	assert(not slot0.delegatedMapDic[slot1], "already delegated map: " .. slot1)

	slot0.delegatedMapDic[slot1] = true
	slot0.costMapDic[slot1] = true
	slot2 = slot0:GetMap(slot1)

	slot2:UpdateDeteagtedMark(true)

	slot2.isCost = true

	slot0:AddPressingMap(slot1)
end

slot0_0.AddPressingMap = function(slot0, slot1_1)
	local slot2, slot3
	if _.any(slot0.pressingMapList, function (slot0)
		return slot0 == slot1_1
	end) then
		return
	else
		slot0:GetMap(slot1_1):UpdatePressingMark(true)
		table.insert(slot0.pressingMapList, slot1_1)

		slot2 = slot0.mapEntrance[slot1_1]

		if slot2 then
			slot3 = {}
			slot0.transportDic[slot2.id] = true
			slot3[slot2.id] = true

			for slot7 in pairs(slot2.transportDic) do
				if not slot0.transportDic[slot7] then
					slot0.transportDic[slot7] = true
					slot3[slot7] = true
				end
			end

			slot0:DispatchEvent(slot0_0.EventAddPressingEntrance, slot3)

			if not slot2:HasPort() then
				slot0.pressingUnlcokCount = slot0.pressingUnlcokCount + 1

				slot0:UpdateUnlockCountPortMark()
			end
		end

		slot0:DispatchEvent(slot0_0.EventAddPressingMap, slot1_1)
	end
end

slot0_0.GetPressingUnlockCount = function(slot0)
	return slot0.pressingUnlcokCount
end

slot0_0.GetPressingUnlockRecordCount = function(slot0, slot1)
	return PlayerPrefs.GetInt(string.format("world_new_shop_unlock_count_in_port_%d_%d_%d", getProxy(PlayerProxy):getRawData().id, nowWorld().activateCount, slot1), -1)
end

slot0_0.SetPressingUnlockRecordCount = function(slot0, slot1, slot2)
	return PlayerPrefs.SetInt(string.format("world_new_shop_unlock_count_in_port_%d_%d_%d", getProxy(PlayerProxy):getRawData().id, nowWorld().activateCount, slot1), slot2)
end

slot0_0.SetSairenEntranceList = function(slot0_1, slot1)
	_.each(slot0_1.sairenEntranceList, function (slot0)
		local slot1
		slot1 = slot0_1:GetEntrance(slot0)

		slot1:UpdateSairenMark(false)
		slot1:UpdateDisplayMarks("sairen", false)
	end)

	slot0_1.sairenEntranceList = slot1

	_.each(slot0_1.sairenEntranceList, function (slot0)
		local slot1
		slot1 = slot0_1:GetEntrance(slot0)

		slot1:UpdateSairenMark(true)
		slot1:UpdateDisplayMarks("sairen", true)
	end)
end

slot0_0.RemoveSairenEntrance = function(slot0, slot1)
	local slot2
	slot2 = table.indexof(slot0.sairenEntranceList, slot1.id)

	if slot2 then
		table.remove(slot0.sairenEntranceList, slot2)
		slot1:UpdateSairenMark(false)
		slot1:UpdateDisplayMarks("sairen", false)
	end
end

slot0_0.SetCostMapList = function(slot0_1, slot1)
	for slot5, slot6 in pairs(slot0_1.costMapDic) do
		slot0_1:GetMap(slot5).isCost = false
	end

	slot0_1.costMapDic = {}

	_.each(slot1, function (slot0)
		slot0_1.costMapDic[slot0.random_id] = true
		slot0_1:GetMap(slot0.random_id).isCost = true
	end)
end

slot0_0.UpdateCostMap = function(slot0, slot1, slot2)
	if not slot0.costMapDic[slot1] and slot2 then
		nowWorld():ClearAllFleetDefeatEnemies()
	end

	slot0.costMapDic[slot1] = slot2
end

slot0_0.SetPortMarkList = function(slot0, slot1, slot2)
	slot0.markPortDic.goods = {}

	for slot6, slot7 in ipairs(slot1) do
		slot0.markPortDic.goods[slot7] = true
	end

	slot0.markPortDic.new = {}

	for slot6, slot7 in ipairs(slot2) do
		slot0.markPortDic.new[slot7] = true
	end
end

slot0_0.UpdatePortMark = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot0.portEntranceList[slot1] then
		return
	end

	slot4 = nil

	if slot2 ~= nil and tobool(slot0.markPortDic.goods[slot1]) ~= slot2 then
		slot0.markPortDic.goods[slot1] = slot2
		slot4 = slot4 or {}

		for slot8, slot9 in ipairs(slot0.portEntranceList[slot1]) do
			slot4[slot9] = true
		end
	end

	if slot3 ~= nil and tobool(slot0.markPortDic.new[slot1]) ~= slot3 then
		slot0.markPortDic.new[slot1] = slot3
		slot4 = slot4 or {}

		for slot8, slot9 in ipairs(slot0.portEntranceList[slot1]) do
			slot4[slot9] = true
		end
	end

	if slot4 and not nowWorld():UsePortNShop() then
		slot0:DispatchEvent(slot0_0.EventUpdatePortMark, slot4)
	end
end

slot0_0.InitPortMarkNShopList = function(slot0)
	local slot8, slot9
	slot1 = slot0:GetPressingUnlockCount()
	slot0.markPortDic.newGoods = {}

	for slot5, slot6 in pairs(slot0.nShopGoodsDic) do
		slot7 = Goods.Create({
			id = slot5,
			count = slot6
		}, Goods.TYPE_WORLD_NSHOP)
		slot8 = slot7:getConfig("port_id")
		slot9 = slot7:getConfig("unlock_num")
		slot10 = slot0:GetPressingUnlockRecordCount(slot8)

		if slot7:canPurchase() and slot10 < slot9 and slot9 <= slot1 then
			slot0.markPortDic.newGoods[slot8] = true
		end
	end
end

slot0_0.UpdateUnlockCountPortMark = function(slot0)
	local slot1, slot7
	if not nowWorld():UsePortNShop() then
		return
	end

	slot1 = slot0.markPortDic.newGoods

	slot0:InitPortMarkNShopList()

	for slot5, slot6 in ipairs(underscore.keys(slot0.portEntranceList)) do
		if tobool(slot1[slot6]) ~= tobool(slot0.markPortDic.newGoods[slot6]) then
			slot7 = {}

			for slot11, slot12 in ipairs(slot0.portEntranceList[slot6]) do
				slot7[slot12] = true
			end
		end
	end

	if changeDic then
		slot0:DispatchEvent(slot0_0.EventUpdatePortMark, changeDic)
	end
end

slot0_0.UpdatePortMarkNShop = function(slot0, slot1, slot2)
	local slot3
	if not slot0.portEntranceList[slot1] then
		return
	end

	if tobool(slot0.markPortDic.newGoods[slot1]) ~= slot2 then
		slot0.markPortDic.newGoods[slot1] = slot2

		if nowWorld():UsePortNShop() then
			slot3 = {}

			for slot7, slot8 in ipairs(slot0.portEntranceList[slot1]) do
				slot3[slot8] = true
			end

			slot0:DispatchEvent(slot0_0.EventUpdatePortMark, slot3)
		end
	end
end

slot0_0.GetAnyPortMarkNShop = function(slot0)
	for slot4, slot5 in pairs(slot0.markPortDic.newGoods) do
		if slot5 then
			return true
		end
	end

	return false
end

slot0_0.InitWorldNShopGoods = function(slot0, slot1)
	slot0.nShopGoodsDic = {}

	for slot5, slot6 in ipairs(pg.world_newshop_data.all) do
		slot0.nShopGoodsDic[slot6] = 0
	end

	for slot5, slot6 in ipairs(slot1) do
		assert(slot0.nShopGoodsDic[slot6.goods_id], "without this good in id " .. slot6.goods_id)

		slot0.nShopGoodsDic[slot6.goods_id] = slot0.nShopGoodsDic[slot6.goods_id] + slot6.count
	end
end

slot0_0.UpdateNShopGoodsCount = function(slot0, slot1, slot2)
	assert(slot0.nShopGoodsDic[slot1], "without this goods:" .. slot1)

	if slot2 ~= 0 then
		slot0.nShopGoodsDic[slot1] = slot0.nShopGoodsDic[slot1] + slot2

		slot0:DispatchEvent(slot0_0.EventUpdateNGoodsCount, slot1, slot0.nShopGoodsDic[slot1])
	end
end

slot0_0.GetEntrancePortInfo = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetEntrance(slot1)
	slot3 = slot2:GetPortId()

	if nowWorld():UsePortNShop() then
		return slot0.transportDic[slot2.id], slot0.markPortDic.newGoods[slot3], slot0.markPortDic.newGoods[slot3]
	else
		return slot0.transportDic[slot2.id], slot0.markPortDic.goods[slot3], slot0.markPortDic.new[slot3]
	end
end

return slot0_0
