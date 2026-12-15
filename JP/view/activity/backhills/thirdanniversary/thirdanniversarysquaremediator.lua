local slot0_0
slot0_0 = class("ThirdAnniversarySquareMediator", import("..TemplateMV.BackHillMediatorTemplate"))
slot0_0.MINIGAME_OPERATION = "MINIGAME_OPERATION"
slot0_0.ON_OPEN_TOWERCLIMBING_SIGNED = "ON_OPEN_TOWERCLIMBING_SIGNED"
slot0_0.ACTIVITY_OPERATION = "ACTIVITY_OPERATION"

slot0_0.register = function(slot0)
	slot0:BindEvent()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF)

	assert(slot1, "Building Activity Not Found")

	slot0.activity = slot1

	slot0.viewComponent:UpdateActivity(slot1)
end

slot0_0.BindEvent = function(slot0_1)
	slot0_0.super.BindEvent(slot0_1)
	slot0_1:bind(slot0_0.ON_OPEN_TOWERCLIMBING_SIGNED, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.TOWERCLIMBING_SIGN
		})
	end)
	slot0_1:bind(slot0_0.ACTIVITY_OPERATION, function (slot0, slot1)
		assert(slot0_1.activity, "Cant Initialize Activity")

		slot1.activity_id = slot0_1.activity.id

		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SEND_MINI_GAME_OP_DONE,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.SEND_MINI_GAME_OP_DONE then
		seriesAsync({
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
				slot0_1.viewComponent:UpdateView()
			end
		})
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED and slot3_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF then
		slot0_1.activity = slot3_1

		slot0_1.viewComponent:UpdateActivity(slot3_1)
	end
end

return slot0_0
