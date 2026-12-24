local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0
slot0_0 = class("LatestSkinShopLayer", import("...base.BaseUI"))
slot0_0.MODE_OVERVIEW = 1
slot0_0.MODE_EXPERIENCE = 2
slot0_0.MODE_EXPERIENCE_FOR_ITEM = 3
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 1
slot5_0 = 2
slot6_0 = 3
slot7_0 = 4
slot8_0 = 5
slot9_0 = 6
slot10_0 = 7
slot11_0 = 8
slot12_0 = 9
slot13_0 = -1
slot14_0 = -2
slot15_0 = -3
slot16_0 = -4
slot17_0 = 9999
slot18_0 = 9997
slot19_0 = 9998
slot0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW = "NewSkinShopMainView:EVT_SHOW_OR_HIDE_PURCHASE_VIEW"
slot0_0.EVT_ON_PURCHASE = "NewSkinShopMainView:EVT_ON_PURCHASE"

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)
end

slot0_0.OnOpenSkinCouponMultiMsgBox = function(slot0, slot1)
	slot0.skinCouponMultiMsgBox = slot0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, slot0)
	slot1 = slot1 or {}
	slot1.commodityID = slot0.selectedId

	slot0.skinCouponMultiMsgBox:ExecuteAction("Show", slot1)
end

slot20_0 = function(slot0)
	if not slot0_0.obtainBtnSpriteNames then
		slot0_0.obtainBtnSpriteNames = {
			[slot4_0] = "yigoumai_button",
			[slot5_0] = "goumai_button",
			[slot6_0] = "qianwanghuoqu_button",
			[slot7_0] = "item_buy",
			[slot8_0] = "furniture_shop",
			[slot9_0] = "tiyan_btn",
			[slot10_0] = "item_buy",
			[slot11_0] = "buy_with_gift",
			[slot12_0] = "goumai_button"
		}
	end

	return slot0_0.obtainBtnSpriteNames[slot0]
end

slot0_0.getUIName = function(slot0)
	return "LatestSkinShopUI"
end

slot0_0.getGroupName = function(slot0)
	return "NewShopMainScene"
end

slot21_0 = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}

	if slot0 == ShopConst.NEW_SKIN_SHOP_ID then
		slot2 = getProxy(ShipSkinProxy):GetInTimeSkins()
	elseif slot0 == ShopConst.PERMANANT_SKIN_SHOP_ID then
		slot2 = getProxy(ShipSkinProxy):GetPermanentSkins()
	else
		slot3 = pg.shop_skin_subsheet[slot0]

		for slot7, slot8 in ipairs(getProxy(ShipSkinProxy):GetAllSkins()) do
			if slot3 and table.keyof(slot3.param, slot8.id) then
				table.insert(slot2, slot8)
			end
		end
	end

	if LOCK_SKIN_US then
		local slot4_1
		slot4_1 = pg.gameset.levellimit_skintype.description

		if getProxy(PlayerProxy):getData().level <= pg.gameset.levellimit_skintype.key_value then
			slot2 = _.filter(slot2, function (slot0)
				return table.contains(slot4_1, pg.ship_skin_template[slot0:getSkinId()].shop_type_id)
			end)
		end
	end

	if slot1 == slot0_0.MODE_OVERVIEW then
		for slot6 = #slot2, 1, -1 do
			if slot2[slot6]:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				table.remove(slot2, slot6)
			end
		end
	end

	return slot2
end

slot22_0 = function(slot0)
	local slot1, slot7, slot9
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		slot7 = pg.ship_skin_template[slot6:getSkinId()]

		if slot7 then
			table.insertto(slot1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot7.prefab))
			table.insertto(slot1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot7.painting))
		end

		if slot6.type == Goods.TYPE_SKIN then
			slot9 = Item.getConfigData(id2ItemId(slot6:getConfig("resource_type")))

			if slot9 and slot9.icon then
				table.insert(slot1, slot9.icon)
			end
		end
	end

	return slot1
end

slot23_0 = function(slot0)
	local slot1, slot2, slot8, slot9
	slot1 = {
		slot0
	}

	if not ShipSkin.IsChangeSkin(slot0) then
		return slot1
	end

	slot2 = {
		[slot0] = true
	}
	slot3 = slot0

	for slot7 = 1, 10 do
		slot9 = slot3
		slot8 = ShipSkin.GetChangeSkinData(slot9)
		slot9 = slot8 and slot8.next

		if not slot9 or slot2[slot9] or not pg.ship_skin_template[slot9] then
			break
		end

		slot2[slot9] = true

		table.insert(slot1, slot9)

		slot3 = slot9
	end

	return slot1
end

slot24_0 = function(slot0)
	local slot1, slot7, slot8
	slot1 = {}

	for slot5, slot6 in ipairs(slot23_0(slot0)) do
		slot7 = pg.ship_skin_template[slot6]

		if slot7 then
			if slot7.skin_type ~= ShipSkin.SKIN_TYPE_TB then
				table.insertto(slot1, ResPathSupport.GetSpineCharListByPrefabName(slot7.prefab))
				table.insertto(slot1, ResPathSupport.GetSpineQIconListByPrefabName(slot7.painting))
			end

			table.insertto(slot1, ResPathSupport.GetPaintingListByPaintingName(slot7.painting))

			if slot7.painting and #slot7.painting > 0 then
				for slot11, slot12 in ipairs({
					"_shop",
					"_n_shop"
				}) do
					table.insert(slot1, string.lower(string.format(ResPathSupport.ConstPath.Painting.Base, slot7.painting, slot12)))
				end
			end

			table.insertto(slot1, ResPathSupport.GetShipSkinPaintingFaceList(slot6))
			table.insertto(slot1, ResPathSupport.GetShipSkinBgList(slot6))

			if slot7.ship_group and slot7.skin_type ~= ShipSkin.SKIN_TYPE_TB then
				slot8 = ShipGroup.getDefaultShipConfig(slot7.ship_group)

				if slot8 and pg.ship_data_statistics[slot8.id] then
					table.insertto(slot1, ResPathSupport.GetShipRarityBgList(slot8.id))
				end
			end

			if PaintingGroupConst.IsPaintingNeedCheck() and slot7.painting and #slot7.painting > 0 then
				PaintingGroupConst.AddPaintingNameWithFilteMap(slot1, slot7.painting)
			end
		end
	end

	return ResPathSupport.UniqueLuaArr(slot1)
end

slot0_0.getResource = function(slot0)
	local slot2_1, slot3_1
	slot2_1 = slot0.contextData

	slot3_1 = function(slot0)
		slot1 = Goods.Create({
			shop_id = slot0
		}, Goods.TYPE_CHARGE)

		slot1:updateBuyCount(ChargeConst.getBuyCount(getProxy(ShopsProxy):getChargedList() or {}, slot1.id))

		return slot1
	end

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/LatestSkinShopUI",
		"ui/SkinShopUI_atlas",
		"skinicon"
	}, slot22_0((function ()
		local slot0
		if slot2_1.skinCommodities then
			return slot2_1.skinCommodities
		end

		if slot2_1.commodityId or slot2_1.giftPackCommodity then
			slot0 = slot2_1.giftPackCommodity
			slot0 = slot0 or slot3_1(slot2_1.commodityId)

			return getProxy(ShipSkinProxy):GetProbabilitySkins(slot0:GetSkinProbability())
		end

		return slot21_0(slot2_1.type or ShopConst.PERMANANT_SKIN_SHOP_ID, slot2_1.mode or slot0_0.MODE_OVERVIEW)
	end)())))
end

