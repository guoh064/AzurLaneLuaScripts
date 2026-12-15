local slot0_0
slot0_0 = class("LiquorFloorMapMediator", import("view.base.ContextMediator"))
slot0_0.ADD_WORKPLACE = "LiquorFloorMapMediator:ADD_WORKPLACE"
slot0_0.ALL_WORKPLACE = "LiquorFloorMapMediator:ALL_WORKPLACE"
slot0_0.OPEN_CHUANWU = "LiquorFloorMapMediator:OPEN_CHUANWU"
slot0_0.UPGRADE_WORKPLACE = "LiquorFloorMapMediator:UPGRADE_WORKPLACE"
slot0_0.CLICK_BUBBLE = "LiquorFloorMapMediator:CLICK_BUBBLE"
slot0_0.GO_FIGHT = "LiquorFloorMapMediator:GO_FIGHT"
slot0_0.OPEN_CLUE_BOOK = "LiquorFloorMapMediator.OPEN_CLUE_BOOK"
slot0_0.OPEN_LAYER = "LiquorFloorMapMediator:OPEN_LAYER"

slot0_0.register = function(slot0_1)
	local slot1
	slot0_1.upgradeplaceData = nil
	slot0_1.indexplaceData = nil

	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2, slot3)
		slot0_1:OnSelShips(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.ADD_WORKPLACE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			arg1 = slot1,
			cmd = TownActivity2.OPERATION.SETTLE_GOLD
		})
	end)
	slot0_1:bind(slot0_0.ALL_WORKPLACE, function (slot0)
		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			cmd = TownActivity2.OPERATION.ALL_GOLD
		})
	end)
	slot0_1:bind(slot0_0.UPGRADE_WORKPLACE, function (slot0, slot1, slot2, slot3)
		slot0_1.upgradeplaceData = slot2
		slot0_1.indexplaceData = slot3

		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			cmd = TownActivity2.OPERATION.UPGRADE_PLACE,
			arg1 = slot1
		})
	end)
	slot0_1:bind(slot0_0.CLICK_BUBBLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			cmd = TownActivity2.OPERATION.CLICK_BUBBLE,
			arg_list = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CLUE_BOOK, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = LiquorFloorBookLayer,
			mediator = LiquorFloorBookMediator
		}))
	end)
	slot0_1:bind(slot0_0.GO_FIGHT, function (slot0, slot1)
		local slot2, slot5, slot6
		slot2 = getProxy(ChapterProxy)
		slot3, slot4 = slot2:getLastMapForActivity()

		if not slot3 or not slot2:getMapById(slot3):isUnlock() then
			slot5 = getProxy(ChapterProxy)
			slot6 = slot5:getActiveChapter()
			slot3 = slot6 and slot6:getConfig("map")

			if not slot6 then
				slot3 = slot5:GetLastNormalMap()
			end

			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				chapterId = slot6 and slot6.id,
				mapIdx = slot3
			})
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				chapterId = slot4,
				mapIdx = slot3
			})
		end
	end)
	slot0_1:bind(slot0_0.OPEN_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(slot1)
	end)

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN2)

	if not slot1 or slot1:isEnd() then
		assert(nil, "not exist act")

		return
	end

	slot0_1.activity = slot1

	slot0_1.viewComponent:SetActivity(slot1)
end

slot0_0.ChangeShips = function(slot0, slot1, slot2)
	slot0:sendNotification(GAME.ACTIVITY_TOWN_OP, {
		activity_id = slot0.activity.id,
		cmd = TownActivity.OPERATION.CHANGE_SHIPS,
		kvargs1 = slot1,
		arg1 = slot2
	})
end

