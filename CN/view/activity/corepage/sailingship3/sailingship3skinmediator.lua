local slot0_0
slot0_0 = class("SailingShip3SkinMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_SUBMIT = "SailingShip3SkinMediator.eventOnTaskSubmit"
slot0_0.ON_TASK_GO = "SailingShip3SkinMediator.eventOnTaskGo"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id, slot2)
	end)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.ACTIVITY_STORYUNLOCKED_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.ACTIVITY_STORYUNLOCKED_DONE then
		slot0.viewComponent:UpdataStoryState(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TownSkinStory then
			slot0.viewComponent:UpdateItemView(slot3)
		end
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot0.viewComponent:OnUpdateFlush(slot3)
		slot0.viewComponent:DisplayBigTask()
	end
end

return slot0_0
