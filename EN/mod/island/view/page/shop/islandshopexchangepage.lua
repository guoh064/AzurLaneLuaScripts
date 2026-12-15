local slot0_0
slot0_0 = class("IslandShopExchangePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandShopExchangeUI"
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2.event, slot2.contextData)

	slot0.viewComponent = slot2
end

slot0_0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("adapt/left")

	setText(slot1:Find("tip"), i18n("island_quickselect_tip"))

	slot0.allBtn = slot1:Find("btn_all")
	slot0.allFlagTF = slot0.allBtn:Find("flag")

	setText(slot0.allBtn:Find("Text"), i18n("island_selectall"))

	slot0.deleteBtn = slot1:Find("btn_delete")
	slot0.scrollRect = slot1:Find("view"):GetComponent("LScrollRect")
	slot0.emptyTF = slot1:Find("empty")
	slot2 = slot0._tf:Find("adapt/right")
	slot0.itemNameTxt = slot2:Find("title/name"):GetComponent(typeof(Text))
	slot0.itemTF = slot2:Find("bg_item/item")

	setText(slot2:Find("bg_count/Text"), i18n("island_exchange_own_count"))

	slot0.itemOwnTxt = slot2:Find("bg_count/content/Text"):GetComponent(typeof(Text))
	slot0.itemAddTxt = slot2:Find("bg_count/content/add"):GetComponent(typeof(Text))
	slot0.exchangeBtn = slot2:Find("btn_exchange")

	setText(slot0.exchangeBtn:Find("Text"), i18n("island_exchange_btn_text"))

	slot0.blockTF = slot0._tf:Find("block")
	slot0.itemAnim = slot2:Find("bg_item"):GetComponent(typeof(Animation))
	slot0.itemAnimEvent = slot2:Find("bg_item"):GetComponent(typeof(DftAniEvent))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.allBtn, function (slot0)
		if slot0_1.selAllFlag or #slot0_1.displays == 0 then
			return
		end

		slot0_1:SelecteAll()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.deleteBtn, function ()
		slot0_1:SetTotalCount()

		slot0_1.itemAddTxt.text = ""
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.itemTF, function ()
		slot0_1.viewComponent:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot0_1.showDropData
		})
	end)

	slot1 = slot0_1.itemAnimEvent

	slot1:SetTriggerEvent(function ()
		slot0_1:SendExchangeProto()
	end)

	slot1 = slot0_1.itemAnimEvent

	slot1:SetEndEvent(function ()
		setActive(slot0_1.blockTF, false)
		slot0_1.itemAnim:Play("anim_IslandExchangeUI_Craft_loop")
	end)
	onButton(slot0_1, slot0_1.exchangeBtn, function ()
		if getProxy(IslandProxy):GetIsland():GetInventoryAgency():ExistAnyOverFlowItem() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_bag_max_tip"))

			return
		end

		slot0_1.exchangeItems = slot0_1:GetExchangeItems()

		if #slot0_1.exchangeItems <= 0 then
			return
		end

		slot0_1.viewComponent:ShowMsgBox({
			content = i18n("island_exchange_sure_tip"),
			onYes = function ()
				slot0_1.itemAnim:Play("anim_IslandExchangeUI_Craft")
				setActive(slot0_1.blockTF, true)
			end
		})
	end, SFX_PANEL)

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.cards = {}
end

slot0_0.SendExchangeProto = function(slot0)
	slot0:emit(IslandMediator.EXCHANGE_ITME, slot0.exchangeItems, slot0.showItemId, slot0.totalAddCnt)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	slot0.groupConfig = pg.island_exchange_group

	setActive(slot0.blockTF, false)
	slot0.itemAnim:Play("anim_IslandExchangeUI_Craft_loop")
	slot0:OverlayPanel(slot0._tf, {
		pbList = {
			slot0._tf:Find("bg")
		}
	})
end

