local slot2, slot0_0, slot1_0
slot0_0 = class("IslandShopPage", import("..ship.IslandBaseShipDisplayPage"))
slot1_0 = 20016003
slot2 = pg.island_item_data_template
slot0_0.CharaSetModel = {
	current = 1,
	default = 2
}

slot0_0.getUIName = function(slot0)
	return "IslandShopUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.bgColor = slot0.bg:Find("color")
	slot0.closeBtn = slot0._tf:Find("adapt/top/closeBtn")
	slot0.helpBtn = slot0._tf:Find("adapt/top/helpBtn")
	slot0.title = slot0._tf:Find("adapt/top/title")
	slot0.resourceList = UIItemList.New(slot0._tf:Find("adapt/top/resources"), slot0._tf:Find("adapt/top/resources/resourceTpl"))
	slot0.shop1List = UIItemList.New(slot0._tf:Find("adapt/shop1List"), slot0._tf:Find("adapt/shop1List/shop1Tpl"))
	slot0.shop3 = slot0._tf:Find("adapt/shop3List")
	slot0.shop3List = UIItemList.New(slot0._tf:Find("adapt/shop3List"), slot0._tf:Find("adapt/shop3List/shop3Tpl"))
	slot0.shop32 = slot0._tf:Find("adapt/shop3List2")
	slot0.shop3List2 = UIItemList.New(slot0._tf:Find("adapt/shop3List2"), slot0._tf:Find("adapt/shop3List2/shop3Tpl"))
	slot0.recommendationPage5 = slot0._tf:Find("adapt/shopPage/recommendation5")
	slot0.recommendationPage1 = slot0._tf:Find("adapt/shopPage/recommendation1")
	slot0.shop2DPage = slot0._tf:Find("adapt/shopPage/shop2D")
	slot0.shop3DPage = slot0._tf:Find("adapt/shopPage/shop3D")
	slot0.shopFurniturePage = slot0._tf:Find("adapt/shopPage/shopFurniture")
	slot0.shopSkinPage = slot0._tf:Find("adapt/shopPage/shopSkin")
	slot0.morphBtn = slot0.shopSkinPage:Find("morphBtn")
	slot0.morphBlocker = slot0._tf:Find("morph_blocker")

	setActive(slot0.morphBlocker, false)

	slot0.changeCharaPanel = slot0.shopSkinPage:Find("changeCharaPanel/panel")
	slot0.subPageContainer = slot0._tf:Find("adapt/subPageContainer")
	slot0.drawAwardPage = IslandShopDrawAwardPage.New(slot0.subPageContainer, slot0)

	setText(slot0.shopSkinPage:Find("changeCharaPanel/panel/title"), i18n("island_3Dshop_chara_choose"))
	setText(slot0.shopSkinPage:Find("changeCharaPanel/panel/setTxt"), i18n("island_3Dshop_chara_set"))

	slot0.exchangSubView = IslandShopExchangePage.New(slot0._tf, slot0)

	slot0.exchangSubView:RegisterView(slot0)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		slot0_1:ShowMsgBox({
			hideNo = true,
			type = IslandMsgBox.TYPE_COMMON,
			content = i18n("island_draw_help"),
			alignment = TextAnchor.MiddleLeft
		})
	end, SFX_PANEL)
	slot0_1:InitData()
end

slot0_0.InitData = function(slot0)
	slot0.shopAgency = getProxy(IslandProxy):GetIsland():GetShopAgency()
	slot0.inventoryAgency = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot0.characterAgency = getProxy(IslandProxy):GetIsland():GetCharacterAgency()
	slot0.player = getProxy(PlayerProxy):getRawData()
	slot0.ships = slot0.characterAgency:GetShips()
	slot0.defaultShipId = PlayerPrefs.GetInt("island_dressShop_defaultShipId_" .. slot0.player.id, 10703)
	slot0.islandShipDressHelper = IslandShipDressHelperNew.New()
end

slot0_0.DoUpdateShops = function(slot0)
	local slot1
	slot1 = slot0.shopAgency:GetNewOrOverdueShopIds()

	if #slot1 > 0 then
		for slot5, slot6 in ipairs(slot1) do
			slot0:emit(IslandMediator.GET_SHOP_DATA, slot6, true)
		end
	end

	slot0.showingShop = nil
	slot0.selectShipId = slot0.defaultShipId
end

slot0_0.DoUpdateShowingShop = function(slot0)
	local slot1
	if slot0.showingShop:IsInTime() then
		slot0:emit(IslandMediator.GET_SHOP_DATA, slot0.showingShop.id, false)
	else
		slot0:SetShopPage()
	end

	if isActive(slot0.shop3) or isActive(slot0.shop32) then
		slot1 = slot0.showingShop:GetShowType()

		setActive(slot0.shop3, slot1 == IslandConst.SHOP_TYPE_RECOMMENDATION_5 or slot1 == IslandConst.SHOP_TYPE_RECOMMENDATION_1 or slot1 == IslandConst.SHOP_TYPE_2D)
		setActive(slot0.shop32, slot1 == IslandConst.SHOP_TYPE_3D or slot1 == IslandConst.SHOP_TYPE_FURNITURE or slot1 == IslandConst.SHOP_TYPE_SKIN)
	end
end

slot0_0.UpdateData = function(slot0)
	slot0.firstShopConfigs = slot0.shopAgency:GetFirstShopConfigs(slot0.showTypes, slot0.firstShopIds)

	if not slot0.showingShop or not slot0.shopAgency:IsShowShop(slot0.showingShop.id) then
		slot0.showingShop = slot0.shopAgency:GetInitShowingShop(slot0.showTypes, slot0.firstShopIds)
	end
end

slot0_0.SetShopPageVisible = function(slot0, slot1)
	setActive(slot0._tf:Find("adapt/shopPage"), slot1)

	if not IsNil(slot0.roleContainer) then
		setActive(slot0.roleContainer, slot1)
	end
end

slot0_0.GetShopConfigIds = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		table.insert(slot2, slot7.id)
	end

	return slot2
end

slot0_0.GetRecommendationTargetShop = function(slot0, slot1)
	local slot8
	if not slot1 then
		return nil
	end

	if slot1.shop_type ~= 0 then
		return slot0.shopAgency:GetShopById(slot1.id)
	end

	if slot1.tag_type == 1 then
		for slot6, slot7 in ipairs(slot0.shopAgency:GetSecondShopConfigs(slot0.showTypes, slot1.id)) do
			slot8 = slot0:GetRecommendationTargetShop(slot7)

			if slot8 then
				return slot8
			end
		end
	elseif slot1.tag_type == 2 then
		for slot6, slot7 in ipairs(slot0.shopAgency:GetThirdShopConfigs(slot0.showTypes, slot1.id)) do
			slot8 = slot0:GetRecommendationTargetShop(slot7)

			if slot8 then
				return slot8
			end
		end
	end

	return nil
end

slot0_0.JumpToRecommendationShop = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetRecommendationTargetShop(pg.island_shop_template[slot1])

	if not slot2 then
		return
	end

	slot0.showingShop = slot2

	if slot0.showingShop:IsInTime() then
		slot0:emit(IslandMediator.GET_SHOP_DATA, slot0.showingShop.id, true)
	else
		slot0:UpdateData()
		slot0:SetShopList()
	end
end

slot0_0.SetThirdShopTpl = function(slot0, slot1, slot2)
	setActive(slot1:Find("selected"), slot0.showingShop.id == slot2.id)
	setText(slot1:Find("name"), slot2.tag_icon[1])
	setText(slot1:Find("selected/name"), slot2.tag_icon[1])
	setActive(slot1:Find("icon"), slot2.tag_icon[3])

	if slot2.tag_icon[3] then
		LoadImageSpriteAsync(slot2.tag_icon[3], slot1:Find("icon"), false)
	end

	slot3 = slot0.shopAgency:GetShopById(slot2.id):IsInTime()

	setActive(slot1:Find("lock"), not slot3)
	setActive(slot1:Find("selected/lock"), not slot3)
end

slot0_0.SelectThirdShop = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	if slot0.currentShop1TgIndex == slot4 and slot0.currentShop2TgIndex == slot5 and slot0.currentShop3TgIndex == slot6 then
		return
	end

	for slot11 = 0, slot2.childCount - 1 do
		setActive(slot2:GetChild(slot11):Find("selected"), false)
	end

	setActive(slot1:Find("selected"), true)

	if slot7 then
		slot1:GetComponent(typeof(Animation)):Play("anim_IslandShopUI_Shop3List_Selected")
	end

	slot0.showingShop = slot0.shopAgency:GetShopById(slot3.id)

	slot0:DoUpdateShowingShop()

	slot0.currentShop3TgIndex = slot6
end

