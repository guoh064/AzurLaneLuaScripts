local slot0_0, slot1_0
slot0_0 = class("ChargeMenuScene", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ChargeMenuUI"
end

slot0_0.preload = function(slot0, slot1)
	if getProxy(ShopsProxy):ShouldRefreshChargeList() then
		pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
			callback = slot1
		})
	else
		slot1()
	end
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot5 = ActivityProxy
	slot4 = getProxy(slot5)

	if slot4 then
		slot6 = slot4
		slot5 = slot4.getActiveBannerByType(slot6, GAMEUI_BANNER_9)
	end

	if slot5 then
		slot6 = slot3

		slot6("activitybanner/" .. slot5.pic)
	end

	slot6 = slot4 and slot4:getActiveBannerByType(GAMEUI_BANNER_11)

	if slot6 then
		slot3("activitybanner/" .. slot6.pic)
	end

	slot7 = getProxy(ShopsProxy)

	if slot7 then
		slot8 = ipairs
		slot9 = slot7:GetRecommendCommodities() or {}

		for slot11, slot12 in slot8(slot9) do
			slot3(slot12:GetIcon())
		end
	end

	slot3("ui/ChargeTipUI")
	slot3("ui/MonthCardTipWindow")
	slot3("ui/GiftPackageTipWindow")
	slot3("ui/CrusingTipWindow")

	for slot11, slot12 in ipairs(slot2_1) do
		if not table.contains(slot1, slot12) then
			table.insert(slot1, slot12)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initUIText()
	slot0:InitBanner()
end

slot0_0.didEnter = function(slot0)
	slot0:updatePlayerRes()
	slot0:updatePanel()
	slot0:tryAutoOpenShop()
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.onBackPressed = function(slot0)
	if slot0.chargeTipWindow and slot0.chargeTipWindow:GetLoaded() and slot0.chargeTipWindow:isShowing() then
		slot0.chargeTipWindow:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.bannerRect then
		slot0.bannerRect:Dispose()

		slot0.bannerRect = nil
	end

	if slot0.chargeOrPurchaseHandler then
		slot0.chargeOrPurchaseHandler:Dispose()

		slot0.chargeOrPurchaseHandler = nil
	end

	if slot0.chargeTipWindow then
		slot0.chargeTipWindow:Destroy()

		slot0.chargeTipWindow = nil
	end
end

slot0_0.initData = function(slot0)
end

slot0_0.initUIText = function(slot0)
end

slot0_0.findUI = function(slot0)
	local slot1
	slot0.blurTF = slot0._tf:Find("blur_panel")
	slot0.topTF = slot0.blurTF:Find("adapt/top")
	slot0.resTF = slot0.topTF:Find("res")
	slot0.backBtn = slot0.topTF:Find("back_button")
	slot0.menuTF = slot0._tf:Find("menu_screen")
	slot0.skinShopBtn = slot0.menuTF:Find("skin_shop")
	slot0.skinLockIcon = slot0.menuTF:Find("skin_lock")
	slot1 = LOCK_SKIN_SHOP_ENTER
	slot1 = slot1 and getProxy(PlayerProxy):getData().level < LOCK_SKIN_SHOP_ENTER_LEVEL

	setActive(slot0.skinShopBtn, not slot1)
	setActive(slot0.skinLockIcon, slot1)

	slot0.diamondShopBtn = slot0.menuTF:Find("dimond_shop")
	slot0.itemShopBtn = slot0.menuTF:Find("props")
	slot0.giftShopBtn = slot0.menuTF:Find("gift_shop")
	slot0.supplyShopBtn = slot0.menuTF:Find("supply")
	slot0.monthCardTag = slot0.diamondShopBtn:Find("monthcard_tag")
	slot0.giftTag = slot0.giftShopBtn:Find("tip")
	slot0.bannerRect = BannerScrollRect.New(slot0._tf:Find("menu_screen/banner/mask/content"), slot0._tf:Find("menu_screen/banner/dots"))
	slot0.chargeOrPurchaseHandler = ChargeOrPurchaseHandler.New()
	slot0.chargeTipWindow = ChargeTipWindow.New(slot0._tf, slot0.event)
end

