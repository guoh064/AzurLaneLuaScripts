slot0 = class("Msgbox4BlueprintUnlockItem", import(".MsgboxSubPanel"))

slot0.getUIName = function(slot0)
	return "Msgbox4BlueprintUnlockItem"
end

slot0.OnRefresh = function(slot0, slot1)
	local slot2, slot4, slot5, slot7, slot8, slot3_1, slot6_1
	rtf(slot0.viewParent._window).sizeDelta = Vector2(1010, 685)
	slot2 = slot1.item
	slot3_1 = slot1.blueprints
	slot5 = slot0._tf:Find("IconTpl")

	updateDrop(slot5, {
		type = DROP_TYPE_ITEM,
		id = slot2.id
	})
	setText(slot0._tf:Find("content_unlock/title/bg/Text"), i18n("tech_select_tip1"))
	setText(slot0._tf:Find("content_unlock/title/Text"), i18n("tech_select_tip2"))

	slot4 = slot0._tf:Find("content_unlock/mask/list")
	slot5 = UIItemList.New(slot4, slot4:GetChild(0))

	slot5:make(function (slot0, slot1, slot2)
		local slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot4 = slot2:Find("IconTpl")

			updateDrop(slot4, {
				type = DROP_TYPE_SHIP,
				id = ShipGroup.getDefaultShipConfig(slot3_1[slot1].id).id
			})
			setActive(slot2:Find("IconTpl/mask"), slot3_1[slot1]:isUnlock())
			setText(slot2:Find("IconTpl/mask/Text"), i18n("tech_select_tip3"))
		end
	end)
	slot5:align(#slot3_1)

	slot6_1 = slot2:getConfig("display_icon")

	setText(slot0._tf:Find("content_after/title/bg/Text"), i18n("tech_select_tip4"))
	setText(slot0._tf:Find("content_after/title/Text"), i18n("tech_select_tip5"))

	slot7 = slot0._tf:Find("content_after/list")
	slot8 = UIItemList.New(slot7, slot7:GetChild(0))

	slot8:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot7
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3, slot4, slot5 = unpack(slot6_1[slot1])
			slot7 = slot2:Find("IconTpl")

			updateDrop(slot7, {
				type = slot3,
				id = slot4,
				count = slot5
			})
		end
	end)
	slot8:align(#slot6_1)
end

return slot0