slot0_0.init = function(slot0)
	slot0.bgs = slot0._tf:Find("bgs")
	slot0.adapt = slot0._tf:Find("adapt")
	slot0.top = slot0.adapt:Find("top")
	slot0.bottom = slot0.adapt:Find("bottom")
	slot0.right = slot0.adapt:Find("right")
	slot0.subPage = slot0.adapt:Find("subPage")
	slot0.resources = slot0.adapt:Find("top/resources")
	slot0.limitTime = slot0.adapt:Find("top/title/limit_time/Text")
	slot0.skinName = slot0.adapt:Find("top/title/skin_name_mask/skin_name")
	slot0.shipName = slot0.adapt:Find("top/title/name_mask/name")
	slot0.changeSkin = slot0.adapt:Find("top/change_skin")
	slot0.changeSkinToggle = ChangeSkinToggle.New(findTF(slot0.changeSkin, "toggle_ui"))
	slot0.showOwnBtn = slot0.adapt:Find("bottom/showOwnBtn")
	slot0.filterBtn = slot0.adapt:Find("bottom/filterBtn")
	slot0.search = slot0.adapt:Find("bottom/search")
	slot0.buySkinGiveGiftTag = slot0.adapt:Find("bottom/buy_skin_give_gift_tag")

	setActive(slot0.buySkinGiveGiftTag, false)

	slot0.scrollrect = slot0.adapt:Find("bottom/scroll/content"):GetComponent("LScrollRect")
	slot0.sdTg = slot0.adapt:Find("right/sdTg")
	slot0.hideUITg = slot0.adapt:Find("right/hideUITg")
	slot0.charContainer = slot0.adapt:Find("right/char_container")
	slot0.backChara = slot0.charContainer:Find("bg/back/chara")
	slot0.charTf = slot0.charContainer:Find("char")
	slot0.furnitureContainer = slot0.charContainer:Find("fur")
	slot0.switchPreviewBtn = slot0.charContainer:Find("switch")
	slot0.dynamicToggle = slot0.adapt:Find("right/functionsAndTags/dynamic")
	slot0.dynamicIcon = slot0.adapt:Find("right/functionsAndTags/dynamic/icon")
	slot0.showBgToggle = slot0.adapt:Find("right/functionsAndTags/showBg")
	slot0.dynamicResToggle = slot0.adapt:Find("right/functionsAndTags/dynamic/l2d_res_state")
	slot0.npcFlag = slot0.adapt:Find("top/title/npc")
	slot0.tagList = UIItemList.New(slot0.adapt:Find("right/functionsAndTags/tags"), slot0.adapt:Find("right/functionsAndTags/tags/tag"))
	slot0.giftPackBtn = slot0.adapt:Find("right/giftPackBtn")
	slot1 = slot0.adapt
	slot0.price = slot1:Find("right/price")
	slot0.btnsList = {
		slot0.price:Find("normal/btns"),
		slot0.price:Find("charge/btns")
	}
	slot0.filterUI = slot0.adapt:Find("subPage/filterUI")
	slot0.filterContent = slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content")
	slot0.painting = slot0._tf:Find("painting")
	slot0.paintingTF = slot0._tf:Find("painting/paint")
	slot0.defaultPaintingPosition = slot0.paintingTF.anchoredPosition
	slot0.defaultPaintingScale = slot0.paintingTF.localScale
	slot0.live2dContainer = slot0._tf:Find("painting/paint/live2d")
	slot0.spTF = slot0._tf:Find("painting/paint/spinePainting")
	slot0.spBg = slot0._tf:Find("painting/paintBg/spinePainting")

	setActive(slot0.charContainer, false)
	setActive(slot0.filterUI, false)

	slot0.mainTitle = slot0.adapt:Find("top/mainTitle")
	slot0.backBtn = slot0.adapt:Find("top/closeBtn")
	slot0.homeBtn = slot0.adapt:Find("top/homeBtn")
	slot0.giftPack = slot0.adapt:Find("giftPack")

	setActive(slot0.mainTitle, false)
	setActive(slot0.backBtn, false)
	setActive(slot0.homeBtn, false)
	setActive(slot0.giftPack, false)

	slot0.downloads = {}
	slot0.isToggleDynamic = false
	slot0.isToggleShowBg = true
	slot0.isPreviewFurniture = false
	slot5 = 0
	slot0.interactionPreview = BackYardInteractionPreview.New(slot0.furnitureContainer, Vector3(0, slot5, 0))
	slot0.voucherMsgBox = SkinVoucherMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	slot0.voucherMulOpMsgBox = SkinVoucherMulOpMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	slot0.purchaseView = NewSkinShopPurchaseView.New(slot0._tf, slot0.event)

	slot0:RegisterEvent()
	setText(slot0._tf:Find("bgs/empty/Text"), i18n("shop_new_unfound"))
	setText(slot0.adapt:Find("top/mainTitle/Text"), i18n("shop_new_shop"))
	setText(slot0.filterBtn:Find("Text"), i18n("shop_new_sort"))

	slot4 = "shop_new_search"

	setText(slot0.search:Find("holder"), i18n(slot4))

	for slot4, slot5 in ipairs(slot0.btnsList) do
		setText(slot5:Find("yigoumai_button/Text"), i18n("shop_new_purchased"))
		setText(slot5:Find("goumai_button/Text"), i18n("shop_new_purchase"))
		setText(slot5:Find("qianwanghuoqu_button/Text"), i18n("shop_new_claim"))
		setText(slot5:Find("furniture_shop/Text"), i18n("shop_new_furniture"))
		setText(slot5:Find("item_buy/Text"), i18n("shop_new_discount"))
		setText(slot5:Find("tiyan_btn/Text"), i18n("shop_new_try"))
		setText(slot5:Find("buy_with_gift/Text"), i18n("shop_new_purchase"))
	end

	setText(slot0.btnsList[2]:Find("buy_charge/Text"), i18n("shop_new_purchase"))
	setText(slot0.price:Find("btn/tag/Text"), i18n("shop_new_gift"))
	setText(slot0.giftPack:Find("panel/desc"), i18n("shop_new_gem_transform"))
	setText(slot0.giftPack:Find("price/btns/yigoumai_button/Text"), i18n("shop_new_purchased"))
	setText(slot0.filterUI:Find("panelMask/panel/title"), i18n("shop_new_sort"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/subTitleFrame/subTitle"), i18n("shop_new_review"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/0/Text"), i18n("shop_new_all"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/1/Text"), i18n("shop_new_owned"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/2/Text"), i18n("shop_new_havent_own"))
	setScrollText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/3/mask/Text"), i18n("shop_new_unused"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/subTitleFrame/subTitle"), i18n("shop_new_type"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/0/Text"), i18n("shop_new_all"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/2/Text"), i18n("shop_new_static"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/3/Text"), i18n("shop_new_dynamic"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/4/Text"), i18n("shop_new_static_bg"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/5/Text"), i18n("shop_new_dynamic_bg"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/6/Text"), i18n("shop_new_bgm"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/subTitleFrame/subTitle"), i18n("shop_new_index"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/0/Text"), i18n("shop_new_all"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/1/Text"), i18n("shop_new_ship_owned"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/2/Text"), i18n("shop_new_ship_havent_owned"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/camp/subTitleFrame/subTitle"), i18n("shop_new_nation"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/rarity/subTitleFrame/subTitle"), i18n("shop_new_rarity"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipType/subTitleFrame/subTitle"), i18n("shop_new_category"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/themeType/subTitleFrame/subTitle"), i18n("shop_new_skin_theme"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/subTitleFrame/subTitle"), i18n("skin_shop_tag"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/0/Text"), i18n("skin_shop_tag_0"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/1/Text"), i18n("skin_shop_tag_1"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/2/Text"), i18n("skin_shop_tag_2"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/3/Text"), i18n("skin_shop_tag_3"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/4/Text"), i18n("skin_shop_tag_4"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/5/Text"), i18n("skin_shop_tag_5"))
	setText(slot0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/6/Text"), i18n("skin_shop_tag_6"))
	setText(slot0.filterUI:Find("panelMask/panel/bottom/ok/Text"), i18n("shop_new_confirm"))

	slot0.uiLowerPriceTf = slot0.price:Find("normal/consume/lowerGo")

	setText(slot0.uiLowerPriceTf:Find("Text"), i18n("shop_new_lower_price"))

	slot0._paintingManager = PaintingFadeManager.New()

	slot0._paintingManager:SetRawPaintingContainer(slot0.paintingTF)

	slot0.uiOwnOptions = slot0.filterContent:Find("own/options")
	slot0.uiTypeOptions = slot0.filterContent:Find("type/options")
	slot0.uiShipHaveOptions = slot0.filterContent:Find("shipHave/options")
	slot0.uiCampOptions = slot0.filterContent:Find("camp/options")
	slot0.uiRrarityOptions = slot0.filterContent:Find("rarity/options")
	slot0.uiShipTypeOptions = slot0.filterContent:Find("shipType/options")
	slot0.uiThemeTypeOptions = slot0.filterContent:Find("themeType/options")
	slot0.uiTagTypeOptions = slot0.filterContent:Find("tag/options")

	slot0:Overlay()
end

slot0_0.Overlay = function(slot0)
	slot0:OverlayPanel(slot0.adapt, {
		pbList = {
			slot0.top:Find("title"),
			slot0.top:Find("title/limit_time"),
			slot0.top:Find("title/charaNameBg"),
			slot0.showOwnBtn,
			slot0.filterBtn,
			slot0.search,
			slot0.charContainer:Find("bg"),
			slot0.price:Find("normal/consume"),
			slot0.filterUI:Find("panelMask/panel")
		}
	})
end

slot0_0.UnOverlay = function(slot0)
	slot0:UnOverlayPanel(slot0.adapt, slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot0_1:InitData()
	slot0_1:SetFilterPanel()
	slot0_1:SetResource()

	if slot0_1.mode == slot0_0.MODE_EXPERIENCE or slot0_1.mode == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI_2, false)
		setActive(slot0_1.showOwnBtn, false)
		setActive(slot0_1.filterBtn, false)
		setActive(slot0_1.search, false)

		slot0_1.top:Find("title").anchoredPosition = Vector2(184.2, -208.3)
		slot0_1.top:Find("change_skin").anchoredPosition = Vector2(70.7, -337.8)
		slot0_1.right:Find("giftPackBtn").anchoredPosition = Vector2(-483, -446.4)
		slot0_1.right:Find("price").anchoredPosition = Vector2(-238.3, -140.7)
		slot0_1.bottom:Find("scroll").offsetMin = Vector2(17.7, 0)
		slot0_1.bottom:Find("scroll").offsetMax = Vector2(-718.7, 227.9)
	end

	slot0_1:SetGiftPackLayer()
	onDelayTick(function ()
		local slot0
		slot0 = {}

		table.insert(slot0, function (slot0)
			slot0_1:CheckDownloadSkinList(slot0)
		end)
		seriesAsync(slot0, function ()
			slot0_1:SetSkinScroll()
			slot0_1:Refresh(true)
		end)
	end, 0.001)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.filterBtn, function ()
		slot0_1:OpenFilterPanel()
	end, SFX_PANEL)

	if slot0_1.mode == slot0_0.MODE_EXPERIENCE or slot0_1.mode == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
		getProxy(SettingsProxy):SetNextTipTimeLimitSkinShop()
	end

	slot1_1 = getProxy(PlayerProxy):getRawData().id

	onToggle(slot0_1, slot0_1.sdTg, function (slot0)
		setActive(slot0_1.charContainer, slot0)
		PlayerPrefs.SetInt("LatestSkinShopLayerSdTg" .. slot1_1, slot0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)
	triggerToggle(slot0_1.sdTg, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. slot1_1, 0) == 1)
	onToggle(slot0_1, slot0_1.hideUITg, function (slot0)
		setActive(slot0_1.top, not slot0)
		setActive(slot0_1.bottom, not slot0)
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not slot0)
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.search, function ()
		slot0_1:Refresh(true)
		setActive(slot0_1.search:Find("holder"), getInputText(slot0_1.search) == "")
	end)
	onButton(slot0_1, slot0_1.showOwnBtn, function ()
		slot0_1:emit(LatestSkinShopMediator.OPEN_OWN_SKIN_LAYER)
	end, SFX_PANEL)
	getProxy(CommanderManualProxy):TaskProgressAdd(2021, 1)
end

