local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
slot0_0 = class("NewSkinShopScene", import("view.base.BaseUI"))
slot0_0.MODE_OVERVIEW = 1
slot0_0.MODE_EXPERIENCE = 2
slot0_0.MODE_EXPERIENCE_FOR_ITEM = 3
slot1_0 = -1
slot2_0 = -2
slot3_0 = -3
slot4_0 = -4
slot0_0.PAGE_RETURN = slot3_0
slot5_0 = 9999
slot6_0 = 9997
slot7_0 = 9998
slot0_0.PAGE_ALL = slot1_0
slot0_0.optionsPath = {
	"overlay/blur_panel/adapt/top/option"
}

slot0_0.getUIName = function(slot0)
	return "NewSkinShopUI"
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.ResUISettings = function(slot0)
	return {
		anim = true,
		showType = PlayerResUI.TYPE_GEM
	}
end

slot0_0.GetAllCommodity = function(slot0)
	local slot1
	slot1 = getProxy(ShipSkinProxy):GetAllSkins()

	if LOCK_SKIN_US then
		local slot3_1
		slot3_1 = pg.gameset.levellimit_skintype.description

		if getProxy(PlayerProxy):getData().level <= pg.gameset.levellimit_skintype.key_value then
			slot1 = _.filter(slot1, function (slot0)
				return table.contains(slot3_1, pg.ship_skin_template[slot0:getSkinId()].shop_type_id)
			end)
		end
	end

	return slot1
end

slot0_0.GetPlayer = function(slot0)
	return getProxy(PlayerProxy):getRawData()
end

slot0_0.GetShopTypeIdBySkinId = function(slot0, slot1)
	local slot2
	slot2 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if not slot0_0.shopTypeIdList then
		slot0_0.shopTypeIdList = {}
	end

	if slot0_0.shopTypeIdList[slot1] then
		return slot0_0.shopTypeIdList[slot1]
	end

	for slot6, slot7 in pairs(slot2) do
		for slot11, slot12 in ipairs(slot7) do
			slot0_0.shopTypeIdList[slot12] = slot6

			if slot12 == slot1 then
				return slot6
			end
		end
	end
end

slot0_0.GetSkinClassify = function(slot0, slot1, slot2)
	local slot3, slot4, slot10, slot11, slot5_1
	slot3 = {}
	slot4 = {}

	for slot8, slot9 in ipairs(slot1) do
		slot10 = slot0:GetShopTypeIdBySkinId(slot9:getSkinId())
		slot11 = slot10 == 0 and slot5_0
		slot11 = slot11 or slot10
		slot4[slot11] = (slot4[slot11] or 0) + 1
	end

	slot5_1 = {}

	for slot9, slot10 in ipairs(slot0:GetReturnSkins()) do
		slot5_1[slot10] = true
	end

	if underscore.any(slot1, function (slot0)
		return slot5_1[slot0.id]
	end) then
		table.insert(slot3, slot3_0)
	end

	for slot9, slot10 in ipairs(pg.skin_page_template.all) do
		if slot10 ~= slot6_0 and slot10 ~= slot7_0 and (slot4[slot10] or 0) > 0 then
			table.insert(slot3, slot10)
		end
	end

	if slot2 == slot0_0.MODE_EXPERIENCE then
		table.insert(slot3, 1, slot2_0)
	end

	if slot2 == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
		table.insert(slot3, 1, slot4_0)
	end

	table.insert(slot3, 1, slot1_0)

	return slot3
end

slot0_0.GetReturnSkins = function(slot0)
	if not slot0.returnSkins then
		slot0.returnSkins = getProxy(ShipSkinProxy):GetEncoreSkins()
	end

	return slot0.returnSkins
end

slot0_0.GetReturnSkinMap = function(slot0)
	if not slot0.encoreSkinMap then
		slot0.encoreSkinMap = {}

		for slot5, slot6 in ipairs(slot0:GetReturnSkins()) do
			slot0.encoreSkinMap[slot6] = true
		end
	end

	return slot0.encoreSkinMap
end

slot0_0.OnFurnitureUpdate = function(slot0, slot1)
	local slot2
	if not slot0.mainView.commodity then
		return
	end

	slot2 = slot0.mainView.commodity.id

	if Goods.ExistFurniture(slot2) and Goods.Id2FurnitureId(slot2) == slot1 then
		slot0.mainView:Flush(slot0.mainView.commodity)
	end
