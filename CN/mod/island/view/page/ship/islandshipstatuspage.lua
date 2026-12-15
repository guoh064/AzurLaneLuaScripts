slot0 = class("IslandShipStatusPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandShipStatusUI"
end

slot0.OnLoaded = function(slot0_1)
	slot0_1.scrollRect = slot0_1._tf:Find("adapt/attr_panel/srcollrect"):GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.giveBtn = slot0_1._tf:Find("adapt/attr_panel/send_panel/give_btn")
	slot0_1.emptyTr = slot0_1._tf:Find("adapt/attr_panel/send_panel/empty")
	slot0_1.giftEffectList = UIItemList.New(slot0_1._tf:Find("adapt/attr_panel/send_panel/scrollrect/list"), slot0_1._tf:Find("adapt/attr_panel/send_panel/scrollrect/list/tpl"))
	slot0_1.statusPanel = IslandShipStatusPanel.New(slot0_1._tf:Find("adapt/attr_panel/status"), slot0_1._tf:Find("adapt/attr_panel/status_empty"))

	setText(slot0_1.emptyTr:Find("Text"), i18n("island_select_ship_gift"))

	slot0_1.powerTr = slot0_1._tf:Find("adapt/attr_panel/power")

	setText(slot0_1.powerTr:Find("Text"), i18n("island_gift_tip_title"))
end

slot0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	onButton(slot0_1, slot0_1.giveBtn, function ()
		local slot0
		if not slot0_1.selectedId then
			return
		end

		slot0 = {}

		if slot0_1.maxPower < slot0_1.addPower + slot0_1.curPower then
			table.insert(slot0, function (slot0)
				slot0_1:ShowMsgBox({
					type = IslandMsgBox.TYPE_COMMON,
					content = i18n("island_gift_tip"),
					onYes = slot0
				})
			end)
		end

		for slot5, slot6_2 in ipairs(slot0_1:CollectGiftBuffs(slot0_1.selectedId)) do
			table.insert(slot0, function (slot0)
				IslandAddShipStatusHelper.CheckAddStatus(slot0_1, slot0_1.ship, slot6_2, slot0)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(IslandMediator.ON_GIVE_GIFT, slot0_1.selectedId, 1, slot0_1.shipId)
		end)
	end, SFX_PANEL)
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_GIVE_GIFT_DONE, slot0.OnUseItem)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_GIVE_GIFT_DONE, slot0.OnUseItem)
end

slot0.OnUseItem = function(slot0)
	slot0.selectedId = nil

	slot0:FlushStatus(slot0.ship)
	slot0:FlushGifts()
	slot0:FlushPower()
end

slot0.OnShow = function(slot0, slot1)
	local slot2
	slot0.selectedId = nil
	slot2 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot1)

	if slot2 == nil then
		return
	end

	slot0.ship = slot2
	slot0.shipId = slot0.ship.id

	slot0:FlushStatus(slot2)
	slot0:FlushGifts()
	slot0:FlushPower()
	slot0:UpdateSelected(slot0.selectedId)
end

slot0.FlushStatus = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1.statusPanel

	slot2_1:Flush(slot1)

	slot2_1 = slot1:GetDisplayStatus()

	onButton(slot0_1, slot0_1.statusPanel.viewBtn, function ()
		slot0_1:ShowMsgBox({
			hideNo = true,
			type = IslandMsgBox.TYPE_SHIP_OWN_STATUS,
			title = i18n("island_word_ship_buff_desc"),
			statusList = slot2_1
		})
	end, SFX_PANEL)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandGiftCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.item:GetCount() <= 0 then
			slot0_1:ShowMsgBox({
				title = i18n("island_word_ship_buff_desc"),
				type = IslandMsgBox.TYPE_COMMON_ITEM,
				itemId = slot2_1.item.id
			})

			return
		end

		slot0_1.selectedId = nil

		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(slot0_1.selectedId)
		end

		slot0_1:UpdateSelected(slot2_1.itemId)
		slot2_1:UpdateSelected(slot0_1.selectedId)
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

	slot3:Update(slot0.shipId, slot0.displays[slot1 + 1], slot0.selectedId)