slot0_0.SetResource = function(slot0)
	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot3 = slot0.resources

	setText(slot3:Find("gem/Text"), slot1:getTotalGem())

	slot4 = slot0.resources

	onButton(slot0, slot4:Find("gem"), function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

slot0_0.InitData = function(slot0)
	slot0.type = slot0.contextData.type or ShopConst.PERMANANT_SKIN_SHOP_ID
	slot0.mode = slot0.contextData.mode or slot0_0.MODE_OVERVIEW

	slot0:GetAllCommodities()
	slot0:GetGiftPackCommodities()

	slot0.returnSkins = getProxy(ShipSkinProxy):GetEncoreSkins()

	slot0:GetSkinClassify()

	slot0.filterValues = {
		shipHaveType = 0,
		ownType = 0,
		typeType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		themeType = {
			(slot0.mode == slot0_0.MODE_EXPERIENCE or slot0.mode == slot0_0.MODE_EXPERIENCE_FOR_ITEM) and 1 or 0
		},
		tagType = {
			0
		}
	}
	slot0.filterValuesTemp = Clone(slot0.filterValues)
end

slot0_0.GetAllCommodities = function(slot0)
	slot0.commodities = slot21_0(slot0.type, slot0.mode)
end

slot0_0.GetGiftPackCommodities = function(slot0)
	local slot6
	slot0.giftPackCommodities = {}
	slot0.giftSkinCommodities = {}
	slot0.giftSkinProbabilitys = {}

	for slot4, slot5 in ipairs(pg.pay_data_display.all) do
		slot6 = pg.pay_data_display[slot5]

		if slot6.skin_inquire_relation ~= 0 and pg.TimeMgr.GetInstance():inTime(slot6.time) then
			slot7 = getProxy(ShopsProxy):GetGiftCommodity(slot5, Goods.TYPE_CHARGE)
			slot0.giftPackCommodities[slot5] = slot7
			slot8 = slot7:GetSkinProbability()
			slot0.giftSkinCommodities[slot5] = getProxy(ShipSkinProxy):GetProbabilitySkins(slot8)
			slot0.giftSkinProbabilitys[slot5] = getProxy(ShipSkinProxy):GetSkinProbabilitys(slot8)
		end
	end
end

slot0_0.SetSkinScroll = function(slot0_1)
	if not slot0_1.scrollrect then
		return
	end

	slot0_1.scrollrect.isNewLoadingMethod = true

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.scrollrect.enabled = true
end

slot0_0.Refresh = function(slot0_1, slot1)
	local slot2, slot4, slot10, slot3_1
	if not slot0_1.commodities or #slot0_1.commodities == 0 then
		return
	end

	slot0_1:ClearCards()

	slot0_1.cards = {}
	slot0_1.displays = {}
	slot2 = getInputText(slot0_1.search)

	for slot6, slot7 in ipairs(slot0_1.commodities) do
		if slot0_1:filterOk(slot7) and slot0_1:IsSearchType(slot2, slot7) then
			table.insert(slot0_1.displays, slot7)
		end
	end

	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0_1.displays) do
		slot10 = 0

		if not (slot8.type == Goods.TYPE_ACTIVITY or slot8.type == Goods.TYPE_ACTIVITY_EXTRA) then
			slot10 = slot8:GetPrice()
		end

		slot3_1[slot8.id] = slot10
	end

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot0_1:Sort(slot0, slot1, slot3_1)
	end)

	slot4 = #slot0_1.displays == 0

	setActive(slot0_1.bgs:Find("default"), slot4)
	setActive(slot0_1.bgs:Find("diffBg"), not slot4)
	setActive(slot0_1.bgs:Find("empty"), slot4)
	setActive(slot0_1._tf:Find("leftMask"), not slot4)
	setActive(slot0_1._tf:Find("bottomMask"), not slot4)
	setActive(slot0_1.painting, not slot4)
	setActive(slot0_1.top:Find("title"), not slot4)
	setActive(slot0_1.changeSkin, not slot4)
	setActive(slot0_1.right, not slot4)
	setActive(slot0_1.right, not slot4)
	setActive(slot0_1.bottom:Find("scroll"), not slot4)

	if not slot4 then
		if slot1 then
			slot0_1.triggerFirstCard = true

			slot0_1.scrollrect:SetTotalCount(#slot0_1.displays, 0)
		else
			slot0_1.scrollrect:SetTotalCount(#slot0_1.displays)
		end
	end
end

slot0_0.IsSearchType = function(slot0, slot1, slot2)
	if not slot1 or slot1 == "" then
		return true
	end

	return ShipSkin.New({
		id = slot2:getSkinId()
	}):IsMatchKey(slot1)
end

slot25_0 = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot2[slot0.id]
	slot4 = slot2[slot1.id]

	if slot3 == slot4 then
		return slot0.id < slot1.id
	else
		return slot4 < slot3
	end
end

slot0_0.Sort = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = slot1.buyCount == 0 and 1 or 0
	slot5 = slot2.buyCount == 0 and 1 or 0

	if slot4 == slot5 then
		slot6 = slot1:getConfig("order")
		slot7 = slot2:getConfig("order")

		if slot6 == slot7 then
			return slot25_0(slot1, slot2, slot3)
		else
			return slot6 < slot7
		end
	else
		return slot5 < slot4
	end
end

slot0_0.filterOk = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot20, slot21, slot22
	slot2 = slot0.filterValues.ownType
	slot3 = slot0.filterValues.typeType
	slot4 = slot0.filterValues.shipHaveType
	slot5 = slot0.filterValues.campType
	slot6 = slot0.filterValues.rarityType
	slot7 = slot0.filterValues.shipType
	slot8 = slot0.filterValues.themeType
	slot9 = slot0.filterValues.tagType
	slot10 = slot1:getSkinId()
	slot11 = ShipSkin.New({
		id = slot10
	})
	slot12 = slot11:GetDefaultShipConfig()
	slot13 = slot0:ToVShip(slot12)

	if slot2 ~= 0 then
		slot14 = false
		slot15 = getProxy(ShipSkinProxy):hasSkin(slot10)
		slot16 = slot11:NoUse()

		if slot2 == 1 and slot15 then
			slot14 = true
		end

		if slot2 == 2 and not slot15 then
			slot14 = true
		end

		if slot2 == 3 and slot15 and slot16 then
			slot14 = true
		end

		if not slot14 then
			return false
		end
	end

	if slot3[1] ~= 0 then
		slot14 = false

		for slot18, slot19 in ipairs(slot3) do
			if slot19 == 1 and (slot11:IsLive2d() or slot11:IsLive2dPlus()) then
				slot14 = true
			end

			if slot19 == 2 and not slot11:IsLive2d() and not slot11:IsLive2dPlus() and not slot11:IsSpine() and not slot11:IsSpinePlus() then
				slot14 = true
			end

			if slot19 == 3 and (slot11:IsSpine() or slot11:IsSpinePlus()) then
				slot14 = true
			end

			if slot19 == 4 and slot11:IsBG() then
				slot14 = true
			end

			if slot19 == 5 and slot11:IsDbg() then
				slot14 = true
			end

			if slot19 == 6 and slot11:isBgm() then
				slot14 = true
			end

			if slot14 then
				break
			end
		end

		if not slot14 then
			return false
		end
	end

	if slot4 ~= 0 then
		slot14 = false
		slot15 = slot11:CantUse()

		if slot4 == 1 and not slot15 then
			slot14 = true
		end

		if slot4 == 2 and slot15 then
			slot14 = true
		end

		if not slot14 then
			return false
		end
	end

	if slot5[1] ~= 0 then
		if not slot12 then
			return false
		end

		slot14 = false

		for slot18, slot19 in ipairs(slot5) do
			for slot24, slot25 in ipairs(ShipIndexCfg.camp[slot19 + 1].types) do
				if slot25 == Nation.LINK then
					if Nation.LINK <= slot13:getNation() then
						slot14 = true
					end
				elseif slot25 == slot13:getNation() then
					slot14 = true
				end
			end

			if slot14 then
				break
			end
		end

		if not slot14 then
			return false
		end
	end

	if slot6[1] ~= 0 then
		if not slot12 then
			return false
		end

		slot14 = false

		for slot18, slot19 in ipairs(slot6) do
			if table.contains(ShipIndexCfg.rarity[slot19 + 1].types, slot13:getRarity()) then
				slot14 = true
			end

			if slot14 then
				break
			end
		end

		if not slot14 then
			return false
		end
	end

	if slot7[1] ~= 0 then
		if not slot12 then
			return false
		end

		slot14 = false

		for slot18, slot19 in ipairs(slot7) do
			slot20 = ShipIndexCfg.type
			slot21 = slot20[slot19 + 1].types

			if slot19 + 1 < 4 then
				slot22 = slot20[slot19].shipTypes

				if table.contains(slot21, slot13:getShipType()) then
					slot14 = true
				end

				if table.contains(slot21, slot13:getTeamType()) then
					slot14 = true
				end
			elseif table.contains(slot21, slot13:getShipType()) then
				slot14 = true
			end

			if slot14 then
				break
			end
		end

		if not slot14 then
			return false
		end
	end

	if slot8[1] ~= 0 then
		slot14 = false

		for slot18, slot19 in ipairs(slot8) do
			slot20 = slot0.classifyIds[slot19 + 1]

			if slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				if slot0.mode == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
					if slot20 == slot16_0 then
						slot14 = slot0:ExitSkinExperienceItem(slot1.id)
					else
						slot14 = false
					end
				else
					slot14 = slot20 == slot14_0
				end
			elseif slot20 == slot13_0 then
				slot14 = true
			elseif slot20 == slot15_0 and table.contains(slot0.returnSkins, slot1.id) then
				slot14 = true
			else
				slot21 = slot0:GetShopTypeIdBySkinId(slot10)
				slot14 = (slot21 == 0 and slot17_0 or slot21) == slot20
			end

			if slot14 then
				break
			end
		end

		if not slot14 then
			return false
		end
	end

	if slot9[1] ~= 0 then
		slot14 = false

		if table.keyof(slot9, NewShopSkinCard.GetTagId(slot1, table.contains(slot0.returnSkins, slot1.id))) then
			return true
		else
			return false
		end
	end

	return true
end

slot0_0.ToVShip = function(slot0_1, slot1)
	if not slot0_1.vship then
		slot0_1.vship = {
			getNation = function ()
				return slot0_1.vship.config.nationality
			end,
			getShipType = function ()
				return slot0_1.vship.config.type
			end,
			getTeamType = function ()
				return ShipType.GetTeamFromShipType(slot0_1.vship.config.type)
			end,
			getRarity = function ()
				return slot0_1.vship.config.rarity
			end
		}
	end

	slot0_1.vship.config = slot1

	return slot0_1.vship
end

slot0_0.ExitSkinExperienceItem = function(slot0, slot1_1)
	if not slot0.cacheSkinExperienceItems then
		slot0.cacheSkinExperienceItems = getProxy(BagProxy):GetSkinExperienceItems()
	end

	return _.any(slot0.cacheSkinExperienceItems, function (slot0)
		return slot0:CanUseForShop(slot1_1)
	end)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(slot0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, function (slot0, slot1)
		local slot2
		slot0_1:AdjustPainting(slot1)
		setActive(slot0_1.top, not slot1)
		setActive(slot0_1.bottom, not slot1)
		setActive(slot0_1.right, not slot1)

		if slot0_1.live2dChar then
			slot0_1.live2dChar:setPurchaseOffset(slot1)
		end

		if slot0_1.spineChar then
			if slot1 then
				slot2 = pg.ship_skin_template[slot0_1.skinId].purchase_offset

				if slot2 and #slot2 >= 3 then
					slot0_1.spineChar:SetLocalPosition(Vector3(slot2[1], slot2[2], slot2[3]))
				end

				if slot2 and #slot2 >= 4 then
					slot0_1.spineChar:SetLocalScale(Vector3(slot2[4], slot2[4], slot2[4]))
				end
			else
				slot0_1.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
				slot0_1.spineChar:SetLocalPosition(Vector3(0, 0, 0))
			end
		end

		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not slot1)
	end)
	slot0_1:bind(slot0_0.EVT_ON_PURCHASE, function (slot0, slot1)
		slot0_1:OnClickBtn(slot0_1:GetObtainBtnState(slot1), slot1)
	end)
	onButton(slot0_1, slot0_1.changeSkin, function ()
		if ShipSkin.IsChangeSkin(slot0_1.skinId) then
			slot0_1.changeSkinId = ShipSkin.GetChangeSkinNextId(slot0_1.skinId)

			slot0_1:UpdateMainView(slot0_1.showingCommodity)
		end
	end, SFX_PANEL)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = NewShopSkinCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if not slot2_1.commodity then
			return
		end

		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(false)
		end

		slot0_1.selectedId = slot2_1.commodity.id

		slot2_1:UpdateSelected(true)
		slot0_1:UpdateMainView(slot2_1.commodity)
		slot0_1:GCHandle()
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]

	if not slot4 then
		return
	end

	slot3:Update(slot4, slot0.selectedId == slot4.id, table.contains(slot0.returnSkins, slot4.id))

	if slot0.pendingSelectId and slot0.pendingSelectId == slot4.id then
		slot0.pendingSelectId = nil

		triggerButton(slot3._go)
	end

	if slot0.triggerFirstCard and slot1 == 0 then
		slot0.triggerFirstCard = false

		triggerButton(slot3._go)
	end
end

slot0_0.UpdateMainView = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1.mainViewToken = (slot0_1.mainViewToken or 0) + 1
	slot2_1 = slot0_1.mainViewToken

	SplitPackConst.DownloadByLuaArr(slot24_0(slot1_1:getSkinId()), function ()
		if slot0_1.exited or slot2_1 ~= slot0_1.mainViewToken then
			return
		end

		slot0_1:RefreshMainView(slot1_1)
	end)
end

slot0_0.RefreshMainView = function(slot0, slot1)
	slot0.skinId = slot1:getSkinId()
	slot2 = ShipSkin.IsChangeSkin(slot0.skinId)

	setActive(slot0.changeSkin, slot2)

	if slot2 then
		slot0:FlushChangeSkin(slot1)
	end

	slot0.shipSkin = ShipSkin.New({
		id = slot0.skinId
	})

	slot0:FlushName()
	slot0:FlushPreviewBtn(slot1)
	slot0:FlushTimeLimit(slot1)
	slot0:SwitchPreview(slot1, slot0.isPreviewFurniture)
	slot0:FlushPaintingToggle(slot1)
	slot0:FlushTag()
	slot0:FlushBuySkinGiveGiftTag()
	slot0:FlushBG(slot1)
	slot0:FlushPainting(slot1)
	slot0:FlushPrice(slot1)
	slot0:FlushObtainBtn(slot1)
	slot0:FlushGifgPackBtn(slot1)
	setActive(slot0.npcFlag, slot0.shipSkin:AvailableForNpc())

	slot0.showingCommodity = slot1
end

slot0_0.FlushBuySkinGiveGiftTag = function(slot0)
	local slot1, slot5
	if slot0.mode ~= slot0_0.MODE_OVERVIEW then
		setActive(slot0.buySkinGiveGiftTag, false)

		return
	end

	slot1 = false
	slot5 = ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT

	for slot5, slot6 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot5)) do
		if slot0.skinId and slot6:ShouldShowSkinTag(slot0.skinId) then
			slot1 = true

			setText(slot0.buySkinGiveGiftTag:Find("Text"), i18n("main_buy_skin_give_gift_tip", slot6:GetOwnedSkinCount(), slot6:GetTargetCount()))

			break
		end
	end

	setActive(slot0.buySkinGiveGiftTag, slot1)
end

slot0_0.FlushChangeSkin = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = ShipSkin.GetChangeSkinGroupId(slot0.skinId)
	slot3 = ShipSkin.GetChangeSkinCustomDataId(slot0.skinId, "hide_shop")
	slot4 = pg.gameset.changeskin_switch_block
	slot5 = false
	slot6 = false
	slot7 = slot0.changeSkinToggle:IsAsmrSkin() and true or false

	if slot4 and slot4.description and table.contains(slot4.description, slot2) and HXSet.isHx() then
		slot6 = true
	end

	if slot3 and slot3 == 1 then
		slot5 = true
	end

	if not slot0.changeSkinId then
		slot0.changeSkinId = slot0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(slot0.changeSkinId) == slot2 then
		slot0.skinId = slot0.changeSkinId
	else
		slot0.changeSkinId = slot0.skinId
	end

	slot0.changeSkinToggle:setSkinData(slot0.skinId)

	if slot5 or slot6 or slot7 then
		setActive(slot0.changeSkin, false)
	else
		setActive(slot0.changeSkin, true)
	end
