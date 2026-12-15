local slot0_0
slot0_0 = class("TownSkinMediator", import("view.base.ContextMediator"))
slot0_0.UnlockStoryDone = "TownSkinMediator.UnlockStoryDone"

slot0_0.register = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		slot0_0.UnlockStoryDone,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.ACTIVITY_STORYUNLOCKED_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.ACTIVITY_STORYUNLOCKED_DONE then
		slot0.viewComponent:UpdataStoryState(slot3)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED and slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TownSkinStory then
		slot0.viewComponent:UpdateItemView(slot3)
	end
end

return slot0_0
