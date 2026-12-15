local slot0_0
slot0_0 = class("MallOrderMediator", import("view.base.ContextMediator"))
slot0_0.START_ORDER = "MallOrderMediator.START_ORDER"
slot0_0.COMPLETE_ORDER = "MallOrderMediator.COMPLETE_ORDER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.START_ORDER, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot1,
			cmd = ActivityMallOPCommand.CMD.START_ORDER,
			arg1 = slot2,
			arg_list = slot3
		})
	end)
	slot0_1:bind(slot0_0.COMPLETE_ORDER, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot1,
			cmd = ActivityMallOPCommand.CMD.COMPLETE_ORDER,
			arg1 = slot2
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACTIVITY_MALL_OP_DONE,
		GAME.ZERO_HOUR_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot6, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.ACTIVITY_MALL_OP_DONE then
		local slot4_1, slot5_1
		slot4_1 = slot3_1.levels[1]
		slot5_1 = slot3_1.levels[2]
		slot6 = {}

		if slot3_1.cmd == ActivityMallOPCommand.CMD.COMPLETE_ORDER then
			local slot7_1
			slot7_1 = slot0_1.viewComponent

			slot7_1:ClearSelectedIds()
			table.insert(slot6, function (slot0)
				slot0_1.viewComponent:ShowCompleteDialogue(slot0)
			end)

			slot7_1 = pg.activity_mall_custom_order[slot3_1.completeOrderId].story_unlock

			if slot7_1 ~= "" then
				table.insert(slot6, function (slot0)
					pg.NewStoryMgr.GetInstance():Play(slot7_1, slot0)
				end)
			end

			if #slot3_1.awards >= 0 then
				table.insert(slot6, function (slot0)
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, slot0)
				end)
			end

			if slot5_1 ~= slot4_1 then
				table.insert(slot6, function (slot0)
					slot0_1.viewComponent:ShowUpgradeBox(slot4_1, slot5_1, slot0)
				end)
			end
		end

		seriesAsync(slot6, function ()
			slot0_1.viewComponent:UpdateData()
			slot0_1.viewComponent:UpdateView()
		end)

		return
	end

	if slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0_1.viewComponent:UpdateData()
		slot0_1.viewComponent:UpdateView()
	end
end

return slot0_0
