slot0 = class("ChargeItemShopView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "ChargeItemShopUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:Show()
end

slot0.OnDestroy = function(slot0)
	slot0:unBlurView()

	for slot4, slot5 in ipairs(slot0.cardList) do
		slot5:Dispose()
	end
end

slot0.initData = function(slot0)
	slot0.itemGoodsVOList = {}
	slot0.player = getProxy(PlayerProxy):getData()
	slot0.packageSortList = {
		0
	}
	slot0.selectedPackageType = nil
	slot0.prevBtn = nil

	slot0:updateData()
end

slot0.initUI = function(slot0)
	local slot1, slot2, slot3, slot5
	slot0.contextTF = slot0._tf:Find("scroll")
	slot0.lScrollRect = GetComponent(slot0.contextTF, "LScrollRect")
	slot0.scrollContent = slot0._tf:Find("scroll/content")
	slot0.scrollRectTF = GetComponent(slot0.scrollContent, typeof(RectTransform))
	slot0.layoutGroup = GetComponent(slot0.scrollContent, typeof(GridLayoutGroup))
	slot1 = slot0.scrollRectTF.rect.width
	slot2 = slot0.layoutGroup.cellSize.x
	slot3 = math.floor(slot1 / slot2)
	slot5 = slot1 % slot2 / slot3

	if slot5 < 12 then
		slot3 = slot3 - 1
		slot5 = (slot1 - slot2 * slot3) / slot3
	end

	slot0.layoutGroup.spacing = Vector2(slot5, slot5)
	slot0.layoutGroup.padding.left = slot5 / 2
	slot0.cardTable = {}
	slot0.cardList = {}

	slot0:initScrollRect()
	slot0:initToggleList()
	slot0:updateToggleList()
	slot0:updateScrollRect()
	triggerButton(slot0._tf:Find("toggleGroup"):GetChild(0))
	slot0:blurView()
end

slot0.initScrollRect = function(slot0_1)
	local slot1_1
	slot0_1.cardTable = {}
	slot0_1.cardList = {}

	slot1_1 = function(slot0)
		local slot1_2
		slot1_2 = ChargeGoodsCard.New(slot0)

		table.insert(slot0_1.cardList, slot1_2)
		onButton(slot0_1, slot1_2.tf, function ()
			local slot0, slot1, slot3, slot5, slot2_3
			if slot1_2.goodsVO:isLevelLimit(slot0_1.player.level) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("charge_level_limit"))

				return
			end

			slot0 = slot1_2.goodsVO:getConfig("effect_args")
			slot1 = {}
			slot2_3 = nil

			if slot0 == "ship_bag_size" then
				if Player.MAX_SHIP_BAG <= slot0_1.player:getMaxShipBagExcludeGuild() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("charge_ship_bag_max"))

					return
				end

				slot1 = {
					count = 1,
					type = DROP_TYPE_ITEM,
					id = Goods.SHIP_BAG_SIZE_ITEM
				}
				slot2_3 = slot1.id
			elseif slot0 == "equip_bag_size" then
				if Player.MAX_EQUIP_BAG <= slot0_1.player:getMaxEquipmentBagExcludeGuild() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("charge_equip_bag_max"))

					return
				end

				slot1 = {
					count = 1,
					type = DROP_TYPE_ITEM,
					id = Goods.EQUIP_BAG_SIZE_ITEM
				}
				slot2_3 = slot1.id
			elseif slot0 == "commander_bag_size" then
				if Player.MAX_COMMANDER_BAG <= slot0_1.player.commanderBagMax then
					pg.TipsMgr.GetInstance():ShowTips(i18n("charge_commander_bag_max"))

					return
				end

				slot1 = {
					count = 1,
					type = DROP_TYPE_ITEM,
					id = Goods.COMMANDER_BAG_SIZE_ITEM
				}
				slot2_3 = slot1.id
			elseif slot0 == "spweapon_bag_size" then
				if EquipmentProxy.MAX_SPWEAPON_BAG <= getProxy(EquipmentProxy):GetSpWeaponCapacity() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("charge_equip_bag_max"))

					return
				end

				slot1 = {
					count = 1,
					type = DROP_TYPE_ITEM,
					id = Goods.SPWEAPON_BAG_SIZE_ITEM
				}
				slot2_3 = slot1.id
			else
				slot1 = {
					id = slot1_2.goodsVO:getConfig("effect_args")[1],
					type = slot1_2.goodsVO:getConfig("type"),
					count = slot1_2.goodsVO:getConfig("num")
				}
				slot2_3 = (slot1_2.goodsVO:getConfig("type") ~= DROP_TYPE_RESOURCE or id2ItemId(slot1.id)) and slot1.id
			end

			slot3 = ChargeConst.getGroupLimit(slot0_1.normalGroupList, slot1_2.goodsVO:getConfig("group"))
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				yesText = "text_buy",
				type = MSGBOX_TYPE_SINGLE_ITEM,
				drop = slot1,
				subIntro = slot1_2.goodsVO:IsGroupSale() and i18n("gem_shop_xinzhi_tip", slot3) or "",
				onYes = function ()
					local slot0, slot2
					if slot2_3 then
						slot0 = slot1_2.goodsVO:GetPrice()
						slot2 = pg.MsgboxMgr.GetInstance()

						slot2:ShowMsgBox({
							content = i18n("charge_scene_buy_confirm", slot0, Item.New({
								id = slot2_3
							}):getConfig("name")),
							onYes = function ()
								slot0_1:emit(NewShopMainMediator.BUY_ITEM, slot1_2.goodsVO.id, 1)
							end
						})
					end
				end
			})
		end)

		slot0_1.cardTable[slot0] = slot1_2
	end

	slot0_1.lScrollRect.onInitItem = slot1_1

	slot0_1.lScrollRect.onUpdateItem = function(slot0, slot1)
		local slot2, slot3
		slot2 = slot0_1.cardTable[slot1]

		if not slot2 then
			slot1_1(slot1)

			slot2 = slot0_1.cardTable[slot1]
		end

		slot3 = slot0_1.filterList[slot0 + 1]

		slot2:update(slot3)
		slot2:setLevelMask(slot0_1.player.level)
		slot2:setGroupMask(ChargeConst.getGroupLimit(slot0_1.normalGroupList, slot3:getConfig("group")))
	end
