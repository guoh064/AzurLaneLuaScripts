local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("IslandInventoryPage", import("...base.IslandBasePage"))
slot1_0 = 101
slot2_0 = 102
slot3_0 = 103
slot4_0 = false
slot0_0.INVENTORY_TYPE_OVERFLOW = 100
slot0_0.INVENTORY_TYPE_COMMON = 101
slot0_0.MODE_VIEW = 0
slot0_0.MODE_EDIT = 1

slot0_0.getUIName = function(slot0)
	return "IslandInventoryUI"
end

slot0_0.OnLoaded = function(slot0)
	local slot1
	slot0.closeBtn = slot0._tf:Find("window/close_btn")
	slot0.filterBtn = slot0._tf:Find("window/sort_panel/index")
	slot0.orderBtn = slot0._tf:Find("window/sort_panel/sort")
	slot0.orderTxt = slot0._tf:Find("window/sort_panel/sort/Text"):GetComponent(typeof(Text))
	slot1 = slot0._tf
	slot0.orderArr = slot1:Find("window/sort_panel/sort/arr")
	slot0.toggles = {
		[slot0_0.INVENTORY_TYPE_OVERFLOW] = slot0._tf:Find("window/toggles/0"),
		[IslandItem.TYPE_MATERIAL] = slot0._tf:Find("window/toggles/1"),
		[IslandItem.TYPE_PROP] = slot0._tf:Find("window/toggles/2"),
		[IslandItem.TYPE_SPECIAL_PROP] = slot0._tf:Find("window/toggles/3")
	}
	slot0.indexDatas = {
		[slot0_0.INVENTORY_TYPE_OVERFLOW] = IslandInventoryIndexData.New(slot1_0),
		[IslandItem.TYPE_MATERIAL] = IslandInventoryIndexData.New(slot1_0),
		[IslandItem.TYPE_PROP] = IslandInventoryIndexData.New(slot2_0),
		[IslandItem.TYPE_SPECIAL_PROP] = IslandInventoryIndexData.New(slot3_0)
	}
	slot0.capacityTxt = slot0._tf:Find("window/upgrade/Text"):GetComponent(typeof(Text))
	slot0.upgradeBtn = slot0._tf:Find("window/upgrade")
	slot0.upgradeProg = slot0._tf:Find("window/upgrade/bar")
	slot0.batchSellBtn = slot0._tf:Find("window/batch_sell")
	slot0.sellPanel = slot0._tf:Find("window/sell_panel")

	setText(slot0.sellPanel:Find("tip"), i18n("island_quickselect_tip"))

	slot0.sortPaenl = slot0._tf:Find("window/sort_panel")
	slot0.sellBtn = slot0._tf:Find("window/sell_panel/batch_sell_1")
	slot0.sellCancelBtn = slot0._tf:Find("window/sell_panel/cancel")
	slot0.sellAllBtn = slot0._tf:Find("window/sell_panel/all")

	setActive(slot0.sellAllBtn, slot4_0)

	slot0.sellAllFlagTF = slot0.sellAllBtn:Find("flag")
	slot0.sellPriceTxt = slot0._tf:Find("window/sell_panel/price/Text"):GetComponent(typeof(Text))

	LoadImageSpriteAsync("island/" .. getIslandSeasonPtInfo().icon, "", slot0._tf:Find("window/sell_panel/price/Text/icon"))

	slot0.oneKeyPanel = slot0._tf:Find("window/one_key_panel")
	slot0.onekeyBtn = slot0._tf:Find("window/one_key_panel/fetch_btn")
	slot0.scrollRect = slot0._tf:Find("window/item_scrollview"):GetComponent("LScrollRect")

	setText(slot0._tf:Find("window/title/Text"), i18n("island_bag_title"))
	setText(slot0._tf:Find("window/batch_sell/Text"), i18n("island_batch_covert"))
	setText(slot0._tf:Find("window/sell_panel/price/label"), i18n("island_total_price"))
	setText(slot0._tf:Find("window/sell_panel/cancel/Text"), i18n("word_cancel"))
	setText(slot0._tf:Find("window/sell_panel/all/Text"), i18n("island_selectall"))
	setText(slot0._tf:Find("window/sell_panel/batch_sell_1/Text"), i18n("island_batch_covert"))
	setText(slot0._tf:Find("window/one_key_panel/fetch_btn/Text"), i18n("mail_get_oneclick"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		slot0_1:OpenPage(IslandInventoryUpgradePage)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.batchSellBtn, function ()
		slot0_1.mode = slot0_0.MODE_EDIT

		slot0_1:SetTotalCount()
		slot0_1:UpdateStyle()

		slot0_1.sellPriceTxt.text = "x 0"
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sellCancelBtn, function ()
		slot0_1.mode = slot0_0.MODE_VIEW

		slot0_1:SetTotalCount()
		slot0_1:UpdateStyle()

		for slot3, slot4 in ipairs(slot0_1.values) do
			slot0_1.values[slot3] = 0
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sellAllBtn, function (slot0)
		if not slot4_0 then
			return
		end

		if slot0_1.selAllFlag then
			slot0_1:UpdataUnselAll()
		else
			slot0_1:UpdataSelAll()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sellBtn, function ()
		local slot0_2
		slot0_2 = slot0_1:GetSellItems()

		if #slot0_2 <= 0 then
			return
		end

		slot0_1:ShowMsgBox({
			content = i18n("island_season_window_transformtip"),
			onYes = function ()
				if slot0_1.tagType == slot0_0.INVENTORY_TYPE_OVERFLOW then
					slot0_1:emit(IslandMediator.ON_CONVERT_SEASON_PT_4_OVERFLOW, slot0_2)
				else
					slot0_1:emit(IslandMediator.ON_CONVERT_SEASON_PT, slot0_2)
				end
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.onekeyBtn, function ()
		if slot0_1.tagType ~= slot0_0.INVENTORY_TYPE_OVERFLOW then
			return
		end

		slot0_1:emit(IslandMediator.ONE_KEY)
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	slot0:SetUp()
end

slot0_0.GetSellItems = function(slot0)
	local slot1, slot2
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.values) do
		slot7 = slot0.displays[slot5]
		slot1[slot7.id] = (slot1[slot7.id] or 0) + slot6
	end

	slot2 = {}

	for slot6, slot7 in pairs(slot1) do
		if slot7 > 0 then
			table.insert(slot2, {
				id = slot6,
				num = slot7
			})
		end
	end

	return slot2
end

slot0_0.UpdateStyle = function(slot0)
	setActive(slot0.sellPanel, slot0.mode == slot0_0.MODE_EDIT)
	setActive(slot0.sortPaenl, slot0.mode == slot0_0.MODE_VIEW and slot0.tagType ~= slot0_0.INVENTORY_TYPE_OVERFLOW)
	setActive(slot0.oneKeyPanel, slot0.tagType == slot0_0.INVENTORY_TYPE_OVERFLOW and slot0.mode ~= slot0_0.MODE_EDIT)
	setActive(slot0.batchSellBtn, slot0.mode == slot0_0.MODE_VIEW)

	if slot0.mode == slot0_0.MODE_EDIT then
		slot0:CheckSelAllFlag()
	end
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(IslandScene.ON_INVENTORY_FILTER, slot0.OnInventoryFilter)
	slot0:AddListener(GAME.ISLAND_UPGRADE_INVENTORY_DONE, slot0.OnUpgrade)
	slot0:AddListener(GAME.ISLAND_CONVERT_SEASON_PT_DONE, slot0.OnSell)
	slot0:AddListener(GAME.ISLAND_GET_OVERFLOW_ITEM_DOME, slot0.OnSell)
	slot0:AddListener(GAME.ISLAND_INVITE_SHIP_DONE, slot0.OnUseInvitation)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(IslandScene.ON_INVENTORY_FILTER, slot0.OnInventoryFilter)
	slot0:RemoveListener(GAME.ISLAND_UPGRADE_INVENTORY_DONE, slot0.OnUpgrade)
	slot0:RemoveListener(GAME.ISLAND_CONVERT_SEASON_PT_DONE, slot0.OnSell)
	slot0:RemoveListener(GAME.ISLAND_GET_OVERFLOW_ITEM_DOME, slot0.OnSell)
	slot0:RemoveListener(GAME.ISLAND_INVITE_SHIP_DONE, slot0.OnUseInvitation)
end

slot0_0.OnUseInvitation = function(slot0)
	slot0:SetTotalCount()
end

slot0_0.GetIndexData = function(slot0, slot1)
	assert(slot0.indexDatas[slot1])

	return slot0.indexDatas[slot1]
end

slot0_0.UpdateIndexData = function(slot0, slot1, slot2)
	assert(slot0.indexDatas[slot1])
	slot0.indexDatas[slot1]:SetData(slot2)
end

slot0_0.OnInventoryFilter = function(slot0, slot1)
	slot0:UpdateIndexData(slot0.tagType, slot1)
	slot0:FlushSortBtn()
	slot0:SetTotalCount()
end

slot0_0.OnUpgrade = function(slot0)
	slot0:SetTotalCount()
	slot0:FlushCapacity()
	slot0:ClosePage(IslandInventoryUpgradePage)
end

slot0_0.OnSell = function(slot0)
	slot0.mode = slot0_0.MODE_VIEW

	slot0:SetTotalCount()
	slot0:UpdateStyle()
	slot0:FlushCapacity()

	slot0.sellPriceTxt.text = "x 0"
end

slot0_0.SetUp = function(slot0)
	slot0.tagType = IslandItem.TYPE_MATERIAL
	slot0.mode = slot0_0.MODE_VIEW
	slot0.asc = true
	slot0.cards = {}

	slot0:FlushTags()
	slot0:FlushFilterBtn()
	slot0:FlushSortBtn()
	slot0:FlushList()
	slot0:FlushCapacity()
	slot0:UpdateStyle()
end

slot0_0.FlushCapacity = function(slot0_1)
	local slot1
	if slot0_1.tagType == IslandItem.TYPE_MATERIAL then
		local slot2_1, slot3_1, slot4_1
		setActive(slot0_1.upgradeBtn, true)
		setActive(slot0_1.batchSellBtn, true)

		slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
		slot2_1 = slot1:GetLength()
		slot3_1 = slot1:GetCapacity()

		setButtonEnabled(slot0_1.upgradeBtn, not slot1:IsMaxLevel())

		slot4_1 = slot2_1 / slot3_1

		slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.upgradeBtn), 0, slot4_1, math.min(slot4_1, 1)):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.capacityTxt.text = calcFloor(slot3_1 * slot0) .. "/" .. slot3_1

			setFillAmount(slot0_1.upgradeProg, slot0)
		end)):setOnComplete(System.Action(function ()
			slot0_1.capacityTxt.text = slot2_1 .. "/" .. slot3_1

			setFillAmount(slot0_1.upgradeProg, slot4_1)
		end))

		slot0_1.upgradeProg:GetComponent(typeof(Image)).color = slot4_1 > 0.85 and Color.New(0.9529411764705882, 0.4235294117647059, 0.43137254901960786, 1) or Color.New(0.2235294117647059, 0.7450980392156863, 1, 1)

		return
	end

	if slot0_1.tagType == slot0_0.INVENTORY_TYPE_OVERFLOW then
		setActive(slot0_1.upgradeBtn, false)
		setActive(slot0_1.batchSellBtn, true)
	else
		setActive(slot0_1.upgradeBtn, false)
		setActive(slot0_1.batchSellBtn, false)
	end
