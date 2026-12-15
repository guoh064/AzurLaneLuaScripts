local slot0_0
slot0_0 = class("LotteryMediator", import("..base.ContextMediator"))
slot0_0.ON_LAUNCH = "LotteryMediator:ON_LAUNCH"
slot0_0.ON_SWITCH = "LotteryMediator:ON_SWITCH"

slot0_0.register = function(slot0_1)
	local slot4, slot1_1
	slot1_1 = getProxy(ActivityProxy)

	slot0_1:bind(slot0_0.ON_LAUNCH, function (slot0, slot1, slot2, slot3, slot4)
		local slot5
		slot5 = slot1_1:getActivityById(slot1)

		if not slot5 or slot5:isEnd() then
			return
		end

		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot1,
			arg1 = slot3,
			arg2 = slot2,
			isAwardMerge = slot4
		})
	end)
	slot0_1:bind(slot0_0.ON_SWITCH, function (slot0, slot1, slot2)
		local slot3
		slot3 = slot1_1:getActivityById(slot1)

		if not slot3 or slot3:isEnd() then
			return
		end

		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 2,
			arg2 = 0,
			activity_id = slot1,
			arg1 = slot2
		})
	end)

	slot4 = getProxy(PlayerProxy)

	slot0_1.viewComponent:setActivity(slot1_1:getActivityById(slot0_1.contextData.activityId))
	slot0_1.viewComponent:setPlayerVO(slot4:getData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		PlayerProxy.UPDATED,
		ActivityProxy.ACTIVITY_LOTTERY_SHOW_AWARDS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_LOTTERY then
			slot0.viewComponent:onActivityUpdated(slot3)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayerVO(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_LOTTERY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	end
end

return slot0_0
