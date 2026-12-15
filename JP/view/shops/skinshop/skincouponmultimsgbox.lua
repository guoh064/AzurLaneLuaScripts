local slot0, slot1_0, slot2_0
slot0 = class("SkinCouponMultiMsgBox", import("view.shops.skinShop.SkinCouponMsgBox"))
slot1_0 = 0
slot2_0 = 1

slot0.getUIName = function(slot0)
	return "SkinVoucherMsgBoxUI"
end

slot0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.cancelBtn = slot0._tf:Find("window/button_container/cancel")
	slot0.confirmBtn = slot0._tf:Find("window/button_container/confirm")
	slot0.label1 = slot0._tf:Find("window/frame/Text"):GetComponent(typeof(Text))
	slot0.leftItemTr = slot0._tf:Find("window/frame/left")
	slot0.nameTxt = slot0.leftItemTr:Find("name_bg/Text"):GetComponent(typeof(Text))

	setText(slot0.cancelBtn:Find("pic"), i18n("msgbox_text_cancel"))
	setText(slot0.confirmBtn:Find("pic"), i18n("msgbox_text_confirm"))
	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("words_information"))
	setActive(slot0.confirmBtn, false)

	slot0.realPriceBtn = slot0._tf:Find("window/button_container/real_price")
	slot0.discountPriceBtn = slot0._tf:Find("window/button_container/discount_price")

	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("title_info"))

	slot0.nonUseBtn = slot0._tf:Find("window/frame/option/nonuse")
	slot0.useBtn = slot0._tf:Find("window/frame/option/use")
	slot0.scrollrect = slot0._tf:Find("window/frame/scrollrect")
	slot0.optionTr = slot0._tf:Find("window/frame/option")
	slot0.switchBtn = slot0._tf:Find("window/frame/option/use/link")
	slot0.tipBar = slot0._tf:Find("window/frame/tipBar")
	slot0.tipText = slot0.tipBar:Find("Text")
	slot0.linkText = slot0._tf:Find("window/frame/option/use/link/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("window/frame/option/nonuse/Text"), i18n("skin_shop_nonuse_label"))
	setText(slot0._tf:Find("window/frame/option/use/Text"), i18n("skin_shop_use_label"))

	slot0.uiTipBar2 = slot0._tf:Find("window/frame/tipBar2")

	setText(slot0.uiTipBar2:Find("Text"), i18n("shop_new_only_use_one_coupon"))
	setActive(slot0.uiTipBar2, false)
	setActive(slot0.tipBar, false)
	setActive(slot0.nonUseBtn, false)
end

slot0.RegisterBtn = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.discountPriceBtn, function ()
		if not slot0_1.prevSelected then
			return
		end

		if slot1_1.onYes then
			slot1_1.onYes(slot0_1.prevSelected)
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.realPriceBtn, function ()
		if slot1_1.onYes then
			slot1_1.onYes()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		if SkinCouponActivity.GetSkinCouponTotalCnt(slot1_1.commodityID) <= 1 then
			return
		end

		slot0_1:UpdateStyle(1 - slot0_1.style)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:UpdateStyle(1 - slot0_1.style)
		triggerToggle(slot0_1.useBtn, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		if slot0_1.style == slot2_0 then
			slot0_1:UpdateStyle(1 - slot0_1.style)
		else
			slot0_1:Hide()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.nonUseBtn, function (slot0)
		if slot0 then
			slot0_1.prevSelected = nil

			slot0_1:UpdateContent(slot0_1.settings)
			slot0_1:UpdateStyle(slot0_1.style)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.useBtn, function (slot0)
		if slot0 then
			slot0_1.prevSelected = slot0_1:GetDefaultItem()

			slot0_1:UpdateContent(slot0_1.settings)
			slot0_1:UpdateStyle(slot0_1.style)
		end
	end, SFX_PANEL)
end

slot0.GetDefaultItem = function(slot0)
	slot0.selectedItem = slot0.selectedItem or slot0.settings.itemList[1]

	return slot0.selectedItem
end

slot0.UpdateContent = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = slot1.skinName
	slot3 = slot1.price

	if slot0.prevSelected then
		slot5 = math.max(0, slot3 - slot0.prevSelected.discount)
		slot0.label1.text = i18n(slot5 > 0 and "skin_purchase_confirm" or "skin_purchase_over_price", slot0.prevSelected.drop:getName(), slot5, slot2)
	else
		slot0.label1.text = i18n("charge_scene_buy_confirm", slot3, slot2)
	end

	slot0:UpdateLink()
	slot0:SetTipText(slot1.skinId)
end

slot0.UpdateLink = function(slot0)
	slot0.linkText.text = i18n("skin_shop_discount_item_link", slot0:GetDefaultItem().discount)
end

slot0.UpdateItem = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot0_1.itemTrs = {}
	slot2 = {}
	slot4 = slot0_1._tf
	slot5 = slot0_1._tf

	UIItemList.StaticAlign(slot4:Find("window/frame/scrollrect/list"), slot5:Find("window/frame/left"), #slot1_1.itemList + #slot1_1.unuseItemList, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			if slot1 + 1 <= #slot1_1.itemList then
				slot0_1:FlushItem(slot1_1.itemList[slot1 + 1], slot2, true)
			else
				slot0_1:FlushItem(slot1_1.unuseItemList[slot1 + 1 - #slot1_1.itemList], slot2, false)
			end
		end
	end)
end

slot0.FlushItem = function(slot0_1, slot1_1, slot2, slot3)
	updateDrop(slot2, slot1_1.drop)
	setScrollText(slot2:Find("name_bg/Text"), slot1_1.drop:getName())

	if slot3 then
		setActive(slot2:Find("lock"), false)
		onToggle(slot0_1, slot2, function (slot0)
			if slot0 then
				slot0_1.selectedItem = slot1_1
			end
		end, SFX_PANEL)
		setToggleEnabled(slot2, true)
	else
		setToggleEnabled(slot2, false)
		setActive(slot2:Find("lock"), true)
	end

	slot0_1.itemTrs[slot1_1] = slot2
end

slot0.ClearPrevSel = function(slot0)
	slot0.prevSelected = nil
end

slot0.Show = function(slot0, slot1)
	setActive(slot0._tf, true)

	slot0.settings = slot1

	slot0:UpdateItem(slot1)
	slot0:RegisterBtn(slot1)
	slot0:UpdateContent(slot1)
	slot0:UpdateStyle(slot1_0)
	setActive(slot0.nonUseBtn, false)
	triggerToggle(slot0.useBtn, true)
end

slot0.UpdateStyle = function(slot0, slot1)
	setActive(slot0.label1, slot1 == slot1_0)
	setActive(slot0.optionTr, slot1 == slot1_0)
	setActive(slot0.realPriceBtn, slot1 == slot1_0 and not slot0.prevSelected)
	setActive(slot0.discountPriceBtn, slot1 == slot1_0 and slot0.prevSelected)
	setActive(slot0.confirmBtn, slot1 == slot2_0)
	setActive(slot0.scrollrect, slot1 == slot2_0)
	setActive(slot0.uiTipBar2, slot1 == slot2_0)
	triggerToggle(slot0.itemTrs[slot0:GetDefaultItem()], true)

	slot0.style = slot1
end

slot0.Hide = function(slot0)
	slot0.settings = nil
	slot0.selectedItem = nil

	setActive(slot0._tf, false)
	slot0:ClearPrevSel()

	for slot4, slot5 in pairs(slot0.itemTrs) do
		removeOnToggle(slot5)
		triggerToggle(slot5, false)
	end
end

slot0.SetTipText = function(slot0, slot1)
	local slot6
	slot2 = pg.ship_skin_template[slot1].ship_group
	slot4, slot5 = nil

	for slot9, slot10 in ipairs(pg.gameset.no_share_skin_tip.description) do
		for slot14, slot15 in ipairs(slot10) do
			if slot2 == slot15[1] then
				slot4 = slot10
				slot5 = slot14

				break
			end
		end
	end

	if slot5 then
		slot6 = ""

		for slot10, slot11 in ipairs(slot4) do
			if slot10 ~= slot5 then
				slot6 = (slot6 ~= "" or i18n(slot11[2])) and slot6 .. "、" .. i18n(slot11[2])
			end
		end

		setText(slot0.tipText, i18n("no_share_skin_gametip", i18n(slot4[slot5][2]), slot6))
	end
end

return slot0
