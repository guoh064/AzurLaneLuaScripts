local slot0_0
slot0_0 = class("AirForceOfDragonEmperyMediator", import("view.base.ContextMediator"))
slot0_0.ON_BATTLE = "AirForceOfDragonEmperyMediator ON_BATTLE"
slot0_0.ON_ACTIVITY_OPREATION = "AirForceOfDragonEmperyMediator ON_ACTIVITY_OPREATION"

slot0_0.register = function(slot0_1)
	local slot2
	slot0_1:bind(slot0_0.ON_BATTLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_AIRFIGHT,
			stageId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_ACTIVITY_OPREATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)

	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE)

	slot2:RecordTip()
	slot0_1.viewComponent:SetActivityData(slot2)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.BEGIN_STAGE_DONE,
		ActivityProxy.ACTIVITY_SHOW_AWARDS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE then
			slot0:getViewComponent():SetActivityData(slot3)
			slot0:getViewComponent():UpdateView()
		end
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	end
end

return slot0_0
