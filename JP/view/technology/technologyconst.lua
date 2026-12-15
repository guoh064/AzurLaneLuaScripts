local slot0_0
slot0_0 = class("TechnologyConst")
slot0_0.OPEN_TECHNOLOGY_TREE_SCENE = "TechnologyConst:OPEN_TECHNOLOGY_TREE_SCENE"
slot0_0.OPEN_SHIP_BUFF_DETAIL = "TechnologyConst:OPEN_SHIP_BUFF_DETAIL"
slot0_0.OPEN_TECHNOLOGY_NATION_LAYER = "TechnologyConst:OPEN_TECHNOLOGY_NATION_LAYER"
slot0_0.CLOSE_TECHNOLOGY_NATION_LAYER = "TechnologyConst:CLOSE_TECHNOLOGY_NATION_LAYER"
slot0_0.CLOSE_TECHNOLOGY_NATION_LAYER_NOTIFICATION = "TechnologyConst:CLOSE_TECHNOLOGY_NATION_LAYER_NOTIFICATION"
slot0_0.OPEN_ALL_BUFF_DETAIL = "TechnologyConst:OPEN_ALL_BUFF_DETAIL"
slot0_0.UPDATE_REDPOINT_ON_TOP = "TechnologyConst:UPDATE_REDPOINT_ON_TOP"
slot0_0.CLICK_UP_TEC_BTN = "TechnologyConst:CLICK_UP_TEC_BTN"
slot0_0.START_TEC_BTN_SUCCESS = "TechnologyConst:START_TEC_BTN_SUCCESS"
slot0_0.FINISH_UP_TEC = "TechnologyConst:FINISH_UP_TEC"
slot0_0.FINISH_TEC_SUCCESS = "TechnologyConst:FINISH_TEC_SUCCESS"
slot0_0.GOT_TEC_CAMP_AWARD = "TechnologyConst:GOT_TEC_CAMP_AWARD"
slot0_0.GOT_TEC_CAMP_AWARD_ONESTEP = "TechnologyConst:GOT_TEC_CAMP_AWARD_ONESTEP"
slot0_0.SET_TEC_ATTR_ADDITION_FINISH = "TechnologyConst:SET_TEC_ATTR_ADDITION_FINISH"
slot0_0.SHIP_LEVEL_FOR_BUFF = 120
slot0_0.AtlasName = "ui/technologytreeui_atlas"
slot0_0.QUEUE_TOTAL_COUNT = 5
slot0_0.NationOrder = {
	Nation.US,
	Nation.EN,
	Nation.JP,
	Nation.DE,
	Nation.CN,
	Nation.SN,
	Nation.FF,
	Nation.MNF,
	Nation.ITA,
	Nation.NL,
	Nation.LDP
}
slot0_0.NationResName = {
	"nation_all_",
	"nation_baiying_",
	"nation_huangjia_",
	"nation_chongying_",
	"nation_tiexue_",
	"nation_donghuang_",
	"nation_beilian_",
	"nation_ziyou_",
	"nation_weixi_",
	"nation_sading_",
	"nation_yujinwangguo_",
	"nation_jinghuanlianmeng_"
}

if LOCK_NATION_HNLMS then
	table.removebyvalue(slot0_0.NationOrder, Nation.NL)
	table.removebyvalue(slot0_0.NationResName, "nation_yujinwangguo_")
end

slot0_0.TECH_NATION_ATTRS = {
	AttributeType.Durability,
	AttributeType.Cannon,
	AttributeType.Torpedo,
	AttributeType.AntiAircraft,
	AttributeType.Air,
	AttributeType.Reload,
	AttributeType.Armor,
	AttributeType.Hit,
	AttributeType.Dodge,
	AttributeType.Speed,
	AttributeType.Luck,
	AttributeType.AntiSub
}

slot0_0.GetNationSpriteByIndex = function(slot0)
	return GetSpriteFromAtlas(slot0_0.AtlasName, slot0_0.NationResName[slot0] .. "01"), GetSpriteFromAtlas(slot0_0.AtlasName, slot0_0.NationResName[slot0] .. "02")
