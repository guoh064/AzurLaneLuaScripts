local slot0_0
slot0_0 = class("IslandAwardDisplay4SignGiftWindow", import(".IslandAwardDisplayWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandAwardDisplay4SignGiftUI"
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0, slot1)

	slot0.title.text = ""
end

return slot0_0
