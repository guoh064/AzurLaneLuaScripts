local slot0_0
slot0_0 = class("CoreActivityMainMediator", import("view.activity.ActivityMediator"))
slot0_0.OPEN_CHUANWU = "CoreActivityMainMediator:Open chuanwu"

slot0_0.getDisplayActivity = function(slot0)
	return getProxy(ActivityProxy):getCorePanelActivities(slot0.contextData.coreName)
end

slot0_0.register = function(slot0_1)
	slot0_0.super.register(slot0_1)
	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:OnSelShips(slot1, slot2, slot3, slot4)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0_0.super.initNotificationHandleDic(slot0)

	slot0.handleDic[ActivityProxy.ACTIVITY_SHOW_RED_PACKET_AWARDS] = function (slot0, slot1)
		slot2 = slot1:getBody()

		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot2.awards, slot2.callback)
	end

	slot0.handleDic[GAME.ACT_NEW_PT_DONE] = function (slot0_2, slot1)
		local slot5, slot4_2
		if getProxy(ContextProxy):getContextByMediator(ActivityBossMediatorTemplate) then
			slot0_2.viewComponent:updateTaskLayers()

			return
		end

		slot4_2 = slot1:getBody()
		slot5 = slot0_2.viewComponent

		slot5:emit(BaseUI.ON_ACHIEVE, slot4_2.awards, function ()
			slot0_2.viewComponent:updateTaskLayers()
			existCall(slot4_2.callback)
		end)
	end
end

slot0_0.tryColoringAchieve = function(slot0)
	for slot6, slot7 in ipairs(getProxy(ColoringProxy):getColorGroups()) do
		if slot7:getState() == ColorGroup.StateFinish and slot7:getHasAward() then
			slot0:sendNotification(GAME.COLORING_ACHIEVE, {
				activityId = slot0.viewComponent.activity.id,
				id = slot7.id
			})

			break
		end
	end
end

slot0_0.OnSelShips = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot5, slot6
	slot5 = getProxy(ActivityProxy):getActivityById(slot1_1)
	slot6 = slot0_1:GetSelectedShipIds(slot1_1, slot3)

	slot0_1:addSubLayers(Context.New({
		viewComponent = DockyardScene,
		mediator = DockyardMediator,
		data = {
			callbackQuit = true,
			selectedMax = slot4,
			quitTeam = slot3 ~= nil,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			}),
			selectedIds = Clone(slot6),
			preView = slot0_1.viewComponent.__cname,
			hideTagFlags = ShipStatus.TAG_HIDE_BACKYARD,
			blockTagFlags = ShipStatus.TAG_BLOCK_BACKYARD,
			onShip = function (slot0, slot1, slot2)
				return slot0_1:OnShip(slot0, slot1, slot2)
			end,
			onSelected = function (slot0, slot1)
				slot0_1:OnSelected(slot1_1, slot2_1, slot0, slot1)
			end,
			priorEquipUpShipIDList = _.filter(slot5:GetShipIds(), function (slot0)
				return slot0 > 0
			end),
			leftTopWithFrameInfo = i18n("backyard_longpress_ship_tip"),
			isLayer = true,
			energyDisplay = true
		}
	}))
end

slot0_0.GetSelectedShipIds = function(slot0, slot1, slot2)
	local slot5, slot11
	slot3 = slot2 and slot2.id or -1
	slot5 = {}

	for slot9, slot10 in ipairs(getProxy(ActivityProxy):getActivityById(slot1):GetShipIds()) do
		slot11 = slot10 > 0 and getProxy(BayProxy):RawGetShipById(slot10)

		if slot11 and slot11.id ~= slot3 then
			table.insert(slot5, slot11.id)
		end
	end

	return slot5
end

slot0_0.OnShip = function(slot0, slot1, slot2_1, slot3)
	local slot4, slot5
	slot4, slot5 = ShipStatus.ShipStatusCheck("inBackyard", slot1, function (slot0)
		slot2_1()
	end)

	return slot4, slot5
end

slot0_0.OnSelected = function(slot0, slot1, slot2, slot3_1, slot4)
	local slot5, slot7, slot6_1, slot8_1_1, slot9_1
	slot5 = getProxy(ActivityProxy)
	slot5 = slot5:getActivityById(slot1)
	slot6_1 = Clone(slot5:GetShipIds())

	_.each(_.range(slot5:GetSlotCount()), function (slot0)
		slot6_1[slot0] = slot6_1[slot0] or 0
	end)

	if slot3_1 == nil or #slot3_1 == 0 then
		if slot6_1[slot2] > 0 then
			slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
				activity_id = slot5.id,
				cmd = Spring2Activity.OPERATION_SETSHIP,
				kvargs1 = {
					{
						value = 0,
						key = slot2
					}
				}
			})
		end

		existCall(slot4)

		return
	end

	slot7 = _.filter(slot3_1, function (slot0)
		return not table.contains(slot6_1, slot0)
	end)

	table.Foreach(slot6_1, function (slot0, slot1)
		if slot1 == 0 or table.contains(slot3_1, slot1) then
			return
		end

		slot6_1[slot0] = 0
	end)

	if #slot7 == 1 and slot6_1[slot2] == 0 then
		slot6_1[slot2] = slot7[1]
	else
		local slot8_1
		slot8_1 = 0

		_.each(slot7, function (slot0)
			while slot8_1 <= #slot6_1 do
				slot8_1 = slot8_1 + 1

				if slot6_1[slot8_1] == 0 then
					break
				end
			end

			slot6_1[slot8_1] = slot0
		end)
	end

	slot8_1_1 = {}
	slot9_1 = slot5:GetShipIds()

	table.Foreach(slot6_1, function (slot0, slot1)
		if (slot9_1[slot0] or 0) ~= slot1 then
			table.insert(slot8_1_1, {
				key = slot0,
				value = slot1
			})
		end
	end)

	if #slot8_1_1 > 0 then
		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			activity_id = slot5.id,
			cmd = Spring2Activity.OPERATION_SETSHIP,
			kvargs1 = slot8_1_1
		})
	end

	slot4()
end

return slot0_0
