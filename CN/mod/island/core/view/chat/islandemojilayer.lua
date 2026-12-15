local slot0_0
slot0_0 = class("IslandEmojiLayer", import("view.common.EmojiLayer"))

slot0_0.getUIName = function(slot0)
	return "IslandEmojiUI"
end

slot0_0.SetTagText = function(slot0, slot1, slot2)
	slot0_0.super.SetTagText(slot0, slot1, slot2)
	setText(slot1:Find("Text_1"), i18n("emoji_type_" .. slot2))
end

return slot0_0
