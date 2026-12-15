local slot0_0
slot0_0 = class("PlayRoomInfoViewerMediator", import("view.base.ContextMediator"))
slot0_0.ON_CLICK_SWITCH = "PlayRoomInfoViewerMediator::ON_CLICK_SWITCH"
slot0_0.ON_CLICK_KICK = "PlayRoomInfoViewerMediator::ON_CLICK_KICK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CLICK_SWITCH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_SWITCH_VIEWER, slot1)
	end)
	slot0_1:bind(slot0_0.ON_CLICK_KICK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_KICK, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PLAY_ROOM_SWITCH_VIEWER_DONE,
		GAME.PLAY_ROOM_KICK_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3, slot5
	slot3 = slot1:getBody()
	slot5 = slot1:getName()

	switch(slot5, {
		[GAME.PLAY_ROOM_SWITCH_VIEWER_DONE] = function ()
			slot0_1.viewComponent:RefreshUI()
		end,
		[GAME.PLAY_ROOM_KICK_DONE] = function ()
			slot0_1.viewComponent:RefreshUI()
		end
	})
end

slot0_0.remove = function(slot0)
end

return slot0_0
