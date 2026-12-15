local slot0_0
slot0_0 = class("BlackWhiteGridMediator", import("...base.ContextMediator"))
slot0_0.ON_FINISH = "VirtualSpaceMediator:ON_FINISH"
slot0_0.ON_UPDATE_SCORE = "VirtualSpaceMediator:ON_UPDATE_SCORE"

slot0_0.register = function(slot0_1)
	local slot2_1
	slot2_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BLACKWHITE)

	slot0_1.viewComponent:setActivity(slot2_1)
	slot0_1:bind(slot0_0.ON_FINISH, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BLACK_WHITE_GRID_OP, {
			cmd = 1,
			activityId = slot2_1.id,
			id = slot1,
			score = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_SCORE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BLACK_WHITE_GRID_OP, {
			cmd = 2,
			activityId = slot2_1.id,
			id = slot1,
			score = slot2
		})
	end)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getRawData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BLACK_WHITE_GRID_OP_DONE,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.BLACK_WHITE_GRID_OP_DONE then
		seriesAsync({
			function (slot0)
				slot0_1.viewComponent:playStory(slot0)
			end,
			function (slot0)
				local slot1
				slot1 = slot3_1.awards

				if #slot1 > 0 then
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1.viewComponent:updateBtnsState()
				slot0()
			end
		})
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED and slot0_1.viewComponent.activityVO.id == slot3_1.id then
		slot0_1.viewComponent:setActivity(slot3_1)
	end
end

return slot0_0