end

slot0_0.GCHandle = function(slot0)
	slot0_0.GCCNT = (slot0_0.GCCNT or 0) + 1

	if slot0_0.GCCNT == 3 then
		gcAll()

		slot0_0.GCCNT = 0
	end
end

slot0_0.FlushName = function(slot0)
	local slot1
	slot1 = pg.ship_skin_template[slot0.skinId]

	setScrollText(slot0.skinName, SwitchSpecialChar(slot1.name, true))

	if slot1.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(slot0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(slot0.skinId)))
	else
		setScrollText(slot0.shipName, ShipGroup.getDefaultShipConfig(slot1.ship_group).name)
	end
end

slot0_0.FlushPreviewBtn = function(slot0_1, slot1_1)
	local slot2
	slot2 = Goods.ExistFurniture(slot1_1.id)

	removeOnButton(slot0_1.switchPreviewBtn)

	if not slot2 and slot0_1.isPreviewFurniture then
		slot0_1.isPreviewFurniture = false
	end

	setActive(slot0_1.switchPreviewBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1.switchPreviewBtn, function ()
			slot0_1.isPreviewFurniture = not slot0_1.isPreviewFurniture

			slot0_1:SwitchPreview(slot1_1, slot0_1.isPreviewFurniture)
			slot0_1:FlushPrice(slot1_1)
			slot0_1:FlushObtainBtn(slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.SwitchPreview = function(slot0, slot1, slot2)
	local slot3, slot6
	slot3 = slot0.skinId

	if pg.ship_skin_template[slot3].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(slot0.charContainer, false)

		return
	end

	setActive(slot0.charContainer, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. getProxy(PlayerProxy):getRawData().id, 0) == 1)
	setActive(slot0.charTf, not slot2)
	setActive(slot0.furnitureContainer, slot2)

	if not slot2 then
		slot5 = pg.ship_skin_template[slot3]

		slot0:FlushChar(slot5.prefab, slot5.id)
		GetImageSpriteFromAtlasAsync("qicon/" .. slot5.painting, "", slot0.backChara)
	else
		slot6 = Goods.GetFurnitureConfig(slot1.id)

		slot0.interactionPreview:Flush(slot3, Goods.Id2FurnitureId(slot1.id), slot6.scale[2] or 1, slot6.position[2])
	end
end

slot0_0.FlushChar = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if slot0_1.prefabName and slot0_1.prefabName == slot1_1 then
		return
	end

	slot0_1:ReturnChar()

	slot0_1.prefabName = slot1_1
	slot3 = SpineAnimChar.New()

	slot3:SetPaint(slot1_1)
	slot3:Load(true, function (slot0)
		local slot1
		if slot0_1.prefabName ~= slot1_1 then
			slot0:Dispose()

			return
		end

		slot0_1.spineChar = slot0
		slot1 = pg.skinshop_spine_scale[slot2_1]

		if slot1 then
			slot0_1.spineChar:SetLocalScale(Vector3(slot1.skinshop_scale, slot1.skinshop_scale, 1))
		else
			slot0_1.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		slot0_1.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		slot0_1.spineChar:SetLayer(Layer.UI)
		slot0_1.spineChar:SetParent(slot0_1.charTf)
		slot0_1.spineChar:SetAction("normal", 0)
	end)
end

slot0_0.ReturnChar = function(slot0)
	if slot0.spineChar then
		slot0.spineChar:Dispose()

		slot0.spineChar = nil
		slot0.prefabName = nil
	end
end

slot0_0.ClearCards = function(slot0)
	if not slot0.cards then
		return
	end

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

slot0_0.FlushTimeLimit = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0.skinId
	slot3 = false
	slot4 = nil

	if slot1:IsActivityExtra() and slot1:ShowMaintenanceTime() then
		local slot5_1, slot6_1
		slot5_1, slot6_1 = slot1:GetMaintenanceMonthAndDay()

		slot4 = function()
			return i18n("limit_skin_time_before_maintenance", slot5_1, slot6_1)
		end

		slot3 = true
	elseif slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local slot5_1_1
		slot5_1_1 = getProxy(ShipSkinProxy):getSkinById(slot2)
		slot3 = slot5_1_1 and slot5_1_1:isExpireType() and not slot5_1_1:isExpired()

		if slot3 then
			slot4 = function()
				return skinTimeStamp(slot5_1_1:getRemainTime())
			end
		end
	else
		slot5, slot6 = pg.TimeMgr.GetInstance():inTime(slot1:getConfig("time"))
		slot3 = slot6

		if slot3 then
			local slot7_1
			slot7_1 = pg.TimeMgr.GetInstance()
			slot7_1 = slot7_1:Table2ServerTime(slot6)

			slot4 = function()
				return skinCommdityTimeStamp(slot7_1)
			end
		end
	end

	setActive(slot0.top:Find("title/limit_time"), slot3)
	slot0:ClearTimer()

	if slot3 then
		slot0:AddTimer(slot4)
	end
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		setText(slot0_1.limitTime, slot1_1())
	end, 1, -1)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0_0.ClearTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.FlushPaintingToggle = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot2_1
	removeOnToggle(slot0_1.dynamicToggle)
	removeOnToggle(slot0_1.showBgToggle)

	slot2_1 = checkABExist("painting/" .. slot0_1.shipSkin:getConfig("painting") .. "_n")

	if slot0_1.isToggleShowBg and not slot2_1 then
		triggerToggle(slot0_1.showBgToggle, false)

		slot0_1.isToggleShowBg = false
	elseif slot2_1 then
		triggerToggle(slot0_1.showBgToggle, true)

		slot0_1.isToggleShowBg = true
	end

	slot3 = slot0_1.shipSkin:IsSpine() or slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsSpinePlus() or slot0_1.shipSkin:IsLive2dPlus()
	slot4 = slot0_1.shipSkin:IsHxDynamicPreview()

	if slot3 and not slot4 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		slot0_1.isToggleDynamic = true
	end

	if slot3 then
		slot5 = 0

		if slot0_1.shipSkin:IsSpine() then
			slot5 = 6
		elseif slot0_1.shipSkin:IsLive2d() then
			slot5 = 1
		elseif slot0_1.shipSkin:IsSpinePlus() then
			slot5 = 7
		elseif slot0_1.shipSkin:IsLive2dPlus() then
			slot5 = 9
		end

		LoadImageSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot5) .. "_off", slot0_1.dynamicToggle)
		LoadImageSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot5), slot0_1.dynamicToggle:Find("select"))
	end

	if slot4 and slot0_1.isToggleDynamic then
		triggerToggle(slot0_1.dynamicToggle, false)

		slot0_1.isToggleDynamic = false
	end

	if slot0_1.isToggleDynamic and not slot3 then
		triggerToggle(slot0_1.dynamicToggle, false)

		slot0_1.isToggleDynamic = false
	elseif slot0_1.isToggleDynamic and not slot0_1.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			slot0_1.isToggleDynamic = false

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0)
			PlayerPrefs.Save()
			triggerToggle(slot0_1.dynamicToggle, false)
		else
			triggerToggle(slot0_1.dynamicToggle, true)

			slot0_1.isToggleDynamic = true
		end
	end

	if slot2_1 then
		onToggle(slot0_1, slot0_1.showBgToggle, function (slot0)
			slot0_1.isToggleShowBg = slot0

			slot0_1:FlushPainting(slot1_1)
			slot0_1:FlushBG(slot1_1)
		end, SFX_PANEL)
	end

	if slot0_1.shipSkin:IsSpine() or slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsSpinePlus() or slot0_1.shipSkin:IsLive2dPlus() then
		onToggle(slot0_1, slot0_1.dynamicToggle, function (slot0)
			local slot1
			slot1 = slot0_1.shipSkin:IsHxDynamicPreview()

			if slot0 and slot1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shop_tag_control_tip"))
				triggerToggle(slot0_1.dynamicToggle, false)
				setActive(slot0_1.dynamicResToggle, false)

				return
			end

			if slot0 and Live2dConst.GetLive2DArm32MatchAble() and (slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(slot0_1.dynamicToggle, false)

				return
			end

			slot0_1.isToggleDynamic = slot0

			setActive(slot0_1.showBgToggle, not slot0 and slot2_1)
			slot0_1:FlushPainting(slot1_1)
			slot0_1:FlushDynamicPaintingResState(slot1_1)
			slot0_1:RecordFlag(slot0)
		end, SFX_PANEL)
	end

	setActive(slot0_1.dynamicIcon, true)

	if slot0_1.isToggleDynamic then
		slot0_1:FlushDynamicPaintingResState(slot1_1)
	elseif slot4 then
		setActive(slot0_1.dynamicResToggle, false)
		setActive(slot0_1.dynamicIcon, false)
	end

	setActive(slot0_1.dynamicToggle, slot3)
	setActive(slot0_1.showBgToggle, not slot0_1.isToggleDynamic and slot2_1)
end

slot0_0.FlushTag = function(slot0_1)
	local slot4, slot5, slot9, slot3_1
	slot3_1 = Clone(pg.ship_skin_template[slot0_1.skinId].tag)
	slot4 = false

	for slot8 = #slot3_1, 1, -1 do
		slot9 = slot3_1[slot8]

		if slot9 == 1 or slot9 == 6 or slot9 == 7 or slot9 == 9 then
			slot4 = true

			table.remove(slot3_1, slot8)
		end
	end

	slot5 = checkABExist("painting/" .. slot0_1.shipSkin:getConfig("painting") .. "_n")

	slot0_1.tagList:make(function (slot0, slot1, slot2_2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			LoadSpriteAtlasAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot3_1[slot1 + 1]), function (slot0)
				if slot0_1.exited then
					return
				end

				slot2_2:GetComponent(typeof(Image)).sprite = slot0
			end)
		end
	end)
	setActive(slot0_1.adapt:Find("right/functionsAndTags/tags"), #slot3_1 > 0)
	slot0_1.tagList:align(#slot3_1)
end

slot0_0.FlushPainting = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0_1:GetPaintingState(slot1)
	slot3 = pg.ship_skin_template[slot0_1.skinId].painting
	slot4 = ShipSkin.GetChangeSkinData(slot0_1.skinId) and true or false

	if slot2 == slot2_0 and not slot0_1:ExistL2dRes(slot3) or slot2 == slot3_0 and not slot0_1:ExistSpineRes(slot3) then
		slot2 = slot1_0
	end

	if slot0_1.paintingState and slot0_1.paintingState.state == slot2 and slot0_1.paintingState.id == slot1.id and slot0_1.paintingState.showBg == slot0_1.isToggleShowBg and slot0_1.paintingState.purchaseFlag == slot1.buyCount and not slot4 then
		return
	end

	slot5 = slot0_1.paintingState
	slot0_1.paintingState = {
		state = slot2,
		id = slot1.id,
		showBg = slot0_1.isToggleShowBg,
		purchaseFlag = slot1.buyCount,
		commodity = slot1
	}

	if not slot0_1._isClearingPainting then
		slot0_1._isClearingPainting = true

		slot0_1:ClearPainting(true, slot5, function ()
			if slot0_1._isDispose then
				return
			end

			slot0_1._isClearingPainting = false

			slot0_1:loadPainting(slot0_1.paintingState.commodity)
			slot0_1:AdjustPainting(false)
		end)
	end
end

slot0_0.loadPainting = function(slot0, slot1)
	local slot2
	slot2 = slot0.paintingState.state

	if slot2 == slot1_0 then
		slot0:LoadMeshPainting(slot1, slot0.isToggleShowBg)
	elseif slot2 == slot2_0 then
		slot0:LoadL2dPainting(slot1)
	elseif slot2 == slot3_0 then
		slot0:LoadSpinePainting(slot1)
	end
end

slot0_0.ClearPainting = function(slot0, slot1, slot2, slot3)
	if not slot2 then
		if slot3 then
			slot3()

			slot3 = nil
		end

		return
	end

	if slot2.state == slot1_0 then
		slot0:ClearMeshPainting(slot1, slot3)
	elseif slot2.state == slot2_0 then
		slot0:ClearL2dPainting(slot1, slot3)
	elseif slot2.state == slot3_0 then
		slot0:ClearSpinePainting(slot1, slot3)
	end
end

slot0_0.LoadMeshPainting = function(slot0_1, slot1_1, slot2)
	local slot4, slot7, slot3_1, slot5_1, slot6_1
	slot3_1 = findTF(slot0_1.paintingTF, "fitter")
	slot4 = GetOrAddComponent(slot3_1, "PaintingScaler")
	slot4.FrameName = "chuanwu"
	slot4.Tween = 1

	slot0_1._paintingManager:SetMeshPaintingFillter("chuanwu")

	slot5_1 = pg.ship_skin_template[slot0_1.skinId].painting
	slot6_1 = slot5_1

	if not slot2 and checkABExist("painting/" .. slot5_1 .. "_n") then
		slot5_1 = slot5_1 .. "_n"
	end

	if not checkABExist("painting/" .. slot5_1) then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and checkABExist("painting/" .. slot5_1 .. "_shop") then
		slot5_1 = slot5_1 .. "_shop"
	end

	slot7 = pg.UIMgr.GetInstance()

	slot7:LoadingOn()

	slot7 = PoolMgr.GetInstance()

	slot7:GetPainting(slot5_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(slot0, slot3_1, false)
		ShipExpressionHelper.SetExpression(slot3_1:GetChild(0), slot6_1)

		slot0_1.paintingName = slot5_1
		slot0_1._meshPaintingGO = slot0

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot1_1.id then
			slot0_1:ClearMeshPainting(false)
		end

		slot0_1:CheckShowShopHx(slot0.transform:Find("shop_hx"))
		slot0_1:CheckShowShopHx(slot0.transform:Find("shop_hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()))
		slot0_1._paintingManager:SetOpacityPainting(tf(slot0), slot3_1, PaintingFadeManager.PAINTING_TYPE.MESH)
		slot0_1._paintingManager:RevertPaintingContainer()
		slot0_1._paintingManager:SetPaintingAlpha(1)
	end)
end

slot0_0.ClearMeshPainting = function(slot0_1, slot1, slot2_1)
	local slot6
	if slot0_1.paintingName and slot0_1._meshPaintingGO then
		local slot3_1, slot4_1, slot5_1
		slot3_1 = slot0_1._meshPaintingGO
		slot4_1 = slot0_1.paintingName

		slot5_1 = function()
			local slot0
			slot0 = slot3_1.gameObject

			slot0_1:RevertShopHx(slot0.transform:Find("shop_hx"))
			PoolMgr.GetInstance():ReturnPainting(slot4_1, slot0)

			if slot2_1 then
				slot2_1()

				slot2_1 = nil
			end
		end

		if slot1 then
			slot6 = slot0_1._paintingManager

			slot6:SetPaintingFadeOut(function ()
				slot5_1()
			end)
		else
			slot0_1._paintingManager:SetPaintingAlpha(0)
			slot5_1()
		end
	elseif slot2_1 then
		slot2_1()

		slot2_1 = nil
	end

	slot0_1.paintingName = nil
	slot0_1._meshPaintingGO = nil
end

slot0_0.LoadL2dPainting = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot2 = slot0_1.skinId
	slot4 = nil
	slot4 = (pg.ship_skin_template[slot2].skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot2))) and Ship.New({
		noChangeSkin = true,
		configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2].ship_group).id,
		skin_id = slot2
	})
	slot5 = Live2DPainting.GenerateData({
		ship = slot4,
		position = Vector3(0, 0, -1),
		parent = slot0_1.live2dContainer,
		offset = slot4:GetSkinConfig().shop_offset
	})
	slot5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.live2dChar = Live2DPainting.New(slot5, function (slot0)
		slot0:IgonreReactPos(true)
		slot0_1:CheckShowShopHxForL2d(slot0, slot1_1)

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot1_1.id then
			slot0_1:ClearL2dPainting(false)
		end

		slot0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
		slot0_1._paintingManager:SetOpacityPainting(slot0:GetLive2dTransform(), slot0_1.live2dContainer, PaintingFadeManager.PAINTING_TYPE.LIVE2D)
		slot0_1._paintingManager:SetPaintingFadeIn()
	end)