end

slot0_0.OnShopping = function(slot0, slot1_1)
	local slot2, slot3
	if not slot0.mainView.commodity then
		return
	end

	slot0.mainView:ClosePurchaseView()

	if slot0.mainView.commodity.id == slot1_1 then
		slot2 = slot0:GetAllCommodity()
		slot3 = _.detect(slot2, function (slot0)
			return slot0.id == slot1_1
		end)

		if slot3 then
			slot0.mainView:Flush(slot3)
		end

		slot0:UpdateCouponBtn()
		slot0:UpdateVoucherBtn()
		slot0:UpdateCommodities(slot2, false)

		slot0.commodities = slot2
	end
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.cgGroup = slot0_1._tf:GetComponent(typeof(CanvasGroup))
	slot0_1.backBtn = slot0_1._tf:Find("overlay/blur_panel/adapt/top/back_btn")
	slot0_1.atlasBtn = slot0_1._tf:Find("overlay/bottom/bg/atlas")
	slot0_1.prevBtn = slot0_1._tf:Find("overlay/bottom/bg/left_arr")
	slot0_1.nextBtn = slot0_1._tf:Find("overlay/bottom/bg/right_arr")
	slot0_1.live2dFilter = slot0_1._tf:Find("overlay/blur_panel/adapt/top/live2d")
	slot0_1.live2dFilterSel = slot0_1.live2dFilter:Find("selected")
	slot0_1.indexBtn = slot0_1._tf:Find("overlay/blur_panel/adapt/top/index_btn")
	slot0_1.indexBtnSel = slot0_1.indexBtn:Find("sel")
	slot0_1.inptuTr = slot0_1._tf:Find("overlay/blur_panel/adapt/top/search")
	slot0_1.changeBtn = slot0_1._tf:Find("overlay/blur_panel/adapt/top/change_btn")

	setText(slot0_1.inptuTr:Find("holder"), i18n("skinatlas_search_holder"))

	slot0_1.couponTr = slot0_1._tf:Find("overlay/blur_panel/adapt/top/discount/coupon")
	slot0_1.couponSelTr = slot0_1.couponTr:Find("selected")
	slot0_1.voucherTr = slot0_1._tf:Find("overlay/blur_panel/adapt/top/discount/voucher")
	slot0_1.voucherSelTr = slot0_1.voucherTr:Find("selected")
	slot0_1.rollingCircleRect = RollingCircleRect.New(slot0_1._tf:Find("overlay/left/mask/content/0"), slot0_1._tf:Find("overlay/left"))

	slot0_1.rollingCircleRect:SetCallback(slot0_1, slot0_0.OnSelectSkinPage, slot0_0.OnConfirmSkinPage)

	slot0_1.rollingCircleMaskTr = slot0_1._tf:Find("overlay/left")
	slot0_1.mainView = NewSkinShopMainView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.title = slot0_1._tf:Find("overlay/blur_panel/adapt/top/title"):GetComponent(typeof(Image))
	slot0_1.titleEn = slot0_1._tf:Find("overlay/blur_panel/adapt/top/title_en"):GetComponent(typeof(Image))
	slot0_1.scrollrect = slot0_1._tf:Find("overlay/bottom/scroll"):GetComponent("LScrollRect")
	slot0_1.scrollrect.isNewLoadingMethod = true

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot1 = slot0_1._tf
	slot0_1.emptyTr = slot1:Find("bgs/empty")
	slot0_1.defaultIndex = {
		typeIndex = ShipIndexConst.TypeAll,
		campIndex = ShipIndexConst.CampAll,
		rarityIndex = ShipIndexConst.RarityAll,
		extraIndex = SkinIndexLayer.ExtraALL
	}
	Input.multiTouchEnabled = false
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.atlasBtn, function ()
		slot0_1:emit(NewSkinShopMediator.ON_ATLAS)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevBtn, function ()
		slot0_1:OnPrevCommodity()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:OnNextCommodity()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(NewSkinShopMediator.ON_INDEX, {
			OnFilter = function (slot0)
				slot0_1:OnFilter(slot0)
			end,
			defaultIndex = slot0_1.defaultIndex
		})
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.inptuTr, function ()
		slot0_1:OnSearch()
	end)
	onToggle(slot0_1, slot0_1.changeBtn, function (slot0)
		if slot0 and getInputText(slot0_1.inptuTr) ~= "" then
			setInputText(slot0_1.inptuTr, "")
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.live2dFilter, function ()
		slot0_1.defaultIndex.extraIndex = slot0_1.defaultIndex.extraIndex == SkinIndexLayer.ExtraL2D and SkinIndexLayer.ExtraALL or SkinIndexLayer.ExtraL2D

		slot0_1:OnFilter(slot0_1.defaultIndex)
	end, SFX_PANEL)

	slot0_1.isFilterCoupon = false

	onButton(slot0_1, slot0_1.couponTr, function ()
		if not SkinCouponActivity.StaticExistActivityAndCoupon() then
			slot0_1.isFilterCoupon = false

			slot0_1:UpdateCouponBtn()
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1.isFilterCoupon = not slot0_1.isFilterCoupon

		setActive(slot0_1.couponSelTr, slot0_1.isFilterCoupon)
		slot0_1:OnFilter(slot0_1.defaultIndex)
	end, SFX_PANEL)

	slot0_1.isFilterVoucher = false

	onButton(slot0_1, slot0_1.voucherTr, function ()
		slot0_1.isFilterVoucher = not slot0_1.isFilterVoucher

		setActive(slot0_1.voucherSelTr, slot0_1.isFilterVoucher)
		slot0_1:OnFilter(slot0_1.defaultIndex)
	end, SFX_PANEL)
	slot0_1:SetUp()
	getProxy(CommanderManualProxy):TaskProgressAdd(2021, 1)
