local slot0_0
slot0_0 = class("GhostSkinMediator", import("view.base.ContextMediator"))
slot0_0.UnlockStoryDone = "GhostSkinMediator.UnlockStoryDone"
slot0_0.ON_TASK_SUBMIT = "event on task submit"
slot0_0.ON_TASK_GO = "event on task go"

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
		slot0_0.UnlockStoryDone,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.ACTIVITY_STORYUNLOCKED_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.ACTIVITY_STORYUNLOCKED_DONE then
		slot0_1.viewComponent:UpdataStoryState(slot3_1)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TownSkinStory then
			slot0_1.viewComponent:UpdateItemView(slot3_1)
		end
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
			slot0_1.viewComponent:OnUpdateFlush(slot3_1)
			slot0_1.viewComponent:DisplayBigTask()
		end)
	end
end

return slot0_0
