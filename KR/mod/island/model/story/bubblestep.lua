local slot0_0
slot0_0 = class("BubbleStep", import(".IslandBaseStep"))
slot0_0.HIDE_TYPE_IMMEDIATELY = 0
slot0_0.HIDE_TYPE_NEVER = 1
slot0_0.HIDE_TYPE_TIME = 2
slot0_0.EMOJI_TYPE_CHAT = 1
slot0_0.EMOJI_TYPE_EXPRESSION = 2

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.emoji = slot1.emoji
	slot0.emojiType = defaultValue(slot1.emojiType, slot0_0.EMOJI_TYPE_CHAT)
	slot0.time = slot1.time or 3
	slot0.hideType = slot1.hideType or slot0_0.HIDE_TYPE_IMMEDIATELY
	slot0.hideTime = slot1.hideTime or 0
end

slot0_0.ExistEmoji = function(slot0)
	return slot0.emoji ~= nil
end

slot0_0.GetEmojiType = function(slot0)
	return slot0.emojiType
end

slot0_0.GetEmoji = function(slot0)
	return slot0.emoji, slot0.emojiType
end

slot0_0.GetHideType = function(slot0)
	return slot0.hideType, slot0.hideTime
end

slot0_0.GetTime = function(slot0)
	return slot0.time
end

return slot0_0
