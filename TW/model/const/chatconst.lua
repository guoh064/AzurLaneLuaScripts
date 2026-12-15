local slot0_0
slot0_0 = class("ChatConst")
slot0_0.CODE_BANED = 100
slot0_0.CODE_ACTOBSS_MSG_WORD = 1000
slot0_0.ChannelAll = 1
slot0_0.ChannelWorld = 2
slot0_0.ChannelPublic = 3
slot0_0.ChannelFriend = 4
slot0_0.ChannelGuild = 5
slot0_0.ChannelWorldBoss = 6
slot0_0.ChannelIsland = 7
slot0_0.ChannelPlayRoom = 8
slot0_0.SendChannels = {
	slot0_0.ChannelWorld,
	slot0_0.ChannelGuild
}
slot0_0.RecvChannels = {
	slot0_0.ChannelAll,
	slot0_0.ChannelWorld,
	slot0_0.ChannelPublic,
	slot0_0.ChannelFriend,
	slot0_0.ChannelGuild,
	slot0_0.ChannelWorldBoss
}

slot0_0.GetChannelName = function(slot0)
	return i18n("channel_name_" .. slot0)
end

slot0_0.GetChannelSprite = function(slot0)
	return switch(slot0, {
		[slot0_0.ChannelWorld] = function ()
			return "world"
		end,
		[slot0_0.ChannelPublic] = function ()
			return "public"
		end,
		[slot0_0.ChannelFriend] = function ()
			return "friend"
		end,
		[slot0_0.ChannelGuild] = function ()
			return "guild"
		end,
		[slot0_0.ChannelAll] = function ()
			return "total"
		end,
		[slot0_0.ChannelWorldBoss] = function ()
			return "worldboss"
		end,
		[slot0_0.ChannelIsland] = function ()
			return "island"
		end,
		[slot0_0.ChannelPlayRoom] = function ()
			return "room"
		end
	}, function ()
		assert(false)
	end)
end

slot0_0.EmojiCommon = 0
slot0_0.EmojiDefault = 1
slot0_0.EmojiAnimate = 2
slot0_0.EmojiPixel = 3
slot0_0.EmojiIcon = 4
slot0_0.EmojiTypes = {
	slot0_0.EmojiCommon,
	slot0_0.EmojiDefault,
	slot0_0.EmojiAnimate,
	slot0_0.EmojiPixel,
	slot0_0.EmojiIcon
}

slot0_0.GetEmojiSprite = function(slot0)
	if slot0 == slot0_0.EmojiCommon then
		return "tab_casual"
	elseif slot0 == slot0_0.EmojiDefault then
		return "tab_default"
	elseif slot0 == slot0_0.EmojiAnimate then
		return "tab_motive"
	elseif slot0 == slot0_0.EmojiPixel then
		return "tab_pixel"
	end

	assert(false)
end

slot0_0.EmojiCode = "{777#code#777}"
slot0_0.EmojiCodeMatch = "{777#(%d+)#777}"
slot0_0.EmojiIconCode = "#code#"
slot0_0.EmojiIconCodeMatch = "#(%d+)#"
slot0_0.EMOJI_SAVE_TAG = "emoji_regular_used_"
slot0_0.EMOJI_ICON_SAVE_TAG = "emoji_icon_regular_used_"

return slot0_0
