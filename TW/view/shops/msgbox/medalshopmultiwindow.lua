local slot0_0
slot0_0 = class("MedalShopMultiWindow", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ShopsUIMsgbox"
end

slot0_0.OnLoaded = function(slot0)
	slot0.topItem = slot0._tf:Find("item/panel_bg")
	slot0.ownerTF = slot0.topItem:Find("left/own")
	slot0.detailTF = slot0.topItem:Find("left/detail")
	slot0.nameTF = slot0.topItem:Find("display_panel/name_container/name/Text"):GetComponent(typeof(Text))
	slot0.descTF = slot0.topItem:Find("display_panel/desc/Text"):GetComponent(typeof(Text))
	slot0.bottomItem = slot0._tf:Find("got/panel_bg/list/item")
	slot0.itemCountTF = slot0.bottomItem:Find("icon_bg/count"):GetComponent(typeof(Text))
	slot0.maxBtn = slot0._tf:Find("count/max")
	slot0.leftBtn = slot0._tf:Find("count/number_panel/left")
	slot0.rightBtn = slot0._tf:Find("count/number_panel/right")
	slot0.countTF = slot0._tf:Find("count/number_panel/value"):GetComponent(typeof(Text))
	slot0.cancelBtn = slot0._tf:Find("actions/cancel_button")
	slot0.confirmBtn = slot0._tf:Find("actions/confirm_button")

	setText(slot0._tf:Find("got/panel_bg/got_text"), i18n("shops_msgbox_output"))
	setText(slot0._tf:Find("count/image_text"), i18n("shops_msgbox_exchange_count"))
	setText(slot0._tf:Find("actions/cancel_button/label"), i18n("shop_word_cancel"))
	setText(slot0._tf:Find("actions/confirm_button/label"), i18n("shop_word_exchange"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0:InitWindow(slot1, slot2)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
end

slot0_0.InitWindow = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot5_1, slot7_1
	slot3 = slot1_1:getDropInfo()
	slot5_1 = math.max(math.floor(getProxy(BagProxy):getItemCountById(ITEM_ID_SILVER_HOOK) / slot1_1:getConfig("price")), 1)

	if slot1_1:GetLimit() ~= 0 then
		slot5_1 = math.min(slot5_1, slot1_1:GetMaxCnt())
	end

	slot7_1 = function(slot0)
		slot0 = math.min(math.max(slot0, 1), slot5_1)
		slot0_1.countTF.text = slot0
		slot0_1.curCount = slot0
		slot0_1.itemCountTF.text = slot0 * slot1_1:getConfig("num")
	end

	slot7_1(1)
	updateDrop(slot0_1.topItem:Find("left/IconTpl"), slot3)
	UpdateOwnDisplay(slot0_1.ownerTF, slot3)
	RegisterDetailButton(slot0_1, slot0_1.detailTF, slot3)

	slot0_1.nameTF.text = slot3:getConfig("name")
	slot0_1.descTF.text = slot3.desc or slot3:getConfig("desc")

	updateDrop(slot0_1.bottomItem, slot3)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot2_1 then
			slot2_1(slot0_1.curCount)
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftBtn, function ()
		slot7_1(slot0_1.curCount - 1)
	end)
	onButton(slot0_1, slot0_1.rightBtn, function ()
		slot7_1(slot0_1.curCount + 1)
	end)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot7_1(slot5_1)
	end)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