end

slot0_0.ClearL2dPainting = function(slot0, slot1, slot2_1)
	local slot4
	if slot0.live2dChar then
		local slot3_1
		slot3_1 = slot0.live2dChar

		slot4 = function()
			if slot3_1 then
				slot3_1:Dispose()

				slot3_1 = nil
			end

			if slot2_1 then
				slot2_1()

				slot2_1 = nil
			end
		end

		if slot1 then
			slot0._paintingManager:SetPaintingFadeOut(slot4)
		else
			slot4()
		end

		slot0.live2dChar = nil

		return
	end

	if slot2_1 then
		slot2_1()

		slot2_1 = nil
	end
end

slot0_0.LoadSpinePainting = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot2 = slot0_1.skinId
	slot4 = nil
	slot4 = (pg.ship_skin_template[slot2].skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot2))) and Ship.New({
		noChangeSkin = true,
		configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2].ship_group).id,
		skin_id = slot2
	})
	slot5 = SpinePainting.GenerateData({
		ship = slot4,
		position = Vector3(0, 0, 0),
		parent = slot0_1.spTF,
		effectParent = slot0_1.spBg,
		offset = slot4:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.spinePainting = SpinePainting.New(slot5, function (slot0_2)
		slot0_2:SetShopHx(true)

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot1_1.id then
			slot0_1:ClearSpinePainting(false)
		end

		slot0_1:CheckShowShopHx(slot0_2._tf:Find("shop_hx"))
		slot0_1:CheckShowShopHx(slot0_2._tf:Find("shop_hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()))
		pg.UIMgr.GetInstance():LoadingOff()
		slot0_1._paintingManager:SetOpacityPainting(slot0_2:GetSpineTransform(), slot0_1.spTF, PaintingFadeManager.PAINTING_TYPE.SPINE)
		slot0_1._paintingManager:SetPaintingFadeIn(function ()
			slot0_2:UpdateGraphic()
		end)
	end)
end

slot0_0.ClearSpinePainting = function(slot0_1, slot1, slot2_1)
	local slot4
	if slot0_1.spinePainting and slot0_1.spinePainting._tf then
		local slot3_1
		slot3_1 = slot0_1.spinePainting
		slot0_1.spinePainting = nil

		slot4 = function()
			if slot3_1 then
				slot0_1:RevertShopHx(slot3_1._tf:Find("shop_hx"))
				slot3_1:Dispose()

				slot3_1 = nil

				if slot2_1 then
					slot2_1()

					slot2_1 = nil
				end
			end
		end

		if slot1 then
			slot0_1._paintingManager:SetPaintingFadeOut(slot4)
		else
			slot4()
		end

		return
	end

	if slot2_1 then
		slot2_1()

		slot2_1 = nil
	end
end

slot0_0.CheckShowShopHx = function(slot0, slot1)
	if IsNil(slot1) then
		return
	end

	setActive(slot1, false)

	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	setActive(slot1, true)
end

slot0_0.RevertShopHx = function(slot0, slot1)
	if not IsNil(slot1) then
		setActive(slot1, false)
	end
end

slot0_0.CheckShowShopHxForL2d = function(slot0, slot1, slot2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	slot1:changeParamaterValue("shop_hx", 1)
end

slot0_0.RevertShopHxForL2d = function(slot0, slot1)
	slot1:changeParamaterValue("shop_hx", 0)
end

slot0_0.AdjustPainting = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.paintingTF
	slot3 = pg.ship_skin_newmainui_shift[slot0.skinId]

	if slot3 then
		slot4 = slot3.skin_shop_shift

		if slot1 then
			slot2.anchoredPosition = Vector2(slot4[1] - 440, slot4[2] + slot0.defaultPaintingPosition.y)
		else
			slot2.anchoredPosition = Vector2(slot4[1] + slot0.defaultPaintingPosition.x, slot4[2] + slot0.defaultPaintingPosition.y)
		end

		slot5 = slot4[4]
		slot2.localScale = Vector3(slot5, slot5, 1)
	else
		slot2.anchoredPosition = Vector2(slot0.defaultPaintingPosition.x, slot0.defaultPaintingPosition.y)
		slot2.localScale = slot0.defaultPaintingScale
	end
end

slot0_0.FlushBG = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot14, slot15
	slot3 = slot0.skinId
	slot4 = pg.ship_skin_template[slot3]
	slot5 = nil
	slot5 = (slot4.skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot3))) and Ship.New({
		id = 999,
		configId = ShipGroup.getDefaultShipConfig(slot4.ship_group).id,
		skin_id = slot3
	})
	slot6 = slot5:getShipBgPrint(true)
	slot7 = pg.ship_skin_template[slot3].painting

	if (slot0.isToggleShowBg or not checkABExist("painting/" .. slot7 .. "_n")) and slot4.bg_sp ~= "" then
		slot6 = slot4.bg_sp
	end

	slot8 = slot5:rarity2bgPrintForGet()
	slot9 = slot6 ~= slot5:rarity2bgPrintForGet()

	if slot9 then
		slot10 = pg.DynamicBgMgr.GetInstance()
		slot14 = slot0.bgs
		slot15 = slot0.bgs

		slot10:LoadBg(slot0, slot6, slot14:Find("diffBg"), slot15:Find("diffBg/bg"), function (slot0)
			if slot2_1 then
				slot2_1()
			end
		end, function (slot0)
			if slot2_1 then
				slot2_1()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

		if slot2_1 then
			slot2_1()
		end
	end

	setActive(slot0.bgs:Find("diffBg"), slot9)
	setActive(slot0.bgs:Find("default"), not slot9)
end

slot0_0.FlushDynamicPaintingResState = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot4_1
	if not slot0_1.isToggleDynamic then
		return
	end

	slot2 = slot0_1:GetPaintingState(slot1_1)
	slot3 = false
	slot4_1 = ""
	slot5 = pg.ship_skin_template[slot0_1.skinId].painting

	if slot2_0 == slot2 then
		slot3, slot4_1 = slot0_1:ExistL2dRes(slot5)
	elseif slot3_0 == slot2 then
		slot3, slot4_1 = slot0_1:ExistSpineRes(slot5)
	end

	setActive(slot0_1.dynamicResToggle, not slot3)
	removeOnButton(slot0_1.dynamicResToggle)

	if not slot3 and slot4_1 ~= "" then
		onButton(slot0_1, slot0_1.dynamicResToggle, function ()
			slot0_1:DownloadDynamicPainting(slot4_1, slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.DownloadDynamicPainting = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.skinId

	if slot0_1.downloads[slot3_1] then
		return
	end

	slot4_1 = SkinShopDownloadRequest.New()
	slot0_1.downloads[slot3_1] = slot4_1

	slot4_1:Start(slot1, function (slot0)
		if slot0 and slot0_1.paintingState and slot0_1.paintingState.id == slot2_1.id then
			slot0_1:FlushPainting(slot2_1)
			slot0_1:FlushDynamicPaintingResState(slot2_1)
		end

		slot4_1:Dispose()

		slot0_1.downloads[slot3_1] = nil
	end)
end

slot0_0.GetPaintingState = function(slot0, slot1)
	if slot0.isToggleDynamic and (slot0.shipSkin:IsLive2d() or slot0.shipSkin:IsLive2dPlus()) then
		return slot2_0
	elseif slot0.isToggleDynamic and (slot0.shipSkin:IsSpine() or slot0.shipSkin:IsSpinePlus()) then
		if slot0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return slot2_0
		end

		return slot3_0
	else
		return slot1_0
	end
end

slot0_0.ExistL2dRes = function(slot0, slot1)
	slot2 = HXSet.autoHxShiftPath("live2d/" .. string.lower(slot1), nil, true)

	return checkABExist(slot2), slot2
end

slot0_0.ExistSpineRes = function(slot0, slot1)
	slot2 = HXSet.autoHxShiftPath("SpinePainting/" .. string.lower(slot1), nil, true)

	return checkABExist(slot2), slot2
end

slot0_0.RecordFlag = function(slot0, slot1)
	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, slot1 and 1 or 0)
	PlayerPrefs.Save()
	slot0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, slot1)
end

slot0_0.FlushPrice = function(slot0, slot1)
	local slot2, slot3, slot7
	slot2 = slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	slot3 = slot1.type == Goods.TYPE_ACTIVITY or slot1.type == Goods.TYPE_ACTIVITY_EXTRA

	if slot2 then
		if slot0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			slot0:UpdateExperiencePrice4Item(slot1)
		else
			slot0:UpdateExperiencePrice(slot1)
		end
	elseif slot0.isPreviewFurniture then
		slot0:UpdateFurniturePrice(slot1)
	elseif not slot3 then
		slot0:UpdateCommodityPrice(slot1)
	end

	slot6 = slot0.price
	slot7 = slot6

	setActive(slot6.Find(slot7, "timeLimit"), slot2 and not slot3)

	slot6 = slot0.price
	slot7 = slot6

	setActive(slot6.Find(slot7, "normal/consume"), slot1.type == Goods.TYPE_SKIN and not slot2 and not slot3)
end

slot0_0.UpdateExperiencePrice4Item = function(slot0, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1_1:getConfig("resource_num")
	slot3 = getProxy(BagProxy)
	slot4 = _.detect(slot3:GetSkinExperienceItems(), function (slot0)
		return slot0:CanUseForShop(slot1_1.id)
	end)
	slot5 = slot4 and slot4.count
	slot5 = slot5 or 0

	setText(slot0.price:Find("timeLimit/consume/Text"), (slot2 > slot5 and "<color=" .. COLOR_RED .. ">" or "") .. slot5 .. (slot5 < slot2 and "</color>" or "") .. "/" .. slot2)
end

slot0_0.UpdateExperiencePrice = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getConfig("resource_num")
	slot3 = getProxy(PlayerProxy):getRawData():getSkinTicket()

	setText(slot0.price:Find("timeLimit/consume/Text"), (slot3 < slot2 and "<color=" .. COLOR_RED .. ">" or "") .. slot3 .. (slot3 < slot2 and "</color>" or "") .. "/" .. slot2)
end

slot0_0.UpdateCommodityPrice = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:GetPrice()
	slot3 = slot1:getConfig("resource_num")

	setActive(slot0.uiLowerPriceTf, slot0:GetObtainBtnState(slot1) == slot7_0)
	setText(slot0.price:Find("normal/consume/Text"), slot2)
	setText(slot0.price:Find("normal/consume/originalprice/Text"), slot3)
	setActive(slot0.price:Find("normal/consume/originalprice"), slot2 ~= slot3)
end

slot0_0.UpdateFurniturePrice = function(slot0, slot1)
	slot3 = Furniture.New({
		id = Goods.Id2FurnitureId(slot1.id)
	})
	slot4 = slot3:getConfig("gem_price")

	setText(slot0.price:Find("normal/consume/originalprice/Text"), slot4)

	slot5 = slot3:getPrice(PlayerConst.ResDiamond)

	setText(slot0.price:Find("normal/consume/Text"), slot5)
	setActive(slot0.price:Find("normal/consume/originalprice"), slot4 ~= slot5)
end

slot26_0 = function(slot0, slot1)
	if slot0 == slot6_0 or slot0 == slot9_0 or slot0 == slot8_0 then
		return false
	end

	return getProxy(ShopsProxy):CanPurchasedByCharge(slot1:getSkinId())
end

slot0_0.UpdateChargeView = function(slot0, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot5 = slot0.btnsList[2]

	setActive(slot5:Find("buy_charge"), not (slot1 == slot4_0))

	slot6 = pg.pay_data_display[slot3]

	assert(slot6, "pay_data_display>>>>>>>>>>>>>" .. slot3)

	slot7 = GetMoneySymbol() .. GetChargePrice(slot6.money)

	setText(slot0.btnsList[2]:Find("buy_charge/value"), slot7)

	slot8 = slot5.parent:Find("consume")
	slot9 = slot5.parent:Find("rmb")

	setText(slot9:Find("Text"), slot7)
	setActive(slot9:Find("originalprice"), slot6.money < slot6.cash_show)
	setText(slot9:Find("originalprice/Text"), GetChargePrice(slot6.cash_show))

	slot10 = slot2:GetPrice()
	slot11 = slot2:getConfig("resource_num")

	setActive(slot8:Find("originalprice"), slot10 ~= slot11)
	setText(slot8:Find("Text"), slot10)
	setText(slot8:Find("originalprice/Text"), slot11)
end

slot0_0.FlushObtainBtn = function(slot0_1, slot1_1)
	local slot3, slot6, slot8, slot9, slot11, slot2_1, slot4_1, slot5_1
	slot2_1 = slot0_1:GetObtainBtnState(slot1_1)
	slot3 = slot20_0(slot2_1)
	slot4_1, slot5_1 = slot26_0(slot2_1, slot1_1)

	setActive(slot0_1.btnsList[1].parent, not slot4_1)
	setActive(slot0_1.btnsList[2].parent, slot4_1)

	slot6 = slot4_1 and slot0_1.btnsList[2]
	slot6 = slot6 or slot0_1.btnsList[1]

	for slot10 = 0, slot6.childCount - 1 do
		slot11 = slot6:GetChild(slot10)

		setActive(slot11, slot11.name == slot3)
	end

	if slot4_1 then
		slot0_1:UpdateChargeView(slot2_1, slot1_1, slot5_1)
	end

	slot8 = slot0_1.price
	slot9 = slot8

	setActive(slot8.Find(slot9, "btn_charge"), slot4_1 and slot2_1 ~= slot4_0)
	setActive(slot0_1.price:Find("btn/item"), slot2_1 == slot11_0)
	setActive(slot0_1.price:Find("btn/tag"), slot2_1 == slot11_0)

	if slot2_1 == slot11_0 then
		slot0_1:FlushGift(slot1_1)
	end

	slot9 = slot0_1.price

	onButton(slot0_1, slot9:Find("btn_charge"), function ()
		if not slot4_1 then
			return
		end

		slot0_1:OpenChargePanel(slot5_1)
	end, SFX_PANEL)

	slot9 = slot0_1.price

	onButton(slot0_1, slot9:Find("btn"), function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = SkinCouponActivity.StaticEncoreActTip(slot1_1.id)

		if tobool(slot1_2) then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function ()
						if slot1_2 and not slot1_2:isEnd() then
							slot0_1:emit(LatestSkinShopMediator.OPEN_ACTIVITY, slot1_2.id)
						end
					end,
					onNo = slot0
				})
			end)
		end

		if slot1_1:getConfig("genre") == ShopArgs.SkinShop and not slot1_1:IsItemDiscountType() and #SkinCouponActivity.GetOvercountEncoreActs(slot1_1.id) > 0 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("SkinDiscount_Last_Coupon"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot0
			if slot2_1 == slot12_0 and (slot1_1:isDisCount() and slot1_1:IsItemDiscountType() or slot1_1:CanUseVoucherType() or slot1_1:ExistExclusiveDiscountItem()) then
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("shop_new_cannot_use_coupon"),
					onYes = function ()
						slot0_1.purchaseView:ExecuteAction("Show", slot1_1)
					end
				})
			elseif slot2_1 == slot5_0 or slot2_1 == slot7_0 or slot2_1 == slot11_0 or slot2_1 == slot12_0 then
				slot0_1.purchaseView:ExecuteAction("Show", slot1_1)
			else
				slot0_1:OnClickBtn(slot2_1, slot1_1)
			end
		end)
	end, SFX_PANEL)
