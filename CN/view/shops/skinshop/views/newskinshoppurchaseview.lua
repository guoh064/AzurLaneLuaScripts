local slot0_0
slot0_0 = class("NewSkinShopPurchaseView", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewSkinShopPurchaseUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.cancelBtn = slot0._tf:Find("frame/cancel")
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")
	slot0.toggle = slot0._tf:Find("frame")
	slot0.title = slot0._tf:Find("frame/title")
	slot0.text = slot0._tf:Find("frame/bg/Text"):GetComponent(typeof(Text))
	slot0.tipText = slot0._tf:Find("frame/bg/tipText")
	slot0.textWithGift = slot0._tf:Find("frame/gift_bg/Text"):GetComponent(typeof(Text))
	slot0.dropsList = UIItemList.New(slot0._tf:Find("frame/gift_bg/gift/drops"), slot0._tf:Find("frame/gift_bg/gift/drops/item"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.commodity then
			slot0_1:emit(NewSkinShopMainView.EVT_ON_PURCHASE, slot0_1.commodity)
		end
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.commodity = slot1

	slot0:Flush(slot1)
	slot0:emit(NewSkinShopMainView.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, true)
end

slot0_0.GetText = function(slot0, slot1)
	return slot1 and slot0.textWithGift or slot0.text
end

slot0_0.Flush = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1:GetGiftList()
	slot3 = #slot2 > 0

	triggerToggle(slot0.toggle, slot3)

	slot4 = slot0:GetText(slot3)

	setAnchoredPosition(slot0.title, {
		y = slot3 and 460 or 401
	})

	slot5 = slot1:GetPrice()
	slot4.text = i18n("skin_shop_buy_confirm", slot5 <= getProxy(PlayerProxy):getRawData():getChargeGem() and COLOR_GREEN or COLOR_RED, slot5, pg.ship_skin_template[slot1:getSkinId()].name)

	slot0:SetTipText(slot1:getSkinId())
	slot0:FlushGift(slot2)
end

slot0_0.FlushGift = function(slot0_1, slot1_1)
	slot0_1.dropsList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot1_1[slot1 + 1]
			slot4_2 = {
				type = slot3.type,
				id = slot3.id,
				count = slot3.count
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.dropsList:align(#slot1_1)
end

slot0_0.SetTipText = function(slot0, slot1)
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

	setActive(slot0.tipText, slot5)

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

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:emit(NewSkinShopMainView.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, false)

	slot0.commodity = nil
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
