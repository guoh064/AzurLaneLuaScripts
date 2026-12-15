local slot0_0
slot0_0 = {}

slot0_0.GetRoleListByType = function(slot0)
	local slot2, slot6
	slot2 = {}
	slot6 = "config_client"

	for slot6, slot7 in ipairs(slot0_0.GetActivity():getConfig(slot6).chasing_char) do
		if pg.activity_chasing_character[slot7].ai_type == slot0 then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.HasHireRole = function()
	for slot5, slot6 in pairs(slot0_0.GetActivity():GetFavorabilityList()) do
		return true
	end

	return false
end

slot0_0.GetInterviewItemID = function(slot0)
	return slot0_0.GetActivity():getConfig("config_client").interviewItemID
end

slot0_0.GetGiftItemID = function(slot0)
	return slot0_0.GetActivity():getConfig("config_client").giftItemID
end

slot0_0.GetTechnologyPTDrop = function(slot0)
	local slot3
	slot3 = pg.activity_shop_template[slot0_0.GetActivity():getConfig("config_client").technologyShopIDList[1]]

	return Drop.New({
		type = slot3.resource_category,
		id = slot3.resource_type
	})
end

slot0_0.GetItemCnt = function(slot0)
	return slot0_0.GetActivity():GetVitemNumber(slot0)
end

slot0_0.IsUnlockRole = function(slot0)
	local slot1
	slot1 = pg.activity_chasing_character[slot0]

	if slot1.unlock_story_id == 0 then
		return true
	end

	return pg.NewStoryMgr.GetInstance():IsPlayed(pg.NewStoryMgr.GetInstance():StoryId2StoryName(tonumber(slot1.unlock_story_id)))
end

slot0_0.IsHireRole = function(slot0)
	for slot5, slot6 in pairs(slot0_0.GetActivity():GetFavorabilityList()) do
		if slot5 == slot0 then
			return true
		end
	end

	return false
end

slot0_0.GetActivity = function()
	return getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN)
end

slot0_0.GetMaxFavorabilityValue = function(slot0)
	slot1 = pg.activity_chasing_character[slot0]

	return slot1.love_level[#slot1.love_level][2]
end

slot0_0.GetFavorabilityValue = function(slot0)
	return slot0_0.GetActivity():GetFavorability(slot0)
end

slot0_0.GetUpgradeFavorability = function(slot0)
	local slot1
	slot1 = slot0_0.GetFavorabilityValue(slot0)

	for slot6, slot7 in ipairs(pg.activity_chasing_character[slot0].love_level) do
		if slot1 == slot7[2] then
			return slot7[1]
		end
	end

	return 0
end

slot0_0.GetUnreadyHireStory = function()
	local slot0, slot7
	slot0 = {}

	for slot5, slot6 in pairs(slot0_0.GetActivity():GetFavorabilityList()) do
		slot7 = pg.activity_chasing_character[slot5]

		if slot7.love_level[1][2] <= slot6 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot7.love_level_show[1]) then
			table.insert(slot0, slot5)
		end
	end

	return slot0
end

slot0_0.GetFavorabilityUnreadyStory = function()
	local slot0, slot7
	slot0 = {}

	for slot5, slot6 in pairs(slot0_0.GetActivity():GetFavorabilityList()) do
		slot7 = pg.activity_chasing_character[slot5]

		for slot11, slot12 in ipairs(slot7.love_level) do
			if slot11 ~= 1 and slot12[2] == slot6 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot7.love_level_show[slot11]) then
				table.insert(slot0, slot5)
			end
		end
	end

	return slot0
end

slot0_0.GetUnPassLevelIds = function()
	local slot0, slot1, slot2
	slot0 = {}
	slot1 = slot0_0.GetActivity()
	slot2 = slot1:GetStageDataList()

	for slot6, slot7 in ipairs(pg.activity_chasing_level.all) do
		if not slot2[slot7] and slot1:IsUnlockStage(slot7) then
			table.insert(slot0, slot7)
		end
	end

	return slot0
end

return slot0_0