slot0_0.OnSelShips = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot4 = slot0_1:GetSelectedShipIds(slot2)

	slot0_1:addSubLayers(Context.New({
		viewComponent = DockyardScene,
		mediator = DockyardMediator,
		data = {
			selectedMin = 0,
			callbackQuit = true,
			selectedMax = slot0_1.activity:GetUnlockSlotCnt(),
			quitTeam = slot2 ~= nil,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			}),
			selectedIds = Clone(slot4),
			preView = slot0_1.viewComponent.__cname,
			hideTagFlags = ShipStatus.TAG_HIDE_BACKYARD,
			blockTagFlags = ShipStatus.TAG_BLOCK_BACKYARD,
			onSelected = function (slot0, slot1)
				slot0_1:OnSelected(slot1_1, slot0, slot1, slot3_1)
			end,
			priorEquipUpShipIDList = _.filter(slot0_1.activity:GetShipIds(), function (slot0)
				return slot0 > 0
			end),
			leftTopWithFrameInfo = i18n("backyard_longpress_ship_tip"),
			isLayer = true,
			energyDisplay = true
		}
	}))
end

slot0_0.OnSelected = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot7, slot13
	slot5 = Clone(slot0.activity:GetShipIds())
	slot6 = {}
	slot7 = {}

	if slot2 == nil or #slot2 == 0 then
		for slot11, slot12 in ipairs(slot5) do
			if slot12 > 0 then
				table.insert(slot7, {
					value = 0,
					key = slot11
				})
			end
		end
	else
		for slot11, slot12 in ipairs(slot5) do
			slot13 = slot2[slot11]

			if not slot13 then
				table.insert(slot7, {
					value = 0,
					key = slot11
				})
			elseif slot13 ~= slot12 then
				table.insert(slot7, {
					key = slot11,
					value = slot13
				})
			end
		end
	end

	if #slot7 > 0 then
		slot0:ChangeShips(slot7, slot4)
	end

	existCall(slot3)
end

slot0_0.GetSelectedShipIds = function(slot0, slot1)
	local slot3, slot9
	slot2 = slot1 and slot1.id or -1
	slot3 = {}

	for slot7, slot8 in ipairs(slot0.activity:GetShipIds()) do
		slot9 = slot8 > 0 and getProxy(BayProxy):RawGetShipById(slot8)

		if slot9 and slot9.id ~= slot2 then
			table.insert(slot3, slot9.id)
		end
	end

	return slot3
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACTIVITY_TOWN_OP_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_AWARD_DOWN,
		GAME.TOTAL_TASK_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.ACTIVITY_TOWN_OP_DONE then
		switch(slot3_1.cmd, {
			[TownActivity2.OPERATION.UPGRADE_PLACE] = function ()
				slot0_1.viewComponent:InitData()

				slot0_1.placeData = slot0_1.activity:GetPlaceList()

				slot0_1.viewComponent:OnBox(slot0_1.placeData[slot0_1.indexplaceData], slot0_1.indexplaceData, slot0_1.activity)
				slot0_1.viewComponent:OnBox(slot0_1.placeData[slot0_1.indexplaceData], slot0_1.indexplaceData, slot0_1.activity)

				slot0_1.upgradeplaceData = nil
				slot0_1.indexplaceData = nil
			end,
			[TownActivity2.OPERATION.CHANGE_SHIPS] = function ()
				slot0_1.viewComponent:InitData()
				slot0_1.viewComponent:UpdateBubbles()
				setActive(slot0_1.viewComponent.box, false)
			end,
			[TownActivity2.OPERATION.CLICK_BUBBLE] = function ()
				slot0_1.viewComponent:InitData()
				slot0_1.viewComponent:UpdateBubbles()
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
			end,
			[TownActivity2.OPERATION.SETTLE_GOLD] = function ()
				slot0_1.viewComponent:InitData()
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
			end,
			[TownActivity2.OPERATION.ALL_GOLD] = function ()
				slot0_1.viewComponent:InitData()
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
			end
		})
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TOWN2 then
			slot0_1.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN2)

			slot0_1.viewComponent:SetActivity(slot0_1.activity)
			slot0_1.viewComponent:InitData()
		end
	elseif slot2 == GAME.SUBMIT_TASK_AWARD_DOWN or slot2 == GAME.TOTAL_TASK_UPDATED then
		slot0_1.viewComponent:RefreshRedPoint()
	end

	slot0_1.viewComponent:OnStoryList()
end

return slot0_0
