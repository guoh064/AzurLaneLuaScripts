local slot0_0
slot0_0 = class("EducateShopLayer", import("..base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateShopUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	assert(slot0.contextData.shopId, "打开商店layer需要传入shopId")

	slot0.shopId = slot0.contextData.shopId
end

slot0_0.findUI = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")
	slot0_1.titleTF = slot0_1.windowTF:Find("title")

	setText(slot0_1.titleTF:Find("Text"), i18n("word_shop"))

	slot0_1.closeBtn = slot0_1.titleTF:Find("close_btn")
	slot0_1.discountTF = slot0_1.titleTF:Find("Text/discount")
	slot0_1.discountValueTF = slot0_1.discountTF:Find("Text")
	slot0_1.goodContent = slot0_1.windowTF:Find("view/content")
	slot0_1.goodUIList = UIItemList.New(slot0_1.goodContent, slot0_1.goodContent:Find("tpl"))

	setText(slot0_1.goodContent:Find("tpl/sellout/Text"), i18n("word_sell_out"))

	slot0_1.tipTF = slot0_1.windowTF:Find("tip")
	slot0_1.detailPanelTF = slot0_1.windowTF:Find("detail/content")
	slot0_1.detailEmptyTF = slot0_1.windowTF:Find("detail/empty")

	setText(slot0_1.detailEmptyTF:Find("Text"), i18n("child_shop_empty_tip"))

	slot0_1.detailName = slot0_1.detailPanelTF:Find("title/Text")
	slot0_1.detailDesc = slot0_1.detailPanelTF:Find("desc")
	slot0_1.detailIcon = slot0_1.detailPanelTF:Find("icon")
	slot0_1.detailAttrsTF = slot0_1.detailPanelTF:Find("attrs")

	setActive(slot0_1.detailPanelTF:Find("count"), false)

	slot0_1.countValueTF = slot0_1.detailPanelTF:Find("count/bg/Text")
	slot0_1.addCountBtn = slot0_1.detailPanelTF:Find("count/add")
	slot0_1.reduceCountBtn = slot0_1.detailPanelTF:Find("count/reduce")
	slot0_1.maxCountBtn = slot0_1.detailPanelTF:Find("count/max")
	slot0_1.priceValue = slot0_1.detailPanelTF:Find("price/value/Text")

	setText(slot0_1.detailPanelTF:Find("price/title"), i18n("child_shop_price_title"))

	slot0_1.purchaseBtn = slot0_1.detailPanelTF:Find("purchase_btn")

	setText(slot0_1.purchaseBtn:Find("Text"), i18n("word_buy"))
end

slot0_0.addListener = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("anim_root/bg"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addCountBtn, function ()
		if slot0_1:GetMaxCount() <= slot0_1.countValue then
			return
		end

		slot0_1.countValue = slot0_1.countValue + 1

		slot0_1:updateDetailPrice()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.reduceCountBtn, function ()
		if slot0_1.countValue <= 1 then
			return
		end

		slot0_1.countValue = slot0_1.countValue - 1

		slot0_1:updateDetailPrice()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxCountBtn, function ()
		local slot0
		slot0 = slot0_1:GetMaxCount()

		if slot0_1.countValue == slot0 then
			return
		end

		slot0_1.countValue = slot0

		slot0_1:updateDetailPrice()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.purchaseBtn, function ()
		if slot0_1:GetMaxCount() == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

			return
		end

		slot0_1:emit(EducateShopMediator.ON_SHOPPING, {
			shopId = slot0_1.shopId,
			goods = {
				{
					id = slot0_1.goods[slot0_1.selectedIndex].id,
					num = slot0_1.countValue
				}
			}
		})
	end, SFX_PANEL)

	slot1 = slot0_1.goodUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateGoodItem(slot1, slot2)
		end
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 2
	})

	slot0.selectedIndex = 1
	slot0.countValue = 1

	slot0:refreshShops()
end

