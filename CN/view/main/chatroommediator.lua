local slot0_0
slot0_0 = class("ChatRoomMediator", import("..base.ContextMediator"))
slot0_0.SEND_FRIEND_MSG = "ChatRoomMediator:SEND_FRIEND_MSG"
slot0_0.FETCH_FRIEND_MSG = "ChatRoomMediator:FETCH_FRIEND_MSG"
slot0_0.CLEAR_UNREADCOUNT = "ChatRoomMediator:CLEAR_UNREADCOUNT"
slot0_0.OPEN_EMOJI = "ChatRoomMediator:OPEN_EMOJI"

slot0_0.register = function(slot0_1)
	local slot4, slot5
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
	slot0_1.viewComponent:setFriendVO(slot0_1.contextData.friendVO)

	slot0_1.friendProxy = getProxy(FriendProxy)
	slot4 = slot0_1.friendProxy:getAllFriends()
	slot5 = slot0_1.friendProxy:getAllCacheMsg()

	slot0_1:bind(slot0_0.SEND_FRIEND_MSG, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FRIEND_SEND_MSG, {
			playerId = slot1,
			msg = slot2
		})
	end)
	slot0_1:bind(slot0_0.FETCH_FRIEND_MSG, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FRIEND_FETCH_MSG, slot1)
	end)
	slot0_1:bind(slot0_0.CLEAR_UNREADCOUNT, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.friendProxy:getFriend(slot1)

		if slot2:hasUnreadMsg() then
			slot2:resetUnreadCount()
			slot0_1.friendProxy:updateFriend(slot2)
		end
	end)
	slot0_1:bind(slot0_0.OPEN_EMOJI, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = EmojiLayer,
			mediator = EmojiMediator,
			data = {
				callback = slot2,
				pos = slot1,
				groupName = slot0_1.viewComponent:getGroupName(),
				emojiIconCallback = function (slot0)
					slot0_1.viewComponent:insertEmojiToInputText(slot0)
				end
			}
		}))
	end)
	slot0_1.viewComponent:setFriends(slot4)
	slot0_1.viewComponent:setCacheMsgs(slot5)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		FriendProxy.FRIEND_NEW_MSG,
		FriendProxy.FRIEND_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == FriendProxy.FRIEND_NEW_MSG then
		slot0.viewComponent:setCacheMsgs(slot0.friendProxy:getAllCacheMsg())
		slot0.viewComponent:appendMsg(slot3)
	elseif slot2 == FriendProxy.FRIEND_UPDATED then
		slot0.viewComponent:updateFriendVO(slot3)
	end
end

return slot0_0