end

slot0_0.TypeOrder = {
	{
		ShipType.QuZhu
	},
	{
		ShipType.QingXun
	},
	{
		ShipType.ZhongXun,
		ShipType.ChaoXun
	},
	{
		ShipType.QingHang,
		ShipType.ZhengHang
	},
	{
		ShipType.ZhanXun,
		ShipType.ZhanLie
	},
	{
		ShipType.QianTing,
		ShipType.QianMu
	},
	{
		ShipType.WeiXiu,
		ShipType.ZhongPao,
		ShipType.Yunshu,
		ShipType.HangZhan,
		ShipType.FengFanS,
		ShipType.FengFanV,
		ShipType.FengFanM
	}
}
slot0_0.TypeResName = {
	"type_qvzhu_",
	"type_qingxun_",
	"type_zhongxun_",
	"type_hangmu_",
	"type_zhanlie_",
	"type_qianting_",
	"type_other_",
	"type_all_"
}

slot0_0.GetTypeSpriteByIndex = function(slot0)
	return GetSpriteFromAtlas(slot0_0.AtlasName, slot0_0.TypeResName[slot0] .. "01"), GetSpriteFromAtlas(slot0_0.AtlasName, slot0_0.TypeResName[slot0] .. "02")
end

slot0_0.ClassToGroupIDList = function()
	local slot0, slot6
	slot0 = {}

	for slot4, slot5 in ipairs(pg.fleet_tech_ship_template.all) do
		slot6 = pg.fleet_tech_ship_template[slot5].class

		if slot0[slot6] then
			table.insert(slot0[slot6], slot5)
		else
			slot0[slot6] = {
				slot5
			}
		end
	end

	return slot0
end

slot0_0.GetOrderClassList = function()
	local slot0, slot6
	slot0 = {}

	for slot4, slot5 in ipairs(pg.fleet_tech_ship_class.all) do
		slot6 = pg.fleet_tech_ship_class[slot5].nation

		if slot6 ~= Nation.META and slot6 ~= Nation.MOT then
			table.insert(slot0, slot5)
		end
	end

	table.sort(slot0, function (slot0, slot1)
		local slot2, slot3
		slot2 = pg.fleet_tech_ship_class[slot0]
		slot3 = pg.fleet_tech_ship_class[slot1]
		slot4 = nil

		return slot2.t_level == slot3.t_level and slot3.t_level_1 < slot2.t_level_1 or slot3.t_level < slot2.t_level
	end)

	return slot0
end

slot0_0.MetaClassConfig = nil
slot0_0.MotClassConfig = nil

