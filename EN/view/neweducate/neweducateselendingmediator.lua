local slot0_0
slot0_0 = class("NewEducateSelEndingMediator", import("view.newEducate.base.NewEducateContextMediator"))
slot0_0.ON_SELECT_ENDING = "NewEducateSelEndingMediator:ON_SELECT_ENDING"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SELECT_ENDING, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_ENDING, {
			id = slot0_1.contextData.char.id,
			endingId = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.NEW_EDUCATE_SEL_ENDING_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.NEW_EDUCATE_SEL_ENDING_DONE then
		slot0.viewComponent:OnSelDone(slot3.id)
	end
end

return slot0_0
