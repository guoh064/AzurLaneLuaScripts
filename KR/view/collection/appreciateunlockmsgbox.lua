slot0 = class("AppreciateUnlockMsgBox", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "AppreciateUnlockMsgBox"
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot0_1.customMsgbox = slot0_1._tf
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBoxItemPanel = slot1:Find("frame/bg/item_panel")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgboxItemContains = slot1:Find("frame/bg/item_panel/items")
	slot1 = slot0_1.msgboxItemContains
	slot0_1.msgBoxItemTpl = slot1:Find("equipmenttpl")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBoxItemContent = slot1:Find("frame/bg/item_panel/content")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBoxItemContent1 = slot1:Find("frame/bg/item_panel/content_num")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBoxCancelBtn = slot1:Find("frame/btns/cancel_btn")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBoxConfirmBtn = slot1:Find("frame/btns/confirm_btn")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBoxContent = slot1:Find("frame/bg/content")
	slot1 = slot0_1.customMsgbox
	slot0_1.msgBtnBack = slot1:Find("frame/top/btnBack")

	SetActive(slot0_1.customMsgbox, false)

	slot0_1.settings = {}

	onButton(slot0_1, slot0_1.msgBoxConfirmBtn, function ()
		if slot0_1.settings.onYes then
			slot0_1.settings.onYes()
		else
			slot0_1:hideCustomMsgBox()
		end
	end, SFX_PANEL)
	SetActive(slot0_1.msgBoxCancelBtn, not defaultValue(slot0_1.settings.hideNO, false))
	onButton(slot0_1, slot0_1.msgBoxCancelBtn, function ()
		if slot0_1.settings.onCancel then
			slot0_1.settings.onCancel()
		else
			slot0_1:hideCustomMsgBox()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.customMsgbox, function ()
		slot0_1:hideCustomMsgBox()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.msgBtnBack, function ()
		slot0_1:hideCustomMsgBox()
	end, SFX_CANCEL)
end

slot0.showCustomMsgBox = function(slot0, slot1)
	local slot4, slot5, slot10, slot11, slot12
	slot0.isShowCustomMsgBox = true
	slot0.settings = slot1

	setActive(slot0.customMsgbox, true)
	pg.UIMgr.GetInstance():OverlayPanel(slot0.customMsgbox)

	slot2 = slot1.items and #slot1.items > 0

	setActive(slot0.msgBoxItemPanel, slot2)
	setActive(slot0.msgBoxContent, not slot2)

	slot3 = getProxy(PlayerProxy):getData()

	if slot2 then
		slot4 = slot1.items

		for slot9 = slot0.msgboxItemContains.childCount + 1, #slot4 do
			cloneTplTo(slot0.msgBoxItemTpl, slot0.msgboxItemContains)
		end

		slot5 = slot0.msgboxItemContains.childCount

		for slot9 = 1, slot5 do
			slot10 = slot0.msgboxItemContains:GetChild(slot9 - 1)

			SetActive(slot10, slot9 <= #slot4)

			if slot9 <= #slot4 then
				slot11 = slot4[slot9]

				updateDrop(slot10, slot11)

				slot12 = 0

				if slot11.type == DROP_TYPE_RESOURCE then
					slot12 = slot3:getResById(slot11.id)
				elseif slot11.type == DROP_TYPE_ITEM then
					slot12 = getProxy(BagProxy):getItemCountById(slot11.id)
				end

				setText(slot10:Find("icon_bg/count"), slot12 .. "/" .. (slot12 < slot11.count and "<color=#D6341DFF>" .. slot11.count .. "</color>" or "<color=#A9F548FF>" .. slot11.count .. "</color>"))
			end
		end

		setText(slot0.msgBoxItemContent, slot1.content or "")
		setText(slot0.msgBoxItemContent1, slot1.content1 or "")
	else
		setText(slot0.msgBoxContent, slot1.content or "")
	end
end

slot0.hideCustomMsgBox = function(slot0)
	slot0.isShowCustomMsgBox = nil

	SetActive(slot0.customMsgbox, false)
	slot0:Destroy()
end

slot0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.customMsgbox, slot0._tf)
end

return slot0