end

slot0_0.FlushTags = function(slot0_1)
	for slot4_1, slot5 in pairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:CheckEditMode(slot4_1)

				slot0_1.tagType = slot4_1

				slot0_1:FlushCapacity()
				slot0_1:FlushSortBtn()
				slot0_1:SetTotalCount()
				slot0_1:UpdateStyle()
			end
		end, SFX_PANEL)

		if slot4_1 == slot0_0.INVENTORY_TYPE_OVERFLOW then
			setText(slot5:Find("Text"), i18n("island_word_temp"))
		else
			setText(slot5:Find("Text"), IslandItemKind.Type2TagName(slot4_1))
		end
	end

	slot0_1:ActiveDefaultTag()
end

slot0_0.ActiveDefaultTag = function(slot0)
	local slot2
	slot2 = getProxy(IslandProxy):GetIsland():GetInventoryAgency():ExistAnyOverFlowItem()

	setActive(slot0.toggles[slot0_0.INVENTORY_TYPE_OVERFLOW], slot2)

	if slot2 then
		triggerToggle(slot0.toggles[slot0_0.INVENTORY_TYPE_OVERFLOW], true)
	else
		triggerToggle(slot0.toggles[IslandItem.TYPE_MATERIAL], true)
	end
end

slot0_0.CheckEditMode = function(slot0, slot1)
	if slot0.tagType ~= slot1 and slot0.mode == slot0_0.MODE_EDIT then
		triggerButton(slot0.sellCancelBtn)
	end
