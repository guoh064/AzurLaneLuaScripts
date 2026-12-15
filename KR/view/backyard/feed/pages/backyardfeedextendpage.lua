local slot0_0
slot0_0 = class("BackyardFeedExtendPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BackYardFeedExtendPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.icon = slot0._tf:Find("frame/tip/icon"):GetComponent(typeof(Image))
	slot0.consume = slot0._tf:Find("frame/tip/Text"):GetComponent(typeof(Text))
	slot0.desc = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.addBtn = slot0._tf:Find("frame/confirm")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel")
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0._parentTF = slot0._tf.parent

	setText(slot0.cancelBtn:Find("Text"), i18n("word_cancel"))
	setText(slot0.addBtn:Find("Text"), i18n("word_ok"))
	setText(slot0._tf:Find("frame/tip"), i18n("backyard_food_shop_tip"))
	setText(slot0._tf:Find("frame/title"), i18n("words_information"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1, slot5_1
	slot0_0.super.Show(slot0_1)

	slot3 = ShopConst.GetShopConfig(slot1_1)
	slot4_1 = slot3.resource_type
	slot5_1 = slot3.resource_num

	LoadSpriteAtlasAsync("props/" .. id2res(slot4_1), "", function (slot0)
		slot0_1.icon.sprite = slot0
		tf(slot0_1.icon.gameObject).sizeDelta = Vector2(50, 50)
	end)

	slot0_1.consume.text = slot5_1
	slot0_1.desc.text = i18n("backyard_backyardGranaryLayer_foodMaxIncreaseNotice", slot2, slot2 + slot3.num)

	onButton(slot0_1, slot0_1.addBtn, function ()
		slot0_1:Extend({
			resType = slot4_1,
			resCount = slot5_1,
			shopId = slot1_1
		})
	end, SFX_CONFIRM)
end

slot0_0.Extend = function(slot0, slot1)
	if getProxy(PlayerProxy):getRawData()[id2res(slot1.resType)] < slot1.resCount then
		if slot1.resType == 4 then
			GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_error_entendFail"))
		end
	else
		slot0:emit(BackyardFeedMediator.EXTEND, slot1.shopId, 1)
	end

	slot0:Hide()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
