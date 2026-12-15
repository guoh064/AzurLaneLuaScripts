local slot0_0
slot0_0 = class("IslandMainBtnTipHelper")

slot0_0.IsTip = function(slot0)
	return switch(slot0, {
		map = function ()
			return slot0_0.IsMapTip()
		end,
		device = function ()
			return slot0_0.IsDeviceTip()
		end,
		mail = function ()
			return slot0_0.IsMailTip()
		end,
		friend = function ()
			return slot0_0.IsFriendTip()
		end,
		technology = function ()
			return slot0_0.IsTechnologyTip()
		end,
		achievement = function ()
			return slot0_0.IsAchievementTip()
		end,
		post_manage = function ()
			return slot0_0.IsPostManageTip()
		end,
		book = function ()
			return slot0_0.IsBookTip()
		end,
		season = function ()
			return slot0_0.IsSeasonTip()
		end
	}, function ()
		return false
	end)
end

slot0_0.IsMapTip = function()
	local slot0, slot1, slot2, slot3, slot4
	slot0 = getProxy(IslandProxy):GetIsland()
	slot1 = slot0:GetTaskAgency():GetTraceTask()

	if slot1 then
		slot3 = tonumber(slot1:GetTraceParam())

		if slot3 and slot0:GetMapId() ~= pg.island_world_objects[slot3].mapId then
			return true
		end
	end

	slot2 = slot0:GetTaskAgency():GetMainTraceTask()

	if slot2 then
		slot4 = tonumber(slot2:GetTraceParam())

		if slot4 and slot0:GetMapId() ~= pg.island_world_objects[slot4].mapId then
			return true
		end
	end

	return false
end

slot0_0.IsDeviceTip = function()
	local slot0, slot6, slot7
	slot0 = getProxy(IslandProxy):GetIsland():GetAblityAgency()

	for slot4, slot5 in ipairs(pg.island_main_btns.get_id_list_by_main_type[2]) do
		slot6 = pg.island_main_btns[slot5]
		slot7 = slot6.btn_name

		if slot0:HasAbility(slot6.ability_id) and slot0_0.IsTip(slot7) then
			return true
		end
	end

	return false
end

slot0_0.IsMailTip = function()
	return getProxy(MailProxy):GetUnreadCount() > 0
end

slot0_0.IsFriendTip = function()
	return getProxy(NotificationProxy):getRequestCount() > 0
end

slot0_0.IsTechnologyTip = function()
	return getProxy(IslandProxy):GetIsland():GetTechnologyAgency():IsTip()
end

slot0_0.IsAchievementTip = function()
	return getProxy(IslandProxy):GetIsland():GetAchievementAgency():IsTip()
end

slot0_0.IsPostManageTip = function()
	return slot0_0.IsPostProdTip() or slot0_0.IsPostRestTip()
end

slot0_0.IsPostProdTip = function()
	local slot1_1
	slot1_1 = getProxy(IslandProxy)
	slot1_1 = slot1_1:GetIsland()
	slot1_1 = slot1_1:GetBuildingAgency()

	return underscore.any(pg.island_set.post_manage_produce.key_value_varchar, function (slot0)
		local slot1, slot2
		slot1 = slot1_1
		slot2 = slot1
		slot1 = slot1.GetBuilding(slot2, slot0)

		return slot1 and slot1:IsPostTip()
	end)
end

slot0_0.IsPostRestTip = function()
	local slot1_1
	slot1_1 = getProxy(IslandProxy)
	slot1_1 = slot1_1:GetIsland()
	slot1_1 = slot1_1:GetManageAgency()

	return underscore.any(pg.island_set.post_manage_operate.key_value_varchar, function (slot0)
		local slot1, slot2
		slot1 = slot1_1
		slot2 = slot1
		slot1 = slot1.GetRestaurant(slot2, slot0)

		return slot1 and slot1:IsPostTip()
	end)
end

slot0_0.IsPostCollectionTip = function()
	local slot2
	slot2 = PlayerPrefs.GetInt("IslandSignAutoCollectTime" .. tostring(getProxy(PlayerProxy):getPlayerId()), 0)

	if slot2 == 0 then
		return true
	end

	return not pg.TimeMgr.GetInstance():IsSameDay(pg.TimeMgr.GetInstance():GetServerTime(), slot2)
end

slot0_0.IsBookTip = function()
	local slot0
	slot0 = getProxy(IslandProxy):GetIsland():GetBookAgency()

	return slot0:IsTipFromTypes({
		IslandIllustration.TYPES.CHAR,
		IslandIllustration.TYPES.NPC,
		IslandIllustration.TYPES.ITEM,
		IslandIllustration.TYPES.FISH
	})
end

slot0_0.IsUnlock = function(slot0_1)
	local slot1
	slot1 = underscore.detect(pg.island_main_btns.all, function (slot0)
		return pg.island_main_btns[slot0].btn_name == slot0_1
	end)

	if not slot1 then
		return false
	end

	return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(pg.island_main_btns[slot1].ability_id)
end

slot0_0.IsSeasonTip = function()
	return IslandSeasonRedDotHelper.TipSeason()
end

return slot0_0
