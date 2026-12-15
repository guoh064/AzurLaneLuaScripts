local slot0_0
slot0_0 = class("IslandGuideChecker")
slot0_0.MOVE_TASK_ID = 10001000
slot0_0.FIRST_TASK_ID = 10001010
slot0_0.ORDER_TASK_ID = 10001071
slot0_0.ORDER_TASK_PRE_ID = 10001070
slot0_0.ORDER_NEED_ITEMS = {
	{
		2700,
		1
	},
	{
		2800,
		1
	}
}
slot0_0.TECH_TASK_ID = 10001141
slot0_0.MAP_GUIDE_ABILITY_ID = 5004
slot0_0.INVITE_TASK_ID = 10001151
slot0_0.INVITE_TASK_PRE_ID = 10001150
slot0_0.MANAGE_ABILITY_ID = 26
slot0_0.MINING_ABILITY_ID = 2003
slot0_0.PASTIRE_ABILITY_ID = 2002
slot0_0.COMBP_ABILITY_ID = 29001
slot0_0.DAILY_TASK_ABILITY_ID = 30001
slot0_0.SIGNIN_STORY_NAME = "ISLAND1001032_1"
slot0_0.TECH_FIRST_ID = 100001
slot0_0.FISHING_TASK_ID = 20016003
slot0_0.PURCHASE_TRADE_TASK_ID = 20017002
slot0_0.SELL_TRADE_TASK_ID = 20017003
slot0_0.FINISH_TYPE = {
	ON_GUIDE = 2,
	ON_END = 3,
	ON_BEGIN = 1
}
slot0_0.loadedConfig = {
	{
		id = "ISLAND_GUIDE_2",
		mapId = 0,
		condition = function ()
			return not getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot0_0.MOVE_TASK_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_GUIDE
	},
	{
		id = "ISLAND_GUIDE_25",
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot0_0.MANAGE_ABILITY_ID)
		end,
		mapId = IslandConst.COFFEE_SHOP_MAP_ID,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	}
}
slot0_0.interactionConfig = {
	{
		id = "ISLAND_GUIDE_3",
		interactionId = 0,
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_34",
		interactionId = 10020071,
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot0_0.FISHING_TASK_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_END
	}
}
slot0_0.pageConfig = {
	{
		id = "ISLAND_GUIDE_5",
		page = "IslandUpgradeDisplayPage",
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_6",
		page = "IslandMapPage",
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot0_0.MAP_GUIDE_ABILITY_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_8",
		page = "IslandTechnologyPage",
		condition = function ()
			local slot0, slot2, slot3
			slot0 = getProxy(IslandProxy):GetIsland()
			slot2 = slot0:GetTechnologyAgency():GetTechnology(slot0_0.TECH_FIRST_ID)
			slot3 = slot2
			slot2 = slot2.GetStatus(slot3)

			return slot0:GetTaskAgency():GetTask(slot0_0.TECH_TASK_ID) and (slot2 == IslandTechnology.STATUS.LOCK or slot2 == IslandTechnology.STATUS.UNLOCK or slot2 == IslandTechnology.STATUS.NORMAL)
		end,
		type = slot0_0.FINISH_TYPE.ON_GUIDE
	},
	{
		id = "ISLAND_GUIDE_9",
		page = "IslandInvitePage",
		condition = function ()
			local slot0
			slot0 = getProxy(IslandProxy):GetIsland():GetTaskAgency()

			return slot0:IsFinishTask(slot0_0.INVITE_TASK_PRE_ID) and not slot0:IsFinishTask(slot0_0.INVITE_TASK_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_GUIDE
	},
	{
		id = "ISLAND_GUIDE_13",
		page = "Island3dTaskPage",
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot0_0.DAILY_TASK_ABILITY_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_21",
		page = "IslandShipOrderPage",
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_23",
		page = "IslandBookPage",
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_28",
		page = "IslandPhotoMainPage",
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_29",
		page = "IslandFriendPage",
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_31",
		page = "IslandMallDelegationPage",
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot0_0.COMBP_ABILITY_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_BEGIN
	},
	{
		id = "ISLAND_GUIDE_32",
		page = "IslandBookFishPage",
		condition = function ()
			return true
		end,
		type = slot0_0.FINISH_TYPE.ON_END
	},
	{
		id = "ISLAND_GUIDE_41",
		page = "IslandTradePage",
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot0_0.PURCHASE_TRADE_TASK_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_END
	},
	{
		id = "ISLAND_GUIDE_42",
		page = "IslandTradePage",
		condition = function ()
			return getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot0_0.SELL_TRADE_TASK_ID)
		end,
		type = slot0_0.FINISH_TYPE.ON_END
	}
}

