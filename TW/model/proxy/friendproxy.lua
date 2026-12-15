local slot0_0
slot0_0 = class("FriendProxy", import(".NetProxy"))
slot0_0.FRIEND_ADDED = "FriendProxy friend added"
slot0_0.FRIEND_REMOVED = "FriendProxy friend removed"
slot0_0.FRIEND_NEW_MSG = "FriendProxy friend new msg"
slot0_0.FRIEND_UPDATED = "FriendProxy friend updated"
slot0_0.RELIEVE_BLACKLIST = "FriendProxy relieve blacklist"
slot0_0.ADD_INTO_BLACKLIST = "FriendProxy add into blacklist"
slot0_0.BLACK_LIST_UPDATED = "FriendProxy black list updated"

slot0_0.register = function(slot0_1)
	slot0_1:on(50000, function (slot0)
		local slot6
		slot0_1.data = {}

		for slot4, slot5 in ipairs(slot0.friend_list) do
			slot6 = Friend.New(slot5)
			slot0_1.data[slot6.id] = {
				player = slot6,
				cacheMsgs = {}
			}
		end
	end)
	slot0_1:on(50008, function (slot0)
		local slot1
		slot1 = Friend.New(slot0.player)

		if not slot0_1.data[slot1.id] then
			slot0_1:addFriend(slot1)
		else
			slot0_1:updateFriend(slot1)
		end
	end)
	slot0_1:on(50013, function (slot0)
		slot0_1:removeFriend(slot0.id)
	end)
	slot0_1:on(50104, function (slot0)
		local slot1, slot2
		slot1 = ChatMsg.New(ChatConst.ChannelFriend, {
			player = Player.New(slot0.msg.player),
			content = slot0.msg.content,
			timestamp = slot0.msg.timestamp
		})

		slot0_1:addChatMsg(slot1.playerId, slot1)

		slot2 = slot0_1:getFriend(slot1.playerId)

		slot2:increaseUnreadCount()
		slot0_1:updateFriend(slot2)
	end)
end

slot0_0.removeFriend = function(slot0, slot1)
	local slot2
	slot2 = slot0.data[slot1]

	if slot2 then
		slot0.data[slot1] = nil

		slot0:sendNotification(slot0_0.FRIEND_REMOVED, slot2.player)
	else
		print("不存在的好友: " .. slot1)
	end
end

slot0_0.getAllFriends = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		table.insert(slot1, slot6.player)
	end

	return Clone(slot1)
end

slot0_0.getAllCacheMsg = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		slot1[slot6.player.id] = slot6.cacheMsgs
	end

	return Clone(slot1)
end

slot0_0.getCacheMsgList = function(slot0)
	local slot1_1
	slot1_1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		underscore.each(slot6.cacheMsgs, function (slot0)
			table.insert(slot1_1, slot0)
		end)
	end

	return slot1_1
end

slot0_0.getFriend = function(slot0, slot1)
	if slot0.data[slot1] then
		slot2 = slot0.data[slot1]

		return slot2.player:clone(), slot2.cacheMsgs
	end
end

slot0_0.addChatMsg = function(slot0, slot1, slot2)
	local slot3, slot4, slot6
	assert(isa(slot2, ChatMsg), "should be an instance of ChatMsg")

	if slot0.data[slot1] then
		local slot5_1
		slot3, slot4 = wordVer(slot2.content, {
			isReplace = true
		})
		slot5_1 = nil

		string.gsub(slot4, ChatConst.EmojiCodeMatch, function (slot0)
			slot5_1 = tonumber(slot0)
		end)

		if slot5_1 then
			slot6 = pg.emoji_template[slot5_1]

			if slot6 then
				slot4 = slot6.desc
			else
				slot5_1 = nil
			end
		end

		slot2.content = slot4
		slot2.emojiId = slot5_1

		table.insert(slot0.data[slot1].cacheMsgs, slot2)
		slot2:display("added")
		slot0:sendNotification(slot0_0.FRIEND_NEW_MSG, slot2)
	end
end

slot0_0.addFriend = function(slot0, slot1)
	assert(not slot0.data[slot1.id], "friend already eixst" .. slot1.id)
	slot1:display("added")

	slot0.data[slot1.id] = {
		player = slot1,
		cacheMsgs = {}
	}

	slot0:sendNotification(slot0_0.FRIEND_ADDED, slot1:clone())
end

slot0_0.updateFriend = function(slot0, slot1)
	assert(slot0.data[slot1.id], "friend should eixst" .. slot1.id)

	slot0.data[slot1.id].player = slot1

	slot0:sendNotification(slot0_0.FRIEND_UPDATED, slot1:clone())
end

slot0_0.isFriend = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.data) do
		if slot5 == slot1 then
			return true
		end
	end

	return false
end

slot0_0.getFriendCount = function(slot0)
	return table.getCount(slot0.data or {})
end

slot0_0.getNewMsgCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.data) do
		if slot6.player.unreadCount > 0 then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.setBlackList = function(slot0, slot1)
	slot0.blackList = slot1

	slot0:sendNotification(slot0_0.BLACK_LIST_UPDATED, Clone(slot1))
end

slot0_0.getBlackList = function(slot0)
	return Clone(slot0.blackList)
end

slot0_0.relieveBlackListById = function(slot0, slot1)
	assert(slot0.blackList[slot1], "friend should eixst>>" .. slot1)

	slot0.blackList[slot1] = nil

	slot0:sendNotification(slot0_0.RELIEVE_BLACKLIST, slot1)
end

slot0_0.getBlackPlayerById = function(slot0, slot1)
	return slot0.blackList and Clone(slot0.blackList[slot1])
end

slot0_0.addIntoBlackList = function(slot0, slot1)
	if slot0.blackList then
		slot0.blackList[slot1.id] = slot1

		slot0:sendNotification(slot0_0.ADD_INTO_BLACKLIST, Clone(slot1))
	end
end

slot0_0.isInBlackList = function(slot0, slot1)
	if slot0.blackList then
		return slot0.blackList[slot1]
	end
end

return slot0_0