end

slot0.updateScrollRect = function(slot0)
	slot0.filterList = slot0:getFilterList()
	slot0.lScrollRect.enabled = true

	slot0.lScrollRect:SetTotalCount(#slot0.filterList, slot0.lScrollRect.value)
end

slot0.updateToggleList = function(slot0)
	slot0.uiToggleList:align(#slot0.packageSortList)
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

slot0.updateItemGoodsVOList = function(slot0)
	local slot6, slot11, slot12
	slot0.itemGoodsVOList = {}
	slot0.packageSortList = {
		0
	}

	for slot4, slot5 in pairs(pg.shop_template.all) do
		slot6 = ShopConst.GetShopConfig(slot5)

		if slot6.genre == "gem_shop" then
			slot7, slot8, slot9 = ChargeConst.getGoodsLimitInfo(slot5)
			slot10 = false
			slot11 = slot6.effect_args

			if slot11 == "ship_bag_size" and slot8 and slot9 then
				slot12 = slot0.player:getMaxShipBagExcludeGuild()

				if slot8 <= slot12 and slot12 <= slot9 then
					slot10 = true
				end
			elseif slot11 == "equip_bag_max" and slot8 and slot9 then
				slot12 = slot0.player:getMaxEquipmentBag()

				if slot8 <= slot12 and slot12 <= slot9 then
					slot10 = true
				end
			elseif slot11 == "commander_bag_size" and slot8 and slot9 then
				slot12 = slot0.player.commanderBagMax

				if slot8 <= slot12 and slot12 <= slot9 then
					slot10 = true
				end
			else
				slot10 = true
			end

			if slot10 == true then
				table.insert(slot0.itemGoodsVOList, Goods.Create({
					count = 0,
					shop_id = slot5
				}, Goods.TYPE_MILITARY))
			end
		end
	end

	for slot4 = #slot0.itemGoodsVOList, 1, -1 do
		slot5 = slot0.itemGoodsVOList[slot4]

		if not slot5:IsShowWhenGroupSale(ChargeConst.getGroupLimit(slot0.normalGroupList, slot5:getConfig("group"))) then
			table.remove(slot0.itemGoodsVOList, slot4)
		end
	end

	for slot4, slot5 in ipairs(slot0.itemGoodsVOList) do
		slot6 = ShopConst.GetShopConfig(slot5.id).package_sort_id

		if not table.contains(slot0.packageSortList, slot6) then
			table.insert(slot0.packageSortList, slot6)
		end
	end

	table.sort(slot0.packageSortList, function (slot0, slot1)
		return slot0 < slot1
	end)
end

slot0.sortItemGoodsVOList = function(slot0_1)
	table.sort(slot0_1.itemGoodsVOList, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0:isLevelLimit(slot0_1.player.level) and 1 or 0
		slot3 = slot1:isLevelLimit(slot0_1.player.level) and 1 or 0
		slot4 = slot0:getConfig("order")
		slot5 = slot1:getConfig("order")

		if slot4 == slot5 then
			if slot2 == slot3 then
				return slot1.id < slot0.id
			end

			return slot2 < slot3
		else
			return slot4 < slot5
		end
	end)
end

slot0.getFilterList = function(slot0)
	local slot1
	if slot0.selectedPackageType == 0 then
		return slot0.itemGoodsVOList
	end

	slot1 = {}

	for slot5, slot6 in ipairs(slot0.itemGoodsVOList) do
		if slot6:getConfig("package_sort_id") == slot0.selectedPackageType then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0.updateGoodsData = function(slot0)
	slot0.firstChargeIds = slot0.contextData.firstChargeIds
	slot0.chargedList = slot0.contextData.chargedList
	slot0.normalList = slot0.contextData.normalList
	slot0.normalGroupList = slot0.contextData.normalGroupList
end

slot0.setGoodData = function(slot0, slot1, slot2, slot3, slot4)
	slot0.firstChargeIds = slot1
	slot0.chargedList = slot2
	slot0.normalList = slot3
	slot0.normalGroupList = slot4
end

slot0.updateData = function(slot0)
	slot0.player = getProxy(PlayerProxy):getData()

	slot0:updateItemGoodsVOList()
	slot0:sortItemGoodsVOList()
end

slot0.blurView = function(slot0)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0._tf, {
		pbList = {
			slot0._tf:Find("bg")
		}
	})
end

slot0.unBlurView = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.IsSupplyShop = function(slot0)
	return false
end

slot0.reUpdateAll = function(slot0)
	slot0:updateData()
	slot0:updateScrollRect()
end

slot0.ShowPanel = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

return slot0
