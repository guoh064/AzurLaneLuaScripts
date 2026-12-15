local slot0_0
slot0_0 = class("TongXinSpringMediator", import("..base.ContextMediator"))
slot0_0.UNLOCK_SLOT = "TongXinSpringMediator:UNLOCK_SLOT"
slot0_0.OPEN_CHUANWU = "TongXinSpringMediator:Open chuanwu"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.UNLOCK_SLOT, function (slot0, slot1_2)
		local slot3, slot2_2, slot4_2
		slot2_2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)
		slot3, slot4_2 = slot2_2:GetUpgradeCost()

		MsgboxMediator.ShowMsgBox({
			type = MSGBOX_TYPE_NORMAL,
			content = i18n("202406_wenquan_unlock", slot4_2),
			contextSprites = {
				{
					path = "props/wenquanbi",
					name = "wenquanbi"
				}
			},
			onYes = function ()
				if slot2_2:GetCoins() < slot4_2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("202406_wenquan_unlock_tip2"))

					return
				end

				slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
					activity_id = slot1_2,
					cmd = SpringActivity.OPERATION_UNLOCK
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2)
		slot0_1:OnSelShips(slot1, slot2)
	end)
	slot0_1.viewComponent:InitActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING))
end

slot0_0.OnSelShips = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)
	slot4 = slot0_1:GetSelectedShipIds(slot2)

	slot0_1:addSubLayers(Context.New({
		viewComponent = DockyardScene,
		mediator = DockyardMediator,
		data = {
			callbackQuit = true,
			selectedMax = slot3:GetSlotCount(),
			quitTeam = slot2 ~= nil,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			}),
			selectedIds = Clone(slot4),
			preView = slot0_1.viewComponent.__cname,
			hideTagFlags = ShipStatus.TAG_HIDE_BACKYARD,
			blockTagFlags = ShipStatus.TAG_BLOCK_BACKYARD,
			onShip = function (slot0, slot1, slot2)
				return slot0_1:OnShip(slot0, slot1, slot2)
			end,
			onSelected = function (slot0, slot1)
				slot0_1:OnSelected(slot1_1, slot0, slot1)
			end,
			priorEquipUpShipIDList = _.filter(slot3:GetShipIds(), function (slot0)
				return slot0 > 0
			end),
			leftTopWithFrameInfo = i18n("backyard_longpress_ship_tip"),
			isLayer = true,
			energyDisplay = true
		}
	}))
end

slot0_0.OnSelected = function(slot0, slot1, slot2_1, slot3)
	local slot4, slot6, slot5_1, slot7_1_1, slot8_1
	slot4 = getProxy(ActivityProxy)
	slot4 = slot4:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)
	slot5_1 = Clone(slot4:GetShipIds())

	_.each(_.range(slot4:GetSlotCount()), function (slot0)
		slot5_1[slot0] = slot5_1[slot0] or 0
	end)

	if slot2_1 == nil or #slot2_1 == 0 then
		if slot5_1[slot1] > 0 then
			slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
				activity_id = slot4.id,
				cmd = SpringActivity.OPERATION_SETSHIP,
				kvargs1 = {
					{
						value = 0,
						key = slot1
					}
				}
			})
		end

		existCall(slot3)

		return
	end

	slot6 = _.filter(slot2_1, function (slot0)
		return not table.contains(slot5_1, slot0)
	end)

	table.Foreach(slot5_1, function (slot0, slot1)
		if slot1 == 0 or table.contains(slot2_1, slot1) then
			return
		end

		slot5_1[slot0] = 0
	end)

	if #slot6 == 1 and slot5_1[slot1] == 0 then
		slot5_1[slot1] = slot6[1]
	else
		local slot7_1
		slot7_1 = 0

		_.each(slot6, function (slot0)
			while slot7_1 <= #slot5_1 do
				slot7_1 = slot7_1 + 1

				if slot5_1[slot7_1] == 0 then
					break
				end
			end

			slot5_1[slot7_1] = slot0
		end)
	end

	slot7_1_1 = {}
	slot8_1 = slot4:GetShipIds()

	table.Foreach(slot5_1, function (slot0, slot1)
		if (slot8_1[slot0] or 0) ~= slot1 then
			table.insert(slot7_1_1, {
				key = slot0,
				value = slot1
			})
		end
	end)

	if #slot7_1_1 > 0 then
		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			activity_id = slot4.id,
			cmd = SpringActivity.OPERATION_SETSHIP,
			kvargs1 = slot7_1_1
		})
	end

	slot3()
end

slot0_0.GetSelectedShipIds = function(slot0, slot1)
	local slot4, slot10
	slot2 = slot1 and slot1.id or -1
	slot4 = {}

	for slot8, slot9 in ipairs(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING):GetShipIds()) do
		slot10 = slot9 > 0 and getProxy(BayProxy):RawGetShipById(slot9)

		if slot10 and slot10.id ~= slot2 then
			table.insert(slot4, slot10.id)
		end
	end

	return slot4
end

slot0_0.OnShip = function(slot0, slot1, slot2_1, slot3)
	local slot4, slot5
	slot4, slot5 = ShipStatus.ShipStatusCheck("inBackyard", slot1, function (slot0)
		slot2_1()
	end)

	return slot4, slot5
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_OPERATION_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		slot0_0.OPEN_CHUANWU,
		slot0_0.UNLOCK_SLOT
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == nil then
		-- Nothing
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_HOTSPRING then
			slot0.viewComponent:UpdateActivity(slot3)
		end
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot4 = getProxy(ActivityProxy):getActivityById(slot3)

		if slot4:getConfig("type") == ActivityConst.ACTIVITY_TYPE_HOTSPRING then
			slot0.viewComponent:UpdateActivity(slot4)
		end
	elseif slot2 == slot0_0.OPEN_CHUANWU then
		slot0.viewComponent:emit(slot0_0.OPEN_CHUANWU, unpack(slot3))
	elseif slot2 == slot0_0.UNLOCK_SLOT then
		slot0.viewComponent:emit(slot0_0.UNLOCK_SLOT, slot3)
	end
end

return slot0_0
