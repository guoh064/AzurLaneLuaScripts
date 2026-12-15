local slot0_0
slot0_0 = class("JiuJiuExpeditionGameMediator", import("...base.ContextMediator"))
slot0_0.OPEN_LAYER = "OPEN_LAYER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.BEGIN_STAGE_DONE,
		ActivityProxy.ACTIVITY_SHOW_AWARDS
	}

	table.insertto(slot1, slot0_0.super.listNotificationInterests(slot0))

	return slot1
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot0_0.super.handleNotification(slot0, slot1)

	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED and slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_EXPEDITION then
		slot0.viewComponent:activityUpdate()
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	end
end

return slot0_0