end

slot0_0.FlushFilterBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.filterBtn, function ()
		slot0_1:OpenPage(IslandInventoryIndexPage, slot0_1:GetIndexData(slot0_1.tagType))
	end, SFX_PANEL)
end

slot0_0.FlushSortBtn = function(slot0_1)
	local slot1_1
	slot1_1 = function()
		slot0_1.orderTxt.text = slot0_1:GetIndexData(slot0_1.tagType):GetSortText()
		slot0_1.orderArr.localScale = slot0_1.asc and Vector2(1, -1, 1) or Vector2(1, 1, 1)
	end

	onButton(slot0_1, slot0_1.orderBtn, function ()
		slot0_1.asc = not slot0_1.asc

		slot1_1()
		slot0_1:SetTotalCount()
	end, SFX_PANEL)
	slot1_1()
end

slot0_0.FlushList = function(slot0_1)
	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1:SetTotalCount()
end

slot0_0.SetTotalCount = function(slot0_1)
	local slot1_1
	slot0_1.displays = slot0_1:Filter()
	slot0_1.values = {}
	slot0_1.selAllFlag = false

	for slot4, slot5 in ipairs(slot0_1.displays) do
		table.insert(slot0_1.values, 0)
	end

	slot1_1 = slot0_1:GetIndexData(slot0_1.tagType)

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot1_1:Sort(slot0, slot1, slot0_1.asc)
	end)
	slot0_1.scrollRect:SetTotalCount(#slot0_1.displays, -1)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandItemCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if slot0_1.mode == slot0_0.MODE_VIEW then
			if slot0_1.tagType ~= slot0_0.INVENTORY_TYPE_OVERFLOW then
				slot0_1:OnClickItem(slot2_1)
			end
		elseif slot0_1.mode == slot0_0.MODE_EDIT then
			slot0_1:OnClickItemForSell(slot2_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.reduceBtn, function ()
		if slot0_1.mode == slot0_0.MODE_EDIT then
			slot0_1:UpdateSellPrice(slot2_1, -1)
		end
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot2_1.valueInput, function (slot0)
		local slot1, slot2
		slot1 = table.indexof(slot0_1.displays, slot2_1.item)

		if not slot1 then
			return
		end

		slot2 = 0

		if not slot0 or slot0 == "" or not tonumber(slot0) then
			slot2 = 1
		end

		slot0_1:UpdateSellPrice(slot2_1, tonumber(slot0) - slot0_1.values[slot1])
	end)
	pressPersistTrigger(slot2_1.calcPanel, 0.5, function ()
		if slot0_1.mode == slot0_0.MODE_EDIT then
			slot0_1:UpdateSellPrice(slot2_1, 1)
		end
	end, nil, true, true, 0.1, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnClickItem = function(slot0_1, slot1)
	local slot2
	if isa(slot1.item, IslandInvitation) then
		slot2 = slot1.item:GetShipName()

		slot0_1:ShowMsgBox({
			content = i18n("island_open_ship_tip"),
			onYes = function ()
				slot0_1:Hide()
				slot0_1:emit(IslandBaseMediator.SWITCH_MAP, IslandConst.LABORATORY_MAP_ID, IslandConst.LETTEROFINVITATION_SP)
			end
		})
	else
		slot0_1:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_ITEM,
			itemId = slot1.item.id
		})
	end