end

slot0_0.UpdateCouponBtn = function(slot0)
	local slot1
	slot1 = SkinCouponActivity.StaticExistActivityAndCoupon() and (not slot0.contextData.mode or slot0.contextData.mode == slot0_0.MODE_OVERVIEW)
	slot0.isFilterCoupon = tobool(slot0.isFilterCoupon) and slot1
	slot0.couponTr.localScale = slot1 and Vector3(1, 1, 1) or Vector3(0, 0, 0)
end

slot0_0.UpdateVoucherBtn = function(slot0)
	local slot2
	slot2 = #getProxy(BagProxy):GetSkinShopDiscountItemList() > 0 and (not slot0.contextData.mode or slot0.contextData.mode == slot0_0.MODE_OVERVIEW)
	slot0.isFilterVoucher = tobool(slot0.isFilterVoucher) and slot2
	slot0.voucherTr.localScale = slot2 and Vector3(1, 1, 1) or Vector3(0, 0, 0)
end

slot0_0.OnSelectSkinPage = function(slot0, slot1)
	if slot0.selectedSkinPageItem then
		setActive(slot0.selectedSkinPageItem._tr:Find("selected"), false)
		setActive(slot0.selectedSkinPageItem._tr:Find("name"), true)
	end

	setActive(slot1._tr:Find("selected"), true)
	setActive(slot1._tr:Find("name"), false)

	slot0.selectedSkinPageItem = slot1
end

slot0_0.OnConfirmSkinPage = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetID()

	if slot0.skinPageID ~= slot2 then
		slot0.skinPageID = slot2

		if slot0.commodities then
			slot0:UpdateCommodities(slot0.commodities, true)
		end
	end
end

slot0_0.OnFilter = function(slot0, slot1)
	slot0.defaultIndex = {
		typeIndex = slot1.typeIndex,
		campIndex = slot1.campIndex,
		rarityIndex = slot1.rarityIndex,
		extraIndex = slot1.extraIndex
	}

	setActive(slot0.live2dFilterSel, slot1.extraIndex == SkinIndexLayer.ExtraL2D)

	if slot0.commodities then
		slot0:UpdateCommodities(slot0.commodities, true)
	end

	setActive(slot0.indexBtnSel, slot1.typeIndex ~= ShipIndexConst.TypeAll or slot1.campIndex ~= ShipIndexConst.CampAll or slot1.rarityIndex ~= ShipIndexConst.RarityAll or slot1.extraIndex ~= SkinIndexLayer.ExtraALL)