slot0_0.CreateMetaClassConfig = function()
	local slot5, slot7, slot8, slot9, slot10, slot11, slot6_1
	if slot0_0.MetaClassConfig or slot0_0.MotClassConfig then
		return
	end

	for slot3, slot4 in ipairs(pg.fleet_tech_ship_class.all) do
		slot5 = pg.fleet_tech_ship_class[slot4]
		slot6_1 = slot5.nation

		if slot6_1 == Nation.META then
			if slot0_0.MetaClassConfig == nil then
				slot0_0.MetaClassConfig = {}
			end

			slot7 = slot5.t_level
			slot8 = "meta_class_t_level_" .. slot7

			if slot0_0.MetaClassConfig[slot8] == nil then
				slot0_0.MetaClassConfig[slot8] = {}
			end

			if slot0_0.MetaClassConfig[slot8].ships == nil then
				slot0_0.MetaClassConfig[slot8].ships = {}
			end

			slot9 = i18n(slot8)
			slot10 = slot5.t_level_1

			if slot0_0.MetaClassConfig[slot8].ships[slot10] == nil then
				slot0_0.MetaClassConfig[slot8].ships[slot10] = {}
			end

			if slot0_0.MetaClassConfig[slot8].indexList == nil then
				slot0_0.MetaClassConfig[slot8].indexList = {}
			end

			if not table.contains(slot0_0.MetaClassConfig[slot8].indexList, slot10) then
				table.insert(slot0_0.MetaClassConfig[slot8].indexList, slot10)
			end

			slot11 = slot0_0.MetaClassConfig[slot8]
			slot11.id = slot8
			slot11.name = slot9
			slot11.nation = slot6_1
			slot11.t_level = slot7

			table.insert(slot11.ships[slot10], slot5.ships[1])
		elseif slot6_1 == Nation.MOT then
			if slot0_0.MotClassConfig == nil then
				slot0_0.MotClassConfig = {}
			end

			slot7 = slot5.t_level
			slot8 = "mot_class_t_level_" .. slot7

			if slot0_0.MotClassConfig[slot8] == nil then
				slot0_0.MotClassConfig[slot8] = {}
			end

			if slot0_0.MotClassConfig[slot8].ships == nil then
				slot0_0.MotClassConfig[slot8].ships = {}
			end

			slot9 = i18n(slot8)
			slot10 = slot5.t_level_1

			if slot0_0.MotClassConfig[slot8].ships[slot10] == nil then
				slot0_0.MotClassConfig[slot8].ships[slot10] = {}
			end

			if slot0_0.MotClassConfig[slot8].indexList == nil then
				slot0_0.MotClassConfig[slot8].indexList = {}
			end

			if not table.contains(slot0_0.MotClassConfig[slot8].indexList, slot10) then
				table.insert(slot0_0.MotClassConfig[slot8].indexList, slot10)
			end

			slot11 = slot0_0.MotClassConfig[slot8]
			slot11.id = slot8
			slot11.name = slot9
			slot11.nation = slot6_1
			slot11.t_level = slot7

			table.insert(slot11.ships[slot10], slot5.ships[1])
		end
	end

	if slot0_0.MetaClassConfig then
		for slot3, slot4 in pairs(slot0_0.MetaClassConfig) do
			slot6_1 = {}

			for slot10, slot11 in ipairs(slot4.indexList) do
				_.each(slot4.ships[slot11], function (slot0)
					table.insert(slot6_1, slot0)
				end)
			end

			slot4.ships = slot6_1
		end
	end

	if slot0_0.MotClassConfig then
		for slot3, slot4 in pairs(slot0_0.MotClassConfig) do
			local slot6_1_1
			slot6_1_1 = {}

			for slot10, slot11 in ipairs(slot4.indexList) do
				_.each(slot4.ships[slot11], function (slot0)
					table.insert(slot6_1_1, slot0)
				end)
			end

			slot4.ships = slot6_1_1
		end
	end
end

slot0_0.GetOrderMetaClassList = function(slot0_1)
	local slot1, slot3, slot9, slot10
	slot1 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(pg.gameset.meta_tech_sort.description) do
		for slot12, slot13 in pairs(slot0_0.MetaClassConfig) do
			if slot8 == slot13.t_level then
				table.insert(slot3, slot13)

				break
			end
		end
	end

	for slot7, slot8 in ipairs(slot3) do
		slot9 = slot8.ships
		slot10 = nil

		if #((not slot0_1 or #slot0_1 == 0) and slot9 or _.select(slot9, function (slot0)
			return table.contains(slot0_1, slot0_0.GetShipTypeByGroupID(slot0))
		end)) > 0 then
			table.insert(slot1, slot8.id)
		end
	end

	return slot1
end

slot0_0.GetOrderMotClassList = function(slot0_1)
	local slot1, slot3, slot9, slot10
	slot1 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(pg.gameset.tech_sort_mot.description) do
		for slot12, slot13 in pairs(slot0_0.MotClassConfig) do
			if slot8 == slot13.t_level then
				table.insert(slot3, slot13)

				break
			end
		end
	end

	for slot7, slot8 in ipairs(slot3) do
		slot9 = slot8.ships
		slot10 = nil

		if #((not slot0_1 or #slot0_1 == 0) and slot9 or _.select(slot9, function (slot0)
			return table.contains(slot0_1, slot0_0.GetShipTypeByGroupID(slot0))
		end)) > 0 then
			table.insert(slot1, slot8.id)
		end
	end

	return slot1
end