slot1_0 = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot3_1, slot9_1
	setText(slot1:Find("name"), slot2:GetName())
	setText(slot1:Find("desc"), slot2:GetDesc())

	slot3_1 = slot2:GetDropList()
	slot4 = UIItemList.New(slot1:Find("items"), slot1:Find("items/award"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			updateDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot4:align(#slot3_1)

	slot5 = slot2:GetGem()

	setActive(slot1:Find("gem"), slot5 > 0)
	setText(slot1:Find("gem/Text"), slot5)

	slot6, slot7, slot8 = slot2:GetPrice()

	setText(slot1:Find("price/Text"), slot7)
	setActive(slot1:Find("price/Text/icon"), slot6 ~= RecommendCommodity.PRICE_TYPE_RMB)
	setText(slot1:Find("price/Text/label"), slot6 == RecommendCommodity.PRICE_TYPE_RMB and GetMoneySymbol() or "")

	slot9_1 = slot1:Find("icon")

	GetSpriteFromAtlasAsync(slot2:GetIcon(), "", function (slot0)
		setImageSprite(slot9_1, slot0)
	end)

	slot9_1.sizeDelta = Vector2(180, 180)
end

slot0_0.InitBanner = function(slot0_1)
	local slot7
	for slot5_1, slot6_1 in ipairs(getProxy(ShopsProxy):GetRecommendCommodities()) do
		slot7 = slot0_1.bannerRect
		slot7 = slot7:AddChild()

		slot1_0(slot0_1, slot7, slot6_1)
		onButton(slot0_1, slot7, function ()
			local slot0, slot1
			slot0, slot1 = slot6_1:IsMonthCardAndCantPurchase()

			if slot0 then
				pg.TipsMgr.GetInstance():ShowTips(slot1)

				return
			end

			slot0_1.bannerRect:Pause()

			slot0_1.lookUpIndex = slot5_1

			pg.m02:sendNotification(GAME.TRACK, TrackConst.GetTrackData(TrackConst.SYSTEM_SHOP, TrackConst.ACTION_LOOKUP_RECOMMEND, slot5_1))
			slot0_1.chargeOrPurchaseHandler:ChargeOrPurchaseAsyn(slot6_1:GetRealCommodity())
		end, SFX_PANEL)
	end

	slot0_1.bannerRect:SetUp()
end

slot0_0.FlushBanner = function(slot0)
	slot0.bannerRect:Reset()
	slot0:InitBanner()
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:emit(ChargeMenuMediator.GO_SKIN_SHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.diamondShopBtn, function ()
		slot0_1:emit(ChargeMenuMediator.GO_CHARGE_SHOP, ChargeScene.TYPE_DIAMOND)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.giftShopBtn, function ()
		slot0_1:emit(ChargeMenuMediator.GO_CHARGE_SHOP, ChargeScene.TYPE_GIFT)
		pg.m02:sendNotification(GAME.TRACK, TrackConst.GetTrackData(TrackConst.SYSTEM_SHOP, TrackConst.ACTION_ENTER_GIFT, isActive(slot0_1.giftTag)))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.itemShopBtn, function ()
		slot0_1:emit(ChargeMenuMediator.GO_CHARGE_SHOP, ChargeScene.TYPE_ITEM)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.supplyShopBtn, function ()
		slot0_1:emit(ChargeMenuMediator.GO_SUPPLY_SHOP, {
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end, SFX_PANEL)
end

slot0_0.updatePlayerRes = function(slot0)
end

slot0_0.updatePanel = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActiveBannerByType(GAMEUI_BANNER_9)

	if slot2 ~= nil then
		LoadImageSpriteAsync("activitybanner/" .. slot2.pic, slot0.skinShopBtn)
	end

	slot3 = slot1:getActiveBannerByType(GAMEUI_BANNER_11)

	if slot3 ~= nil then
		LoadImageSpriteAsync("activitybanner/" .. slot3.pic, slot0.giftShopBtn:Find("BG"))
	end

	setActive(slot0.monthCardTag, MonthCardOutDateTipPanel.GetShowMonthCardTag())
	MonthCardOutDateTipPanel.SetMonthCardTagDate()
	TagTipHelper.SetFuDaiTagMark()
	TagTipHelper.SetSkinTagMark()
	TagTipHelper.FreeGiftTag({
		slot0.giftTag
	})
end

slot0_0.tryAutoOpenShop = function(slot0)
	local slot1
	slot1 = slot0.contextData.warp

	if slot1 ~= nil then
		if slot1 == ChargeScene.TYPE_DIAMOND then
			triggerButton(slot0.diamondShopBtn)
		elseif slot1 == ChargeScene.TYPE_GIFT then
			triggerButton(slot0.giftShopBtn)
		elseif slot1 == ChargeScene.TYPE_ITEM then
			triggerButton(slot0.itemShopBtn)
		end
	end
end

slot0_0.OnRemoveLayer = function(slot0, slot1)
	if slot1.mediator == ChargeItemPanelMediator and slot0.bannerRect then
		slot0.bannerRect:Resume()
	end
end

slot0_0.OnChargeSuccess = function(slot0, slot1)
	slot0.chargeTipWindow:ExecuteAction("Show", slot1)
end

return slot0_0
