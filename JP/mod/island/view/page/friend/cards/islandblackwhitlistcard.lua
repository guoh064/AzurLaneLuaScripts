local slot0_0
slot0_0 = class("IslandBlackWhitListCard", import(".IslandFriendCard"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.removeBtn = slot1.transform:Find("remove")

	setText(slot0.removeBtn:Find("Text"), i18n("island_btn_label_remove"))
end

return slot0_0
