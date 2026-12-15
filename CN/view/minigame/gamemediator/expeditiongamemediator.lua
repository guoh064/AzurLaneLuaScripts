local slot0_0
slot0_0 = class("ExpeditionGameMediator", import(".MiniHubMediator"))

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = {
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		GAME.BEGIN_STAGE_DONE
	}

	table.insertto(slot1, slot0_0.super.listNotificationInterests(slot0))

	return slot1
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot0_0.super.handleNotification(slot0, slot1)

	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot0.viewComponent:activityUpdate()
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	end
end

return slot0_0