end

slot0_0.OnClickItemForSell = function(slot0, slot1)
	slot0:UpdateSellPrice(slot1, 1)
end

slot0_0._IsSelAll = function(slot0)
	for slot4, slot5 in ipairs(slot0.values) do
		if slot5 ~= slot0.displays[slot4]:GetCount() then
			return false
		end
	end

	return true
end

slot0_0.CheckSelAllFlag = function(slot0)
	slot0.selAllFlag = slot0:_IsSelAll()

	setActive(slot0.sellAllFlagTF, slot0.selAllFlag)
end

slot0_0.UpdataSelAll = function(slot0)
	local slot1
	slot0.values = {}

	for slot4, slot5 in ipairs(slot0.displays) do
		slot0.values[slot4] = slot5:GetCount()
	end

	slot0.scrollRect:SetTotalCount(#slot0.displays, -1)

	slot1 = 0

	for slot5, slot6 in ipairs(slot0.values) do
		slot1 = slot0.displays[slot5]:GetConvertPt() * slot6 + slot1
	end

	slot0.sellPriceTxt.text = "x " .. slot1
	slot0.selAllFlag = true

	setActive(slot0.sellAllFlagTF, slot0.selAllFlag)
end

slot0_0.UpdataUnselAll = function(slot0)
	slot0:SetTotalCount()

	slot0.sellPriceTxt.text = "x 0"
	slot0.selAllFlag = false

	setActive(slot0.sellAllFlagTF, slot0.selAllFlag)
end

slot0_0.UpdateSellPrice = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = table.indexof(slot0.displays, slot1.item)

	if not slot3 then
		return
	end

	slot4 = slot0.values[slot3] + slot2
	slot9 = slot4
	slot10 = slot1.item
	slot10 = slot10.GetCount
	slot0.values[slot3] = math.max(0, math.min(slot9, slot10(slot10)))

	slot1:UpdateValue(slot0.values[slot3])

	slot5 = 0

	for slot9, slot10 in ipairs(slot0.values) do
		slot5 = slot0.displays[slot9]:GetConvertPt() * slot10 + slot5
	end

	slot0.sellPriceTxt.text = "x " .. slot5

	slot0:CheckSelAllFlag()
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	if slot0.displays[slot1 + 1] then
		slot3:Update(slot0.displays[slot1 + 1], slot0.mode, slot0.values[slot1 + 1], slot0.tagType)
	end
end

slot0_0.Filter = function(slot0)
	local slot1
	slot1 = {}

	if slot0.tagType == slot0_0.INVENTORY_TYPE_OVERFLOW then
		slot0:CollectOverFlowInventoryItems(slot1)
	else
		slot0:CollectCommonInventoryItems(slot1)
	end

	if slot0.mode == slot0_0.MODE_EDIT then
		slot1 = underscore.select(slot1, function (slot0)
			return slot0:CanConvert()
		end)
	end

	return slot1
end

slot0_0.CollectOverFlowInventoryItems = function(slot0, slot1)
	for slot7, slot8 in pairs(getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetOverflowItemList()) do
		table.insert(slot1, slot8)
	end
end

slot0_0.CollectCommonInventoryItems = function(slot0, slot1)
	local slot11
	for slot7, slot8 in ipairs(getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetGroupedItemList()) do
		if slot0.tagType == IslandItem.TYPE_MATERIAL and slot8:IsMaterial() and slot0.indexDatas[IslandItem.TYPE_MATERIAL]:Match(slot8) then
			table.insert(slot1, slot8)
		elseif slot0.tagType == IslandItem.TYPE_PROP and slot8:IsProp() and slot0.indexDatas[IslandItem.TYPE_PROP]:Match(slot8) then
			table.insert(slot1, slot8)
		elseif slot0.tagType == IslandItem.TYPE_SPECIAL_PROP and slot8:IsSpecialProp() and slot0.indexDatas[IslandItem.TYPE_SPECIAL_PROP]:Match(slot8) then
			table.insert(slot1, slot8)
		end
	end

	if slot0.tagType == IslandItem.TYPE_SPECIAL_PROP then
		for slot9, slot10 in ipairs(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetInviteList()) do
			slot11 = IslandInvitation.New(slot10)

			if slot0.indexDatas[IslandItem.TYPE_SPECIAL_PROP]:Match(slot11) then
				table.insert(slot1, slot11)
			end
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0_0
