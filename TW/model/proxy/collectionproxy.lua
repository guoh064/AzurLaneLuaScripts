local slot0_0
slot0_0 = class("CollectionProxy", import(".NetProxy"))
slot0_0.AWARDS_UPDATE = "awards update"
slot0_0.GROUP_INFO_UPDATE = "group info update"
slot0_0.GROUP_EVALUATION_UPDATE = "group evaluation update"
slot0_0.TROPHY_UPDATE = "trophy update"
slot0_0.MAX_DAILY_EVA_COUNT = 1
slot0_0.KEY_17001_TIME_STAMP = "KEY_17001_TIME_STAMP"

slot0_0.register = function(slot0_1)
	slot0_1.shipGroups = {}
	slot0_1.awards = {}
	slot0_1.trophy = {}
	slot0_1.trophyGroup = {}
	slot0_1.dailyEvaCount = 0

	slot0_1:on(17001, function (slot0)
		slot0_1.shipGroups = {}

		for slot4, slot5 in ipairs(slot0.ship_info_list) do
			slot0_1.shipGroups[slot5.id] = ShipGroup.New(slot5)
		end

		for slot4, slot5 in ipairs(slot0.transform_list) do
			if slot0_1.shipGroups[slot5] then
				slot0_1.shipGroups[slot5].trans = true
			end
		end

		slot0_1.awards = {}

		for slot4, slot5 in ipairs(slot0.ship_award_list) do
			table.sort(slot5.award_index)

			slot0_1.awards[slot5.id] = slot5.award_index[#slot5.award_index]
		end

		for slot4, slot5 in ipairs(slot0.progress_list) do
			slot0_1.trophy[slot5.id] = Trophy.New(slot5)
		end

		slot0_1:bindTrophyGroup()
		slot0_1:bindComplexTrophy()
		slot0_1:hiddenTrophyAutoClaim()
		slot0_1:updateTrophy()
	end)
	slot0_1:on(17002, function (slot0)
		local slot6, slot7, slot8, slot9, slot10
		for slot4, slot5 in ipairs(slot0.progress_list) do
			slot6 = false
			slot7 = slot5.id

			if slot0_1.trophy[slot7] then
				slot8 = slot0_1.trophy[slot7]
				slot9 = slot8:canClaimed()

				slot8:update(slot5)

				slot10 = slot8:canClaimed()

				if not slot8:isHide() and slot9 ~= slot10 then
					slot6 = true
				end
			else
				slot0_1.trophy[slot7] = Trophy.New(slot5)

				if slot0_1.trophy[slot7]:canClaimed() then
					slot6 = true
				end
			end

			if slot6 then
				slot0_1:dispatchClaimRemind(slot7)
			end
		end

		slot0_1:hiddenTrophyAutoClaim()
		slot0_1:updateTrophy()
	end)
	slot0_1:on(17004, function (slot0)
		local slot1
		slot1 = slot0.ship_info
		slot0_1.shipGroups[slot1.id] = ShipGroup.New(slot1)
	end)
end

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			slot0_1:resetEvaCount()
		end
	}
end

slot0_0.resetEvaCount = function(slot0)
	local slot6
	for slot4, slot5 in pairs(slot0.shipGroups) do
		slot6 = slot5.evaluation

		if slot6 then
			slot6.ievaCount = 0
		end
	end
end

slot0_0.updateDailyEvaCount = function(slot0, slot1)
	slot0.dailyEvaCount = slot1
end

slot0_0.updateAward = function(slot0, slot1, slot2)
	slot0.awards[slot1] = slot2

	slot0:sendNotification(slot0_0.AWARDS_UPDATE, Clone(slot0.awards))
end

slot0_0.getShipGroup = function(slot0, slot1)
	return Clone(slot0.shipGroups[slot1])
end

slot0_0.RawGetShipGroup = function(slot0, slot1)
	return slot0.shipGroups[slot1]
end

slot0_0.updateShipGroup = function(slot0, slot1)
	assert(slot1, "update ship group: group cannot be nil.")

	slot0.shipGroups[slot1.id] = Clone(slot1)
end

slot0_0.getGroups = function(slot0)
	return Clone(slot0.shipGroups)
end

slot0_0.RawgetGroups = function(slot0)
	return slot0.shipGroups
end

slot0_0.getAwards = function(slot0)
	return Clone(slot0.awards)
end

slot0_0.hasFinish = function(slot0)
	for slot5, slot6 in ipairs(pg.storeup_data_template.all) do
		if Favorite.New({
			id = slot6
		}):canGetRes(slot0.shipGroups, slot0.awards) then
			return true
		end
	end

	return false
end

slot0_0.getCollectionRate = function(slot0)
	slot1 = slot0:getCollectionCount()
	slot2 = slot0:getCollectionTotal()

	return string.format("%0.3f", slot1 / slot2), slot1, slot2
end

slot0_0.getCollectionCount = function(slot0)
	return _.reduce(_.values(slot0.shipGroups), 0, function (slot0, slot1)
		return slot0 + (Nation.IsLinkType(slot1:getNation()) and 0 or slot1.trans and 2 or 1)
	end)
end

slot0_0.getCollectionTotal = function(slot0)
	return _.reduce(pg.ship_data_group.all, 0, function (slot0, slot1)
		return slot0 + (Nation.IsLinkType(ShipGroup.getDefaultShipConfig(pg.ship_data_group[slot1].group_type).nationality) and 0 or 1)
	end) + #pg.ship_data_trans.all
end

slot0_0.getLinkCollectionCount = function(slot0)
	return _.reduce(_.values(slot0.shipGroups), 0, function (slot0, slot1)
		return slot0 + (Nation.IsLinkType(slot1:getNation()) and 1 or 0)
	end)
