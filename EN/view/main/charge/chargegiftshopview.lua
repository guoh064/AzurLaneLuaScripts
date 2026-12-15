slot0 = class("ChargeGiftShopView", import("...base.BaseSubView"))
slot0.ShowPickUp = false

slot0.getUIName = function(slot0)
	return "ChargeGiftShopUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:Show()
end

slot0.OnDestroy = function(slot0)
	slot1 = pairs
	slot2 = slot0.chargeCardTable or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0:removeUpdateTimer()
end

slot0.initData = function(slot0)
	slot0.giftGoodsVOListForShow = {}
	slot0.packageSortList = {
		0
	}
	slot0.prevBtn = nil
	slot0.selectedPackageType = nil
	slot0.updateTime = nil
	slot0.updateTimer = nil
	slot0.player = getProxy(PlayerProxy):getData()

	slot0:updateData()
end

slot0.initUI = function(slot0)
	slot0.emptyGo = slot0._tf:Find("emptyText")

	setText(slot0.emptyGo, i18n("shop_pack_empty"))

	slot0.lScrollRect = GetComponent(slot0._tf:Find("lScrollRect"), "LScrollRect")
	slot0.chargeCardTable = {}

	slot0:initScrollRect()
	slot0:initToggleList()
	slot0:updateToggleList()
	slot0:updateScrollRect()
	triggerButton(slot0._tf:Find("toggleGroup"):GetChild(0))
end

slot0.GetViewSkinWrap = function(slot0)
	return ChargeScene.TYPE_GIFT
end

slot0.initScrollRect = function(slot0_1, slot1, slot2, slot3)
	local slot4_1
	slot0_1.chargeCardTable = {}

	slot4_1 = function(slot0)
		local slot1_2
		slot1_2 = ChargeCard.New(slot0)

		onButton(slot0_1, slot1_2.tr, function ()
			local slot1
			if slot1_2.goods:isChargeType() then
				slot1 = slot1_2.goods
				slot1 = slot1:getShowType()

				switch(slot1, {
					[Goods.SHOW_TYPE_TECH] = function ()
						slot0_1:emit(NewShopMainMediator.OPEN_TEC_SHIP_GIFT_SELL_LAYER, slot1_2.goods, slot0_1.chargedList)
					end,
					[Goods.SHOW_TYPE_BATTLE_UI] = function ()
						slot0_1:emit(NewShopMainMediator.OPEN_BATTLE_UI_SELL_LAYER, slot1_2.goods, slot0_1.chargedList)
					end
				}, function ()
					slot0_1:confirm(slot1_2.goods)
				end)
			else
				slot0_1:confirm(slot1_2.goods)
			end
		end, SFX_PANEL)
		onButton(slot0_1, slot1_2.viewBtn, function ()
			local slot0, slot1
			if not slot1_2.goods:isChargeType() then
				return
			end

			slot0 = slot1_2.goods:GetSkinProbability()
			slot1 = getProxy(ShipSkinProxy):GetProbabilitySkins(slot0)

			if #slot0 <= 0 or #slot0 ~= #slot1 then
				slot0_1:emit(BaseUI.ON_DROP, slot1_2.goods:GetSkinProbabilityItem())
			else
				slot0_1:emit(NewShopMainMediator.VIEW_SKIN_PROBABILITY, slot1_2.goods.id, slot0_1:GetViewSkinWrap())
			end
		end, SFX_PANEL)

		slot0_1.chargeCardTable[slot0] = slot1_2
	end

	slot0_1.lScrollRect.onInitItem = slot4_1

	slot0_1.lScrollRect.onUpdateItem = function(slot0, slot1)
		local slot2, slot3
		slot2 = slot0_1.chargeCardTable[slot1]

		if not slot2 then
			slot4_1(slot1)

			slot2 = slot0_1.chargeCardTable[slot1]
		end

		slot3 = slot0_1.filterList[slot0 + 1]

		if slot3 then
			slot2:update(slot3, slot0_1.player, slot0_1.firstChargeIds)
		end
	end
end

