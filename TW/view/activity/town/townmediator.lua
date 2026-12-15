local slot0_0
slot0_0 = class("TownMediator", import("view.base.ContextMediator"))
slot0_0.OPEN_CHUANWU = "TownMediator:OPEN_CHUANWU"
slot0_0.UPGRADE_TOWN = "TownMediator:UPGRADE_TOWN"
slot0_0.UPGRADE_WORKPLACE = "TownMediator:UPGRADE_WORKPLACE"
slot0_0.CLICK_BUBBLE = "TownMediator:CLICK_BUBBLE"

slot0_0.register = function(slot0_1)
	local slot1
	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2)
		slot0_1:OnSelShips(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.UPGRADE_TOWN, function (slot0)
		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			cmd = TownActivity.OPERATION.UPGRADE_TOWN
		})
	end)
	slot0_1:bind(slot0_0.UPGRADE_WORKPLACE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			cmd = TownActivity.OPERATION.UPGRADE_PLACE,
			arg1 = slot1
		})
	end)
	slot0_1:bind(slot0_0.CLICK_BUBBLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP, {
			activity_id = slot0_1.activity.id,
			cmd = TownActivity.OPERATION.CLICK_BUBBLE,
			arg_list = slot1
		})
	end)

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN)

	if not slot1 or slot1:isEnd() then
		assert(nil, "not exist act")

		return
	end

	slot0_1.activity = slot1

	slot0_1.viewComponent:SetActivity(slot1)
end

slot0_0.ChangeShips = function(slot0, slot1)
	slot0:sendNotification(GAME.ACTIVITY_TOWN_OP, {
		activity_id = slot0.activity.id,
		cmd = TownActivity.OPERATION.CHANGE_SHIPS,
		kvargs1 = slot1
	})
end

slot0_0.OnSelShips = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = slot0_1:GetSelectedShipIds(slot2)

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
			selectedIds = Clone(slot3),
			preView = slot0_1.viewComponent.__cname,
			hideTagFlags = ShipStatus.TAG_HIDE_BACKYARD,
			blockTagFlags = ShipStatus.TAG_BLOCK_BACKYARD,
			onSelected = function (slot0, slot1)
				slot0_1:OnSelected(slot1_1, slot0, slot1)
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

slot0_0.OnSelected = function(slot0, slot1, slot2, slot3)
	local slot4, slot6, slot12
	slot4 = Clone(slot0.activity:GetShipIds())
	slot5 = {}
	slot6 = {}

	if slot2 == nil or #slot2 == 0 then
		for slot10, slot11 in ipairs(slot4) do
			if slot11 > 0 then
				table.insert(slot6, {
					value = 0,
					key = slot10
				})
			end
		end
	else
		for slot10, slot11 in ipairs(slot4) do
			slot12 = slot2[slot10]

			if not slot12 then
				table.insert(slot6, {
					value = 0,
					key = slot10
				})
			elseif slot12 ~= slot11 then
				table.insert(slot6, {
					key = slot10,
					value = slot12
				})
			end
		end
	end

	if #slot6 > 0 then
		slot0:ChangeShips(slot6)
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
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.ACTIVITY_TOWN_OP_DONE then
		switch(slot3_1.cmd, {
			[TownActivity.OPERATION.UPGRADE_TOWN] = function ()
				local slot1, slot0_2
				slot1 = slot0_1.activity
				slot0_2 = pg.activity_town_level[slot1:GetTownLevel()]

				seriesAsync({
					function (slot0)
						slot0_1.viewComponent:OnTownUpgrade(slot0)
					end,
					function (slot0)
						local slot1
						slot1 = slot0_2.unlock_story

						if slot1 ~= "" then
							pg.NewStoryMgr.GetInstance():Play(slot1, slot0)
						else
							slot0()
						end
					end,
					function (slot0)
						local slot1
						slot1 = slot0_2.unlock_work

						if #slot1[1] > 0 or #slot1[2] > 0 then
							slot0_1:addSubLayers(Context.New({
								mediator = TownUnlockMediator,
								viewComponent = TownUnlockLayer,
								data = {
									newIds = slot1[1],
									limitIds = slot1[2],
									removeFunc = slot0
								}
							}))
						else
							slot0()
						end
					end
				}, function ()
				end)
			end,
			[TownActivity.OPERATION.UPGRADE_PLACE] = function ()
				seriesAsync({
					function (slot0)
						slot0_1.viewComponent:OnPlaceUpgrade(slot0)
					end,
					function (slot0)
						slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
					end
				}, function ()
				end)
			end,
			[TownActivity.OPERATION.CHANGE_SHIPS] = function ()
				slot0_1.viewComponent:UpdateShips()
				slot0_1.viewComponent:UpdateInfoPage()
			end,
			[TownActivity.OPERATION.CLICK_BUBBLE] = function ()
				slot0_1.viewComponent:UpdateBubbles()
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
			end
		})
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED and slot3_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TOWN then
		slot0_1.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN)

		slot0_1.viewComponent:SetActivity(slot0_1.activity)
		slot0_1.viewComponent:UpdateGold()
		slot0_1.viewComponent:OnExpUpdate()
	end
end

return slot0_0
