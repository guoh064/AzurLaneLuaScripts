local slot0_0
slot0_0 = class("MallMediator", import("view.base.ContextMediator"))
slot0_0.CHANGE_SCENE = "MallMediator.CHANGE_SCENE"
slot0_0.GO_SCENE = "MallMediator.GO_SCENE"
slot0_0.GO_SUBLAYER = "MallMediator.GO_SUBLAYER"
slot0_0.OPEN_SUMMARY_BOX = "MallMediator.OPEN_SUMMARY_BOX"
slot0_0.SETTLE_ROUND = "MallMediator.SETTLE_ROUND"
slot0_0.INPUT_GOLD = "MallMediator.INPUT_GOLD"
slot0_0.GET_GOLD_AWARD = "MallMediator.GET_GOLD_AWARD"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CHANGE_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.CHANGE_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(slot0_0.OPEN_SUMMARY_BOX, function (slot0)
		slot0_1.viewComponent:ShowSummaryBox()
	end)
	slot0_1:bind(slot0_0.SETTLE_ROUND, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot1,
			cmd = ActivityMallOPCommand.CMD.SETTLE_ROUND
		})
	end)
	slot0_1:bind(slot0_0.INPUT_GOLD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot1,
			cmd = ActivityMallOPCommand.CMD.INPUT_GOLD,
			arg1 = slot2
		})
	end)
	slot0_1:bind(slot0_0.GET_GOLD_AWARD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot1,
			cmd = ActivityMallOPCommand.CMD.GET_GOLD_AWARD,
			arg_list = slot2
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

		if slot3_1.cmd == ActivityMallOPCommand.CMD.SETTLE_ROUND then
			table.insert(slot6, function (slot0)
				slot0_1.viewComponent:ShowSettleBox(slot4_1, slot0)
			end)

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
