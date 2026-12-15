slot0 = class("Summary", import(".BaseVO"))

slot0.Ctor = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot15, slot16, slot18, slot10_1
	slot2 = pg.TimeMgr.GetInstance()
	slot0_1.name = getProxy(PlayerProxy):getData().name
	slot0_1.registerTime = slot2:STimeDescC(slot1.register_date, "%Y.%m.%d")
	slot4 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY):getStartTime()
	slot0_1.days = math.max(math.ceil((slot4 - slot1.register_date) / 86400), 0) + 1
	slot5 = getProxy(UserProxy):getRawData()
	slot6 = getProxy(ServerProxy):getRawData()[slot5 and slot5.server or 0]
	slot0_1.serverName = slot6 and slot6.name or ""
	slot7 = math.max(slot1.chapter_id, 101)
	slot8 = pg.chapter_template[slot7]

	if PLATFORM_CODE == PLATFORM_US and slot8.model == ChapterConst.TypeMainSub then
		slot0_1.chapterName = pg.chapter_template[slot7 - 1].chapter_name .. " " .. slot8.name
	else
		slot0_1.chapterName = slot8.chapter_name .. " " .. slot8.name
	end

	slot0_1.guildName = slot1.guild_name
	slot0_1.proposeCount = slot1.marry_number
	slot0_1.medalCount = slot1.medal_number
	slot0_1.furnitureCount = slot1.furniture_number
	slot0_1.furnitureWorth = slot1.furniture_worth
	slot0_1.flagShipId = slot1.character_id
	slot0_1.firstLadyId = slot1.first_lady_id
	slot0_1.isProPose = slot0_1.proposeCount > 0
	slot0_1.firstProposeName = ""

	if slot0_1.firstLadyId > 0 then
		slot0_1.firstProposeName = Ship.New({
			configId = slot0_1.firstLadyId
		}):getConfig("name")
	end

	if slot1.first_lady_name ~= "" then
		slot0_1.firstProposeName = slot1.first_lady_name
	end

	slot0_1.proposeTime = math.ceil((slot4 - slot1.first_lady_time) / 86400) + 1
	slot0_1.firstLadyTime = slot2:STimeDescC(slot1.first_lady_time, "%Y-%m-%d %H:%M")
	slot0_1.unMarryShipId = 100001
	slot9 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY)
	slot0_1.furnitures = {}

	for slot13, slot14 in pairs(getProxy(DormProxy):getRawData().furnitures) do
		slot0_1.furnitures[slot14.id] = slot14
	end

	slot0_1.medalList = underscore.filter(slot9:getConfig("config_data"), function (slot0)
		return tobool(slot0_1.furnitures[slot0])
	end)
	slot10_1 = getProxy(AttireProxy)
	slot0_1.iconFrameList = underscore.filter(slot9:getConfig("config_client")[1], function (slot0)
		return slot10_1:getAttireFrame(AttireConst.TYPE_ICON_FRAME, slot0[1]):isOwned()
	end)
	slot0_1.worldProgressTask = slot1.world_max_task
	slot15 = slot9
	slot16 = "config_client"
	slot0_1.collectionNum = string.format("%0.1f", slot1.collect_num / slot9.getConfig(slot15, slot16)[2] * 100)
	slot0_1.powerRaw = math.floor(slot1.combat^0.667)
	slot0_1.totalShipNum = slot1.ship_num_total
	slot0_1.topShipNum = slot1.ship_num_120
	slot0_1.bestShipNum = slot1.ship_num_125
	slot0_1.maxIntimacyNum = slot1.love200_num
	slot0_1.skinNum = slot1.skin_num
	slot0_1.skinShipNum = slot1.skin_ship_num
	slot0_1.skinId = 0
	slot11 = {}

	for slot15, slot16 in ipairs(getProxy(ShipSkinProxy):GetShopShowingSkins()) do
		if slot16.buyCount > 0 then
			slot11[slot16:getSkinId()] = true
		end
	end

	slot12 = getProxy(BayProxy)

	for slot16, slot17 in ipairs(getProxy(PlayerProxy):getRawData().characters) do
		slot18 = slot12:getShipById(slot17)

		if slot18 and slot11[slot18.skinId] then
			slot0_1.skinId = slot18:getSkinId()

			break
		end
	end

	if slot0_1.skinId == 0 then
		slot13 = underscore.keys(slot11)

		if #slot13 > 0 then
			slot0_1.skinId = slot13[math.max(1, math.ceil(math.random() * #slot13))]
		end
	end
end

slot0.hasGuild = function(slot0)
	return slot0.guildName and slot0.guildName ~= ""
end

slot0.hasMedal = function(slot0)
	return slot0.medalCount > 0
end

return slot0