slot0.updateToggleList = function(slot0)
	slot0.uiToggleList:align(#slot0.packageSortList)
end

slot0.updateScrollRect = function(slot0)
	slot0.filterList = slot0:getFilterList()
	slot0.lScrollRect.enabled = true

	slot0.lScrollRect:SetTotalCount(#slot0.filterList, slot0.lScrollRect.value)
	setActive(slot0.emptyGo, #slot0.filterList <= 0)
end

slot0.confirm = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot4_1
	if not slot1_1 then
		return
	end

	slot1_1 = Clone(slot1_1)

	if slot1_1:isChargeType() then
		slot3 = table.contains(slot0_1.firstChargeIds, slot1_1.id) or slot1_1:firstPayDouble()
		slot4_1 = slot3 and 4 or slot1_1:getConfig("tag")

		if slot1_1:isMonthCard() or slot1_1:isGiftBox() or slot1_1:isItemBox() or slot1_1:isPassItem() then
			slot5 = slot1_1:GetExtraServiceItem()
			slot6 = slot1_1:GetExtraDrop()
			slot7 = slot1_1:GetBonusItem()
			slot8, slot9 = nil

			if slot1_1:isPassItem() then
				slot8 = i18n("battlepass_pay_tip")
			elseif slot1_1:isMonthCard() then
				slot8 = i18n("charge_title_getitem_month")
				slot9 = i18n("charge_title_getitem_soon")
			else
				slot8 = i18n("charge_title_getitem")
			end

			slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_ITEM_PANEL, {
				isChargeType = true,
				commodity = slot1_1,
				infoTip = slot1_1:GetInfoTip(),
				icon = "chargeicon/" .. slot1_1:getConfig("picture"),
				name = slot1_1:getConfig("name_display"),
				tipExtra = slot8,
				extraItems = slot5,
				price = slot1_1:getConfig("money"),
				isLocalPrice = slot1_1:IsLocalPrice(),
				tagType = slot4_1,
				isMonthCard = slot1_1:isMonthCard(),
				tipBonus = slot9,
				bonusItem = slot7,
				extraDrop = slot6,
				descExtra = slot1_1:getConfig("descrip_extra"),
				limitArgs = slot1_1:getConfig("limit_args"),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_BIRTHDAY)
					else
						slot0_1:emit(NewShopMainMediator.CHARGE, slot1_1.id)
					end
				end
			})
		elseif slot1_1:isGem() then
			slot6 = slot1_1:getConfig("gem")

			slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_ITEM_BOX, {
				isChargeType = true,
				commodity = slot1_1,
				icon = "chargeicon/" .. slot1_1:getConfig("picture"),
				name = slot1_1:getConfig("name_display"),
				price = slot1_1:getConfig("money"),
				isLocalPrice = slot1_1:IsLocalPrice(),
				tagType = slot4_1,
				normalTip = i18n("charge_start_tip", slot1_1:getConfig("money"), slot3 and slot6 + slot1_1:getConfig("gem") or slot6 + slot1_1:getConfig("extra_gem")),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_BIRTHDAY)
					else
						slot0_1:emit(NewShopMainMediator.CHARGE, slot1_1.id)
					end
				end
			})
		end
	elseif slot1_1:isActGiftPackage() then
		slot0_1:emit(NewShopMainMediator.OPEN_GIFT_ACT_LAYER, slot1_1:getBindActivity().id)
	else
		slot2 = {}
		slot4_1 = Item.getConfigData(slot1_1:getConfig("effect_args")[1])
		slot5 = slot4_1.display_icon

		if type(slot5) == "table" then
			for slot9, slot10 in ipairs(slot5) do
				table.insert(slot2, Drop.New({
					type = slot10[1],
					id = slot10[2],
					count = slot10[3]
				}))
			end
		end

		slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_ITEM_PANEL, {
			isLocalPrice = false,
			isChargeType = false,
			isMonthCard = false,
			commodity = slot1_1,
			icon = slot4_1.icon,
			name = slot4_1.name,
			tipExtra = i18n("charge_title_getitem"),
			extraItems = slot2,
			price = slot1_1:getConfig("resource_num"),
			tagType = slot1_1:getConfig("tag"),
			onYes = function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("charge_scene_buy_confirm", slot1_1:getConfig("resource_num"), slot4_1.name),
					onYes = function ()
						slot0_1:emit(NewShopMainMediator.BUY_ITEM, slot1_1.id, 1)
					end
				})
			end
		})
	end
end

slot0.initToggleList = function(slot0_1)
	local slot1, slot2, slot3
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.uiToggleList = UIItemList.New(slot2:Find("toggleGroup"), slot3:Find("toggleGroup/Toggle"))
	slot1 = slot0_1.uiToggleList

	slot1:make(function (slot0, slot1_2, slot2_2)
		local slot3
		if slot0 == UIItemList.EventInit then
			slot3 = slot0_1.packageSortList[slot1_2 + 1]

			setText(slot2_2:Find("selected/Label"), i18n(string.format("shop_package_sort_%s", slot3)))
			setText(slot2_2:Find("selected/enText"), i18n(string.format("shop_package_sort_en_%s", slot3)))
			setText(slot2_2:Find("unselected/Label"), i18n(string.format("shop_package_sort_%s", slot3)))
			setActive(slot2_2:Find("unselected"), true)
			setActive(slot2_2:Find("selected"), false)
		elseif slot0 == UIItemList.EventUpdate then
			onButton(slot0_1, slot2_2, function ()
				local slot0
				slot0 = slot0_1.packageSortList[slot1_2 + 1]

				if slot0_1.selectedPackageType == slot0 then
					return
				end

				setActive(slot2_2:Find("unselected"), false)
				setActive(slot2_2:Find("selected"), true)

				if slot0_1.prevBtn then
					setActive(slot0_1.prevBtn:Find("unselected"), true)
					setActive(slot0_1.prevBtn:Find("selected"), false)
				end

				slot0_1.prevBtn = slot2_2
				slot0_1.selectedPackageType = slot0

				slot0_1:updateScrollRect()
			end, SFX_PANEL)
		end
	end)
