local slot0_0
slot0_0 = class("PlayRoomInfoInviteMediator", import("view.base.ContextMediator"))
slot0_0.ON_CLICK_INVITE = "PlayRoomInfoInviteMediator::ON_CLICK_INVITE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CLICK_INVITE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_INVITE, slot1)
	end)
	getProxy(PlayRoomProxy):GetInviteRecordList()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PLAY_ROOM_INVITE_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3, slot5
	slot3 = slot1:getBody()
	slot5 = slot1:getName()

	switch(slot5, {
		[GAME.PLAY_ROOM_INVITE_DONE] = function (slot0)
			slot0_1.viewComponent:RefreshItem()
		end
	})
end

slot0_0.remove = function(slot0)
end

return slot0_0