end

slot0_0.OnSearch = function(slot0)
	if slot0.commodities then
		slot0:UpdateCommodities(slot0.commodities, true)
	end
end

slot0_0.GetDefaultPage = function(slot0, slot1)
	if slot1 == slot0_0.MODE_EXPERIENCE then
		return slot2_0
	elseif slot1 == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
		return slot4_0
	else
		return slot0.contextData.page and slot0.contextData.page or slot1_0
	end
end

slot0_0.SetUp = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.mode
	slot1_1 = slot1_1 or slot0_0.MODE_OVERVIEW
	slot0_1.mode = slot1_1
	slot2_1 = slot0_1:GetAllCommodity()
	slot0_1.cgGroup.blocksRaycasts = false

	slot0_1:UpdateTitle(slot1_1)
	slot0_1:UpdateCouponBtn()
	slot0_1:UpdateVoucherBtn()
	setActive(slot0_1.rollingCircleMaskTr, slot1_1 == slot0_0.MODE_OVERVIEW)

	if slot1_1 == slot0_0.MODE_EXPERIENCE or slot1_1 == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
		getProxy(SettingsProxy):SetNextTipTimeLimitSkinShop()
	end

	slot0_1.skinPageID = slot0_1:GetDefaultPage(slot1_1)

	parallelAsync({
		function (slot0)
			slot0_1:InitSkinClassify(slot2_1, slot1_1, slot0)
		end,
		function (slot0)
			seriesAsync({
				function (slot0)
					onNextTick(slot0)
				end,
				function (slot0)
					if slot0_1.exited then
						return
					end

					slot0_1:UpdateCommodities(slot2_1, true, slot0)
				end
			}, slot0)
		end
	}, function ()
		slot0_1.commodities = slot2_1
		slot0_1.cgGroup.blocksRaycasts = true
	end)
end

slot0_0.UpdateTitle = function(slot0, slot1)
	slot0.title.sprite = GetSpriteFromAtlas("ui/SkinShopUI_atlas", ({
		"huanzhuangshagndian",
		"title_01",
		"title_01"
	})[slot1])

	slot0.title:SetNativeSize()

	slot0.titleEn.sprite = GetSpriteFromAtlas("ui/SkinShopUI_atlas", ({
		"huanzhuangshagndian_en",
		"title_en_01",
		"title_en_01"
	})[slot1])

	slot0.titleEn:SetNativeSize()
end

slot8_0 = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2 = pg.skin_page_template
	slot3 = slot1_1:GetID()
	slot4, slot5 = nil

	if slot3 == slot1_0 or slot3 == slot2_0 or slot3 == slot4_0 then
		slot5 = "ALL"
		slot4 = "text_all"
	elseif slot3 == slot3_0 then
		slot5 = "RETURN"
		slot4 = "text_fanchang"
	else
		slot5 = slot2[slot3].english_name
		slot4 = "text_" .. slot2[slot3].res
	end

	LoadSpriteAtlasAsync("SkinClassified", slot4 .. "01", function (slot0)
		local slot1
		if slot0_1.exited then
			return
		end

		slot1 = slot1_1._tr:Find("name"):GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()
	end)
	LoadSpriteAtlasAsync("SkinClassified", slot4, function (slot0)
		local slot1
		if slot0_1.exited then
			return
		end

		slot1 = slot1_1._tr:Find("selected/Image"):GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()
	end)
	setText(slot1_1._tr:Find("eng"), slot5)
end