end

slot0_0.OpenChargePanel = function(slot0, slot1)
	slot2 = Goods.Create({
		shop_id = slot1
	}, Goods.TYPE_CHARGE)

	if ChargeConst.isNeedSetBirth() then
		slot0:emit(LatestSkinShopMediator.OPEN_CHARGE_BIRTHDAY)
	else
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot2.id
		})
	end
end

slot0_0.GetObtainBtnState = function(slot0, slot1)
	if slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return slot9_0
	elseif slot0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(slot1.id)) then
			return slot4_0
		else
			return slot8_0
		end
	elseif slot1.type == Goods.TYPE_ACTIVITY or slot1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return slot6_0
	elseif slot1.buyCount > 0 then
		return slot4_0
	elseif slot1:isShopDiscount() then
		return slot12_0
	elseif slot1:isDisCount() and slot1:IsItemDiscountType() then
		return slot7_0
	elseif slot1:CanUseVoucherType() or slot1:ExistExclusiveDiscountItem() or slot1:ExistMeshImageSkinExchangeItem() then
		return slot10_0
	elseif #slot1:GetGiftList() > 0 then
		return slot11_0
	else
		return slot5_0
	end
end

slot0_0.FlushGift = function(slot0, slot1)
	local slot5
	slot3 = slot1:GetGiftList()[1]
	slot5 = slot0.price:Find("btn/item/mask/item")

	updateDrop(slot5, {
		type = slot3.type,
		id = slot3.id,
		count = slot3.count
	})
end

slot0_0.OnClickBtn = function(slot0, slot1, slot2)
	if slot1 == slot5_0 or slot1 == slot7_0 or slot1 == slot11_0 or slot1 == slot12_0 then
		slot0:OnPurchase(slot2)
	elseif slot1 == slot10_0 then
		slot0:OnItemPurchase(slot2)
	elseif slot1 == slot6_0 then
		slot0:OnActivity(slot2)
	elseif slot1 == slot8_0 then
		slot0:OnBackyard(slot2)
	elseif slot1 == slot9_0 then
		if slot0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			slot0:OnExperience4Item(slot2)
		else
			slot0:OnExperience(slot2)
		end
	end
end

slot0_0.FlushGifgPackBtn = function(slot0_1, slot1)
	local slot7, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = false
	slot3_1, slot4_1, slot5_1 = nil

	for slot9, slot10 in pairs(slot0_1.giftSkinCommodities) do
		for slot14, slot15 in ipairs(slot10) do
			if slot15.id == slot1.id then
				slot2_1 = true

				break
			end
		end

		if slot2_1 then
			slot3_1 = slot0_1.giftPackCommodities[slot9]
			slot4_1 = slot0_1.giftSkinCommodities[slot9]
			slot5_1 = slot0_1.giftSkinProbabilitys[slot9]

			break
		end
	end

	if slot2_1 then
		slot7 = slot0_1.giftPackBtn

		setText(slot7:Find("title"), i18n("skinshop_on_sale_tip_2"))
		onButton(slot0_1, slot0_1.giftPackBtn, function ()
			local slot0, slot1
			if not slot3_1:isChargeType() then
				return
			end

			slot0 = slot3_1:GetSkinProbability()
			slot1 = getProxy(ShipSkinProxy):GetProbabilitySkins(slot0)

			if #slot0 <= 0 or #slot0 ~= #slot1 then
				slot0_1:emit(LatestSkinShopMediator.OPEN_SCENE, {
					SCENE.CHARGE,
					{
						wrap = ChargeScene.TYPE_PICK
					}
				})
			else
				slot0_1:emit(LatestSkinShopMediator.OPEN_GIFT_PACK_LAYER, slot3_1, slot4_1, slot5_1)
			end
		end, SFX_PANEL)
	else
		slot2_1 = getProxy(ActivityProxy):GetFakeGiftPackActivity(slot1)

		if slot2_1 then
			slot7 = slot0_1.giftPackBtn

			setText(slot7:Find("title"), i18n("skinshop_on_sale_tip"))
			onButton(slot0_1, slot0_1.giftPackBtn, function ()
				slot0_1:emit(LatestSkinShopMediator.OPEN_GIFT_ACT_LAYER, slot2_1.id)
			end, SFX_PANEL)
		end
	end

	setActive(slot0_1.giftPackBtn, slot2_1)
