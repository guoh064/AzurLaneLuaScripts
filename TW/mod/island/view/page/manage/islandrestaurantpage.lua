local slot4, slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("IslandRestaurantPage", import("...base.IslandBasePage"))
slot0_0.MAX_ASSISTANT_CNT = 2
slot0_0.MAX_SHELF_CNT = 5
slot1_0 = Vector3(-210, 50)
slot2_0 = pg.island_item_data_template
slot3_0 = pg.island_set
slot4 = pg.island_buff_template

slot0_0.getUIName = function(slot0)
	return "IslandRestaurantUI"
end

slot0_0.OnLoaded = function(slot0)
	local slot4
	setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_manage_title"))

	slot0.rankTF = slot0._tf:Find("adapt/rank")
	slot0.rankIcon = slot0.rankTF:Find("icon")
	slot0.rankSlider = slot0.rankTF:Find("exp")
	slot0.rankText = slot0.rankTF:Find("exp/progress")
	slot0.eventContainer = slot0._tf:Find("content/event_container")
	slot0.eventTitleTF = slot0.eventContainer:Find("event/title")
	slot0.eventDescTF = slot0.eventContainer:Find("event/desc/Text")

	setText(slot0.eventContainer:Find("event/desc/effect"), "")

	slot0.itemsList = UIItemList.New(slot0._tf:Find("content/event_container/event/items"), slot0._tf:Find("content/event_container/event/items/tpl"))
	slot0.additionList = UIItemList.New(slot0._tf:Find("content/event_container/event/addition"), slot0._tf:Find("content/event_container/event/addition/tpl"))
	slot0.windowContainer = slot0._tf:Find("content/window_container")
	slot1 = slot0.windowContainer:Find("window")
	slot0.nameTF = slot1:Find("name/Text")
	slot0.nameEnTF = slot1:Find("name_en/Text")
	slot2 = slot1:Find("left/content")
	slot0.shipUIList = UIItemList.New(slot2, slot2:Find("tpl"))

	setText(slot2:Find("tpl/empty/Image/Text"), i18n("island_manage_sel_worker"))
	setText(slot2:Find("tpl/lock/Image/Text"), i18n("island_manage_upgrade_worker_level"))
	setText(slot2:Find("tpl/ship/skill/invalid/Text"), i18n("island_manage_skill_cant_use"))

	slot0.commoditiesTF = slot1:Find("right/commodities")
	slot0.commoditiesEmptyTF = slot1:Find("right/commodities_empty")

	setText(slot0.commoditiesEmptyTF, i18n("island_manage_stock_out"))

	slot0.scrollRect = slot0.commoditiesTF:GetComponent("LScrollRect")
	slot0.detailPanel = slot1:Find("right/detail")
	slot0.detailNameTF = slot0.detailPanel:Find("dot/name")
	slot0.detailPriceTF = slot0.detailPanel:Find("price/value")
	slot0.detailDescTF = slot0.detailPanel:Find("desc")
	slot0.detailEffectTF = slot0.detailPanel:Find("effect/Text")
	slot0.shelfsTF = slot1:Find("right/shelfs")

	setText(slot0.shelfsTF:Find("infos/tip"), i18n("island_manage_item_select"))

	slot0.extraCapacityTF = slot0.shelfsTF:Find("infos/capacity")

	setText(slot0.extraCapacityTF:Find("name"), i18n("island_manage_capacity"))

	slot0.extraCapacityEffectTF = slot0.extraCapacityTF:Find("effect")
	slot0.shelfUIList = UIItemList.New(slot0.shelfsTF:Find("content"), slot0.shelfsTF:Find("content/tpl"))
	slot3 = slot1:Find("estimate")

	setText(slot3:Find("Text"), i18n("island_manage_predict_saleroom"))
	setText(slot3:Find("count/Text"), i18n("island_manage_cnt"))
	setText(slot3:Find("sales/Text"), i18n("island_manage_saleroom") .. ":")

	slot0.estimateCntTF = slot3:Find("count/value")
	slot0.estimateSalesTF = slot3:Find("sales/value")
	slot0.buffInfoBtn = slot3:Find("info")
	slot0.buffInfoPanel = slot3:Find("info_panel")

	setText(slot0.buffInfoPanel:Find("Text"), i18n("island_manage_addition"))

	slot0.buffInfoUIList = UIItemList.New(slot0.buffInfoPanel:Find("effects"), slot0.buffInfoPanel:Find("effects/tpl"))
	slot0.buffInfoEmptyTF = slot0.buffInfoPanel:Find("empty")

	setText(slot0.buffInfoEmptyTF:Find("Text"), i18n("island_manage_no_addition"))
	setText(slot0.buffInfoPanel:Find("tips"), i18n("island_manage_buff_tip"))

	slot0.btnsTF = slot1:Find("btns")
	slot4 = slot0.btnsTF:Find("prepare/open")

	setText(slot0.btnsTF:Find("prepare/auto/Text"), i18n("island_manage_auto_work"))

	slot0.openBtn = slot4

	setText(slot0.btnsTF:Find("prepare/open/Text"), i18n("island_manage_start_work"))
	setText(slot0.btnsTF:Find("opening/Text"), i18n("island_manage_working"))
	setText(slot0.btnsTF:Find("close/Text"), i18n("island_manage_result"))
	setText(slot0.btnsTF:Find("end/Text"), i18n("island_manage_end_daily_work"))
	setText(slot0._tf:Find("content/event_container/event/title/Text"), i18n("island_post_event_addition_label"))

	slot0.ticketBtn = slot0.btnsTF:Find("opening/ticket")
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_manage.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankTF, function ()
		slot0_1:OpenPage(IslandRestaurantRankPage, slot0_1.restId)
	end, SFX_PANEL)

	slot3 = slot0_1.btnsTF

	onButton(slot0_1, slot3:Find("prepare/auto"), function ()
		if not slot0_1.isOperable then
			return
		end

		slot0_1:OnAutoSelect()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.openBtn, function ()
		local slot0
		slot0 = {}

		for slot4, slot5 in ipairs(slot0_1.assistantsData) do
			slot0[slot5.id] = slot0_1.selectedShipIds[slot4]
		end

		slot0_1:emit(IslandMediator.OPEN_RESTAURANT, {
			restId = slot0_1.restId,
			ships = slot0,
			commodities = slot0_1.selectedDic,
			estimateData = {
				trade_id = slot0_1.restId,
				sell_num_min = slot0_1.totalMinCnt,
				sell_num_max = slot0_1.totalMaxCnt,
				sell_money_min = slot0_1.totalMinSales,
				sell_money_max = slot0_1.totalMaxSales
			}
		})
	end, SFX_PANEL)

	slot3 = slot0_1.btnsTF

	onButton(slot0_1, slot3:Find("close"), function ()
		slot0_1:emit(IslandMediator.CLOSE_RESTAURANT, slot0_1.restId, slot0_1.isPost)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buffInfoBtn, function ()
		if isActive(slot0_1.buffInfoPanel) then
			setActive(slot0_1.buffInfoPanel, false)
		else
			setActive(slot0_1.buffInfoPanel, true)
			slot0_1.buffInfoUIList:align(#slot0_1.buffInfos)
			setActive(slot0_1.buffInfoEmptyTF, #slot0_1.buffInfos == 0)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ticketBtn, function ()
		slot0_1:OpenPage(IslandTicketUsePage, IslandUseTicketCommand.TYPES.MANAGE, slot0_1.restId)
	end, SFX_PANEL)

	slot1 = slot0_1.shipUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShipItem(slot1, slot2)
		end
	end)

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot1 = slot0_1.shelfUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShelfItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.buffInfoUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.buffInfos[slot1 + 1]

			setText(slot2:Find("bg/name"), slot3.name)
			setText(slot2:Find("bg/effect"), slot3.effect)
		end
	end)

	slot0_1.priceFactor = slot3_0.island_manage_price_coefficient.key_value_int / 100
	slot0_1.argA = slot3_0.island_manage_sale_coefficient_a.key_value_int / 100
	slot0_1.argB = slot3_0.island_manage_sale_coefficient_b.key_value_int / 100
	slot0_1.argC = slot3_0.island_manage_sale_coefficient_c.key_value_int / 100
	slot0_1.saleConst = slot3_0.island_manage_sale_constant.key_value_int / 100
	slot0_1.maxAttrEffect = pg.island_chara_att[1].manage_effect / 10000
	slot0_1.minSaleCnt = slot3_0.island_manage_sale_limit.key_value_int
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_OPEN_RESTAURANT_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_CLOSE_RESTAURANT_DONE, slot0.Flush)
	slot0:AddListener(IslandManageAgecny.ON_DAILY_REFRESH, slot0.Flush)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_OPEN_RESTAURANT_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_CLOSE_RESTAURANT_DONE, slot0.Flush)
	slot0:RemoveListener(IslandManageAgecny.ON_DAILY_REFRESH, slot0.Flush)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandFoodCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if isActive(slot0_1.detailPanel) then
			setActive(slot0_1.detailPanel, false)
		end

		if not slot0_1.isOperable then
			return
		end

		slot0_1:AddOnShelf(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.AddOnShelf = function(slot0, slot1)
	if slot0.shelfCnt <= #slot0.shelfInfos then
		return
	end

	slot2 = math.min(slot1.item:GetCount(), slot0.baseCapacity + slot0.extraCapacity)
	slot0.selectedDic[slot1.item.id] = slot2

	slot1:UpdateSelectedCnt(slot2)
	slot0:FlushShelfs()
	slot0:FlushEstimate()
end

slot0_0.ShowDetailPanel = function(slot0, slot1, slot2)
	setAnchoredPosition(slot0.detailPanel, slot2 + slot1_0)
	setActive(slot0.detailPanel, true)
	setText(slot0.detailNameTF, slot1:GetName())
	setText(slot0.detailPriceTF, math.floor(slot1:getConfig("order_price") * slot0.priceFactor))
	setText(slot0.detailDescTF, slot1:GetDesc())
	setText(slot0.detailEffectTF, i18n("island_manage_attr_effect") .. IslandShipAttr.ATTRS_CH[1] .. "、" .. IslandShipAttr.ToChinese(IslandShipAttr.GetAtrrName(slot1:getConfig("sub_attribute")[1])))
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot7, slot3_1, slot5_1
	slot3_1 = slot0_1.cards[slot2]

	if not slot3_1 then
		slot0_1:OnInitItem(slot2)

		slot3_1 = slot0_1.cards[slot2]
	end

	slot4 = slot0_1.displays[slot1 + 1]

	if slot4 then
		slot3_1:Update(slot4, slot0_1.isOperable and (slot0_1.selectedDic and slot0_1.selectedDic[slot4.id] and slot0_1.selectedDic[slot4.id] or 0) or 0, slot0_1.eventEffects[slot4.id], slot0_1:GetAttrsFactorsRatio(slot4.id))
	end

	slot5_1 = slot0_1.detailPanel.parent
	slot5_1 = slot5_1:InverseTransformPoint(slot3_1._tf.position)
	slot7 = GetOrAddComponent(slot3_1._go, typeof(UILongPressTrigger)).onLongPressed

	slot7:AddListener(function ()
		slot0_1:ShowDetailPanel(slot3_1.item, slot5_1)
	end)
end

slot0_0.UpdateCardWithItemId = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.item.id == slot1 then
			slot6:UpdateSelectedCnt(slot0.selectedDic[slot1] or 0)
		end
	end
end

slot0_0.OnShow = function(slot0, slot1, slot2)
	slot0:BlurPanel()
	setActive(slot0.buffInfoPanel, false)

	slot0.restId = slot1
	slot0.isPost = slot2
	slot0.cards = {}

	slot0:Flush()
end

slot0_0.OnEnable = function(slot0)
	slot0:Flush()
end

slot0_0.Flush = function(slot0)
	slot0:FlushData()
	slot0:FlushName()
	slot0:FlushRank()
	slot0:FlushEvent()

	slot0.selectedShipIds = nil

	slot0:FlushAssistants()

	slot0.selectedDic = nil

	slot0:FlushCards()
	slot0:FlushShelfs()
	slot0:FlushEstimate()
	slot0:FlushBtns()
end

slot0_0.FlushData = function(slot0)
	slot0.rest = getProxy(IslandProxy):GetIsland():GetManageAgency():GetRestaurant(slot0.restId)
	slot0.shelfCnt = slot0.rest:GetShelfCnt()
	slot0.assistantsData = slot0.rest:GetAssistants()
	slot0.baseCapacity = slot0.rest:GetBaseShelfCapacity()
	slot0.extraCapacity = 0
	slot0.isOperable = slot0.rest:GetStatus() == IslandRestaurant.STATUS.PREPARE
end

slot0_0.FlushName = function(slot0)
	setText(slot0.nameTF, slot0.rest:getConfig("name"))
	setText(slot0.nameEnTF, slot0.rest:getConfig("name_en"))
end

slot0_0.FlushRank = function(slot0)
	local slot1, slot2
	LoadImageSpriteAsync("island/islandrestaurant/" .. slot0.rest:GetRankIcon(), "", slot0.rankIcon)

	slot1 = slot0.rest:GetSales()
	slot2 = slot0.rest:GetCanUpgradeExp()

	setText(slot0.rankText, slot1 .. "/" .. slot2)
	setSlider(slot0.rankSlider, 0, 1, slot2 == 0 and 0 or slot1 / slot2)
end

slot0_0.FlushEvent = function(slot0)
	slot0.eventId, slot0.eventEffects, slot0.eventInfluence = slot0.rest:GetEventInfo()

	setActive(slot0.eventContainer, slot0.eventId ~= 0)

	if slot0.eventId ~= 0 then
		slot1 = pg.island_manage_event[slot0.eventId]

		setText(slot0.eventTitleTF, slot1.name)
		setText(slot0.eventDescTF, string.gsub(slot1.desc, "$1", slot0.rest:getConfig("name")))
		slot0:UpdateAddition(slot0.rest)
	end
end

slot0_0.UpdateAddition = function(slot0, slot1)
	local slot2_1, slot5_1
	slot2_1 = slot0:WarpItemInfo(slot1)

	slot0.itemsList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, Drop.New({
				count = 0,
				type = DROP_TYPE_ISLAND_ITEM,
				id = slot2_1[slot1 + 1].id
			}))
		end
	end)
	slot0.itemsList:align(#slot2_1)

	slot5_1 = slot0:WarpAdditionInfo(pg.island_manage_event[slot1:GetEventInfo()])

	slot0.additionList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), slot5_1[slot1 + 1][1])
			setText(slot2:Find("value"), "+" .. slot5_1[slot1 + 1][2] .. "%")
		end
	end)
	slot0.additionList:align(#slot5_1)
end

slot0_0.WarpItemInfo = function(slot0, slot1)
	local slot2, slot11
	slot2 = {}
	slot3, slot4 = slot1:GetEventInfo()
	slot5 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot9 = "item_id"

	for slot9, slot10 in ipairs(slot1:getConfig(slot9)) do
		slot11 = slot5:GetItemById(slot10[1])
		slot11 = slot11 or IslandItem.New({
			id = slot10[1]
		})

		if slot11 and slot4[slot11.id] then
			table.insert(slot2, slot11)
		end
	end

	return slot2
end

slot0_0.WarpAdditionInfo = function(slot0, slot1)
	slot2 = {}

	table.insert(slot2, {
		i18n("island_addition_influence"),
		slot1.influence_bonus
	})
	table.insert(slot2, {
		i18n("island_addition_sale"),
		slot1.event_effect[1][1]
	})

	return slot2
end

slot0_0.FlushAssistants = function(slot0_1)
	local slot1, slot4, slot7, slot8, slot9
	if not slot0_1.selectedShipIds then
		slot1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency()
		slot0_1.selectedShipIds = {}

		for slot5, slot6 in ipairs(slot0_1.assistantsData) do
			slot7 = slot6.shipId

			if slot7 ~= 0 then
				table.insert(slot0_1.selectedShipIds, slot7)
			end
		end
	end

	slot0_1.selectedShips = {}
	slot1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency()

	for slot5, slot6 in ipairs(slot0_1.selectedShipIds) do
		table.insert(slot0_1.selectedShips, slot1:GetShipById(slot6))
	end

	slot0_1.shipUIList:align(slot0_0.MAX_ASSISTANT_CNT)

	slot0_1.extraPricePer = 0
	slot0_1.extraCapacity = 0
	slot0_1.buffInfos = {}

	for slot6, slot7 in ipairs(IslandBuffHelper.GetManageSellPriceBuffs(slot0_1.selectedShips, slot0_1.restId)) do
		slot8 = slot7:GetBuffEffect()[2]

		table.insert(slot0_1.buffInfos, {
			name = i18n("island_manage_saleroom"),
			effect = "+" .. slot8 .. "%"
		})

		slot0_1.extraPricePer = slot0_1.extraPricePer + slot8 / 100
	end

	for slot7, slot8 in ipairs(IslandBuffHelper.GetManageSellNumBuffs(slot0_1.selectedShips, slot0_1.restId)) do
		slot9 = slot8:GetBuffEffect()[2]

		table.insert(slot0_1.buffInfos, {
			name = i18n("island_manage_capacity"),
			effect = "+" .. slot9
		})

		slot0_1.extraCapacity = slot0_1.extraCapacity + slot9
	end

	if slot0_1.statusCheckTimer then
		slot0_1.statusCheckTimer:Stop()
	end

	if slot0_1.isOperable then
		slot0_1.shipStatus = IslandBuffHelper.GetManageStatus(slot0_1.selectedShips, slot0_1.restId)

		if #slot0_1.shipStatus > 0 then
			slot0_1.statusCheckTimer = Timer.New(function ()
				if underscore.reduce(slot0_1.shipStatus, 0, function (slot0, slot1)
					return slot0 + (slot1:IsExpiration() and 1 or 0)
				end) > 0 then
					slot0_1:OnStatusExpired()
				end
			end, 1, -1)

			slot0_1.statusCheckTimer:Start()
		end
	end

	setActive(slot0_1.extraCapacityTF, slot0_1.isOperable and slot0_1.extraCapacity > 0)
	setText(slot0_1.extraCapacityEffectTF, "+" .. slot0_1.extraCapacity)
	slot0_1.buffInfoUIList:align(#slot0_1.buffInfos)
	setActive(slot0_1.buffInfoEmptyTF, #slot0_1.buffInfos == 0)

	slot4 = slot0_1.shelfInfos

	if slot4 then
		if #slot0_1.shelfInfos > 0 then
			slot4 = slot0_1.selectedShipIds

			if slot4 then
				if #slot0_1.selectedShipIds <= 0 then
					slot4 = false
				else
					slot4 = true
				end
			end
		end
	end

	setGray(slot0_1.openBtn, not slot4, true)
	setButtonEnabled(slot0_1.openBtn, slot4)
end

slot0_0.GetEffectiveManangeSkill = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetSkill()

	return slot2:IsEffectiveInRest(slot0.restId) and slot2 or nil
end

slot0_0.GetEffectiveManangeUnlockSkill = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEffectiveManangeSkill(slot1)

	return slot2 and slot2:IsUnlock() and slot2 or nil
end

slot0_0.UpdateShipItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot4_1
	slot3 = slot1 + 1
	slot2.name = slot3
	slot4_1 = slot3 <= #slot0_1.assistantsData

	setActive(slot2:Find("lock"), not slot4_1)

	slot5 = slot0_1.selectedShips[slot3]
	slot8 = slot2

	setActive(slot2.Find(slot8, "empty"), slot4_1 and not slot5)

	slot8 = slot2

	setActive(slot2.Find(slot8, "ship"), slot4_1 and slot5)
	onButton(slot0_1, slot2, function ()
		if not slot4_1 or not slot0_1.isOperable then
			return
		end

		slot0_1:OpenPage(IslandShipSelectPage, {
			showBenefits = true,
			showType = IslandSelectShipCard.SHOW_TYPE.RESTAURANT,
			restId = slot0_1.restId,
			selectNum = #slot0_1.assistantsData,
			selectedIds = Clone(slot0_1.selectedShipIds),
			attrType = IslandShipAttr.MANAGE_KEY,
			confirmFunc = function (slot0)
				slot0_1:OnSelectedShipsDone(slot0)
			end,
			emptyInfoTitle = slot0_1.rest:getConfig("name")
		})
	end, SFX_PANEL)

	if slot5 then
		local slot10_1
		slot6 = slot2:Find("ship")

		setText(slot6:Find("name"), slot5:GetName())

		slot7 = slot0_1:GetEffectiveManangeSkill(slot5)
		slot10_1 = slot6

		setActive(slot6.Find(slot10_1, "skill"), slot7 and slot7:IsUnlock())

		slot10_1 = slot6

		setActive(slot6.Find(slot10_1, "skill_lock"), slot7 and not slot7:IsUnlock())
		GetImageSpriteFromAtlasAsync("ShipYardIcon/" .. IslandShip.StaticGetPrefab(slot5.id), "", slot6:Find("icon"))

		slot9 = slot6:Find("skill")

		if slot7 then
			if slot7:IsUnlock() then
				setActive(slot9:Find("effects"), true)
				setActive(slot9:Find("invalid"), false)
				LoadImageSpriteAsync("island/islandskillicon/" .. slot7:GetIcon(), "", slot9:Find("skill_icon"))
				setText(slot9:Find("skill_name"), slot7:GetName())

				slot10_1 = IslandBuffHelper.GetAllShipManageBuffs(slot5, slot0_1.restId)

				UIItemList.StaticAlign(slot9:Find("effects"), slot9:Find("effects/tpl"), #slot10_1, function (slot0, slot1, slot2)
					local slot3, slot4, slot5, slot6
					if slot0 == UIItemList.EventUpdate then
						slot3 = slot10_1[slot1 + 1]
						slot4 = slot3:GetBuffType()
						slot5 = ""
						slot6 = ""

						if slot4 == IslandBuffType.SHIP_MANAGE_SELL_PRICE then
							slot5 = i18n("island_manage_saleroom")
							slot6 = "+" .. slot3:GetBuffEffect()[2] .. "%"
						elseif slot4 == IslandBuffType.SHIP_MANAGE_SELL_NUM then
							slot5 = i18n("island_manage_capacity")
							slot6 = "+" .. slot3:GetBuffEffect()[2]
						end

						setText(slot2:Find("name"), slot5)
						setText(slot2:Find("effect"), slot6)
					end
				end)

				return
			end

			setText(slot6:Find("skill_lock/Image/Text"), i18n("island_need_star_1", slot5:GetSkillUnlockLevel()))
		else
			slot10 = slot5:GetSkill()

			setActive(slot6:Find("skill"), true)
			LoadImageSpriteAsync("island/islandskillicon/" .. slot10:GetIcon(), "", slot9:Find("skill_icon"))
			setText(slot9:Find("skill_name"), slot10:GetName())
			setActive(slot9:Find("effects"), false)
			setActive(slot9:Find("invalid"), true)
		end
	end
end

slot0_0.FlushCards = function(slot0)
	local slot7
	slot0.displays = {}
	slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot5 = "item_id"

	for slot5, slot6 in ipairs(slot0.rest:getConfig(slot5)) do
		slot7 = slot1:GetItemById(slot6[1])

		if slot7 then
			table.insert(slot0.displays, slot7)
		end
	end

	setActive(slot0.commoditiesEmptyTF, #slot0.displays <= 0)
	setActive(slot0.commoditiesTF, #slot0.displays > 0)
	slot0:CaclAttrsFactors()

	if #slot0.displays > 0 then
		slot0:SortDisplays()
	end
end

slot0_0.SortDisplays = function(slot0_1)
	table.sort(slot0_1.displays, CompareFuncs({
		function (slot0)
			return -slot0_1.subAttrFactorsDic[slot0.id]
		end,
		function (slot0)
			return -slot0:getConfig("order_price") * slot0_1.priceFactor
		end,
		function (slot0)
			return slot0.id
		end
	}))

	if slot0_1:isShowing() then
		slot0_1.scrollRect:SetTotalCount(#slot0_1.displays, -1)
	end
end

slot0_0.CaclAttrsFactors = function(slot0)
	local slot6
	slot0.subAttrFactorsDic = {}
	slot0.mainAttrFactorsDic = {}

	for slot4, slot5 in ipairs(slot0.displays) do
		slot6 = slot5:getConfig("sub_attribute")[1]
		slot0.subAttrFactorsDic[slot5.id] = slot6 and slot0_0.CaclShipAttrFactors(slot0.selectedShips, slot6) or 0
		slot0.mainAttrFactorsDic[slot5.id] = slot0_0.CaclShipAttrFactors(slot0.selectedShips, IslandShipAttr.MANAGE_KEY)
	end
end

slot0_0.GetSubAttrFactors = function(slot0, slot1)
	local slot2
	if slot0.subAttrFactorsDic[slot1] then
		return slot0.subAttrFactorsDic[slot1]
	end

	slot2 = slot2_0[slot1].sub_attribute[1]
	slot0.subAttrFactorsDic[slot1] = slot2 and slot0_0.CaclShipAttrFactors(slot0.selectedShips, slot2) or 0

	return slot0.subAttrFactorsDic[slot1]
end

slot0_0.GetMainAttrFactors = function(slot0, slot1)
	if slot0.mainAttrFactorsDic[slot1] then
		return slot0.mainAttrFactorsDic[slot1]
	end

	slot0.mainAttrFactorsDic[slot1] = slot0_0.CaclShipAttrFactors(slot0.selectedShips, IslandShipAttr.MANAGE_KEY)

	return slot0.mainAttrFactorsDic[slot1]
end

slot0_0.GetAttrsFactorsRatio = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot2_0[slot1].sub_attribute[2] / 100
	slot3 = slot0:GetMainAttrFactors(slot1) + slot0:GetSubAttrFactors(slot1) * slot2
	slot4 = #slot0.assistantsData * (slot0.maxAttrEffect + slot0.maxAttrEffect * slot2)

	return slot4 == 0 and 0 or slot3 / slot4
end

slot0_0.FlushShelfs = function(slot0)
	local slot1
	if not slot0.selectedDic then
		slot0.selectedDic = {}

		for slot4, slot5 in ipairs(slot0.rest:GetCommondities()) do
			slot0.selectedDic[slot5.id] = slot5.num
		end
	end

	slot0.shelfInfos = {}

	for slot4, slot5 in pairs(slot0.selectedDic) do
		table.insert(slot0.shelfInfos, {
			id = slot4,
			num = slot5
		})
	end

	slot0.shelfUIList:align(slot0_0.MAX_SHELF_CNT)

	slot1 = slot0.shelfInfos

	if slot1 then
		if #slot0.shelfInfos > 0 then
			slot1 = slot0.selectedShipIds

			if slot1 then
				if #slot0.selectedShipIds <= 0 then
					slot1 = false
				else
					slot1 = true
				end
			end
		end
	end

	setGray(slot0.openBtn, not slot1, true)
	setButtonEnabled(slot0.openBtn, slot1)
end

slot0_0.UpdateShelfItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot5_1
	slot3 = slot1 + 1
	slot2.name = slot3
	slot4 = slot3 <= slot0_1.shelfCnt

	setActive(slot2:Find("lock"), not slot4)

	slot5_1 = slot0_1.shelfInfos[slot3]
	slot8 = slot2

	setActive(slot2.Find(slot8, "empty"), slot4 and not slot5_1)

	slot8 = slot2

	setActive(slot2.Find(slot8, "commodity"), slot4 and slot5_1)

	if slot5_1 then
		slot6 = slot2:Find("commodity")

		LoadImageSpriteAsync("island/" .. slot2_0[slot5_1.id].icon, "", slot6:Find("bg/icon"))

		slot7 = slot0_1.baseCapacity + slot0_1.extraCapacity

		if slot0_1.isOperable then
			setText(slot6:Find("count/Text"), slot5_1.num .. "/" .. (slot0_1.extraCapacity > 0 and setColorStr(slot7, "#7BF59DFF") or slot7))
		else
			setText(slot6:Find("count/Text"), slot5_1.num)
		end

		setActive(slot6:Find("event"), slot0_1.eventEffects[slot5_1.id])
		setFillAmount(slot6:Find("bg/silder/bar"), slot0_1:GetAttrsFactorsRatio(slot5_1.id))
		setActive(slot6:Find("reduce"), slot0_1.isOperable)
		onButton(slot0_1, slot6:Find("reduce"), function ()
			if not slot0_1.isOperable then
				return
			end

			slot0_1:ReduceShelfCnt(slot5_1.id, 1)
			slot0_1:FlushEstimate()
		end, SFX_PANEL)

		if slot7 < slot5_1.num then
			slot0_1:ReduceShelfCnt(slot5_1.id, slot5_1.num - slot7)
			slot0_1:FlushEstimate()
		end
	end
end

slot0_0.ReduceShelfCnt = function(slot0, slot1, slot2)
	slot0.selectedDic[slot1] = slot0.selectedDic[slot1] - slot2

	if slot0.selectedDic[slot1] <= 0 then
		slot0.selectedDic[slot1] = nil
	end

	slot0:UpdateCardWithItemId(slot1)
	slot0:FlushShelfs()
end

slot0_0.FlushEstimate = function(slot0)
	local slot1
	slot1 = slot0.rest:GetStatus()

	if slot1 == IslandRestaurant.STATUS.OPENING or slot1 == IslandRestaurant.STATUS.CLOSE then
		slot2 = slot0.rest:GetEstimateData()

		setText(slot0.estimateCntTF, slot2.cntMin .. "-" .. slot2.cntMax)
		setText(slot0.estimateSalesTF, slot2.salesMin .. "-" .. slot2.salesMax)
	else
		slot2, slot3 = slot0.rest:GetRandomSaleCntBound()
		slot7 = 0
		slot0.totalMaxSales = slot7
		slot0.totalMinSales = 0
		slot0.totalMaxCnt = 0
		slot0.totalMinCnt = 0

		for slot7, slot8 in pairs(slot0.selectedDic) do
			slot9 = slot0:CaclBaseSaleCnt(slot7)
			slot10 = math.min(slot8, math.max(slot0.minSaleCnt, slot9 + slot2))
			slot11 = math.min(slot8, math.max(slot0.minSaleCnt, slot9 + slot3))
			slot0.totalMinSales = slot0.totalMinSales + slot0:CaclGroupPrice(slot7, slot10)
			slot0.totalMaxSales = slot0.totalMaxSales + slot0:CaclGroupPrice(slot7, slot11)
			slot0.totalMinCnt = slot0.totalMinCnt + slot10
			slot0.totalMaxCnt = slot0.totalMaxCnt + slot11
		end

		setText(slot0.estimateCntTF, slot0.totalMinCnt .. "-" .. slot0.totalMaxCnt)
		setText(slot0.estimateSalesTF, slot0.totalMinSales .. "-" .. slot0.totalMaxSales)
	end
end

slot0_0.CaclBaseSaleCnt = function(slot0, slot1)
	return math.floor((slot2_0[slot1].manage_influence / 100 + (slot0.eventEffects[slot1] and slot0.eventInfluence or 0)) * (slot0.argA + slot0:GetMainAttrFactors(slot1)) * (slot0.argB + slot0:GetSubAttrFactors(slot1) * slot2_0[slot1].sub_attribute[2] / 100) * (slot0.argC + slot0.rest:GetRankFactor()) / slot0.saleConst)
end

slot0_0.CaclGroupPrice = function(slot0, slot1, slot2)
	return math.floor(slot2_0[slot1].order_price * slot0.priceFactor * slot2 * (1 + (slot0.eventEffects[slot1] or 0) + slot0.extraPricePer))
end

slot0_0.OnStatusExpired = function(slot0)
	slot0:FlushAssistants()
	slot0:FlushCards()
	slot0:FlushShelfs()
	slot0:FlushEstimate()
end

slot0_0.OnSelectedShipsDone = function(slot0, slot1)
	slot0.selectedShipIds = slot1

	slot0:FlushAssistants()
	slot0:FlushCards()
	slot0:FlushShelfs()
	slot0:FlushEstimate()
end

slot0_0.OnAutoSelect = function(slot0)
	local slot5
	slot0.selectedShipIds = slot0:GetAutoShipIds()

	slot0:FlushAssistants()
	slot0:FlushCards()

	slot0.selectedDic = {}

	for slot4 = 1, slot0.shelfCnt do
		slot5 = slot0.displays[slot4]

		if slot5 then
			slot0.selectedDic[slot5.id] = math.min(slot5:GetCount(), slot0.baseCapacity + slot0.extraCapacity)
		end
	end

	slot0.scrollRect:SetTotalCount(#slot0.displays, -1)
	slot0:FlushShelfs()
	slot0:FlushEstimate()
end

slot0_0.GetAutoShipIds = function(slot0_1)
	local slot1, slot2, slot6
	slot2 = getProxy(IslandProxy)
	slot2 = slot2:GetIsland()
	slot2 = slot2:GetCharacterAgency()
	slot1 = underscore.select(slot2:GetShips(), function (slot0)
		return slot0:IsDelegable()
	end)

	slot6 = function(slot0)
		return slot0.id
	end

	table.sort(slot1, CompareFuncs({
		function (slot0)
			return slot0_1:GetEffectiveManangeUnlockSkill(slot0) and 0 or 1
		end,
		function (slot0)
			return -underscore.reduce(IslandBuffHelper.GetShipBuffsByType({
				slot0
			}, IslandBuffType.SHIP_MANAGE_SELL_PRICE), 0, function (slot0, slot1)
				return slot0 + slot1:GetBuffEffect()[2]
			end)
		end,
		function (slot0)
			return -underscore.reduce(IslandBuffHelper.GetShipBuffsByType({
				slot0
			}, IslandBuffType.SHIP_MANAGE_SELL_NUM), 0, function (slot0, slot1)
				return slot0 + slot1:GetBuffEffect()[2]
			end)
		end,
		slot6
	}))

	slot2 = {}

	for slot6 = 1, #slot0_1.assistantsData do
		if slot1[slot6] then
			table.insert(slot2, slot1[slot6].id)
		end
	end

	if #slot2 == 0 and #slot0_1.assistantsData > 0 then
		table.insert(slot2, IslandCharacterAgency.NPC_CONFIG_ID)
	end

	return slot2
end

slot0_0.FlushBtns = function(slot0)
	local slot1_1
	slot1_1 = slot0.rest
	slot1_1 = slot1_1:GetStatus()

	eachChild(slot0.btnsTF, function (slot0)
		setActive(slot0, slot0.name == slot1_1)
	end)

	if slot1_1 == IslandRestaurant.STATUS.OPENING then
		if not slot0.timer then
			slot0:StartTimer()
			slot0:UpdateTime()
		end
	else
		slot0:StopTimer()
	end

	setActive(slot0.buffInfoBtn, slot0.isOperable)
end

slot0_0.UpdateTime = function(slot0)
	slot1 = pg.TimeMgr.GetInstance()
	slot2 = slot0.rest:GetEndTime() - slot1:GetServerTime()

	setText(slot0.btnsTF:Find("opening/time"), slot1:DescCDTime(slot2))

	if slot2 <= 0 then
		slot0:FlushBtns()
	end
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnHide = function(slot0)
	slot0:StopTimer()

	if slot0.statusCheckTimer then
		slot0.statusCheckTimer:Stop()

		slot0.statusCheckTimer = nil
	end

	slot0:UnBlurPanel()
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)
	slot0:OnHide()
end

slot0_0.CaclShipAttrFactors = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot0) do
		slot2 = slot2 + pg.island_chara_att[slot7:GetAttrGrade(IslandShipAttr.GetAtrrName(slot1))].manage_effect / 10000
	end

	return slot2
end

return slot0_0