slot0_0.InitSkinClassify = function(slot0_1, slot1, slot2, slot3_1)
	local slot5, slot4_1
	slot4_1 = slot0_1:GetSkinClassify(slot1, slot2)
	slot5 = {}

	for slot9_1, slot10_1 in ipairs(slot4_1) do
		table.insert(slot5, function (slot0)
			if slot0_1.exited then
				return
			end

			slot8_0(slot0_1, slot0_1.rollingCircleRect:AddItem(slot10_1))

			if (slot9_1 - 1) % 5 == 0 or slot9_1 == #slot4_1 then
				onNextTick(slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot5, function ()
		if slot0_1.exited then
			return
		end

		slot0_1.rollingCircleRect:ScrollTo(slot0_1.skinPageID)
		slot3_1()
	end)
end

slot9_0 = function(slot0_1)
	if not slot0_0.cacheSkinExperienceItems then
		slot0_0.cacheSkinExperienceItems = getProxy(BagProxy):GetSkinExperienceItems()
	end

	return _.any(slot0_0.cacheSkinExperienceItems, function (slot0)
		return slot0:CanUseForShop(slot0_1)
	end)
end

slot0_0.IsType = function(slot0, slot1, slot2)
	local slot3
	if slot2:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		if slot0.mode == slot0_0.MODE_EXPERIENCE_FOR_ITEM then
			return slot1 == slot4_0 and slot9_0(slot2.id)
		else
			return slot1 == slot2_0
		end
	elseif slot1 == slot1_0 then
		return true
	elseif slot1 == slot3_0 and slot0:GetReturnSkinMap()[slot2.id] then
		return true
	else
		slot3 = slot0:GetShopTypeIdBySkinId(slot2:getSkinId())

		return (slot3 == 0 and slot5_0 or slot3) == slot1
	end

	return false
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

slot0_0.IsAllFilter = function(slot0, slot1)
	return slot1.typeIndex == ShipIndexConst.TypeAll and slot1.campIndex == ShipIndexConst.CampAll and slot1.rarityIndex == ShipIndexConst.RarityAll and slot1.extraIndex == SkinIndexLayer.ExtraALL
end

slot0_0.IsFilterType = function(slot0, slot1, slot2)
	local slot4, slot5, slot8, slot9, slot10, slot11
	if slot0:IsAllFilter(slot1) then
		return true
	end

	slot4 = ShipSkin.New({
		id = slot2:getSkinId()
	})
	slot5 = slot4:GetDefaultShipConfig()

	if not slot5 then
		return false
	end

	slot6 = slot0:ToVShip(slot5)
	slot8 = ShipIndexConst.filterByCamp(slot6, slot1.campIndex)
	slot9 = ShipIndexConst.filterByRarity(slot6, slot1.rarityIndex)
	slot11 = slot4
	slot10 = SkinIndexLayer.filterByExtra(slot11, slot1.extraIndex)

	return ShipIndexConst.filterByType(slot6, slot1.typeIndex) and slot8 and slot9 and slot10
end

slot0_0.IsSearchType = function(slot0, slot1, slot2)
	if not slot1 or slot1 == "" then
		return true
	end

	return ShipSkin.New({
		id = slot2:getSkinId()
	}):IsMatchKey(slot1)
end

slot10_0 = function(slot0, slot1, slot2)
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
			return slot10_0(slot1, slot2, slot3)
		else
			return slot6 < slot7
		end
	else
		return slot5 < slot4
	end
end

slot0_0.IsCouponType = function(slot0, slot1, slot2)
	if slot1 and not SkinCouponActivity.GetBestReadySkinCouponAct(slot2.id) then
		return false
	end

	return true
end

slot0_0.IsVoucherType = function(slot0, slot1, slot2)
	if slot1 and not slot2 then
		return false
	end

	return true
end

slot0_0.UpdateCommodities = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot7, slot11, slot13, slot6_1
	slot0_1:ClearCards()

	slot0_1.cards = {}
	slot0_1.displays = {}
	slot0_1.canUseVoucherCache = {}
	slot4 = getInputText(slot0_1.inptuTr)
	slot5 = getProxy(BagProxy):GetSkinShopDiscountItemList()

	for slot9, slot10 in ipairs(slot1) do
		slot11 = slot10:StaticCanUseVoucherType(slot5)

		if slot0_1:IsType(slot0_1.skinPageID, slot10) and slot0_1:IsFilterType(slot0_1.defaultIndex, slot10) and slot0_1:IsSearchType(slot4, slot10) and slot0_1:IsCouponType(slot0_1.isFilterCoupon, slot10) and slot0_1:IsVoucherType(slot0_1.isFilterVoucher, slot11) then
			table.insert(slot0_1.displays, slot10)
		end

		slot0_1.canUseVoucherCache[slot10.id] = slot11
	end

	slot6_1 = {}

	for slot10, slot11 in ipairs(slot0_1.displays) do
		slot13 = 0

		if not (slot11.type == Goods.TYPE_ACTIVITY or slot11.type == Goods.TYPE_ACTIVITY_EXTRA) then
			slot13 = slot11:GetPrice()
		end

		slot6_1[slot11.id] = slot13
	end

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot0_1:Sort(slot0, slot1, slot6_1)
	end)

	if slot2 then
		slot0_1.triggerFirstCard = true

		slot0_1.scrollrect:SetTotalCount(#slot0_1.displays, 0)
	else
		slot0_1.scrollrect:SetTotalCount(#slot0_1.displays)
	end

	slot7 = #slot0_1.displays <= 0

	setActive(slot0_1.emptyTr, slot7)

	if slot7 then
		slot0_1.mainView:Flush(nil)
	end

	if slot3 then
		slot3()
	end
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

	slot3:Update(slot4, slot0.selectedId == slot4.id, slot0:GetReturnSkinMap()[slot4.id])

	if slot0.triggerFirstCard and slot1 == 0 then
		slot0.triggerFirstCard = nil

		triggerButton(slot3._go)
	end
end

slot0_0.GCHandle = function(slot0)
	slot0_0.GCCNT = (slot0_0.GCCNT or 0) + 1

	if slot0_0.GCCNT == 3 then
		gcAll()

		slot0_0.GCCNT = 0
	end
end

slot0_0.UpdateMainView = function(slot0, slot1)
	slot0.mainView:Flush(slot1)
end

slot0_0.GetCommodityIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6.id == slot1 then
			return slot5
		end
	end
end

slot0_0.OnPrevCommodity = function(slot0)
	local slot1
	if not slot0.selectedId then
		return
	end

	slot1 = slot0:GetCommodityIndex(slot0.selectedId)

	if slot1 - 1 > 0 then
		slot0:TriggerCommodity(slot1, -1)
	end
end

slot0_0.OnNextCommodity = function(slot0)
	local slot1
	if not slot0.selectedId then
		return
	end

	slot1 = slot0:GetCommodityIndex(slot0.selectedId)

	if slot1 + 1 <= #slot0.displays then
		slot0:TriggerCommodity(slot1, 1)
	end
end

slot0_0.CheckCardBound = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = getBounds(slot0.scrollrect.gameObject.transform)

	if slot3 then
		if getBounds(slot2._tf).size.x < math.ceil(getBounds(slot1._tf):GetMax().x - slot5:GetMax().x) then
			slot0.scrollrect:SetNormalizedPosition(slot0.scrollrect.value - (slot0.scrollrect:HeadIndexToValue(slot4 - 1) - slot0.scrollrect:HeadIndexToValue(slot4)), 0)
		end
	else
		slot6 = getBounds(slot1._tf)

		if getBounds(slot1._tf.parent):GetMin().x < slot5:GetMin().x and slot6:GetMin().x < slot5:GetMin().x then
			slot0.scrollrect:SetNormalizedPosition(slot0.scrollrect:HeadIndexToValue(slot4 - 1), 0)
		end
	end
end

slot0_0.TriggerCommodity = function(slot0, slot1, slot2)
	slot3 = slot0.displays[slot1]
	slot4 = slot0.displays[slot1 + slot2]
	slot5, slot6 = nil

	for slot10, slot11 in pairs(slot0.cards) do
		if slot11._tf.gameObject.name ~= "-1" then
			if slot11.commodity.id == slot4.id then
				slot5 = slot11
			elseif slot11.commodity.id == slot3.id then
				slot6 = slot11
			end
		end
	end

	if slot5 then
		triggerButton(slot5._tf)
	end

	if slot5 and slot6 then
		slot0:CheckCardBound(slot5, slot6, slot2 > 0, slot1 + slot2)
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

slot0_0.willExit = function(slot0)
	slot0:ClearCards()
	ClearLScrollrect(slot0.scrollrect)

	if slot0.rollingCircleRect then
		slot0.rollingCircleRect:Dispose()

		slot0.rollingCircleRect = nil
	end

	Input.multiTouchEnabled = true

	if slot0.mainView then
		slot0.mainView:Dispose()

		slot0.mainView = nil
	end

	slot0_0.shopTypeIdList = nil
	slot0_0.cacheSkinExperienceItems = nil
end

return slot0_0