slot0_0.GetMetaClassConfig = function(slot0, slot1_1)
	local slot2, slot3, slot4
	slot2 = slot0_0.MetaClassConfig[slot0]
	slot3 = slot2.ships
	slot4 = nil

	return {
		id = slot2.id,
		name = slot2.name,
		nation = slot2.nation,
		ships = (not slot1_1 or #slot1_1 == 0) and slot3 or _.select(slot3, function (slot0)
			return table.contains(slot1_1, slot0_0.GetShipTypeByGroupID(slot0))
		end)
	}
end

slot0_0.GetMotClassConfig = function(slot0, slot1_1)
	local slot2, slot3, slot4
	slot2 = slot0_0.MotClassConfig[slot0]
	slot3 = slot2.ships
	slot4 = nil

	return {
		id = slot2.id,
		name = slot2.name,
		nation = slot2.nation,
		ships = (not slot1_1 or #slot1_1 == 0) and slot3 or _.select(slot3, function (slot0)
			return table.contains(slot1_1, slot0_0.GetShipTypeByGroupID(slot0))
		end)
	}
end

slot0_0.GetShipTypeByGroupID = function(slot0)
	return ShipGroup.getDefaultShipConfig(slot0).type
end

slot0_0.isNormalActOn = function()
	local slot0, slot1, slot2, slot3, slot4, slot5
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_GUIDE_TASKS)
	slot1 = slot0 and not slot0:isEnd()
	slot2 = false
	slot3 = false

	if slot1 then
		local slot7_1
		slot4 = slot0:getConfig("config_data")[1]
		slot5 = getProxy(ChapterProxy):getChapterById(slot4)
		slot2 = slot5 and slot5:isClear()
		slot7_1 = getProxy(TaskProxy)
		slot3 = _.any(_.flatten(slot0:getConfig("config_data")[3]), function (slot0)
			local slot1, slot2
			slot1 = slot7_1
			slot2 = slot1
			slot1 = slot1.getTaskById(slot2, slot0)

			return slot1 and slot1:isFinish() and not slot1:isReceive()
		end)
	end

	return slot1 and slot2, slot3
end

slot0_0.isTecActOn = function()
	local slot6, slot9, slot3_1, slot8_1, slot10_1
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "ShipBluePrintMediator") then
		return false
	end

	slot3_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP)

	if not (slot3_1 and not slot3_1:isEnd()) then
		return false
	end

	slot6 = getProxy(ChapterProxy):getChapterById(slot3_1:getConfig("config_data")[1])

	if not (slot6 and slot6:isClear()) then
		return false
	end

	slot8_1 = getProxy(TaskProxy)

	if slot3_1.data1 ~= 0 and slot3_1.data2 ~= 0 then
		slot10_1 = slot8_1:getTaskById(slot3_1:getConfig("config_data")[3][slot3_1.data1][2])

		if slot10_1 and slot10_1:isReceive() and #slot3_1.data1_list + slot3_1.data2 + 1 == #slot3_1:getConfig("config_data")[3] + 1 then
			return false
		end
	end

	slot9 = false

	if slot3_1.data1 == 0 then
		slot9 = true
	else
		slot10_1 = slot3_1:getConfig("config_data")[3][slot3_1.data1]
		slot9 = underscore.any({
			function ()
				return underscore.any(slot10_1[1], function (slot0)
					local slot1, slot2
					slot1 = slot8_1
					slot2 = slot1
					slot1 = slot1.getTaskVO(slot2, slot0)

					return slot1 and slot1:getTaskStatus() == 1
				end)
			end,
			function ()
				local slot0, slot1
				slot0 = slot8_1
				slot1 = slot0
				slot0 = slot0.getTaskVO(slot1, slot10_1[2])

				return slot0 and slot0:getTaskStatus() == 1
			end,
			function ()
				local slot0
				slot0 = slot8_1:getTaskVO(slot10_1[2])

				if slot0 and slot0:isReceive() then
					return #slot3_1.data1_list + slot3_1.data2 + 1 < #slot3_1:getConfig("config_data")[3] + 1
				else
					return false
				end
			end
		}, function (slot0)
			return slot0()
		end)
	end

	return true, slot9
end

return slot0_0