end

slot0.sortGiftGoodsVOList = function(slot0)
	local slot1, slot2, slot5, slot8, slot9, slot11, slot3_1, slot4_1
	slot1 = nil
	slot0.giftGoodsVOListForShow, slot3_1 = getProxy(ShopsProxy):GetAllShowGiftPackages(slot0.ShowPickUp)
	slot0.packageSortList = {
		0
	}
	slot2 = {
		[0] = true
	}

	for slot6, slot7 in ipairs(slot3_1) do
		slot8, slot9 = pg.TimeMgr.GetInstance():inTime(slot7:getConfig("time"))

		if slot9 then
			slot0:addUpdateTimer(slot9)
		end
	end

	for slot6, slot7 in ipairs(slot0.giftGoodsVOListForShow) do
		if not slot7:isChargeType() then
			slot8, slot9 = pg.TimeMgr.GetInstance():inTime(slot7:getConfig("time"))

			if slot9 then
				slot0:addUpdateTimer(slot9)
			end
		end

		slot8 = slot7:getConfig("package_sort_id")

		if not slot2[slot8] then
			slot2[slot8] = true

			table.insert(slot0.packageSortList, slot8)
		end
	end

	table.sort(slot0.packageSortList)

	slot3_1 = function(slot0)
		local slot1, slot2
		slot1 = slot0:getConfig("time")
		slot2 = 0

		if type(slot1) == "string" then
			slot2 = slot2 + 999999999999.0
		elseif type(slot1) == "table" then
			slot2 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1[2]) - pg.TimeMgr.GetInstance():GetServerTime()
			slot2 = slot2 > 0 and slot2 or 999999999999.0
		else
			slot2 = slot2 + 999999999999.0
		end

		return slot2
	end

	slot4_1 = {}
	slot5 = getProxy(ActivityProxy)
	slot9 = ActivityConst.ACTIVITY_TYPE_GIFT_UP

	for slot9, slot10 in ipairs(slot5:getActivitiesByType(slot9)) do
		if slot5:IsActivityNotEnd(slot10.id) then
			slot11 = underscore(slot10:getConfig("config_client").gifts)
			slot11 = slot11:chain()
			slot11 = slot11:flatten()

			slot11:map(function (slot0)
				slot4_1[slot0] = true
			end)
		end
	end

	table.sort(slot0.giftGoodsVOListForShow, CompareFuncs({
		function (slot0)
			return slot4_1[slot0.id] and 0 or 1
		end,
		function (slot0)
			return (slot0:getConfig("type_order") - 1) % 1000
		end,
		function (slot0)
			return slot3_1(slot0)
		end,
		function (slot0)
			return -slot0:getConfig("tag")
		end,
		function (slot0)
			return slot0:getConfig("order") or 999
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0.getFilterList = function(slot0)
	if slot0.selectedPackageType == nil or slot0.selectedPackageType == 0 then
		return slot0.giftGoodsVOListForShow
	end

	return slot0:getFilterListByType(slot0.selectedPackageType)
end

slot0.getFilterListByType = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.giftGoodsVOListForShow) do
		if slot7:getConfig("package_sort_id") == slot1 then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0.updateGoodsData = function(slot0)
	slot0.firstChargeIds = slot0.contextData.firstChargeIds
	slot0.chargedList = slot0.contextData.chargedList
end

slot0.setGoodData = function(slot0, slot1, slot2, slot3, slot4)
	slot0.firstChargeIds = slot1
	slot0.chargedList = slot2
end

slot0.updateData = function(slot0)
	slot0.player = getProxy(PlayerProxy):getData()

	slot0:sortGiftGoodsVOList()
end

slot0.addUpdateTimer = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = pg.TimeMgr.GetInstance()
	slot3_1 = slot2_1:Table2ServerTime(slot1)

	if slot0_1.updateTime and slot2_1:Table2ServerTime(slot0_1.updateTime) < slot3_1 then
		return
	end

	slot0_1.updateTime = slot1

	slot0_1:removeUpdateTimer()

	slot0_1.updateTimer = Timer.New(function ()
		if slot3_1 < slot2_1:GetServerTime() then
			slot0_1:removeUpdateTimer()
			slot0_1:reUpdateAll()
		end
	end, 1, -1)

	slot0_1.updateTimer:Start()
	slot0_1.updateTimer.func()
end

slot0.removeUpdateTimer = function(slot0)
	if slot0.updateTimer then
		slot0.updateTimer:Stop()

		slot0.updateTimer = nil
	end
end

slot0.IsSupplyShop = function(slot0)
	return false
end

slot0.reUpdateAll = function(slot0)
	slot0:updateData()
	slot0:updateToggleList()
	slot0:updateScrollRect()

	if not table.contains(slot0.packageSortList, slot0.selectedPackageType) then
		triggerButton(slot0._tf:Find("toggleGroup"):GetChild(0))
	end
end

slot0.ShowPanel = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

return slot0