end

slot0.FlushGifts = function(slot0)
	local slot1
	slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetGifts()
	slot0.displays = {}

	for slot5, slot6 in pairs(slot1) do
		table.insert(slot0.displays, slot6)
	end

	table.sort(slot0.displays, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0.UpdateSelected = function(slot0, slot1)
	slot0.selectedId = slot1

	setActive(slot0.emptyTr, slot0.selectedId == nil)
	setActive(slot0.giftEffectList.container, slot0.selectedId)

	if slot0.selectedId then
		local slot2_1
		slot2_1 = slot0:CollectGiftEffect(slot1)

		slot0.giftEffectList:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				setText(slot2, slot2_1[slot1 + 1])
			end
		end)
		slot0.giftEffectList:align(#slot2_1)
	end

	slot0:FlushPower()
end

slot0.CollectGiftBuffs = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = IslandItem.StaticGetUsageArg(slot1)
	slot4 = slot0.ship:IsFavoriteGift(slot1) and IslandConst.GIFT_INDEX_FAVORITE or IslandConst.GIFT_INDEX_COMMON

	for slot8, slot9 in ipairs(slot3) do
		if slot4 == slot8 then
			for slot14, slot15 in ipairs(slot9[2]) do
				table.insert(slot2, slot15)
			end
		end
	end

	return slot2
end

slot0.CollectGiftEffect = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	slot2 = {}
	slot3 = IslandItem.StaticGetUsageArg(slot1)
	slot4 = IslandConst.GIFT_INDEX_COMMON
	slot5 = IslandConst.GIFT_INDEX_FAVORITE
	slot6 = slot0.ship:IsFavoriteGift(slot1) and slot3[slot5]
	slot6 = slot6 or slot3[slot4]

	if slot6[slot4] > 0 then
		table.insert(slot2, i18n("island_word_ship_enengy_recover") .. slot6[slot4])
	end

	for slot10, slot11 in ipairs(slot6[2]) do
		table.insert(slot2, pg.island_buff_template[slot11].buff_desc)
	end

	return slot2
end

slot0.GetGiftAddPower = function(slot0, slot1)
	local slot2, slot3, slot5
	if not slot1 then
		return 0
	end

	slot2 = IslandItem.StaticGetUsageArg(slot1)
	slot3 = IslandConst.GIFT_INDEX_COMMON
	slot4 = IslandConst.GIFT_INDEX_FAVORITE
	slot5 = slot0.ship:IsFavoriteGift(slot1) and slot2[slot4]
	slot5 = slot5 or slot2[slot3]

	if slot5[slot3] > 0 then
		return slot5[slot3]
	end

	return 0
end

slot0.FlushPower = function(slot0)
	local slot1, slot7
	slot0.maxPower = slot0.ship:GetMaxEnergy()
	slot0.curPower = slot0.ship:GetCurrentEnergy()
	slot0.addPower = slot0:GetGiftAddPower(slot0.selectedId)
	slot1 = math.min(slot0.addPower, slot0.maxPower - slot0.curPower)

	setText(slot0.powerTr:Find("value"), slot0.curPower .. setColorStr(slot1 > 0 and "+" .. slot1 or "", "#4FD775") .. "/" .. slot0.maxPower)
	setSlider(slot0.powerTr:Find("progress"), 0, 1, slot0.curPower / slot0.maxPower)

	slot3 = setSlider
	slot4 = slot0.powerTr:Find("progress/add")
	slot5 = 0
	slot6 = 1
	slot7 = slot0.addPower > 0 and (slot0.curPower + slot0.addPower) / slot0.maxPower

	slot3(slot4, slot5, slot6, slot7 or 0)
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)
	slot0.statusPanel:Dispose()

	slot0.statusPanel = nil
	slot1 = ipairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

return slot0
