slot0 = class("ActivityMediator", import("..base.ContextMediator"))

slot0.register = function(slot0_1)
	local slot3
	slot0_1.contextData.singleActivity = true

	slot0_1:bind(ActivityMediator.EVENT_OPERATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
	slot0_1:bind(ActivityMediator.EVENT_GO_SCENE, function (slot0, slot1, slot2)
		if slot1 == SCENE.SUMMER_FEAST then
			pg.NewStoryMgr.GetInstance():Play("TIANHOUYUYI1", function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SUMMER_FEAST)
			end)
		else
			slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
		end
	end)

	slot3 = getProxy(PlayerProxy):getRawData()

	slot0_1.viewComponent:setPlayer(slot3)
	slot0_1.viewComponent:setFlagShip(getProxy(BayProxy):getShipById(slot3.character))
	slot0_1.viewComponent:selectActivity(getProxy(ActivityProxy):getActivityById(slot0_1.contextData.id))
end

slot0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_ADDED,
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_OPERATION_DONE,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		GAME.ACT_NEW_PT_DONE,
		GAME.RETURN_AWARD_OP_DONE,
		GAME.MONOPOLY_AWARD_DONE,
		GAME.SUBMIT_TASK_DONE
	}
end

slot0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_ADDED or slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot0_1.viewComponent:updateActivity(slot3_1)
	elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		-- Nothing
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS or slot2 == GAME.ACT_NEW_PT_DONE or slot2 == GAME.RETURN_AWARD_OP_DONE or slot2 == GAME.MONOPOLY_AWARD_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, slot3_1.callback)
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1, function ()
			slot0_1.viewComponent:updateTaskLayers()
		end)
	elseif slot2 == GAME.SEND_MINI_GAME_OP_DONE then
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot3_1.awards

				if #slot1 > 0 then
					if slot0_1.viewComponent then
						slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
					else
						slot0_1:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
					end
				else
					slot0()
				end
			end
		})
	end
end

return slot0
