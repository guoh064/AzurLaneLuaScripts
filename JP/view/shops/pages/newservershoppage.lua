local slot0_0, slot1_0, slot2_0
slot0_0 = class("NewServerShopPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewServerShopPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("scrollView"):GetComponent("LScrollRect")
	slot0.resTxt = slot0._tf:Find("res_pt/Text"):GetComponent(typeof(Text))
	slot1 = slot0._tf
	slot0.resIcon = slot1:Find("res_pt/icon")
	slot0.pagefooters = {
		slot0._tf:Find("pagefooter/tpl")
	}
	slot0.pagefooterWid = slot0.pagefooters[1].rect.width
	slot0.pagefooterStartPosX = slot0.pagefooters[1].anchoredPosition.x
	slot0.purchasePage = NewServerShopPurchasePanel.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.multiWindow = NewServerShopMultiWindow.New(slot0._tf, slot0.event)
	slot0.singleWindow = NewServerShopSingleWindow.New(slot0._tf, slot0.event)
	slot0._tf.localPosition = Vector3(-6, -25)
end

slot0_0.UpdateRes = function(slot0)
	local slot1
	slot1 = slot0.shop:GetPtDrop()
	slot0.resTxt.text = slot1:getOwnedCount()

	if not slot0.isInitResIcon then
		slot0.isInitResIcon = true

		GetImageSpriteFromAtlasAsync(slot1:getIcon(), "", slot0.resIcon)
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
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = NewServerGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		slot0_1:OnClickCard(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnClickCard = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot1.commodity
	slot3, slot4 = slot2:IsOpening(slot0.shop:GetStartTime())

	if not slot3 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("newserver_shop_timelimit", (slot4.day > 0 and slot4.day .. i18n("word_date") or "") .. slot4.hour .. i18n("word_hour")))

		return
	end

	if slot2:Selectable() then
		slot0.purchasePage:ExecuteAction("Show", slot2)
	else
		slot5 = nil
		slot5 = (slot2:getConfig("goods_purchase_limit") ~= 1 and slot2:getConfig("type") ~= 4 or slot0.singleWindow) and slot0.multiWindow

		slot5:ExecuteAction("Open", slot2, function (slot0, slot1, slot2)
			if not slot0:CanPurchase() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

				return
			end

			pg.m02:sendNotification(GAME.NEW_SERVER_SHOP_SHOPPING, {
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
	slot2 = getProxy(ShopsProxy):GetNewServerShop(ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP)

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

slot1_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0.pagefooters[slot1]

	if not slot2 then
		slot3 = slot0.pagefooters[1]
		slot2 = Object.Instantiate(slot3, slot3.parent)
		slot0.pagefooters[slot1] = slot2
	end

	setActive(slot2, true)

	return slot2
end

slot0_0.UpdatePageFooters = function(slot0)
	local slot2, slot7
	slot2 = slot0.shop:GetPhases()
	slot0.pagefooterTrs = {}

	for slot6 = 1, #slot2 do
		slot7 = slot1_0(slot0, slot6)

		slot0:UpdatePageFooter(slot7, slot6)

		slot0.pagefooterTrs[slot6] = slot7
	end

	for slot6 = #slot2 + 1, #slot0.pagefooters do
		setActive(slot0.pagefooters[slot6], false)
	end

	triggerButton(slot0.pagefooterTrs[slot0.contextData.index or 1])
end

slot2_0 = 0

slot0_0.UpdatePageFooter = function(slot0_1, slot1_1, slot2_1)
	local slot6, slot9
	setAnchoredPosition(slot1_1, {
		x = slot0_1.pagefooterStartPosX + (slot2_0 + slot0_1.pagefooterWid) * (slot2_1 - 1)
	})

	slot1_1:Find("Text"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/newservershopui_atlas", "p" .. slot2_1)
	slot1_1:Find("mark"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/newservershopui_atlas", "p" .. slot2_1 .. "_s")
	slot6 = slot1_1:Find("lock")

	if slot2_1 ~= 1 then
		slot6:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/newservershopui_atlas", "p" .. slot2_1 .. "_l")
	end

	slot9 = slot0_1.shop

	setActive(slot6, not slot9:IsOpenPhase(slot2_1))
	setActive(slot1_1:Find("tip"), slot0_1:isPhaseTip(slot2_1))
	slot0_1:OnSwitch(slot1_1, function ()
		return slot0_1.openIndex ~= slot2_1
	end, function ()
		slot0_1:SwitchPhase(slot2_1)
		setActive(slot1_1:Find("tip"), slot0_1:isPhaseTip(slot2_1))
	end)
end

slot0_0.OnSwitch = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = slot1:Find("mark")

	slot5_1 = function()
		if slot0_1.markTr then
			setActive(slot0_1.markTr, false)
		end

		slot0_1.markTr = slot4_1

		setActive(slot4_1, true)
	end

	onButton(slot0_1, slot1, function ()
		if not slot2_1() then
			return
		end

		slot5_1()
		slot3_1()
	end, SFX_PANEL)
end

slot0_0.SwitchPhase = function(slot0, slot1)
	slot2 = slot0.shop
	slot0.displays = slot2:GetOpeningGoodsList(slot2:GetPhases()[slot1])

	table.sort(slot0.displays, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:CanPurchase() and 1 or 0
		slot3 = slot1:CanPurchase() and 1 or 0

		if slot2 == slot3 then
			return slot0.id < slot1.id
		else
			return slot3 < slot2
		end
	end)
	slot0.scrollrect:SetTotalCount(#slot0.displays)

	slot0.openIndex = slot1

	slot0:updateLocalRedDotData(slot1)
end

slot0_0.Refresh = function(slot0)
	slot0:SwitchPhase(slot0.openIndex)
	slot0:UpdateRes()
end

slot0_0.isPhaseTip = function(slot0, slot1)
	if not slot0.playerId then
		slot0.playerId = getProxy(PlayerProxy):getData().id
	end

	return slot1 ~= 1 and slot0.shop:IsOpenPhase(slot1) and PlayerPrefs.GetInt("newserver_shop_phase_" .. slot1 .. "_" .. slot0.playerId) == 0
end

slot0_0.updateLocalRedDotData = function(slot0, slot1)
	if slot0:isPhaseTip(slot1) then
		PlayerPrefs.SetInt("newserver_shop_phase_" .. slot1 .. "_" .. slot0.playerId, 1)
		slot0:emit(NewServerCarnivalMediator.UPDATE_SHOP_RED_DOT)
	end
end

slot0_0.isTip = function(slot0)
	if not slot0.playerId then
		slot0.playerId = getProxy(PlayerProxy):getData().id
	end

	if PlayerPrefs.GetInt("newserver_shop_first_" .. slot0.playerId) == 0 then
		return true
	end

	for slot4, slot5 in pairs(slot0.shop:GetPhases()) do
		if slot0:isPhaseTip(slot4) then
			return true
		end
	end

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