slot0_0.FlushGroup = function(slot0, slot1)
	slot0.showGroupId = slot1 or slot0.showGroupId or slot0.groupConfig[slot0.groupConfig.all[1]].exchange_group[1][2]

	if slot0:isShowing() then
		slot0:SetTotalCount()
	end

	slot0.itemNameTxt.text = pg.island_item_data_template[slot0.showItemId].name
	slot4 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot0.itemOwnTxt.text = slot4:GetOwnCount(slot0.showItemId)
	slot0.itemAddTxt.text = ""
	slot0.showDropData = Drop.New({
		count = 0,
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot0.showItemId
	})

	updateIslandItem(slot0.itemTF, slot0.showDropData)
end

slot0_0.SetTotalCount = function(slot0)
	slot0.displays = slot0:CollectDisplayItems()
	slot0.values = {}

	for slot4, slot5 in ipairs(slot0.displays) do
		table.insert(slot0.values, 0)
	end

	slot0.scrollRect:SetTotalCount(#slot0.displays, -1)
	setActive(slot0.emptyTF, #slot0.displays == 0)

	slot0.selAllFlag = false

	setActive(slot0.allFlagTF, slot0.selAllFlag)
end

slot0_0.UpdateCount = function(slot0)
	slot0.totalAddCnt = 0

	for slot4, slot5 in ipairs(slot0.values) do
		slot0.totalAddCnt = slot0.totalAddCnt + slot0.displays[slot4].targetNum * slot5
	end

	slot0.itemAddTxt.text = slot0.totalAddCnt > 0 and "+" .. slot0.totalAddCnt or ""
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandExchangeItemCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		slot0_1:UpdateCardSel(slot2_1, 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.reduceBtn, function ()
		slot0_1:UpdateCardSel(slot2_1, -1)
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

		slot0_1:UpdateCardSel(slot2_1, tonumber(slot0) - slot0_1.values[slot1])
	end)
	pressPersistTrigger(slot2_1.calcPanel, 0.5, function ()
		slot0_1:UpdateCardSel(slot2_1, 1)
	end, nil, true, true, 0.1, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	if slot0.displays[slot1 + 1] then
		slot3:Update(slot0.displays[slot1 + 1], slot0.values[slot1 + 1])
	end
end

slot0_0.UpdateCardSel = function(slot0, slot1, slot2)
	local slot3
	slot3 = table.indexof(slot0.displays, slot1.item)

	if not slot3 then
		return
	end

	slot0.values[slot3] = math.max(0, math.min(slot0.values[slot3] + slot2, slot1.item:GetCount()))

	slot1:UpdateValue(slot0.values[slot3])
	slot0:UpdateCount()
	slot0:CheckSelAllFlag()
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

	setActive(slot0.allFlagTF, slot0.selAllFlag)
end

slot0_0.SelecteAll = function(slot0)
	slot0.values = {}

	for slot4, slot5 in ipairs(slot0.displays) do
		slot0.values[slot4] = slot5:GetCount()
	end

	slot0.scrollRect:SetTotalCount(#slot0.displays, -1)
	slot0:UpdateCount()

	slot0.selAllFlag = true

	setActive(slot0.allFlagTF, slot0.selAllFlag)
end

slot0_0.CollectDisplayItems = function(slot0)
	local slot1, slot3, slot10
	slot1 = {}
	slot2 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot3 = pg.island_exchange_template
	slot0.showExchangeIds = slot3.get_id_list_by_group[slot0.showGroupId]
	slot0.showItemId = slot3[slot0.showExchangeIds[1]].target_item

	for slot7, slot8 in ipairs(slot0.showExchangeIds) do
		slot10 = slot2:GetItemById(slot3[slot8].origin_item)

		if slot10 then
			slot11 = Clone(slot10)
			slot11.exchangeId = slot8
			slot11.targetNum = slot3[slot8].target_num

			table.insert(slot1, slot11)
		end
	end

	return slot1
end

slot0_0.GetExchangeItems = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.values) do
		slot7 = slot0.displays[slot5]

		if slot6 > 0 then
			table.insert(slot1, {
				exchangeId = slot7.exchangeId,
				itemId = slot7.id,
				num = slot6
			})
		end
	end

	return slot1
end

slot0_0.OnHide = function(slot0)
	slot0.itemAnim:Stop()
	setActive(slot0.blockTF, false)
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	slot0.itemAnimEvent:SetTriggerEvent(nil)
	slot0.itemAnimEvent:SetEndEvent(nil)
end

return slot0_0