end

slot0_0.SetGiftPackLayer = function(slot0)
end

slot0_0.OnPurchase = function(slot0, slot1)
	if slot1.type ~= Goods.TYPE_SKIN then
		return
	end

	if slot1:isShopDiscount() then
		slot0:emit(LatestSkinShopMediator.ON_SHOPPING, slot1.id, 1)
	elseif slot1:isDisCount() and slot1:IsItemDiscountType() then
		slot0:emit(LatestSkinShopMediator.ON_SHOPPING_BY_ACT, slot1.id, 1)
	else
		slot0:emit(LatestSkinShopMediator.ON_SHOPPING, slot1.id, 1)
	end
end

slot0_0.OnItemPurchase = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	if slot1.type ~= Goods.TYPE_SKIN then
		return
	end

	slot2 = slot1:GetVoucherIdList()
	slot3 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(slot1.id)
	slot4 = slot1:GetMeshImageSkinExchangeItems()

	if #slot2 <= 0 and #slot3 <= 0 and #slot4 <= 0 then
		return
	end

	slot5 = {}

	for slot9, slot10 in ipairs(slot2) do
		table.insert(slot5, slot10)
	end

	for slot9, slot10 in ipairs(slot3) do
		table.insert(slot5, slot10.id)
	end

	slot6 = {}

	for slot10, slot11 in ipairs(slot4) do
		table.insert(slot6, slot11.id)
	end

	slot7 = slot0.skinId

	slot0:ShowVoucherMsgBox(slot5, slot6, slot7, SwitchSpecialChar(pg.ship_skin_template[slot7].name, true), slot1)
end

slot0_0.ShowVoucherMsgBox = function(slot0_1, slot1, slot2, slot3_1, slot4, slot5_1)
	local slot6
	if #slot1 <= 0 and #slot2 <= 0 then
		return
	end

	slot6 = {
		itemList = slot1,
		meshImageItemList = slot2,
		skinId = slot3_1,
		skinName = slot4,
		price = slot5_1:GetPrice(),
		onYes = function (slot0)
			if slot0 then
				if Item.New({
					id = slot0
				}):IsMeshImageSkinExchangeType() then
					slot0_1:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE_4_MESHIMAGE, slot0, slot3_1, slot5_1.id)
				else
					slot0_1:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE, slot0, slot5_1.id)
				end
			else
				slot0_1:emit(LatestSkinShopMediator.ON_SHOPPING, slot5_1.id, 1)
			end
		end
	}

	if #slot1 > 0 and #slot2 > 0 then
		slot0_1.voucherMulOpMsgBox:ExecuteAction("Show", slot6)
	else
		slot0_1.voucherMsgBox:ExecuteAction("Show", slot6)
	end
end

slot0_0.OnActivity = function(slot0, slot1)
	local slot3, slot4, slot5
	slot2 = slot1:getConfig("time")
	slot3 = slot1:getConfig("activity")
	slot4 = getProxy(ActivityProxy):getActivityById(slot3)

	if slot3 == 0 and pg.TimeMgr.GetInstance():inTime(slot2) or slot4 and not slot4:isEnd() then
		if slot1.type == Goods.TYPE_ACTIVITY then
			slot0:emit(LatestSkinShopMediator.GO_SHOPS_LAYER, slot1:getConfig("activity"))
		elseif slot1.type == Goods.TYPE_ACTIVITY_EXTRA then
			slot5 = slot1:getConfig("scene")

			if slot5 and #slot5 > 0 then
				slot0:emit(LatestSkinShopMediator.OPEN_SCENE, slot5)
			else
				slot0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, slot3)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

slot0_0.OnBackyard = function(slot0, slot1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		slot2 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", slot2.name, slot2.level))

		return
	end

	slot0:emit(LatestSkinShopMediator.ON_BACKYARD_SHOP)
end

slot0_0.OnExperience = function(slot0_1, slot1_1)
	local slot3, slot6, slot7, slot8, slot9, slot11, slot4_1
	slot3 = getProxy(ShipSkinProxy):getSkinById(slot0_1.skinId)

	if slot3 and not slot3:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	slot4_1 = slot1_1:getConfig("resource_num")
	slot6, slot7, slot8, slot9 = pg.TimeMgr.GetInstance():parseTimeFrom(slot1_1:getConfig("time_second") * slot4_1)
	slot11 = pg.MsgboxMgr.GetInstance()

	slot11:ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", slot4_1, pg.ship_skin_template[slot0_1.skinId].name, slot6, slot7),
		onYes = function ()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < slot4_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			slot0_1:emit(LatestSkinShopMediator.ON_SHOPPING, slot1_1.id, 1)
		end
	})
end

slot0_0.OnExperience4Item = function(slot0_1, slot1_1)
	local slot3, slot6, slot7, slot8, slot9, slot13, slot4_1, slot12_1
	slot3 = getProxy(ShipSkinProxy):getSkinById(slot0_1.skinId)

	if slot3 and not slot3:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	slot4_1 = slot1_1:getConfig("resource_num")
	slot6, slot7, slot8, slot9 = pg.TimeMgr.GetInstance():parseTimeFrom(slot1_1:getConfig("time_second") * slot4_1)
	slot12_1 = _.detect(getProxy(BagProxy):GetSkinExperienceItems(), function (slot0)
		return slot0:CanUseForShop(slot1_1.id)
	end)
	slot13 = pg.MsgboxMgr.GetInstance()

	slot13:ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", slot4_1, pg.ship_skin_template[slot0_1.skinId].name, slot6, slot7),
		onYes = function ()
			if not slot12_1 or slot12_1.count < slot4_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			slot0_1:emit(LatestSkinShopMediator.ON_ITEM_EXPERIENCE, slot12_1.id, slot1_1.id, 1)
		end
	})
end

slot0_0.OnOpenSkinCouponMultiMsgBox = function(slot0, slot1)
	slot0.skinCouponMultiMsgBox = slot0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, slot0)
	slot1 = slot1 or {}
	slot1.commodityID = slot0.selectedId

	slot0.skinCouponMultiMsgBox:ExecuteAction("Show", slot1)
end

slot0_0.SetFilterPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11
	slot1 = slot0_1.filterContent
	slot1 = slot1:Find("own/options")
	slot2 = slot0_1.filterContent
	slot2 = slot2:Find("type/options")
	slot3 = slot0_1.filterContent
	slot3 = slot3:Find("shipHave/options")
	slot4 = slot0_1.filterContent
	slot4 = slot4:Find("camp/options")
	slot5 = slot0_1.filterContent
	slot5 = slot5:Find("rarity/options")
	slot6 = slot0_1.filterContent
	slot6 = slot6:Find("shipType/options")
	slot7 = slot0_1.filterContent
	slot7 = slot7:Find("themeType/options")
	slot8 = slot0_1.filterContent
	slot8 = slot8:Find("tag/options")

	slot0_1:SetOptionList(slot4, ShipIndexConst.CampNames, true)
	slot0_1:SetOptionList(slot5, ShipIndexConst.RarityNames, true)
	slot0_1:SetOptionList(slot6, ShipIndexConst.TypeNames, true)
	slot0_1:SetOptionList(slot7, slot0_1.classifyNames)
	slot0_1:SetSingleOptions(slot1, "ownType")
	slot0_1:SetMultiOptions(slot2, "typeType")
	slot0_1:SetSingleOptions(slot3, "shipHaveType")
	slot0_1:SetMultiOptions(slot4, "campType")
	slot0_1:SetMultiOptions(slot5, "rarityType")
	slot0_1:SetMultiOptions(slot6, "shipType")
	slot0_1:SetMultiOptions(slot7, "themeType")
	slot0_1:SetMultiOptions(slot8, "tagType")
	slot0_1:HideEmptyOptions()

	slot11 = slot0_1.filterUI

	onButton(slot0_1, slot11:Find("bg"), function ()
		for slot3, slot4 in pairs(slot0_1.filterValues) do
			slot0_1.filterValuesTemp[slot3] = Clone(slot0_1.filterValues[slot3])
		end

		setActive(slot0_1.filterUI, false)
	end, SFX_PANEL)

	slot11 = slot0_1.filterUI

	onButton(slot0_1, slot11:Find("panelMask/panel/closeBtn"), function ()
		for slot3, slot4 in pairs(slot0_1.filterValues) do
			slot0_1.filterValuesTemp[slot3] = Clone(slot0_1.filterValues[slot3])
		end

		setActive(slot0_1.filterUI, false)
	end, SFX_PANEL)

	slot11 = slot0_1.filterUI

	onButton(slot0_1, slot11:Find("panelMask/panel/bottom/ok"), function ()
		for slot3, slot4 in pairs(slot0_1.filterValues) do
			slot0_1.filterValues[slot3] = Clone(slot0_1.filterValuesTemp[slot3])
		end

		setActive(slot0_1.filterUI, false)
		slot0_1:Refresh(true)
	end, SFX_PANEL)
end

slot0_0.OpenFilterPanel = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8
	setActive(slot0.filterUI, true)

	slot2 = slot0.filterContent:Find("type/options")
	slot3 = slot0.filterContent:Find("shipHave/options")
	slot4 = slot0.filterContent:Find("camp/options")
	slot5 = slot0.filterContent:Find("rarity/options")
	slot6 = slot0.filterContent:Find("shipType/options")
	slot7 = slot0.filterContent:Find("themeType/options")
	slot8 = slot0.filterContent:Find("tag/options")

	slot0:SetSingleOptions(slot0.filterContent:Find("own/options"), "ownType", true)
	slot0:SetMultiOptions(slot2, "typeType", true)
	slot0:SetSingleOptions(slot3, "shipHaveType", true)
	slot0:SetMultiOptions(slot4, "campType", true)
	slot0:SetMultiOptions(slot5, "rarityType", true)
	slot0:SetMultiOptions(slot6, "shipType", true)
	slot0:SetMultiOptions(slot7, "themeType", true)
	slot0:SetMultiOptions(slot8, "tagType", true)
end

