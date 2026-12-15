local slot0_0
slot0_0 = class("IslandItemMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxWithItems"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.uiItemList = UIItemList.New(slot0._tf:Find("items"), slot0._tf:Find("items/tpl"))
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:FlushItems(slot0.settings)
end

slot0_0.FlushItems = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1.drops

	assert(slot2_1)
	slot0.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, slot2_1[slot1 + 1])
		end
	end)
	slot0.uiItemList:align(#slot2_1)
end

return slot0_0