slot0_0.updateGoodItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot3_1
	slot3_1 = slot1 + 1
	slot4 = slot0_1.goods[slot3_1]

	setActive(slot2:Find("discount"), slot0_1.isDiscount)
	setText(slot2:Find("discount/Text"), "-" .. slot0_1.discountValue)

	slot5 = slot4:GetPrice()

	setActive(slot2:Find("bottom/price/price_original"), slot0_1.isDiscount)
	setText(slot2:Find("bottom/price/price_original"), slot5)
	setText(slot2:Find("bottom/price/price_final"), slot0_1.isDiscount and slot4:GetPrice(slot0_1.discountRatio) or slot5)
	EducateHelper.UpdateDropShow(slot2:Find("item"), slot4:GetShowInfo())
	setActive(slot2:Find("sellout"), not slot4:CanBuy())
	setActive(slot2:Find("selected"), slot3_1 == slot0_1.selectedIndex)
	onButton(slot0_1, slot2, function ()
		if slot3_1 == slot0_1.selectedIndex then
			return
		end

		slot0_1.selectedIndex = slot3_1

		for slot3 = 0, slot0_1.goodContent.childCount - 1 do
			setActive(slot0_1.goodContent:GetChild(slot3):Find("selected"), slot3 + 1 == slot0_1.selectedIndex)
		end

		slot0_1:updateDetail()
	end, SFX_PANEL)
end

slot0_0.refreshShops = function(slot0)
	local slot1
	slot1 = getProxy(EducateProxy):GetCurTime()
	slot0.shopProxy = getProxy(EducateProxy):GetShopProxy()
	slot0.shop = slot0.shopProxy:GetShopWithId(slot0.shopId)
	slot0.goods = slot0.shop:GetGoods(slot1)
	slot0.char = getProxy(EducateProxy):GetCharData()
	slot0.isDiscount = slot0.shopProxy:IsDiscountById(slot0.shopId)
	slot0.discountRatio = slot0.shopProxy:GetDiscountById(slot0.shopId)
	slot0.discountValue = slot0.isDiscount and slot0.discountRatio / 100 .. "%" or ""

	setActive(slot0.discountTF, slot0.isDiscount)
	setText(slot0.discountValueTF, slot0.discountValue)
	setText(slot0.tipTF, slot0.shop:GetShopTip())
	slot0.goodUIList:align(#slot0.goods)

	slot2 = underscore.detect(slot0.goods, function (slot0)
		return slot0:GetRemainCnt() > 0
	end)

	setActive(slot0.detailEmptyTF, not slot2)
	setActive(slot0.detailPanelTF, slot2)

	if slot2 then
		slot0:updateDetail()
	end
end

slot0_0.updateDetail = function(slot0)
	slot0.countValue = 1
	slot2 = slot0.goods[slot0.selectedIndex]:GetShowInfo()
	slot3 = pg.child_item[slot2.id]

	setText(slot0.detailName, slot3.name)
	setText(slot0.detailDesc, slot3.desc)
	setText(slot0.countValueTF, slot0.countValue)
	LoadImageSpriteAsync("educateprops/" .. slot3.icon, "", slot0.detailIcon)
	slot0:updateDetailAttrs(EducateHelper.GetItemAddDrops(slot2))
	slot0:updateDetailPrice()
end

slot0_0.updateDetailAttrs = function(slot0, slot1)
	local slot7, slot8
	slot2 = #slot1 > 2 and 2 or #slot1

	for slot6 = 1, slot0.detailAttrsTF.childCount do
		slot7 = slot1[slot6]
		slot8 = slot0.detailAttrsTF:GetChild(slot6 - 1)

		if slot7 then
			setActive(slot8, true)
			EducateHelper.UpdateDropShowForAttr(slot8, slot7)
		else
			setActive(slot8, false)
		end
	end
end

slot0_0.updateDetailPrice = function(slot0)
	setText(slot0.countValueTF, slot0.countValue)
	setText(slot0.priceValue, slot0.goods[slot0.selectedIndex]:GetCost(slot0.discountRatio).num * slot0.countValue)
	setGray(slot0.purchaseBtn, slot0:GetMaxCount() == 0, true)
end

slot0_0.GetMaxCount = function(slot0)
	slot1 = slot0.goods[slot0.selectedIndex]
	slot3 = slot1:GetCost(slot0.discountRatio)

	return math.min(slot1:GetRemainCnt(), math.floor(slot0.char:GetResById(slot3.id) / slot3.num))
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_shop_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
