slot0 = class("Msgbox4ContentItems", import(".MsgboxSubPanel"))

slot0.getUIName = function(slot0)
	return "Msgbox4ContentItems"
end

slot0.OnRefresh = function(slot0, slot1_1)
	local slot2, slot3
	rtf(slot0.viewParent._window).sizeDelta = Vector2.New(1000, 638)

	setText(slot0._tf:Find("content"), slot1_1.content)

	slot2 = slot0._tf:Find("list")
	slot3 = UIItemList.New(slot2, slot2:GetChild(0))

	slot3:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2, slot1_1.items[slot1])
			setActive(slot2:Find("name"), false)
			setActive(slot2:Find("name_mask"), false)
			setScrollText(slot2:Find("name_mask/name"), getText(slot2:Find("name")))
		end
	end)
	slot3:align(#slot1_1.items)
end

return slot0
