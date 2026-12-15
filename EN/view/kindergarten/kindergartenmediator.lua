local slot0_0
slot0_0 = class("KindergartenMediator", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "KindergartenMediator.GO_SCENE"
slot0_0.GO_SUBLAYER = "KindergartenMediator.GO_SUBLAYER"
slot0_0.ON_EXTRA_RANK = "KindergartenMediator.ON_EXTRA_RANK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(slot0_0.ON_EXTRA_RANK, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BILLBOARD, {
			page = PowerRank.TYPE_BOSSRUSH
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3.id == ActivityConst.ALVIT_PT_ACT_ID then
			slot0.viewComponent:UpdatePt()
		end
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot0.viewComponent:UpdateTask()
	end
end

return slot0_0