slot0_0.SetOptionList = function(slot0, slot1, slot2_1, slot3_1)
	local slot4
	slot4 = UIItemList.New(slot1, slot1:GetChild(0))

	slot4:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			if slot3_1 then
				slot3 = i18n(slot3)
			end

			slot2.name = slot1

			setScrollText(slot2:Find("mask/Text"), slot3)
		end
	end)
	slot4:align(#slot2_1)
end

slot0_0.SetSingleOptions = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot8
	for slot7_1 = 0, slot1_1.childCount - 1 do
		slot8 = slot1_1:GetChild(slot7_1)

		slot0_1:SetOptionSelect(slot1_1:GetChild(slot7_1), slot7_1 == slot0_1.filterValuesTemp[slot2_1])

		if not slot3 then
			onButton(slot0_1, slot8, function ()
				slot0_1.filterValuesTemp[slot2_1] = slot7_1

				for slot3 = 0, slot1_1.childCount - 1 do
					slot0_1:SetOptionSelect(slot1_1:GetChild(slot3), slot3 == slot7_1)
				end
			end, SFX_PANEL)
		end
	end
end

slot0_0.SetMultiOptions = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot8
	for slot7_1 = 0, slot1_1.childCount - 1 do
		slot8 = slot1_1:GetChild(slot7_1)

		slot0_1:SetOptionSelect(slot1_1:GetChild(slot7_1), table.contains(slot0_1.filterValuesTemp[slot2_1], slot7_1))

		if not slot3 then
			onButton(slot0_1, slot8, function ()
				local slot0
				if slot7_1 == 0 then
					slot0_1.filterValuesTemp[slot2_1] = {
						0
					}

					for slot3 = 0, slot1_1.childCount - 1 do
						slot0_1:SetOptionSelect(slot1_1:GetChild(slot3), slot3 == 0)
					end
				else
					table.removebyvalue(slot0_1.filterValuesTemp[slot2_1], 0)

					if table.contains(slot0_1.filterValuesTemp[slot2_1], slot7_1) then
						table.removebyvalue(slot0_1.filterValuesTemp[slot2_1], slot7_1)
					else
						table.insert(slot0_1.filterValuesTemp[slot2_1], slot7_1)
					end

					slot0 = true

					for slot4 = 1, slot1_1.childCount - 1 do
						if not table.contains(slot0_1.filterValuesTemp[slot2_1], slot4) and slot1_1:GetChild(slot4).gameObject.activeSelf then
							slot0 = false

							break
						end
					end

					if #slot0_1.filterValuesTemp[slot2_1] == 0 then
						slot0 = true
					end

					if slot0 and slot2_1 ~= "tagType" then
						slot0_1.filterValuesTemp[slot2_1] = {
							0
						}
					end

					for slot4 = 0, slot1_1.childCount - 1 do
						slot0_1:SetOptionSelect(slot1_1:GetChild(slot4), table.contains(slot0_1.filterValuesTemp[slot2_1], slot4))
					end
				end
			end, SFX_PANEL)
		end
	end
end

slot0_0.SetOptionSelect = function(slot0, slot1, slot2)
	local slot3
	setActive(slot1:Find("selectedFrame"), slot2)

	slot3 = nil
	slot3 = (not IsNil(slot1:Find("Text")) or slot1:Find("mask/Text"):GetComponent(typeof(Text))) and slot1:Find("Text"):GetComponent(typeof(Text))

	if slot2 then
		slot3.color = Color.New(1, 1, 1, 1)
	else
		slot3.color = Color.New(0, 0, 0, 0.5)
	end
end

slot0_0.HideEmptyOptions = function(slot0, slot1, slot2)
	local slot3, slot10, slot12, slot13, slot14, slot15, slot16
	slot3 = {
		typeType = {
			0
		},
		shipHaveType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		tagType = {
			0
		}
	}

	for slot7, slot8 in ipairs(slot0.commodities) do
		slot10 = ShipSkin.New({
			id = slot8:getSkinId()
		})

		for slot15, slot16 in ipairs(slot0:GetSkinType(slot10)) do
			if not table.keyof(slot3.typeType, slot16) then
				table.insert(slot3.typeType, slot16)
			end
		end

		slot12 = slot0:GetShipHave(slot10)

		if not table.keyof(slot3.shipHaveType, slot12) then
			table.insert(slot3.shipHaveType, slot12)
		end

		slot13 = slot0:GetCampType(slot10)

		if not table.keyof(slot3.campType, slot13) then
			table.insert(slot3.campType, slot13)
		end

		slot14 = slot0:GetRarityType(slot10)

		if not table.keyof(slot3.rarityType, slot14) then
			table.insert(slot3.rarityType, slot14)
		end

		slot15 = slot0:GetShipType(slot10)

		if not table.keyof(slot3.shipType, slot15) then
			table.insert(slot3.shipType, slot15)
		end

		slot16 = slot0:GetTagType(slot8)

		if not table.keyof(slot3.tagType, slot16) then
			table.insert(slot3.tagType, slot16)
		end
	end

	for slot7, slot8 in pairs(slot3) do
		table.sort(slot8, function (slot0, slot1)
			return slot0 < slot1
		end)
	end

	for slot7 = 1, slot0.uiTypeOptions.childCount - 1 do
		setActive(slot0.uiTypeOptions:GetChild(slot7), table.contains(slot3.typeType, slot7))
	end

	for slot7 = 1, slot0.uiShipHaveOptions.childCount - 1 do
		setActive(slot0.uiShipHaveOptions:GetChild(slot7), table.contains(slot3.shipHaveType, slot7))
	end

	for slot7 = 1, slot0.uiCampOptions.childCount - 1 do
		setActive(slot0.uiCampOptions:GetChild(slot7), table.contains(slot3.campType, slot7))
	end

	for slot7 = 1, slot0.uiRrarityOptions.childCount - 1 do
		setActive(slot0.uiRrarityOptions:GetChild(slot7), table.contains(slot3.rarityType, slot7))
	end

	for slot7 = 1, slot0.uiShipTypeOptions.childCount - 1 do
		setActive(slot0.uiShipTypeOptions:GetChild(slot7), table.contains(slot3.shipType, slot7))
	end

	for slot7 = 1, slot0.uiTagTypeOptions.childCount - 1 do
		setActive(slot0.uiTagTypeOptions:GetChild(slot7), table.contains(slot3.tagType, slot7))
	end
end

slot0_0.GetSkinType = function(slot0, slot1)
	local slot2
	slot2 = {}

	if slot1:IsLive2d() or slot1:IsLive2dPlus() then
		table.insert(slot2, 1)
	end

	if not slot1:IsLive2d() and not slot1:IsLive2dPlus() and not slot1:IsSpine() and not slot1:IsSpinePlus() then
		table.insert(slot2, 2)
	end

	if slot1:IsSpine() or slot1:IsSpinePlus() then
		table.insert(slot2, 3)
	end

	if slot1:IsBG() then
		table.insert(slot2, 4)
	end

	if slot1:IsDbg() then
		table.insert(slot2, 5)
	end

	if slot1:isBgm() then
		table.insert(slot2, 6)
	end

	return slot2
end

slot0_0.GetShipHave = function(slot0, slot1)
	if slot1:CantUse() then
		return 2
	else
		return 1
	end
end

slot0_0.GetCampType = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:GetDefaultShipConfig()

	if not slot2 then
		return 0
	end

	slot4 = slot0:ToVShip(slot2):getNation()

	for slot9, slot10 in ipairs(ShipIndexCfg.camp) do
		for slot14, slot15 in ipairs(slot10.types) do
			if slot15 == Nation.LINK then
				if Nation.LINK <= slot4 then
					return slot9 - 1
				end
			elseif slot4 == slot15 then
				return slot9 - 1
			end
		end
	end

	return 0
end

slot0_0.GetRarityType = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetDefaultShipConfig()

	if not slot2 then
		return 0
	end

	slot4 = slot0:ToVShip(slot2):getRarity()

	for slot9, slot10 in ipairs(ShipIndexCfg.rarity) do
		if table.contains(slot10.types, slot4) then
			return slot9 - 1
		end
	end

	return 0
end

slot0_0.GetShipType = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetDefaultShipConfig()

	if not slot2 then
		return 0
	end

	slot4 = slot0:ToVShip(slot2):getShipType()

	for slot9, slot10 in ipairs(ShipIndexCfg.type) do
		for slot14, slot15 in pairs(slot10) do
			if table.keyof(slot15, slot4) then
				return slot9 - 1
			end
		end
	end

	return 0
end

slot0_0.GetTagType = function(slot0, slot1)
	local slot3
	slot3 = NewShopSkinCard.GetTagId(slot1, table.contains(slot0.returnSkins, slot1.id))

	if slot3 > 0 then
		return slot3
	else
		return 0
	end
end

slot0_0.GetSkinClassify = function(slot0)
	local slot1, slot2, slot7, slot8, slot9, slot3_1
	slot0.classifyIds = {}
	slot0.classifyNames = {}
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.commodities) do
		slot8 = slot0:GetShopTypeIdBySkinId(slot7:getSkinId())
		slot9 = slot8 == 0 and slot17_0
		slot9 = slot9 or slot8
		slot2[slot9] = (slot2[slot9] or 0) + 1
	end

	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0.returnSkins) do
		slot3_1[slot8] = true
	end

	if underscore.any(slot0.commodities, function (slot0)
		return slot3_1[slot0.id]
	end) then
		table.insert(slot1, slot15_0)
	end

	for slot7, slot8 in ipairs(pg.skin_page_template.all) do
		if slot8 ~= slot18_0 and slot8 ~= slot19_0 and (slot2[slot8] or 0) > 0 then
			table.insert(slot1, slot8)
		end
	end

	if slot0.mode == slot0_0.MODE_EXPERIENCE then
		table.insert(slot1, 1, slot14_0)
	end

	if slot0.mode == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
		table.insert(slot1, 1, slot16_0)
	end

	slot7 = slot13_0

	table.insert(slot1, 1, slot7)

	slot0.classifyIds = slot1

	for slot7, slot8 in ipairs(slot0.classifyIds) do
		if slot8 == slot13_0 then
			table.insert(slot0.classifyNames, i18n("shop_filter_all"))
		elseif slot8 == slot14_0 or slot8 == slot16_0 then
			table.insert(slot0.classifyNames, i18n("shop_filter_trial"))
		elseif slot8 == slot15_0 then
			table.insert(slot0.classifyNames, i18n("shop_filter_retro"))
		else
			table.insert(slot0.classifyNames, pg.skin_page_template[slot8].name)
		end
	end
end

slot0_0.GetShopTypeIdBySkinId = function(slot0, slot1)
	slot2 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if not slot0.shopTypeIdList then
		slot0.shopTypeIdList = {}
	end

	if slot0.shopTypeIdList[slot1] then
		return slot0.shopTypeIdList[slot1]
	end

	for slot6, slot7 in pairs(slot2) do
		for slot11, slot12 in ipairs(slot7) do
			slot0.shopTypeIdList[slot12] = slot6

			if slot12 == slot1 then
				return slot6
			end
		end
	end
end

slot0_0.OnShopping = function(slot0, slot1)
	if not slot0.showingCommodity then
		return
	end

	if slot0.purchaseView and slot0.purchaseView:GetLoaded() then
		slot0.purchaseView:Hide()
	end

	if slot0.showingCommodity.id == slot1 then
		slot0.pendingSelectId = slot0:GetNextCommodityIndex(slot1)

		slot0:GetAllCommodities()
		slot0:Refresh(false)
	end
end

slot0_0.OnFurnitureUpdate = function(slot0, slot1)
	local slot2
	if not slot0.showingCommodity then
		return
	end

	slot2 = slot0.showingCommodity.id

	if Goods.ExistFurniture(slot2) and Goods.Id2FurnitureId(slot2) == slot1 then
		slot0:GetAllCommodities()
		slot0:Refresh(true)
	end
end

slot0_0.CheckDownloadSkinList = function(slot0, slot1)
	local slot2
	slot2 = {}

	if not slot0.commodities then
		slot0.commodities = {}
	end

	for slot6, slot7 in ipairs(slot0.commodities) do
		PaintingGroupConst.AddPaintingNameBySkinID(slot2, slot7:getSkinId())
	end

	PaintingGroupConst.PaintingDownload({
		showMask = true,
		isShowBox = true,
		paintingNameList = slot2,
		finishFunc = slot1
	})
end

slot0_0.willExit = function(slot0)
	slot0._isDispose = true

	slot0:ClearCards()

	slot0.spriteCache = nil

	ClearLScrollrect(slot0.scrollrect)
	ClearLScrollrect(slot0.scrollrect)
	pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

	if slot0.voucherMsgBox then
		slot0.voucherMsgBox:Destroy()

		slot0.voucherMsgBox = nil
	end

	if slot0.skinCouponMultiMsgBox then
		slot0.skinCouponMultiMsgBox:Destroy()

		slot0.skinCouponMultiMsgBox = nil
	end

	if slot0.voucherMulOpMsgBox then
		slot0.voucherMulOpMsgBox:Destroy()

		slot0.voucherMulOpMsgBox = nil
	end

	if slot0.skinCouponMultiMsgBox then
		slot0.skinCouponMultiMsgBox:Destroy()

		slot0.skinCouponMultiMsgBox = nil
	end

	if slot0.purchaseView then
		slot0.purchaseView:Destroy()

		slot0.purchaseView = nil
	end

	for slot4, slot5 in pairs(slot0.downloads) do
		slot5:Dispose()
	end

	slot0.downloads = {}

	slot0:ClearPainting(false, slot0.paintingState)

	if slot0.interactionPreview then
		slot0.interactionPreview:Dispose()

		slot0.interactionPreview = nil
	end

	slot0:disposeEvent()
	slot0:ClearTimer()
	slot0:ReturnChar()
	slot0._paintingManager:Dispose()
	slot0:UnOverlay()
end

slot0_0.GetNextCommodityIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6.id == slot1 then
			if slot5 == #slot0.displays then
				return slot1
			end

			return slot0.displays[slot5 + 1].id
		end
	end
end

slot0_0.onBackPressed = function(slot0)
	pg.m02:sendNotification(NewShopMainScene.CLOSE_VIEW)
end

return slot0_0