end

slot0_0.flushCollection = function(slot0, slot1)
	local slot2, slot5, slot8
	slot2 = slot0:getShipGroup(slot1.groupId)
	slot3 = nil

	if not slot2 then
		slot2 = ShipGroup.New({
			heart_flag = 0,
			heart_count = 0,
			lv_max = 1,
			id = slot1.groupId,
			star = slot1:getStar(),
			marry_flag = slot1.propose and 1 or 0,
			intimacy_max = slot1.intimacy
		})

		if OPEN_TEC_TREE_SYSTEM and table.indexof(pg.fleet_tech_ship_template.all, slot1.groupId, 1) then
			slot3 = true
		end
	else
		if OPEN_TEC_TREE_SYSTEM and table.indexof(pg.fleet_tech_ship_template.all, slot1.groupId, 1) then
			if slot2.star < slot1:getStar() and slot1:getStar() == pg.fleet_tech_ship_template[slot1.groupId].max_star then
				slot3 = true
				slot5 = pg.ToastMgr.GetInstance()

				slot5:ShowToast(pg.ToastMgr.TYPE_TECPOINT, {
					point = pg.fleet_tech_ship_template[slot1.groupId].pt_upgrage
				})
			end

			if slot2.maxLV < slot1.level and slot1.level == TechnologyConst.SHIP_LEVEL_FOR_BUFF then
				slot3 = true
				slot5 = ShipType.FilterOverQuZhuType(pg.fleet_tech_ship_template[slot1.groupId].add_level_shiptype)
				slot8 = pg.ToastMgr.GetInstance()

				slot8:ShowToast(pg.ToastMgr.TYPE_TECPOINT, {
					point = pg.fleet_tech_ship_template[slot1.groupId].pt_level,
					typeList = slot5,
					attr = pg.fleet_tech_ship_template[slot1.groupId].add_level_attr,
					value = pg.fleet_tech_ship_template[slot1.groupId].add_level_value
				})
			end
		end

		slot2.star = math.max(slot2.star, slot1:getStar())
		slot2.maxIntimacy = math.max(slot2.maxIntimacy, slot1.intimacy)
		slot2.married = math.max(slot2.married, slot1.propose and 1 or 0)
		slot2.maxLV = math.max(slot2.maxLV, slot1.level)
	end

	slot0:updateShipGroup(slot2)

	if slot3 then
		getProxy(TechnologyNationProxy):flushData()
	end
end

slot0_0.updateTrophyClaim = function(slot0, slot1, slot2)
	slot0.trophy[slot1]:updateTimeStamp(slot2)
end

slot0_0.unlockNewTrophy = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0.trophy[slot6.id] = slot6
	end

	slot0:bindTrophyGroup()
	slot0:bindComplexTrophy()
	slot0:hiddenTrophyAutoClaim()
end

slot0_0.getTrophyGroup = function(slot0)
	return Clone(slot0.trophyGroup)
end

slot0_0.getTrophys = function(slot0)
	slot1 = Clone(slot0.trophy)

	for slot5, slot6 in pairs(slot0.trophy) do
		slot6:clearNew()
	end

	return slot1
end

slot0_0.GetTrophyById = function(slot0, slot1)
	return slot0.trophy[slot1]
end

slot0_0.hiddenTrophyAutoClaim = function(slot0)
	for slot4, slot5 in pairs(slot0.trophy) do
		if slot5:getHideType() ~= Trophy.ALWAYS_SHOW and slot5:getHideType() ~= Trophy.COMING_SOON and slot5:canClaimed() and not slot5:isClaimed() then
			slot0:sendNotification(GAME.TROPHY_CLAIM, {
				trophyID = slot4
			})
		end
	end
end

slot0_0.unclaimTrophyCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.trophy) do
		if slot6:getHideType() == Trophy.ALWAYS_SHOW and slot6:canClaimed() and not slot6:isClaimed() then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.updateTrophy = function(slot0)
	slot0:sendNotification(slot0_0.TROPHY_UPDATE, Clone(slot0.trophy))
end

slot0_0.dispatchClaimRemind = function(slot0, slot1)
	local slot2
	slot2 = pg.ToastMgr.GetInstance()

	slot2:ShowToast(pg.ToastMgr.TYPE_TROPHY, {
		id = slot1
	})
end

slot0_0.bindComplexTrophy = function(slot0)
	for slot4, slot5 in pairs(slot0.trophyGroup) do
		for slot10, slot11 in pairs(slot5:getTrophyList()) do
			if slot11:isComplexTrophy() then
				for slot15, slot16 in ipairs(slot11:getTargetID()) do
					slot11:bindTrophys(slot0.trophy[slot16] or Trophy.generateDummyTrophy(slot16))
				end
			end
		end
	end
end

slot0_0.bindTrophyGroup = function(slot0)
	local slot1, slot8, slot9
	slot1 = pg.medal_template

	for slot5, slot6 in ipairs(slot1.all) do
		if slot1[slot6].hide == Trophy.ALWAYS_SHOW then
			slot8 = math.floor(slot6 / 10)

			if not slot0.trophyGroup[slot8] then
				slot0.trophyGroup[slot8] = TrophyGroup.New(slot8)
			end

			slot9 = slot0.trophyGroup[slot8]

			if slot0.trophy[slot6] then
				slot9:addTrophy(slot0.trophy[slot6])
			else
				slot9:addDummyTrophy(slot6)
			end
		end
	end

	for slot5, slot6 in pairs(slot0.trophyGroup) do
		slot6:sortGroup()
	end

	table.sort(slot0.trophyGroup, function (slot0, slot1)
		return slot0:getGroupID() < slot1:getGroupID()
	end)
end

return slot0_0
