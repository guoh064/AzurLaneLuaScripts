local slot0_0, slot1_0, slot2_0
slot0_0 = class("ChargeTipWindow", import("view.base.BaseSubView"))
slot0_0.TYPE_MONTH_CARD = "MonthCard"
slot0_0.TYPE_GIFTPACKAGE = "GiftPackage"
slot0_0.TYPE_CURSING = "Crusing"

slot0_0.getUIName = function(slot0)
	return "ChargeTipUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.container = slot0._tf:Find("frame/window")
	slot0.closeBtn = slot0._tf:Find("frame/top/btnBack")
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")

	setText(slot0._tf:Find("frame/top/title"), i18n("words_information"))
	setText(slot0.confirmBtn:Find("Text"), i18n("msgbox_text_confirm"))
end

slot0_0.OnInit = function(slot0)
	slot0.window = {}
end

slot1_0 = function(slot0)
	local slot1
	slot1 = slot0:getConfig("extra_service")

	if slot1 == Goods.MONTH_CARD then
		return slot0_0.TYPE_MONTH_CARD
	elseif slot1 == Goods.ITEM_BOX then
		return slot0_0.TYPE_GIFTPACKAGE
	elseif slot1 == Goods.PASS_ITEM then
		return slot0_0.TYPE_CURSING
	end
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	local slot3_1
	assert(slot1:isChargeType())
	slot0_0.super.Show(slot0_1)

	slot0_1.onClose = slot2
	slot0_1.chargeCommodity = slot1
	slot3_1 = slot1_0(slot1)

	if not slot3_1 then
		slot0_1:Hide()

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1:LoadWindow(slot3_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdateWindow(slot3_1, slot0)
		end
	}, function ()
		slot0_1:RegisterEvent()
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.LoadWindow = function(slot0_1, slot1_1, slot2_1)
	local slot4
	if slot0_1.window[slot1_1] then
		slot2_1()

		return
	end

	slot4 = ResourceMgr.Inst

	slot4:getAssetAsync("ui/" .. slot1_1 .. "TipWindow", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot0_1.window[slot1_1] = Object.Instantiate(slot0, slot0_1.container).transform

		slot2_1()
	end), true, true)
end

slot0_0.UpdateWindow = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.window[slot1]

	setActive(slot3, true)

	slot4 = slot0["Update" .. slot1]

	if slot4 then
		slot4(slot0, slot3)
	end

	slot2()
end

slot2_0 = function(slot0, slot1_1)
	local slot2
	slot2 = UIItemList.New(slot0:Find("awards"), slot0:Find("awards/award"))

	slot2:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			updateDrop(slot2, {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			})
		end
	end)
	slot2:align(#slot1_1)
end

slot0_0.UpdateMonthCard = function(slot0, slot1)
	setText(slot1:Find("title/label/txt"), i18n("chargetip_monthcard_1"))
	setText(slot1:Find("title/Text"), "X" .. slot0.chargeCommodity:getConfig("gem") + slot0.chargeCommodity:getConfig("extra_gem"))
	setText(slot1:Find("sub_title"), i18n("chargetip_monthcard_2"))
	slot2_0(slot1, slot0.chargeCommodity:getConfig("display"))
	setAnchoredPosition(slot0.confirmBtn, {
		y = -540
	})
end

slot0_0.UpdateGiftPackage = function(slot0, slot1)
	local slot3, slot2_1
	setText(slot1:Find("title"), i18n("chargetip_giftpackage"))

	slot2_1 = slot0.chargeCommodity:GetDropItem()
	slot3 = UIItemList.New(slot1:Find("list/content"), slot1:Find("list/content/award"))

	slot3:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			updateDrop(slot2, {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			})
		end
	end)
	slot3:align(#slot2_1)
	setActive(slot1:Find("icon"), false)
	setAnchoredPosition(slot0.confirmBtn, {
		y = -550
	})
end

slot0_0.UpdateCrusing = function(slot0, slot1)
	setText(slot1:Find("title"), i18n("chargetip_crusing"))
	setText(slot1:Find("sub_title"), i18n("charge_tip_crusing_label"))
	slot2_0(slot1, slot0.chargeCommodity:getConfig("display"))
	setAnchoredPosition(slot0.confirmBtn, {
		y = -550
	})
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	removeOnButton(slot0._tf)
	removeOnButton(slot0.closeBtn)
	removeOnButton(slot0.confirmBtn)

	for slot4, slot5 in pairs(slot0.window) do
		if not IsNil(slot5) then
			setActive(slot5, false)
		end
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.onClose then
		slot0.onClose()

		slot0.onClose = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	for slot4, slot5 in pairs(slot0.window) do
		if not IsNil(slot5) then
			Object.Destroy(slot5.gameObject)
		end
	end

	slot0.window = {}
end

return slot0_0