slot0_0.BindThirdShopList = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot7_1
	slot7_1 = slot0_1:GetShopConfigIds(slot3_1)

	slot1:make(function (slot0, slot1, slot2_2)
		local slot3_2, slot4_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot1 + 1
		slot4_2 = slot3_1[slot3_2]

		slot0_1:SetThirdShopTpl(slot2_2, slot4_2)
		onToggle(slot0_1, slot2_2, function (slot0)
			if slot0 then
				slot0_1:SelectThirdShop(slot2_2, slot2_1, slot4_2, slot4_1, slot5_1, slot3_2, slot6_1)
			end
		end, SFX_PANEL)

		if slot0_1.showingShop.id == slot4_2.id then
			triggerToggle(slot2_2, true)
		end

		if slot1 == 0 and not table.contains(slot7_1, slot0_1.showingShop.id) then
			triggerToggle(slot2_2, true)
		end
	end, SFX_PANEL)
	slot1:align(#slot3_1)
end

slot0_0.BindThirdShopLists = function(slot0, slot1, slot2, slot3)
	slot0:BindThirdShopList(slot0.shop3List, slot0.shop3, slot1, slot2, slot3, true)
	slot0:BindThirdShopList(slot0.shop3List2, slot0.shop32, slot1, slot2, slot3, false)
end

slot0_0.SetSecondShopTpl = function(slot0, slot1, slot2)
	setActive(slot1:Find("selected"), slot0.showingShop.id == slot2.id or slot0.showingShop:GetSecondShopId() == slot2.id)
	setText(slot1:Find("name"), slot2.tag_icon[1])
	setText(slot1:Find("selected/name"), slot2.tag_icon[1])
end

slot0_0.SelectSecondShop = function(slot0, slot1, slot2, slot3, slot4)
	if slot0.currentShop1TgIndex == slot3 and slot0.currentShop2TgIndex == slot4 then
		return
	end

	slot1:GetComponent(typeof(Animation)):Play("anim_IslandShopUI_Shop2List_Selected")
	setActive(slot0.shop3, slot2.shop_type == 0)
	setActive(slot0.shop32, slot2.shop_type == 0)

	if slot2.shop_type == 0 then
		slot0:BindThirdShopLists(slot0.shopAgency:GetThirdShopConfigs(slot0.showTypes, slot2.id), slot3, slot4)
	else
		slot0.showingShop = slot0.shopAgency:GetShopById(slot2.id)

		slot0:DoUpdateShowingShop()
	end

	slot0.currentShop2TgIndex = slot4
end

slot0_0.BindSecondShopList = function(slot0_1, slot1, slot2, slot3_1)
	local slot6, slot4_1, slot5_1
	slot4_1 = slot0_1.shopAgency:GetSecondShopConfigs(slot0_1.showTypes, slot2.id)
	slot5_1 = slot0_1:GetShopConfigIds(slot4_1)
	slot6 = UIItemList.New(slot1:Find("shop2List"), slot1:Find("shop2List/shop2Tpl"))

	slot6:make(function (slot0, slot1, slot2_2)
		local slot3_2, slot4_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot1 + 1
		slot4_2 = slot4_1[slot3_2]

		slot0_1:SetSecondShopTpl(slot2_2, slot4_2)
		onToggle(slot0_1, slot2_2, function (slot0)
			if slot0 then
				slot0_1:SelectSecondShop(slot2_2, slot4_2, slot3_1, slot3_2)
			end
		end, SFX_PANEL)

		if slot0_1.showingShop.id == slot4_2.id or slot0_1.showingShop:GetSecondShopId() == slot4_2.id then
			triggerToggle(slot2_2, true)
		end

		if slot1 == 0 and not table.contains(slot5_1, slot0_1.showingShop.id) and not table.contains(slot5_1, slot0_1.showingShop:GetSecondShopId()) then
			triggerToggle(slot2_2, true)
		end
	end)
	slot6:align(#slot4_1)
end

slot0_0.SelectFirstShop = function(slot0, slot1, slot2, slot3)
	if slot0.currentShop1TgIndex == slot3 then
		return
	end

	slot0:SetShopPageVisible(true)
	setActive(slot0.shop3, false)
	setActive(slot0.shop32, false)
	slot1:GetComponent(typeof(Animation)):Play("anim_IslandShopUI_Shop1List_Selected")
	setActive(slot1:Find("shop2List"), slot2.shop_type == 0)

	if slot2.shop_type == 0 then
		slot0:BindSecondShopList(slot1, slot2, slot3)
	else
		slot0.showingShop = slot0.shopAgency:GetShopById(slot2.id)

		slot0:DoUpdateShowingShop()
	end

	slot0.currentShop1TgIndex = slot3
end

slot0_0.BindFirstShopTab = function(slot0_1, slot1_1, slot2_1, slot3_1)
	setActive(slot1_1:Find("shop2List"), false)
	GetImageSpriteFromAtlasAsync("island/islandshopicon", slot2_1.tag_icon[3], slot1_1:Find("shop1Tg/selected/icon"), false)
	setText(slot1_1:Find("shop1Tg/name"), slot2_1.tag_icon[1])
	setText(slot1_1:Find("shop1Tg/name/en"), slot2_1.tag_icon[2])
	onToggle(slot0_1, slot1_1:Find("shop1Tg"), function (slot0)
		if slot0 then
			slot0_1:SelectFirstShop(slot1_1, slot2_1, slot3_1)
		else
			setActive(slot1_1:Find("shop2List"), false)
		end
	end, SFX_PANEL)

	if slot0_1.showingShop.id == slot2_1.id or slot0_1.showingShop:GetFirstShopId() == slot2_1.id then
		triggerToggle(slot1_1:Find("shop1Tg"), true)
	end
end

slot0_0.BindDrawAwardTab = function(slot0_1, slot1_1, slot2_1)
	setActive(slot1_1:Find("shop2List"), false)
	setText(slot1_1:Find("shop1Tg/name"), i18n("island_draw_tab"))
	setText(slot1_1:Find("shop1Tg/name/en"), i18n("island_draw_tab_en"))
	setActive(slot1_1:Find("shop1Tg/selected/icon"), false)
	onToggle(slot0_1, slot1_1:Find("shop1Tg"), function (slot0)
		if slot0 then
			if slot0_1.currentShop1TgIndex == slot2_1 then
				return
			end

			slot0_1.currentShop1TgIndex = slot2_1

			slot1_1:GetComponent(typeof(Animation)):Play("anim_IslandShopUI_Shop1List_Selected")
			setText(slot0_1.title:Find("Text"), i18n("island_draw_tab"))
			slot0_1:SetResources()
			slot0_1:SetShopPageVisible(false)
			setActive(slot0_1.shop3, false)
			setActive(slot0_1.shop32, false)
			slot0_1.drawAwardPage:ActionInvoke("UpdateActivity", slot0_1.drawAwardActivity)
			slot0_1.drawAwardPage:ExecuteAction("Show")
		else
			slot0_1.drawAwardPage:ExecuteAction("Hide")
		end
	end, SFX_PANEL)
end

slot0_0.SetShopList = function(slot0_1)
	local slot1, slot2
	slot0_1.currentShop1TgIndex = nil
	slot0_1.currentShop2TgIndex = nil
	slot0_1.currentShop3TgIndex = nil
	slot0_1.drawTabCnt = slot0_1.showDrawAward and slot0_1.drawAwardActivity and 1 or 0
	slot1 = slot0_1.drawTabCnt > 0 and #slot0_1.firstShopConfigs + 1
	slot0_1.drawTabIdx = slot1 or nil
	slot0_1.exchangeShowIds = (function ()
		if not getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot1_0) then
			return {}
		end

		return pg.island_exchange_group.all
	end)()
	slot2 = slot0_1.drawTabIdx and slot0_1.drawTabIdx + 1
	slot0_1.exchangeTabStartIdx = slot2 or #slot0_1.firstShopConfigs + 1

	slot0_1.shop1List:make(function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.firstShopConfigs[slot1]

			if slot3 then
				slot0_1:BindFirstShopTab(slot2, slot3, slot1)
			elseif slot0_1.drawTabIdx and slot1 == slot0_1.drawTabIdx then
				slot0_1:BindDrawAwardTab(slot2, slot1)
			elseif #slot0_1.exchangeShowIds > 0 and slot0_1.exchangeTabStartIdx <= slot1 then
				slot0_1:BindExchangeTab(slot2, slot1)
			end
		end
	end)
	slot0_1.shop1List:align(#slot0_1.firstShopConfigs + slot0_1.drawTabCnt + #slot0_1.exchangeShowIds)
end

slot0_0.SetShopPage = function(slot0_1)
	local slot1
	slot1 = slot0_1.showingShop:GetShowType()

	setText(slot0_1.title:Find("Text"), slot0_1.showingShop:GetShopIcon()[1])
	setText(slot0_1.title:Find("Text/en"), slot0_1.showingShop:GetShopIcon()[2])
	slot0_1:SetResources()
	setActive(slot0_1.recommendationPage1, slot1 == IslandConst.SHOP_TYPE_RECOMMENDATION_1)
	setActive(slot0_1.recommendationPage5, slot1 == IslandConst.SHOP_TYPE_RECOMMENDATION_5)
	setActive(slot0_1.shop2DPage, slot1 == IslandConst.SHOP_TYPE_2D)
	setActive(slot0_1.shop3DPage, slot1 == IslandConst.SHOP_TYPE_3D)
	setActive(slot0_1.shopFurniturePage, slot1 == IslandConst.SHOP_TYPE_FURNITURE)
	setActive(slot0_1.shopSkinPage, slot1 == IslandConst.SHOP_TYPE_SKIN)
	switch(slot1, {
		[IslandConst.SHOP_TYPE_RECOMMENDATION_1] = function ()
			slot0_1:ShowRecommendation1()
		end,
		[IslandConst.SHOP_TYPE_RECOMMENDATION_5] = function ()
			slot0_1:ShowRecommendation5()
		end,
		[IslandConst.SHOP_TYPE_2D] = function ()
			slot0_1:ShowShop2D()
		end,
		[IslandConst.SHOP_TYPE_3D] = function ()
			slot0_1:ShowShop3D()
		end,
		[IslandConst.SHOP_TYPE_FURNITURE] = function ()
			slot0_1:ShowShopFurniture()
		end,
		[IslandConst.SHOP_TYPE_SKIN] = function ()
			slot0_1:ShowShopSkin()
		end
	})
end

slot0_0.SetResources = function(slot0_1)
	local slot1, slot2_1_1
	slot0_1.player = getProxy(PlayerProxy):getRawData()
	slot1 = not slot0_1.firstShopConfigs[slot0_1.currentShop1TgIndex]

	setActive(slot0_1.helpBtn, slot1)

	if slot1 then
		local slot2_1
		slot2_1 = {}

		table.insert(slot2_1, Drop.New({
			type = DROP_TYPE_VITEM,
			id = slot0_1.drawAwardActivity:GetDrawConfig("cost_free")
		}))
		table.insert(slot2_1, Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResDiamond
		}))
		slot0_1.resourceList:make(function (slot0, slot1, slot2)
			local slot3
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				local slot4_2
				slot3 = slot2_1[slot1]
				slot4_2 = nil

				eachChild(slot2, function (slot0, slot1)
					setActive(slot0, slot0.name == "islandItem")

					if slot0.name == "islandItem" then
						slot4_2 = slot0
					end
				end)
				GetImageSpriteFromAtlasAsync(slot3:getIcon(), "", slot4_2:Find("icon"))
				setText(slot4_2:Find("Text"), slot3:getOwnedCount())
				setActive(slot4_2:Find("add"), false)
				setActive(slot4_2:Find("add"), false)
				setActive(slot4_2:Find("descBtn"), false)
				setActive(slot4_2:Find("resourceDesc"), false)
			end
		end)
		slot0_1.resourceList:align(#slot2_1)

		return
	end

	slot2_1_1 = slot0_1.showingShop:GetTopResources()

	slot0_1.resourceList:make(function (slot0, slot1, slot2_2)
		local slot3, slot4, slot5, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1_1[slot1 + 1]
			slot4 = slot3[1]
			slot5 = slot3[2]
			slot6 = slot3[3]

			setActive(slot2_2:Find("gold"), false)
			setActive(slot2_2:Find("oil"), false)
			setActive(slot2_2:Find("gem"), false)
			setActive(slot2_2:Find("islandItem"), false)

			if slot5 == DROP_TYPE_RESOURCE then
				if slot6 == 1 then
					setActive(slot2_2:Find("gold"), true)
					setText(slot2_2:Find("gold/max"), "MAX: " .. slot0_1.player:getLevelMaxGold())
					setText(slot2_2:Find("gold/Text"), slot0_1.player.gold)
				elseif slot6 == 4 or slot6 == 14 then
					setActive(slot2_2:Find("gem"), true)
					setText(slot2_2:Find("gem/Text"), slot0_1.player:getTotalGem())
				end
			elseif slot5 == DROP_TYPE_ISLAND_ITEM then
				setActive(slot2_2:Find("islandItem"), true)

				slot7 = slot0_1.inventoryAgency:GetOwnCount(slot6)

				setText(slot2_2:Find("islandItem/Text"), slot7)
				GetImageSpriteFromAtlasAsync(Drop.New({
					type = DROP_TYPE_ISLAND_ITEM,
					id = slot6
				}):getIcon(), "", slot2_2:Find("islandItem/icon"))
				setActive(slot2_2:Find("islandItem/descBtn"), slot4 == 1)
				setActive(slot2_2:Find("islandItem/resourceDesc"), false)

				if slot4 == 1 then
					local slot8_2
					slot8_2 = pg.island_item_data_template[slot6].have_max

					setText(slot2_2:Find("islandItem/Text"), slot7 .. "/" .. slot8_2)
					onButton(slot0_1, slot2_2:Find("islandItem"), function ()
						setActive(slot2_2:Find("islandItem/resourceDesc"), not isActive(slot2_2:Find("islandItem/resourceDesc")))
						setText(slot2_2:Find("islandItem/resourceDesc"), i18n("island_3Dshop_res_have") .. slot8_2)
					end, SFX_PANEL)
				end
			end
		end
	end)
	slot0_1.resourceList:align(#slot2_1_1)
end

slot0_0.SetResourcesVisible = function(slot0, slot1)
	setActive(slot0._tf:Find("adapt/top/resources"), slot1)
end

slot0_0.SetCloseAndRefresh = function(slot0_1, slot1_1)
	local slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = 0

	if slot0_1.showingShop:IsNormalShop() then
		slot3_1 = slot0_1.showingShop:GetExistTime()

		if type(slot3_1) == "table" then
			slot4_1 = slot3_1[2]
			slot5_1 = pg.TimeMgr.GetInstance()
			slot2_1 = slot5_1:Table2ServerTime({
				year = slot4_1[1][1],
				month = slot4_1[1][2],
				day = slot4_1[1][3],
				hour = slot4_1[2][1],
				min = slot4_1[2][2],
				sec = slot4_1[2][3]
			})
		end
	elseif slot0_1.showingShop:IsTemporaryShop() then
		slot2_1 = slot0_1.showingShop.existTime
	end

	slot3_1 = slot0_1.showingShop.refreshTime
	slot4_1 = slot0_1.showingShop:GetPlayerRefreshResource()

	setActive(slot1_1:Find("remainAndRefresh/remainTimer"), slot2_1 ~= 0)
	setActive(slot1_1:Find("remainAndRefresh/refresh"), slot3_1 ~= 0)
	setActive(slot1_1:Find("remainAndRefresh/refresh/refreshBtn"), slot4_1)
	setActive(slot1_1:Find("remainAndRefresh"), isActive(slot1_1:Find("remainAndRefresh/remainTimer")) or isActive(slot1_1:Find("remainAndRefresh/refresh")))

	slot5_1 = pg.TimeMgr.GetInstance():GetTimeToNextTime()

	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot2_1 ~= 0 then
			setText(slot1_1:Find("remainAndRefresh/remainTimer"), i18n("island_3Dshop_time_close", pg.TimeMgr.GetInstance():DescCDTime(slot2_1 - slot0)))
		elseif normalShopExistTime and type(normalShopExistTime) == "table" then
			-- Nothing
		end

		if slot3_1 ~= 0 then
			setText(slot1_1:Find("remainAndRefresh/refresh/refreshTimer"), i18n("island_3Dshop_time_refresh", pg.TimeMgr.GetInstance():DescCDTime(slot3_1 - slot0)))

			if slot3_1 < slot0 then
				slot0_1:DoUpdateShowingShop()
			end
		end

		if slot3_1 == 0 and slot4_1 and slot5_1 < slot0 then
			slot0_1:DoUpdateShowingShop()
		end
	end, 1, -1)

	slot0_1.timer:Start()

	if slot4_1 then
		onButton(slot0_1, slot1_1:Find("remainAndRefresh/refresh/refreshBtn/button"), function ()
			local slot0, slot3, slot4
			slot0 = slot0_1.showingShop.refreshCount

			if slot0 < slot0_1.showingShop:GetMaxRefreshCount() then
				slot3 = slot4_1[3]

				if slot0_1.showingShop:GetFirstRefreshFree() and slot0 == 0 then
					slot4_1[3] = 0
					slot3 = 0
				end

				slot4 = pg.MsgboxMgr.GetInstance()

				slot4:ShowMsgBox({
					yesText = "text_confirm",
					hideNo = false,
					noText = "text_cancel",
					content = i18n("refresh_shopStreet_question", i18n("word_" .. id2res(slot4_1[2]) .. "_icon"), slot3, slot0),
					onYes = function ()
						slot0_1:emit(IslandMediator.REFRESH_SHOP_BY_PLAYER, slot0_1.showingShop.id, slot4_1)
					end
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_3Dshop_refresh_limit"))
			end
		end, SFX_PANEL)
	end
end

slot0_0.IsCommodityInShoppingCart = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.shoppingCartCommodities) do
		if slot6.id == slot1.id then
			return true
		end
	end

	return false
end

slot0_0.IsCommodityDisabled = function(slot0, slot1)
	return isActive(slot1:Find("sellOut")) or isActive(slot1:Find("hold")) or isActive(slot1:Find("notInTime"))
end

slot0_0.OpenShoppingCart = function(slot0)
	slot0.myIslandShoppingCartLayer = slot0:OpenPage(IslandShoppingCartLayer, slot0.shoppingCartCommodities)
end

slot0_0.RefreshShopSkinCartButtons = function(slot0)
	setActive(slot0.shopSkinPage:Find("cancelBtn"), #slot0.shoppingCartCommodities > 0)
	setActive(slot0.shopSkinPage:Find("shoppingCartBtn"), #slot0.shoppingCartCommodities > 0)
	setActive(slot0.shopSkinPage:Find("shoppingCartBtn/count"), slot0.showingShop:GetCommanderOrCharaType() == 1)
end

slot0_0.ResetShopSkinCartPreview = function(slot0)
	local slot1
	slot1 = slot0.shoppingCartCommodities
	slot1 = slot1 and slot0.shoppingCartCommodities[1]
	slot0.shoppingCartCommodities = {}
	slot0.showingCommodity = nil

	if slot1 and slot0:IsCommanderDressCommodity(slot1) then
		slot0:ResetCommanderDressPreview(true)
	else
		slot0:ResetCommanderDressPreview(false)
		slot0.islandShipDressHelper:ResetDressUp()
	end
end

slot0_0.BindShopSkinCartButtons = function(slot0_1, slot1_1)
	local slot4
	if #slot0_1.shoppingCartCommodities <= 0 then
		return
	end

	slot4 = slot0_1.shopSkinPage

	onButton(slot0_1, slot4:Find("cancelBtn"), function ()
		if slot1_1 then
			slot1_1()
		else
			slot0_1:ResetShopSkinCartPreview()
		end

		setActive(slot0_1.shopSkinPage:Find("cancelBtn"), false)
		setActive(slot0_1.shopSkinPage:Find("shoppingCartBtn"), false)
		setText(slot0_1.shopSkinPage:Find("shoppingCartBtn/count"), "0/3")
		slot0_1:SetCommodityList()
	end, SFX_PANEL)

	slot4 = slot0_1.shopSkinPage

	onButton(slot0_1, slot4:Find("shoppingCartBtn"), function ()
		slot0_1:OpenShoppingCart()
	end, SFX_PANEL)
end

slot0_0.IsDressCommodityExclusive = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0.characterAgency:GetShipById(slot0.showingShipId)
	slot3 = slot2:GetCurrentSkinId()
	slot4 = pg.island_dress_template[slot1:GetItems()[1][2]]

	if slot3 ~= 0 then
		slot5 = slot4.exclusive_skin

		if slot5 ~= "" then
			for slot9, slot10 in ipairs(slot5) do
				if slot10 == slot3 then
					return true, slot4
				end
			end
		end
	else
		slot5 = slot4.exclusive_default_skin

		if slot5 ~= "" then
			for slot9, slot10 in ipairs(slot5) do
				if slot10 == slot2.id then
					return true, slot4
				end
			end
		end
	end

	return false, slot4
end

slot0_0.IsCommanderDressCommodity = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:GetItems()

	if #slot2 == 0 or slot2[1][1] ~= DROP_TYPE_ISLAND_DRESS then
		return false
	end

	slot4 = slot2[1][2]
	slot3 = pg.island_dress_template[slot4]

	return slot3 and slot3.belongto == 1
end

slot0_0.CacheCommanderDressPreviewData = function(slot0)
	local slot1, slot7
	if slot0.commanderDressPreviewData then
		return
	end

	slot1 = getProxy(IslandProxy):GetIsland():GetDressUpAgency()
	slot0.commanderDressPreviewData = {}

	for slot5, slot6 in pairs(IslandShipDressHelperNew.CommanderCustom) do
		slot7 = slot1:GetDressByType(slot6)
		slot7 = slot7 or 0
		slot0.commanderDressPreviewData[slot6] = {
			id = slot7,
			colorId = slot1:GetCurrentColorByDressId(slot7)
		}
	end
end

slot0_0.RestoreCommanderDressPreview = function(slot0)
	local slot7
	if not slot0.commanderDressPreviewData then
		return
	end

	slot1 = slot0.commanderDressPreviewData

	for slot5, slot6 in ipairs(IslandShipDressHelperNew.CommanderCustom) do
		slot7 = slot1[slot6]

		if slot7 then
			slot0.islandShipDressHelper:ChangeDressByType(slot6, slot7)
		end
	end

	slot0.commanderDressPreviewData = nil
end

slot0_0.ResetCommanderDressPreview = function(slot0, slot1, slot2)
	if slot1 then
		slot0:RestoreCommanderDressPreview()
	else
		slot0.commanderDressPreviewData = nil

		if slot2 then
			slot0.islandShipDressHelper:InvalidateRole()
		end
	end

	slot0:SetMorphBlock(false)
	setActive(slot0.morphBtn, false)
end

slot0_0.ChangeDressByCommodityItems = function(slot0, slot1)
	local slot8
	for slot5, slot6 in ipairs(slot1:GetItems()) do
		slot7 = nil

		if slot6[1] == DROP_TYPE_ISLAND_DRESS then
			slot8 = pg.island_dress_template[slot6[2]]

			if slot8 then
				slot7 = slot8.type
			end
		end

		slot0.islandShipDressHelper:ChangeDressByType(slot7, {
			colorId = 0,
			id = slot6[2]
		})
	end
end

slot0_0.ToggleDressSuitCommodity = function(slot0, slot1)
	slot0:ResetCommanderDressPreview(false)

	slot0.showingCommodity = nil

	if #slot0.shoppingCartCommodities == 1 and slot0.shoppingCartCommodities[1].id == slot1.id then
		slot0.shoppingCartCommodities = {}

		slot0.islandShipDressHelper:ResetDressUp()
	else
		slot0.shoppingCartCommodities = {
			slot1
		}

		slot0:ChangeDressByCommodityItems(slot1)
	end

	setText(slot0.shopSkinPage:Find("shoppingCartBtn/count"), (#slot0.shoppingCartCommodities > 0 and #slot1:GetDisplayItems() or 0) .. "/3")
end

slot0_0.ChangeCommanderDressByCommodity = function(slot0, slot1)
	local slot7, slot8, slot10
	slot0:CacheCommanderDressPreviewData()

	for slot5, slot6 in ipairs(slot1:GetDisplayItems()) do
		if slot6[1] == DROP_TYPE_ISLAND_DRESS then
			slot7 = pg.island_dress_template[slot6[2]]

			if slot7 then
				slot8 = slot6[2]

				if slot7.type == IslandShipDressHelperNew.DressType.Body then
					slot10 = getProxy(IslandProxy):GetIsland():GetDressUpAgency():GetTwinCurId(slot8)

					if slot10 and slot10 ~= 0 then
						slot8 = slot10
					end
				end

				slot0.islandShipDressHelper:ChangeDressByType(slot7.type, {
					colorId = 0,
					id = slot8
				})
				slot0:CheckCommanderHatState(slot7.type, slot8)
				slot0:CheckCommanderMorphBtn(slot7.type, slot8)
			end
		end
	end
end

slot0_0.CheckCommanderHatState = function(slot0, slot1, slot2)
	local slot4
	if slot1 ~= IslandShipDressHelperNew.DressType.Body then
		return
	end

	slot4 = (pg.island_dress_template.get_id_list_by_related_dress[slot2] or {})[1]

	if not slot4 or slot4 == 0 then
		slot0.islandShipDressHelper:ChangeDressByType(IslandShipDressHelperNew.DressType.Hat, {
			id = 0,
			colorId = 0
		})
	elseif slot4 and slot4 ~= 0 then
		slot0.islandShipDressHelper:ChangeDressByType(IslandShipDressHelperNew.DressType.Hat, {
			colorId = 0,
			id = slot4
		})
	end
end

slot0_0.CheckCommanderMorphBtn = function(slot0_1, slot1, slot2)
	local slot5, slot3_1, slot4_1
	if slot1 ~= IslandShipDressHelperNew.DressType.Body then
		return
	end

	slot3_1 = slot2
	slot4_1 = 0
	slot5 = pg.island_dress_template[slot3_1].cloth_related

	if slot5 and slot5 ~= 0 then
		slot4_1 = slot5
	end

	if slot4_1 == 0 then
		setActive(slot0_1.morphBtn, false)

		return
	end

	setActive(slot0_1.morphBtn, true)
	onButton(slot0_1, slot0_1.morphBtn, function ()
		slot0_1:DoMorphSwitch(slot3_1, slot4_1)
	end)
end

slot0_0.DoMorphSwitch = function(slot0_1, slot1, slot2_1)
	local slot3
	if slot0_1.morphing then
		return
	end

	slot0_1:SetMorphBlock(true)

	if not slot0_1.islandShipDressHelper then
		slot0_1:DoSwitch(slot2_1, function ()
			slot0_1:SetMorphBlock(false)
		end)

		return
	end

	slot3 = slot0_1.islandShipDressHelper

	slot3:DoMorphSwitch(slot1, slot2_1, function ()
		local slot0
		slot0 = slot0_1

		slot0:DoSwitch(slot2_1, function ()
			slot0_1:SetMorphBlock(false)
		end)
	end)
end

slot0_0.DoSwitch = function(slot0, slot1, slot2)
	slot3 = IslandShipDressHelperNew.DressType.Body

	slot0.islandShipDressHelper:ChangeDressByType(slot3, {
		colorId = 0,
		id = slot1
	}, slot2)
	slot0:CheckCommanderHatState(IslandShipDressHelperNew.DressType.Body, slot1)
	slot0:CheckCommanderMorphBtn(slot3, slot1)
end

slot0_0.SetMorphBlock = function(slot0, slot1)
	slot0.morphing = slot1

	setActive(slot0.morphBlocker, slot1)
end

slot0_0.ToggleCommanderDressCommodity = function(slot0, slot1)
	if #slot0.shoppingCartCommodities == 1 and slot0.shoppingCartCommodities[1].id == slot1.id then
		slot0.shoppingCartCommodities = {}

		slot0:ResetCommanderDressPreview(true)
	else
		slot0.shoppingCartCommodities = {
			slot1
		}

		slot0:ChangeCommanderDressByCommodity(slot1)
	end

	setText(slot0.shopSkinPage:Find("shoppingCartBtn/count"), (#slot0.shoppingCartCommodities > 0 and #slot1:GetDisplayItems() or 0) .. "/3")
end

slot0_0.RemoveSameDressTypeCommodity = function(slot0, slot1)
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.shoppingCartCommodities) do
		if slot7:GetDressType() == slot1:GetDressType() then
			slot2 = slot7.id

			table.remove(slot0.shoppingCartCommodities, slot6)

			break
		end
	end

	return slot2
end

slot0_0.ToggleSingleDressCommodity = function(slot0, slot1)
	local slot7
	slot2, slot3 = slot0:IsDressCommodityExclusive(slot1)

	if slot2 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_mutually_exclusive1", slot3.name))

		return false
	end

	slot0:ResetCommanderDressPreview(false)

	slot0.showingCommodity = nil

	if #slot0.shoppingCartCommodities > 0 and #slot0.shoppingCartCommodities[1]:GetItems() > 1 then
		slot0.shoppingCartCommodities = {}

		slot0.islandShipDressHelper:ResetDressUp()
	end

	if slot1.id == slot0:RemoveSameDressTypeCommodity(slot1) then
		slot0.islandShipDressHelper:ChangeDressByType(slot1:GetDressType(), {
			id = 0,
			colorId = 0
		})
	else
		table.insert(slot0.shoppingCartCommodities, slot1)

		slot7 = slot1:GetDressType()

		slot0.islandShipDressHelper:ChangeDressByType(slot7, {
			colorId = 0,
			id = slot1:GetItems()[1][2]
		})
	end

	setText(slot0.shopSkinPage:Find("shoppingCartBtn/count"), #slot0.shoppingCartCommodities .. "/3")

	return true
end

slot0_0.HandleDressCommodity = function(slot0, slot1)
	if slot0:IsCommanderDressCommodity(slot1) then
		slot0:ToggleCommanderDressCommodity(slot1)
	elseif #slot1:GetItems() > 1 then
		slot0:ToggleDressSuitCommodity(slot1)
	elseif not slot0:ToggleSingleDressCommodity(slot1) then
		return
	end

	slot0:RefreshShopSkinCartButtons()
	slot0:BindShopSkinCartButtons()
	slot0:SetCommodityList()
end

slot0_0.HandleFurnitureCommodity = function(slot0_1, slot1_1)
	local slot4
	slot0_1:ResetCommanderDressPreview(false, true)

	if slot0_1.showingCommodity ~= slot1_1 then
		slot0_1.showingCommodity = slot1_1
		slot0_1.shoppingCartCommodities = {
			slot1_1
		}

		slot0_1:LoadFurniture(slot1_1:GetModel(), slot1_1:GetModelParam())
		setActive(slot0_1.shopFurniturePage:Find("scenePreviewBtn"), false)
		setActive(slot0_1.shopFurniturePage:Find("shoppingCartBtn"), true)

		if #slot1_1:GetItems() == 1 then
			slot4 = slot0_1.shopFurniturePage

			onButton(slot0_1, slot4:Find("scenePreviewBtn"), function ()
				setActive(slot0_1._tf, false)
				slot0_1:ClearCharacterScene()
				slot0_1:emit(IslandMediator.PREVIEW_FURNITURE, slot1_1:GetItems()[1][2])
			end, SFX_PANEL)
		end

		slot4 = slot0_1.shopFurniturePage

		onButton(slot0_1, slot4:Find("shoppingCartBtn"), function ()
			slot0_1:OpenShoppingCart()
		end, SFX_PANEL)
	else
		slot0_1.showingCommodity = nil
		slot0_1.shoppingCartCommodities = {}

		slot0_1:UnloadCharacter()
		setActive(slot0_1.shopFurniturePage:Find("scenePreviewBtn"), false)
		setActive(slot0_1.shopFurniturePage:Find("shoppingCartBtn"), false)
	end

	slot0_1:SetCommodityList()
end

slot0_0.HandleSkinCommodity = function(slot0_1, slot1)
	slot0_1:ResetCommanderDressPreview(false, true)

	if slot0_1.showingCommodity ~= slot1 then
		slot0_1.showingCommodity = slot1
		slot0_1.shoppingCartCommodities = {
			slot1
		}

		slot0_1:LoadCharacter(pg.island_unit_character[pg.island_skin_template[slot1:GetItems()[1][2]].model], false)
	else
		slot0_1.showingCommodity = nil
		slot0_1.shoppingCartCommodities = {}

		slot0_1:UnloadCharacter()
	end

	setActive(slot0_1.shopSkinPage:Find("cancelBtn"), false)
	setActive(slot0_1.shopSkinPage:Find("shoppingCartBtn"), #slot0_1.shoppingCartCommodities > 0)
	setActive(slot0_1.shopSkinPage:Find("shoppingCartBtn/count"), false)
	setText(slot0_1.shopSkinPage:Find("shoppingCartBtn/count"), #slot0_1.shoppingCartCommodities .. "/3")
	slot0_1:BindShopSkinCartButtons(function ()
		slot0_1.shoppingCartCommodities = {}

		slot0_1:LoadCharacter(slot0_1.characterAgency:GetShipById(slot0_1.showingShipId):GetModel(), false)
	end)
	slot0_1:SetCommodityList()
end

slot0_0.SetCommodity = function(slot0_1, slot1, slot2_1)
	slot0_0.StaticUpdateCommodityTpl(slot1, slot2_1)
	setActive(slot1:Find("notInTime"), not slot0_1.showingShop:IsInTime())
	setActive(slot1:Find("select"), slot0_1:IsCommodityInShoppingCart(slot2_1))

	if slot0_1:IsCommodityDisabled(slot1) then
		removeOnButton(slot1)
	else
		onButton(slot0_1, slot1, function ()
			local slot1
			slot1 = slot2_1
			slot1 = slot1:GetCommodityShowType()

			switch(slot1, {
				[IslandConst.COMMODITY_SHOW_ITEM] = function ()
					slot0_1.myIslandShopItemLayer = slot0_1:OpenPage(IslandShopItemLayer, slot0_1.showingShop.id, slot2_1)
				end,
				[IslandConst.COMMODITY_SHOW_DRESS] = function ()
					slot0_1:HandleDressCommodity(slot2_1)
				end,
				[IslandConst.COMMODITY_SHOW_FURNITURE] = function ()
					slot0_1:HandleFurnitureCommodity(slot2_1)
				end,
				[IslandConst.COMMODITY_SHOW_SKIN] = function ()
					slot0_1:HandleSkinCommodity(slot2_1)
				end,
				[IslandConst.COMMODITY_SHOW_INVITE] = function ()
					slot0_1.myIslandShopItemLayer = slot0_1:OpenPage(IslandShopItemLayer, slot0_1.showingShop.id, slot2_1, slot2_1:GetItems()[1][2])
				end
			})
		end, SFX_PANEL)
	end
end

slot0_0.SetCommodityList = function(slot0_1)
	local slot2, slot3_1
	slot3_1 = slot0_1.showingShop:GetShowType()
	slot2 = switch(slot3_1, {
		[IslandConst.SHOP_TYPE_2D] = function ()
			return UIItemList.New(slot0_1.shop2DPage:Find("shopView/Viewport/Content"), slot0_1.shop2DPage:Find("shopView/Viewport/Content/IslandCommodityTpl"))
		end,
		[IslandConst.SHOP_TYPE_3D] = function ()
			return UIItemList.New(slot0_1.shop3DPage:Find("shopView/Viewport/Content"), slot0_1.shop3DPage:Find("shopView/Viewport/Content/IslandCommodityTpl"))
		end,
		[IslandConst.SHOP_TYPE_FURNITURE] = function ()
			return UIItemList.New(slot0_1.shopFurniturePage:Find("shopView/Viewport/Content"), slot0_1.shopFurniturePage:Find("shopView/Viewport/Content/IslandCommodityTpl"))
		end,
		[IslandConst.SHOP_TYPE_SKIN] = function ()
			return UIItemList.New(slot0_1.shopSkinPage:Find("shopView/Viewport/Content"), slot0_1.shopSkinPage:Find("shopView/Viewport/Content/IslandCommodityTpl"))
		end
	})
	slot3_1 = slot0_1.showingShop:GetCommodities()

	slot0_0.SortShopCommodities(slot3_1)
	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:SetCommodity(slot2, slot3_1[slot1 + 1])
		end
	end, SFX_PANEL)
	slot2:align(#slot3_1)
end

slot0_0.ShowRecommendation5 = function(slot0_1)
	local slot1, slot2, slot6, slot8
	slot0_1:ClearCharacterScene()

	slot6 = slot0_1.bg

	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot6
		}
	})
	setActive(slot0_1.bgColor, true)

	slot0_1.shoppingCartCommodities = {}
	slot0_1.showingCommodity = nil

	slot0_1:ResetCommanderDressPreview(false)

	slot1 = slot0_1.showingShop:GetBanners()
	slot2 = slot0_1.recommendationPage5:Find("banners")

	for slot6 = 1, #slot1 do
		local slot7_1
		slot7_1 = slot1[slot6]
		slot8 = slot2:Find("banner" .. slot7_1.id)

		if slot8 then
			GetImageSpriteFromAtlasAsync("activitybanner/" .. slot7_1.pic, "", slot8)
			onButton(slot0_1, slot8, function ()
				slot0_1:JumpToRecommendationShop(slot7_1.param)
			end, SFX_PANEL)
		end
	end
end

slot0_0.ShowRecommendation1 = function(slot0_1)
	local slot1, slot2, slot6, slot8
	slot0_1:ClearCharacterScene()

	slot6 = slot0_1.bg

	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot6
		}
	})
	setActive(slot0_1.bgColor, true)

	slot0_1.shoppingCartCommodities = {}
	slot0_1.showingCommodity = nil

	slot0_1:ResetCommanderDressPreview(false)

	slot1 = slot0_1.showingShop:GetBanners()
	slot2 = slot0_1.recommendationPage1:Find("banners")

	for slot6 = 1, #slot1 do
		local slot7_1
		slot7_1 = slot1[slot6]
		slot8 = slot2:Find("banner" .. slot7_1.id)

		if slot8 then
			GetImageSpriteFromAtlasAsync("activitybanner/" .. slot7_1.pic, "", slot8)
			onButton(slot0_1, slot8, function ()
				slot0_1:JumpToRecommendationShop(slot7_1.param)
			end, SFX_PANEL)
		end
	end
end

slot0_0.ShowShop2D = function(slot0_1)
	local slot1
	slot0_1:ClearCharacterScene()
	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.bg
		}
	})
	setActive(slot0_1.bgColor, true)

	slot0_1.shoppingCartCommodities = {}
	slot0_1.showingCommodity = nil

	slot0_1:ResetCommanderDressPreview(false)

	slot1 = slot0_1.showingShop:IsInTime()

	setActive(slot0_1.shop2DPage:Find("lock"), not slot1)

	if slot1 then
		slot0_1:SetCloseAndRefresh(slot0_1.shop2DPage)
	else
		setActive(slot0_1.shop2DPage:Find("remainAndRefresh"), false)

		if slot0_1.timer then
			slot0_1.timer:Stop()

			slot0_1.timer = nil
		end

		slot0_1.timer = Timer.New(function ()
			local slot0, slot1
			slot0 = slot0_1.showingShop:GetExistTime()[1]
			slot1 = pg.TimeMgr.GetInstance()

			setText(slot0_1.shop2DPage:Find("lock/openTimer"), i18n("island_3Dshop_time_unlock", pg.TimeMgr.GetInstance():DescCDTime(slot1:Table2ServerTime({
				year = slot0[1][1],
				month = slot0[1][2],
				day = slot0[1][3],
				hour = slot0[2][1],
				min = slot0[2][2],
				sec = slot0[2][3]
			}) - pg.TimeMgr.GetInstance():GetServerTime())))
		end, 1, -1)

		slot0_1.timer:Start()
	end

	slot0_1:SetCommodityList()
end

slot0_0.ShowShop3D = function(slot0)
	slot0:ClearCharacterScene()
	slot0:OverlayPanel(slot0._tf, {
		pbList = {
			slot0.shop3DPage:Find("bg")
		}
	})
	setActive(slot0.bgColor, false)

	slot0.shoppingCartCommodities = {}
	slot0.showingCommodity = nil

	slot0:ResetCommanderDressPreview(false)
	slot0:SetCloseAndRefresh(slot0.shop3DPage)
	slot0:SetCommodityList()
end

slot0_0.ShowShopFurniture = function(slot0)
	if not slot0.isLoadCharacterScene then
		slot0:PrepareCharacterScene()
	end

	slot0:OverlayPanel(slot0._tf, {
		pbList = {
			slot0.shopFurniturePage:Find("bg")
		}
	})
	setActive(slot0.bgColor, false)
	slot0:UnloadCharacter()

	slot0.shoppingCartCommodities = {}
	slot0.showingCommodity = nil

	slot0:ResetCommanderDressPreview(false)
	slot0:SetCloseAndRefresh(slot0.shopFurniturePage)
	slot0:SetCommodityList()
	setActive(slot0.shopFurniturePage:Find("scenePreviewBtn"), false)
	setActive(slot0.shopFurniturePage:Find("shoppingCartBtn"), false)
end

slot0_0.ShowShopSkin = function(slot0_1)
	local slot1, slot2
	if not slot0_1.isLoadCharacterScene then
		slot0_1:PrepareCharacterScene()
	end

	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.shopSkinPage:Find("bg"),
			slot0_1.changeCharaPanel
		}
	})
	setActive(slot0_1.bgColor, false)

	if not slot0_1.shoppingCartCommodities then
		slot0_1.shoppingCartCommodities = {}
	end

	if #slot0_1.shoppingCartCommodities > 0 then
		slot1 = slot0_1.shoppingCartCommodities[1]:GetCommodityShowType()

		if slot1 == IslandConst.COMMODITY_SHOW_FURNITURE or slot1 == IslandConst.COMMODITY_SHOW_SKIN then
			slot0_1.shoppingCartCommodities = {}
			slot0_1.showingCommodity = nil

			slot0_1:ResetCommanderDressPreview(false, true)
		end
	end

	slot1 = slot0_1.showingShop:GetCommanderOrCharaType()

	if slot1 == 0 and (slot0_1.showingShipId ~= 0 or #slot0_1.shoppingCartCommodities == 0) then
		slot0_1.showingShipId = 0
		slot2 = pg.island_unit_character[0]

		slot0_1:LoadCharacter({
			model = slot2.model,
			animator = slot2.animator
		}, true)

		slot0_1.shoppingCartCommodities = {}
		slot0_1.showingCommodity = nil

		slot0_1:ResetCommanderDressPreview(false)
	elseif slot1 == 1 and (slot0_1.showingShipId ~= slot0_1.selectShipId or #slot0_1.shoppingCartCommodities == 0) then
		slot0_1:ResetCommanderDressPreview(false, true)

		slot0_1.showingShipId = slot0_1.selectShipId

		slot0_1:LoadCharacter(slot0_1.characterAgency:GetShipById(slot0_1.showingShipId):GetModel(), false)

		slot0_1.shoppingCartCommodities = {}
		slot0_1.showingCommodity = nil

		slot0_1:ResetCommanderDressPreview(false)
	elseif slot1 == 2 then
		slot0_1:ResetCommanderDressPreview(false, true)

		slot0_1.showingShipId = slot0_1.selectShipId

		slot0_1:UnloadCharacter()

		slot0_1.shoppingCartCommodities = {}
		slot0_1.showingCommodity = nil

		slot0_1:ResetCommanderDressPreview(false)
	end

	slot0_1:SetCloseAndRefresh(slot0_1.shopSkinPage)
	slot0_1:SetCommodityList()
	setActive(slot0_1.shopSkinPage:Find("cancelBtn"), #slot0_1.shoppingCartCommodities > 0)
	setActive(slot0_1.shopSkinPage:Find("changeCharaBtn"), slot1 == 1)
	setActive(slot0_1.shopSkinPage:Find("shoppingCartBtn"), #slot0_1.shoppingCartCommodities > 0)
	setActive(slot0_1.shopSkinPage:Find("shoppingCartBtn/count"), #slot0_1.shoppingCartCommodities > 0 and slot1 == 1)
	setText(slot0_1.shopSkinPage:Find("shoppingCartBtn/count"), #slot0_1.shoppingCartCommodities .. "/3")
	setActive(slot0_1.shopSkinPage:Find("changeCharaPanel"), false)
	slot0_1:SetChangeCharaPanel()
	onButton(slot0_1, slot0_1.shopSkinPage:Find("changeCharaBtn"), function ()
		setActive(slot0_1.shopSkinPage:Find("changeCharaPanel"), true)
	end, SFX_PANEL)
end

slot0_0.SetChangeCharaPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot3 = slot0_1.shopSkinPage

	onButton(slot0_1, slot3:Find("changeCharaPanel/bg"), function ()
		setActive(slot0_1.shopSkinPage:Find("changeCharaPanel"), false)
	end, SFX_PANEL)

	slot3 = slot0_1.changeCharaPanel

	onButton(slot0_1, slot3:Find("closeBtn"), function ()
		setActive(slot0_1.shopSkinPage:Find("changeCharaPanel"), false)
	end, SFX_PANEL)

	slot2 = slot0_1.changeCharaPanel
	slot3 = slot0_1.changeCharaPanel
	slot1 = UIItemList.New(slot2:Find("charaScroll/Viewport/Content"), slot3:Find("charaScroll/Viewport/Content/IslandShipTpl"))

	slot1:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.ships[slot1_2 + 1]

			GetImageSpriteFromAtlasAsync("ShipYardIcon/" .. IslandShip.StaticGetPrefab(slot3_2.id), "", slot2:Find("mask/icon"))
			setText(slot2:Find("Text"), "Lv." .. slot3_2:GetLevel())
			setActive(slot2:Find("add"), false)
			setActive(slot2:Find("select"), slot3_2.id == slot0_1.selectShipId)
			onButton(slot0_1, slot2, function ()
				local slot3
				if slot0_1.charaSetModel == slot0_0.CharaSetModel.current then
					slot0_1:ResetCommanderDressPreview(false, true)

					slot0_1.selectShipId = slot3_2.id
					slot0_1.showingShipId = slot3_2.id

					slot0_1:LoadCharacter(slot3_2:GetModel(), false)

					slot0_1.shoppingCartCommodities = {}
					slot0_1.showingCommodity = nil

					setActive(slot0_1.shopSkinPage:Find("cancelBtn"), false)
					setActive(slot0_1.shopSkinPage:Find("shoppingCartBtn"), false)
					setText(slot0_1.shopSkinPage:Find("shoppingCartBtn/count"), "0/3")
					slot0_1:SetCommodityList()
				elseif slot0_1.charaSetModel == slot0_0.CharaSetModel.default then
					slot0_1.defaultShipId = slot3_2.id

					PlayerPrefs.SetInt("island_dressShop_defaultShipId_" .. slot0_1.player.id, slot3_2.id)
				end

				slot3 = "charaScroll/Viewport/Content"

				for slot3 = 0, slot0_1.changeCharaPanel:Find(slot3).childCount - 1 do
					setActive(slot0_1.changeCharaPanel:Find("charaScroll/Viewport/Content"):GetChild(slot3):Find("select"), slot3 == slot1_2)
				end
			end, SFX_PANEL)
		end
	end)
	slot1:align(#slot0_1.ships)

	slot0_1.charaSetModel = slot0_0.CharaSetModel.current
	slot4 = slot0_1.changeCharaPanel

	onButton(slot0_1, slot4:Find("defaultSet"), function ()
		local slot3
		if slot0_1.charaSetModel == slot0_0.CharaSetModel.current then
			slot0_1.charaSetModel = slot0_0.CharaSetModel.default
			slot3 = "charaScroll/Viewport/Content"

			for slot3 = 0, slot0_1.changeCharaPanel:Find(slot3).childCount - 1 do
				setActive(slot0_1.changeCharaPanel:Find("charaScroll/Viewport/Content"):GetChild(slot3):Find("select"), slot0_1.ships[slot3 + 1].id == slot0_1.defaultShipId)
			end
		elseif slot0_1.charaSetModel == slot0_0.CharaSetModel.default then
			slot0_1.charaSetModel = slot0_0.CharaSetModel.current
			slot3 = "charaScroll/Viewport/Content"

			for slot3 = 0, slot0_1.changeCharaPanel:Find(slot3).childCount - 1 do
				setActive(slot0_1.changeCharaPanel:Find("charaScroll/Viewport/Content"):GetChild(slot3):Find("select"), slot0_1.ships[slot3 + 1].id == slot0_1.selectShipId)
			end
		end

		setActive(slot0_1.changeCharaPanel:Find("defaultSet/off"), slot0_1.charaSetModel == slot0_0.CharaSetModel.current)
		setActive(slot0_1.changeCharaPanel:Find("defaultSet/on"), slot0_1.charaSetModel == slot0_0.CharaSetModel.default)
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SHOP_OP_DONE, slot0.UpdateView)
	slot0:AddListener(ISLAND_EX_EVT.SWITCH_MAP_BY_POINT, slot0.OnSwitchMapByPoint)
	slot0:AddListener(ActivityProxy.ACTIVITY_UPDATED, slot0.UpdateActivity)
	slot0:AddListener(GAME.ACTIVITY_DRAW_AWARD_OPERATION_DONE, slot0.DrawOperation)
	slot0:AddListener(GAME.ISLAND_EXCHANGE_ITEM_DONE, slot0.OnExchangeDone)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SHOP_OP_DONE, slot0.UpdateView)
	slot0:RemoveListener(ISLAND_EX_EVT.SWITCH_MAP_BY_POINT, slot0.OnSwitchMapByPoint)
	slot0:RemoveListener(ActivityProxy.ACTIVITY_UPDATED, slot0.UpdateActivity)
	slot0:RemoveListener(GAME.ACTIVITY_DRAW_AWARD_OPERATION_DONE, slot0.DrawOperation)
	slot0:RemoveListener(GAME.ISLAND_EXCHANGE_ITEM_DONE, slot0.OnExchangeDone)
end

slot0_0.UpdateView = function(slot0_1, slot1)
	if slot1.operation == IslandConst.SHOP_GET_DATA then
		if slot1.refreshAll then
			slot0_1:UpdateData()
			slot0_1:SetShopList()
		else
			slot0_1:SetShopPage()
		end
	elseif slot1.operation == IslandConst.SHOP_BUY_COMMODITY then
		slot0_1.shoppingCartCommodities = {}

		slot0_1:SetShopPage()

		if slot0_1.myIslandShoppingCartLayer then
			slot0_1.myIslandShoppingCartLayer:Hide()
		end

		slot0_1:OpenPage(IslandShopBuySuccessLayer, slot1.awards, function ()
			if slot0_1.showingShop:GetShowType() == IslandConst.SHOP_TYPE_SKIN then
				slot0_1:ShowMsgBox({
					type = IslandMsgBox.TYPE_COMMON,
					content = i18n("island_3Dshop_clothes_jump"),
					onYes = function ()
						slot0_1:ClearCharacterScene(function ()
							local slot0
							slot0_1:Hide()

							slot0 = slot0_1.showingShop:GetCommanderOrCharaType()

							if slot0 == 0 then
								slot0_1:OpenScenePage(IslandShipIslandCommanderMainPage)
							elseif slot0 == 1 or slot0 == 2 then
								slot0_1:OpenScenePage(IslandShipMainPage, 3)
							end
						end)
					end
				})
			end
		end)

		if slot0_1.myIslandShopItemLayer then
			slot0_1.myIslandShopItemLayer:Refresh()
		end
	elseif slot1.operation == IslandConst.REFRESH_SHOP_BY_PLAYER then
		slot0_1:SetShopPage()
	end
end

slot0_0.OnSwitchMapByPoint = function(slot0)
	setActive(slot0._tf, true)
	slot0:PrepareCharacterScene()
end

slot0_0.UpdateActivity = function(slot0, slot1)
	if slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_ISLAND_DRAW_AWARD then
		slot0.drawAwardActivity = slot1

		slot0.drawAwardPage:ActionInvoke("UpdateActivity", slot0.drawAwardActivity)
		slot0:SetResources()
	end
end

slot0_0.DrawOperation = function(slot0, slot1)
	slot0.drawAwardPage:ActionInvoke("DrawOperation", slot1)
end

slot0_0.Preload = function(slot0, slot1)
	slot1()
end

slot0_0.GetSmoothRotateObject = function(slot0)
	return slot0._tf:Find("adapt/model")
end

slot0_0.LoadFurniture = function(slot0_1, slot1, slot2_1)
	slot0_1:UnloadCharacter()

	if slot0_1.isLoadingModel then
		return
	end

	slot0_1.isLoadingModel = true

	table.insert(slot0_1.loadingIdList or {}, IslandAssetLoadDispatcher.Instance:Enqueue(slot1, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot2, slot4
		slot0_1.role = Object.Instantiate(slot0)
		slot2 = GameObject.New(slot0_1.role.name)

		setParent(slot0_1.role, slot2.transform, false)

		slot0_1.role = slot2
		slot0_1.isLoadingModel = false

		pg.ViewUtils.SetLayer(slot0_1.role.transform, Layer.Character3D)
		setParent(slot0_1.role, slot0_1.roleContainer)

		slot0_1.role.transform.localPosition = Vector3(slot2_1[1][1], slot2_1[1][2], 0)
		slot0_1.role.transform.localEulerAngles = Vector3(0, slot2_1[2], 0)
		slot0_1.role.transform.localScale = Vector3(slot2_1[3], slot2_1[3], slot2_1[3])
		slot4 = GetOrAddComponent(slot0_1:GetSmoothRotateObject(), typeof(SmoothRotateObject))

		slot4:SetUp(slot0_1.role.transform)

		slot4.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int
	end), true, true))
end

slot0_0.LoadCharacter = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot0_1:UnloadCharacter()

	if slot0_1.isLoadingModel then
		return
	end

	slot0_1.isLoadingModel = true
	slot3_1 = slot0_1.islandShipDressHelper

	slot3_1:SetShipId(slot0_1.showingShipId)

	slot0_1.isCommander = slot2
	slot0_1.modelData = slot1

	slot3_1 = function(slot0)
		local slot1, slot2, slot4, slot6, slot7
		slot0_1.role = slot0
		slot0_1.isLoadingModel = false

		pg.ViewUtils.SetLayer(slot0_1.role.transform, Layer.Character3D)
		setParent(slot0_1.role, slot0_1.roleContainer)

		slot1 = 2.7
		slot2 = slot0_1._tf.rect.width / slot0_1._tf.rect.height

		if slot2 < 1.7777777777777777 then
			slot1 = 2.7 - 0.5 * (1.7777777777777777 - slot2) / 0.4444444444444444
		end

		slot0_1.role.transform.localPosition = Vector3(slot1, 0, 0)
		slot0_1.role.transform.localEulerAngles = Vector3(0, -155, 0)
		slot4 = GetOrAddComponent(slot0_1:GetSmoothRotateObject(), typeof(SmoothRotateObject))

		slot4:SetUp(slot0_1.role.transform)

		slot4.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int

		slot0_1.displayUnit:OnAttach(slot0, slot0_1.toolContainer)

		slot6 = slot0_1.modelData
		slot6 = slot6 and slot0_1.modelData.personal_ani

		if slot6 and slot6 ~= "" then
			slot7 = GetOrAddComponent(slot0_1.role.transform:GetChild(0), typeof(Animator))

			for slot11 = 1, slot7.layerCount do
				slot7:CrossFadeInFixedTime(slot6, 0, slot11 - 1)
			end
		end

		slot0_1.islandShipDressHelper:OnRoleLoaded(slot0_1.role.transform, slot0_1.modelData)
	end

	if slot0_1.isCommander then
		slot4 = slot0_1:GetPoolMgr()

		slot4:GetCommanderModel(slot1, function (slot0)
			slot3_1(slot0)
		end)
	else
		slot4 = slot0_1:GetPoolMgr()

		slot4:GetCharacter(slot1.model, slot1.animator, function (slot0)
			slot3_1(slot0)
		end)
	end
end

slot0_0.UnloadCharacter = function(slot0)
	slot0.islandShipDressHelper:InvalidateRole()
	slot0.islandShipDressHelper:Destroy()

	if slot0.role then
		slot0.displayUnit:OnDetach()
		pg.ViewUtils.SetLayer(slot0.role.transform, Layer.Default)

		if slot0.isCommander then
			slot0:GetPoolMgr():ReturnCommanderModel(slot0.role)
		elseif slot0.modelData then
			slot0:GetPoolMgr():ReturnCharacter(slot0.modelData.model, slot0.modelData.animator, slot0.role)

			slot0.modelData = nil
		end

		slot0.role = nil
	end

	slot0.modelData = nil
end

slot0_0.BindExchangeTab = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6_1
	slot5 = pg.island_exchange_group[slot0_1.exchangeShowIds[slot2_1 - slot0_1.exchangeTabStartIdx + 1]]

	setText(slot1_1:Find("shop1Tg/name"), slot5.text[1])
	setText(slot1_1:Find("shop1Tg/name/en"), slot5.text[2])
	GetImageSpriteFromAtlasAsync("island/islandshopicon", slot5.text[3], slot1_1:Find("shop1Tg/selected/icon"))
	setActive(slot1_1:Find("shop2List"), false)
	onToggle(slot0_1, slot1_1:Find("shop1Tg"), function (slot0)
		setActive(slot0_1.bg, not slot0)
		setActive(slot1_1:Find("shop2List"), slot0)
		slot0_1:SetResourcesVisible(not slot0)

		if slot0 then
			if slot0_1.currentShop1TgIndex == slot2_1 then
				return
			end

			slot0_1.currentShop1TgIndex = slot2_1

			slot1_1:GetComponent(typeof(Animation)):Play("anim_IslandShopUI_Shop1List_Selected")
			triggerToggle(slot1_1:Find("shop2List"):GetChild(0), true)
			setText(slot0_1.title:Find("Text"), i18n("island_exchange_title"))
			setText(slot0_1.title:Find("Text/en"), i18n("island_exchange_title_en"))
			slot0_1:SetShopPageVisible(false)
			setActive(slot0_1.shop3, false)
			setActive(slot0_1.shop32, false)
			slot0_1.exchangSubView:ExecuteAction("Show")
		else
			slot0_1.exchangSubView:ExecuteAction("Hide")
		end
	end, SFX_PANEL)

	slot6_1 = slot5.exchange_group

	UIItemList.StaticAlign(slot1_1:Find("shop2List"), slot1_1:Find("shop2List/shop2Tpl"), #slot6_1, function (slot0, slot1, slot2_2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot1 + 1
			slot4 = slot6_1[slot3][1]
			slot5_2 = slot6_1[slot3][2]

			setText(slot2_2:Find("name"), slot4)
			setText(slot2_2:Find("selected/name"), slot4)
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot2_2:GetComponent(typeof(Animation)):Play("anim_IslandShopUI_Shop2List_Selected")
					slot0_1.exchangSubView:ExecuteAction("FlushGroup", slot5_2)
				end
			end, SFX_PANEL)
		end
	end)
end

slot0_0.OnExchangeDone = function(slot0)
	slot0.exchangSubView:ExecuteAction("FlushGroup")
end

slot0_0.OnShow = function(slot0, slot1, slot2, slot3)
	slot0:OverlayPanel(slot0._tf)

	slot0.showTypes = slot1
	slot0.firstShopIds = slot2
	slot0.showDrawAward = slot3 == 1
	slot0.drawAwardActivity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND_DRAW_AWARD)

	slot0:DoUpdateShops()
	slot0:UpdateData()
	slot0:SetShopList()
end

slot0_0.OnHide = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0:ResetCommanderDressPreview(false)

	slot0.shoppingCartCommodities = {}
	slot0.showingCommodity = nil

	slot0.islandShipDressHelper:Destroy()
	slot0:UnloadCharacter()
	slot0.drawAwardPage:Destroy()
	slot0.drawAwardPage:Reset()
	slot0.exchangSubView:ExecuteAction("Hide")

	slot1 = ipairs
	slot2 = slot0.loadingIdList or {}

	for slot4, slot5 in slot1(slot2) do
		IslandAssetLoadDispatcher.Instance:Cancel(slot5)
	end

	slot0.loadingIdList = {}
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
	slot0_0.super.OnDisable(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()

	if slot0.exchangSubView then
		slot0.exchangSubView:Destroy()

		slot0.exchangSubView = nil
	end

	slot0_0.super.OnDestroy(slot0)
end

slot0_0.CanEsc = function(slot0)
	if slot0.morphing then
		return false
	end

	return true
end

slot0_0.StaticUpdateCommodityTpl = function(slot0, slot1)
	local slot2, slot4, slot7, slot8
	slot2 = slot1:GetMaxNum() - slot1.purchasedNum

	setText(slot0:Find("name"), slot1:GetName())

	if #slot1:GetItems() == 1 and slot1:GetItems()[1][1] ~= DROP_TYPE_ISLAND_FURNITURE and slot1:GetItems()[1][1] ~= DROP_TYPE_ISLAND_DRESS and slot1:GetItems()[1][1] ~= DROP_TYPE_ISLAND_SKIN then
		slot3 = slot1:GetItems()[1]

		updateCustomDrop(slot0:Find("IslandItemTpl"), {
			type = slot3[1],
			id = slot3[2],
			count = slot3[3]
		}, {
			style = "island"
		})
	else
		GetImageSpriteFromAtlasAsync(slot1:GetIcon(), "", slot0:Find("IslandItemTpl/icon_bg/icon"))
	end

	setActive(slot0:Find("IslandItemTpl/icon_bg/count_bg"), slot1:IsShowPurchaseLimit())
	setText(slot0:Find("IslandItemTpl/icon_bg/count_bg/count"), slot2 .. "/" .. slot1:GetMaxNum())

	slot3 = slot1:GetResourceConsume()

	GetImageSpriteFromAtlasAsync(Drop.New({
		type = slot3[1],
		id = slot3[2]
	}):getIcon(), "", slot0:Find("cost/icon"))
	setText(slot0:Find("cost/num"), math.ceil((100 - slot1:GetDiscount()) / 100 * slot3[3]))

	slot4 = slot1:GetTag()

	setActive(slot0:Find("tags/timeLimit"), slot4 == IslandCommodity.TAG.TIME)
	setActive(slot0:Find("tags/new"), slot4 == IslandCommodity.TAG.NEW)
	setActive(slot0:Find("tags/hot"), slot4 == IslandCommodity.TAG.HOT)
	setActive(slot0:Find("discount"), slot1:GetDiscount() ~= 0)
	setText(slot0:Find("discount/Text"), "-" .. slot1:GetDiscount() .. "%")

	slot7 = Drop.New({
		count = 1,
		type = slot1:GetItems()[1][1],
		id = slot1:GetItems()[1][2]
	}):getOwnedCount()

	setActive(slot0:Find("have"), slot1:IsShowHave())
	setText(slot0:Find("have"), i18n("island_3Dshop_have") .. slot7)

	slot8 = underscore.all(slot1:GetItems(), function (slot0)
		return Drop.New({
			count = 1,
			type = slot0[1],
			id = slot0[2]
		}):getOwnedCount() > 0
	end)

	setActive(slot0:Find("hold"), slot1:IsShowHold() and (slot1:IsCharacterInviteItemHold() or slot8))
	setActive(slot0:Find("sellOut"), slot1:GetMaxNum() ~= 0 and slot2 == 0 and not isActive(slot0:Find("hold")))
	setActive(slot0:Find("cost"), not isActive(slot0:Find("sellOut")) and not isActive(slot0:Find("hold")))
	setActive(slot0:Find("select"), false)
	setText(slot0:Find("sellOut/Text"), i18n("common_sale_out"))
	setText(slot0:Find("hold/Text"), i18n("common_already owned"))
end

slot0_0.SortShopCommodities = function(slot0)
	table.sort(slot0, CompareFuncs({
		function (slot0)
			local slot1
			slot1 = slot0:GetMaxNum() - slot0.purchasedNum

			if slot0:GetMaxNum() ~= 0 and slot1 == 0 then
				return 3
			end

			if slot0:IsShowHold() then
				if slot0:IsCharacterInviteItemHold() then
					return 2
				else
					return underscore.all(slot0:GetItems(), function (slot0)
						return Drop.New({
							count = 1,
							type = slot0[1],
							id = slot0[2]
						}):getOwnedCount() > 0
					end) and 2 or 1
				end
			else
				return 1
			end
		end,
		function (slot0)
			return slot0:GetCfgSortIdx()
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

return slot0_0
