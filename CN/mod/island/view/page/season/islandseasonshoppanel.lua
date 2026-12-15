local slot0_0
slot0_0 = class("IslandSeasonShopPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandSeasonShopPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("content")
	slot0.lockTF = slot1:Find("view/lock")

	setText(slot1:Find("view/content/tpl/sellOut/Text"), i18n("common_sale_out"))

	slot0.resCntTxt = slot1:Find("res/Text"):GetComponent(typeof(Text))
	slot0.goodUIList = UIItemList.New(slot1:Find("view/content"), slot1:Find("view/content/tpl"))
	slot2 = slot1:Find("toggles")
	slot0.togglesUIList = UIItemList.New(slot2, slot2:Find("tpl"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1.contextData.season
	slot0_1.shopIds = slot1:getConfig("shop_id")
	slot1 = slot0_1.togglesUIList

	slot1:make(function (slot0, slot1_2, slot2_2)
		if slot0 == UIItemList.EventInit then
			local slot3_2
			slot3_2 = function()
				setActive(slot2_2:Find("red"), IslandSeasonRedDotHelper.TipShopShowPhase(slot1_2 + 1))
			end

			slot2_2.name = slot1_2 + 1

			setText(slot2_2:Find("unsel/Text"), i18n("island_season_shop_stage" .. slot1_2 + 1))
			setText(slot2_2:Find("sel/Text"), i18n("island_season_shop_stage" .. slot1_2 + 1))
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1.showPhase = slot1_2 + 1

					slot0_1:Flush()
					slot3_2()
				end
			end, SFX_PANEL)
			slot3_2()
		end
	end)

	slot1 = slot0_1.togglesUIList

	slot1:align(#slot0_1.shopIds)

	slot1 = slot0_1.goodUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateGood(slot1, slot2)
		end
	end)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	slot0.showPhase = 1

	triggerToggle(slot0.togglesUIList.container:GetChild(0), true)
	IslandGuideChecker.CheckGuide("ISLAND_GUIDE_18")
end

slot0_0.UpdateGood = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.displaysGoods[slot1 + 1]
	slot2.name = slot3_1.id

	IslandShopPage.StaticUpdateCommodityTpl(slot2, slot3_1)
	setActive(slot2:Find("notInTime"), not slot0_1.displayShop:IsInTime())

	if isActive(slot2:Find("sellOut")) or isActive(slot2:Find("hold")) or isActive(slot2:Find("notInTime")) then
		removeOnButton(slot2)
	else
		onButton(slot0_1, slot2, function ()
			slot0_1.contextData.openBuyLayer(slot0_1.displayShop.id, slot3_1)
		end, SFX_PANEL)
	end
end

slot0_0.Flush = function(slot0)
	local slot2, slot3
	slot0.inventoryAgency = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot0.shops = getProxy(IslandProxy):GetIsland():GetShopAgency():GetSeasonShops()
	slot0.displayShop = slot0.shops[slot0.shopIds[slot0.showPhase or 1]]

	IslandSeasonRedDotHelper.UpdateEnterShopPhase(slot0.showPhase)
	slot0:emit(IslandSeasonPage.UPDATE_REDDOT, IslandSeasonPage.PAGE_SHOP)

	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot0.displayShop:GetExistTime()
	slot4 = slot2:inTime(slot3)

	setActive(slot0.lockTF, not slot4)

	if not slot4 then
		setText(slot0.lockTF:Find("layout/Text"), slot2:DescDateFromConfig(slot3[1]) .. "~" .. slot2:DescDateFromConfig(slot3[2]))
	end

	slot0.displaysGoods = slot0.displayShop:GetCommodities()

	IslandShopPage.SortShopCommodities(slot0.displaysGoods)
	slot0.goodUIList:align(#slot0.displaysGoods)
	setActive(slot0.lockTF, not slot0.displayShop:IsInTime())

	slot0.resCntTxt.text = slot0.inventoryAgency:GetOwnCount(IslandItem.GOLD_ID)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