slot0_0.CheckOnLoaded = function(slot0_1, slot1)
	local slot2
	slot2 = _.detect(slot0_0.loadedConfig, function (slot0)
		local slot2
		slot2 = slot0.mapId

		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0.id) and (slot2 == 0 or slot2 == slot0_1) and slot0.condition()
	end)

	if not slot2 then
		existCall(slot1)

		return
	end

	slot0_0._PlayGuide(slot2.id, slot2.type, slot1)
end

slot0_0.CheckOnShowInteraction = function(slot0_1, slot1)
	local slot2
	slot2 = _.detect(slot0_0.interactionConfig, function (slot0)
		local slot2
		slot2 = slot0.interactionId

		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0.id) and (slot2 == 0 or slot2 == slot0_1) and slot0.condition()
	end)

	if not slot2 then
		existCall(slot1)

		return
	end

	slot0_0._PlayGuide(slot2.id, slot2.type, slot1)
end

slot0_0.CheckOnOpenPage = function(slot0_1, slot1)
	local slot2
	slot2 = _.detect(slot0_0.pageConfig, function (slot0)
		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0.id) and slot0.page == slot0_1 and slot0.condition()
	end)

	if not slot2 then
		existCall(slot1)

		return
	end

	slot0_0._PlayGuide(slot2.id, slot2.type, slot1)
end

slot0_0.CheckGuide = function(slot0, slot1, slot2)
	if pg.NewStoryMgr.GetInstance():IsPlayed(slot0) then
		return
	end

	slot0_0._PlayGuide(slot0, slot1 or slot0_0.FINISH_TYPE.ON_BEGIN, slot2)
end

slot0_0.CheckGuideWithArgs = function(slot0, slot1, slot2, slot3)
	if pg.NewStoryMgr.GetInstance():IsPlayed(slot0) then
		return
	end

	slot0_0._PlayGuide(slot0, slot1 or slot0_0.FINISH_TYPE.ON_BEGIN, slot2, slot3)
end

slot0_0._PlayGuide = function(slot0_1, slot1_1, slot2, slot3)
	local slot4
	if LOCK_ISLAND_GUIDE then
		if slot2 then
			slot2()
		end

		return
	end

	print("GUIDE:..................." .. slot0_1)

	if pg.SeriesGuideMgr.GetInstance():isRunning() then
		existCall(slot2)

		return
	end

	if not pg.NewGuideMgr.GetInstance():CanPlay() then
		existCall(slot2)

		return
	end

	if slot1_1 and slot1_1 == slot0_0.FINISH_TYPE.ON_BEGIN then
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = slot0_1
		})
	end

	if _IslandCore then
		_IslandCore:Link(ISLAND_EVT.START_GUIDE)
	end

	slot4 = pg.NewGuideMgr.GetInstance()

	slot4:Play(slot0_1, slot3, function ()
		if _IslandCore then
			_IslandCore:Link(ISLAND_EVT.END_GUIDE)
		end

		if slot1_1 and slot1_1 == slot0_0.FINISH_TYPE.ON_END then
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot0_1
			})
		end
	end, slot2, function (slot0, slot1)
		slot0_0.Record(slot0, slot1, slot0_1)
	end)
end

slot0_0.Record = function(slot0, slot1, slot2)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandGuide(slot0, pg.TimeMgr.GetInstance():GetServerTime() - slot1, slot2))
end

return slot0_0
