local slot0, slot1_0, slot2_0
slot0 = class("BackYardFurniturePage", import(".BackYardShopBasePage"))
slot1_0 = Furniture.INDEX_TO_SHOP_TYPE

table.insert(slot1_0, 1, {})

slot2_0 = function(slot0)
	return slot1_0[slot0]
end

slot0.getUIName = function(slot0)
	return "BackYardFurniturePage"
end

slot0.OnLoaded = function(slot0)
	slot0.scrollRect = slot0._tf:Find("adpter/frame/bg"):GetComponent("LScrollRect")
	slot0.searchInput = slot0._tf:Find("adpter/search")
	slot0.searchClear = slot0._tf:Find("adpter/search/clear")
	slot0.filterBtn = slot0._tf:Find("adpter/filter")
	slot0.filterBtnTxt = slot0.filterBtn:Find("Text"):GetComponent(typeof(Text))
	slot0.filterBtnTxt.text = i18n("word_default")
	slot0.orderBtn = slot0._tf:Find("adpter/order")
	slot0.orderBtnIcon = slot0.orderBtn:Find("icon")
	slot0.orderBtnTxt = slot0.orderBtn:Find("Text"):GetComponent(typeof(Text))

	setText(slot0.searchInput:Find("Placeholder"), i18n("courtyard_label_search_holder"))
end

slot0.OnInit = function(slot0_1)
	local slot1_1
	slot0_1.cards = {}

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	onInputChanged(slot0_1, slot0_1.searchInput, function ()
		setActive(slot0_1.searchClear, getInputText(slot0_1.searchInput) ~= "")
		slot0_1:OnSearchKeyChange()
	end)
	onButton(slot0_1, slot0_1.searchClear, function ()
		setInputText(slot0_1.searchInput, "")
	end, SFX_PANEL)

	slot0_1.orderMode = BackYardDecorationFilterPanel.ORDER_MODE_DASC
	slot0_1.orderBtnIcon.localScale = Vector3(1, -1, 1)

	slot1_1 = function(slot0)
		local slot1
		slot1 = ""

		if slot0 == BackYardDecorationFilterPanel.ORDER_MODE_ASC then
			slot1 = i18n("word_asc")
		elseif slot0 == BackYardDecorationFilterPanel.ORDER_MODE_DASC then
			slot1 = i18n("word_desc")
		end

		slot0_1.orderBtnTxt.text = slot1
	end

	onToggle(slot0_1, slot0_1.orderBtn, function (slot0)
		slot0_1.orderMode = slot0 and BackYardDecorationFilterPanel.ORDER_MODE_ASC or BackYardDecorationFilterPanel.ORDER_MODE_DASC

		slot1_1(slot0_1.orderMode)
		slot0_1:UpdateFliterData()
		slot0_1.contextData.filterPanel:Sort()
		slot0_1:OnFilterDone()

		slot0_1.orderBtnIcon.localScale = Vector3(1, slot0 and 1 or -1, 1)
	end, SFX_PANEL)
	slot1_1(slot0_1.orderMode)

	slot0_1.contextData.filterPanel.confirmFunc = function()
		slot0_1.filterBtnTxt.text = slot0_1.contextData.filterPanel.sortTxt

		slot0_1:OnFilterDone()
	end

	onButton(slot0_1, slot0_1.filterBtn, function ()
		slot0_1.contextData.filterPanel:setFilterData(slot0_1:GetData())
		slot0_1.contextData.filterPanel:ExecuteAction("Show")
	end, SFX_PANEL)
	slot0_1:UpdateFliterData()
end

slot0.UpdateFliterData = function(slot0)
	slot0.contextData.filterPanel:updateOrderMode(slot0.orderMode)
end

slot0.OnFilterDone = function(slot0)
	slot0.displays = slot0.contextData.filterPanel:GetFilterData()

	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0.OnDisplayUpdated = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6.id == slot1.id then
			slot0.displays[slot5] = slot1

			break
		end
	end
end

slot0.OnCardUpdated = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.furniture.id == slot1.id then
			slot6:Update(slot1)

			break
		end
	end
end

slot0.OnDormUpdated = function(slot0)
	slot0:UpdateFliterData()
end

slot0.OnSetUp = function(slot0)
	slot0:InitFurnitureList()
end

slot0.OnSearchKeyChange = function(slot0)
	slot0:InitFurnitureList()
end

slot0.InitFurnitureList = function(slot0)
	slot0.contextData.filterPanel:setFilterData(slot0:GetData())
	slot0.contextData.filterPanel:filter()
	slot0:OnFilterDone()
end

slot0.GetData = function(slot0_1)
	local slot5, slot7, slot13, slot14, slot1_1, slot2_1, slot3_1, slot4_1
	slot1_1 = {}
	slot2_1 = slot0_1.dorm
	slot2_1 = slot2_1:GetPurchasedFurnitures()

	slot3_1 = function(slot0)
		return pg.furniture_shop_template[slot0.id] and not slot0:isNotForSale() and (not slot0:isForActivity() or slot2_1[slot0.id]) and not not slot0:inTime()
	end

	slot4_1 = function(slot0)
		local slot1
		slot1 = getInputText(slot0_1.searchInput)

		if not slot1 or slot1 == "" then
			return true
		else
			return slot0:isMatchSearchKey(slot1)
		end
	end

	slot5 = function(slot0)
		local slot1
		slot1 = slot2_1[slot0]
		slot1 = slot1 or Furniture.New({
			id = slot0
		})

		if slot3_1(slot1) and slot4_1(slot1) then
			table.insert(slot1_1, slot1)
		end
	end

	if slot0_1.pageType == 5 then
		for slot9, slot10 in ipairs(pg.furniture_data_template.get_id_list_by_tag[7]) do
			slot5(slot10)
		end
	else
		slot7 = pg.furniture_data_template.get_id_list_by_type

		for slot11, slot12 in ipairs(slot2_0(slot0_1.pageType)) do
			slot13 = ipairs
			slot14 = slot7[slot12] or {}

			for slot16, slot17 in slot13(slot14) do
				slot5(slot17)
			end
		end
	end

	return slot1_1
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = BackYardFurnitureCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if slot2_1.furniture:canPurchase() then
			slot0_1.contextData.furnitureMsgBox:ExecuteAction("SetUp", slot2_1.furniture, slot0_1.dorm, slot0_1.player)
		end
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Clear()
	end
end

return slot0
