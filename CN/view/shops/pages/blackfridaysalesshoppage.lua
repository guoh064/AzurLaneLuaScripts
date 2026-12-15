local slot0_0, slot1_0
slot0_0 = class("BlackFridaySalesShopPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BlackFridaySalesShopPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("scrollView"):GetComponent("LScrollRect")
	slot0.resTxt = slot0._tf:Find("res_pt/Text"):GetComponent(typeof(Text))
	slot1 = slot0._tf
	slot0.resIcon = slot1:Find("res_pt/icon")
	slot0.pagefooters = {
		slot0._tf:Find("pagefooter/ptShop"),
		slot0._tf:Find("pagefooter/gemShop"),
		slot0._tf:Find("pagefooter/coinShop")
	}

	setText(slot0._tf:Find("pagefooter/coinShop/Text"), i18n("blackfriday_coinshop"))
	setText(slot0._tf:Find("pagefooter/coinShop/mark"), i18n("blackfriday_coinshop"))
	setText(slot0._tf:Find("pagefooter/gemShop/Text"), i18n("blackfriday_gemshop"))
	setText(slot0._tf:Find("pagefooter/gemShop/mark"), i18n("blackfriday_gemshop"))
	setText(slot0._tf:Find("pagefooter/ptShop/Text"), i18n("blackfriday_ptshop"))
	setText(slot0._tf:Find("pagefooter/ptShop/mark"), i18n("blackfriday_ptshop"))

	slot0.ress = {
		slot0._tf:Find("res_pt/icon_pt"),
		slot0._tf:Find("res_pt/icon_gem"),
		slot0._tf:Find("res_pt/icon_coin")
	}
	slot0.resText = slot0._tf:Find("res_pt/Text")
	slot0.pagefooterWid = slot0.pagefooters[1].rect.width
	slot0.pagefooterStartPosX = slot0.pagefooters[1].anchoredPosition.x
	slot0.purchasePage = BlackFridayServerShopPurchasePanel.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.multiWindow = NewServerShopMultiWindow.New(slot0._tf, slot0.event)
	slot0.singleWindow = NewServerShopSingleWindow.New(slot0._tf, slot0.event)
	slot0._tf.localPosition = Vector3(-6, -25)
end

slot0_0.UpdateRes = function(slot0)
	local slot2
	slot2 = slot0.shop:GetResID(slot0.openIndex or 1)
	slot0.resTxt.text = getProxy(PlayerProxy):getRawData():getResource(slot2)

	if not slot0.isInitResIcon then
		slot0.isInitResIcon = true

		GetImageSpriteFromAtlasAsync(Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot2
		}):getIcon(), "", slot0.resIcon)
	end
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1:Flush()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = BlackFridayGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		slot0_1:OnClickCard(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnClickCard = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.commodity

	if slot2:Selectable() then
		slot0.purchasePage:ExecuteAction("Show", slot2)
	else
		slot3 = nil
		slot3 = (slot2:getConfig("goods_purchase_limit") ~= 1 and slot2:getConfig("type") ~= 4 or slot0.singleWindow) and slot0.multiWindow

		slot3:ExecuteAction("Open", slot2, function (slot0, slot1, slot2)
			if not slot0:CanPurchase() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

				return
			end

			pg.m02:sendNotification(GAME.NEW_SERVER_SHOP_SHOPPING, {
				actType = ActivityConst.ACTIVITY_TYPE_BLACK_FRIDAY_SHOP,
				id = slot0.id,
				selectedList = slot0:getConfig("goods"),
				count = slot1
			})
		end)
	end
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	if not slot0.cards[slot2] then
		slot0:OnInitItem(slot2)
	end

	slot0.cards[slot2]:Update(slot0.displays[slot1 + 1], slot0.shop)
end

slot0_0.FetchShop = function(slot0, slot1)
	local slot2
	slot2 = getProxy(ShopsProxy):GetNewServerShop(ActivityConst.ACTIVITY_TYPE_BLACK_FRIDAY_SHOP)

	if not slot2 then
		pg.m02:sendNotification(GAME.GET_NEW_SERVER_SHOP, {
			callback = slot1
		})
	else
		slot1(slot2)
	end
end

slot0_0.SetShop = function(slot0, slot1)
	slot0.shop = slot1
end

slot0_0.Flush = function(slot0_1)
	if slot0_1.shop then
		slot0_1:Show()
		slot0_1:UpdatePageFooters()
		slot0_1:UpdateRes()
	else
		slot0_1:FetchShop(function (slot0)
			if not slot0 then
				return
			end

			slot0_1.shop = slot0

			slot0_1:Show()
			slot0_1:UpdatePageFooters()
			slot0_1:UpdateRes()
		end)
	end
end

slot0_0.UpdatePageFooters = function(slot0)
	local slot2
	slot2 = slot0.shop:GetTabCount()
	slot0.pagefooterTrs = {}

	for slot6 = 1, slot2 do
		slot7 = slot0.pagefooters[slot6]

		slot0:UpdatePageFooter(slot7, slot6)

		slot0.pagefooterTrs[slot6] = slot7
	end

	triggerButton(slot0.pagefooterTrs[slot0.contextData.index or 1])
end

slot1_0 = 0

slot0_0.UpdatePageFooter = function(slot0_1, slot1, slot2_1)
	setAnchoredPosition(slot1, {
		x = slot0_1.pagefooterStartPosX + (slot1_0 + slot0_1.pagefooterWid) * (slot2_1 - 1)
	})
	slot0_1:OnSwitch(slot1, function ()
		slot0_1:SwitchTab(slot2_1)
	end)
end

slot0_0.OnSwitch = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot1:Find("mark")

	slot4_1 = function()
		if slot0_1.markTr then
			setActive(slot0_1.markTr, false)
		end

		slot0_1.markTr = slot3_1

		setActive(slot3_1, true)
	end

	onButton(slot0_1, slot1, function ()
		slot4_1()
		slot2_1()
	end, SFX_PANEL)
end

slot0_0.SwitchTab = function(slot0, slot1)
	slot0.openIndex = slot1

	if slot0.resTF then
		setActive(slot0.resTF, false)
	end

	slot0.resTF = slot0.ress[slot1]

	setActive(slot0.resTF, true)
	slot0:UpdateRes()

	slot3 = slot0.shop:GetGoodsByTabs(slot1)

	if slot0.shop:GetTabCount() <= 1 then
		setActive(slot0._tf:Find("pagefooter"), false)
	end

	slot0.displays = slot3

	table.sort(slot0.displays, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0.scrollrect:SetTotalCount(#slot0.displays)
end

slot0_0.Refresh = function(slot0)
	slot0:SwitchTab(slot0.openIndex)
	slot0:UpdateRes()
end

slot0_0.updateLocalRedDotData = function(slot0, slot1)
	if slot0:isPhaseTip(slot1) then
		PlayerPrefs.SetInt("newserver_shop_phase_" .. slot1 .. "_" .. slot0.playerId, 1)
		slot0:emit(NewServerCarnivalMediator.UPDATE_SHOP_RED_DOT)
	end
end

slot0_0.isTip = function(slot0)
	return false
end

slot0_0.OnDestroy = function(slot0)
	slot0.scrollrect.onInitItem = nil
	slot0.scrollrect.onUpdateItem = nil

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil

	slot0.purchasePage:Destroy()

	slot0.purchasePage = nil

	slot0.multiWindow:Destroy()

	slot0.multiWindow = nil

	slot0.singleWindow:Destroy()

	slot0.singleWindow = nil

	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
