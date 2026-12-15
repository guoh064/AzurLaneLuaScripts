local slot0_0
slot0_0 = class("IslandTicketStoragePage", import("...base.IslandBasePage"))
slot0_0.SORT_TYPES = {
	SPEED_UP = 2,
	VALID = 1
}

slot0_0.getUIName = function(slot0)
	return "IslandTicketStorageUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/title"), i18n("island_ticket_storage_title"))

	slot1 = slot0_1._tf
	slot0_1.ascToggleTF = slot1:Find("toggle_asc")
	slot1 = slot0_1._tf
	slot0_1.sortToggleTF = slot1:Find("toggle_sort")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("sort_panel")
	slot0_1.sortPanelAnim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.sortByValidBtn = slot1:Find("sort_panel/valid")
	slot2 = slot0_1.sortByValidBtn

	setText(slot2:Find("Text"), i18n("island_ticket_sort_valid"))

	slot1 = slot0_1._tf
	slot0_1.sortBySpeedupBtn = slot1:Find("sort_panel/speedup")
	slot2 = slot0_1.sortBySpeedupBtn

	setText(slot2:Find("Text"), i18n("island_ticket_sort_speedup"))

	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("confirm")
	slot2 = slot0_1.confirmBtn

	setText(slot2:Find("Text"), i18n("word_ok"))

	slot1 = slot0_1._tf
	slot1 = slot1:Find("scrollrect")
	slot0_1.scrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/title/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = i18n("island_helpbtn_speedup")
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/close"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mask"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.ascToggleTF, function (slot0)
		slot0_1.isAsc = slot0

		slot0_1:SetTotalCount()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.sortToggleTF, function (slot0)
		slot0_1.sortPanelAnim:Play(slot0 and "anim_IslandTicketStorageUI_sort_in" or "anim_IslandTicketStorageUI_sort_out")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortByValidBtn, function ()
		slot0_1.sortType = slot0_0.SORT_TYPES.VALID

		setText(slot0_1.sortToggleTF:Find("Text"), i18n("island_ticket_sort_valid"))
		triggerToggle(slot0_1.sortToggleTF, false)
		slot0_1:SetTotalCount()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortBySpeedupBtn, function ()
		slot0_1.sortType = slot0_0.SORT_TYPES.SPEED_UP

		setText(slot0_1.sortToggleTF:Find("Text"), i18n("island_ticket_sort_speedup"))
		triggerToggle(slot0_1.sortToggleTF, false)
		slot0_1:SetTotalCount()
	end, SFX_PANEL)

	slot0_1.cards = {}
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = IslandTicketCard.New(slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.OnShow = function(slot0)
	slot0:BlurPanel()

	slot0.ticketAgency = getProxy(IslandProxy):GetIsland():GetTicketAgency()
	slot0.displays = slot0.ticketAgency:GetAllTicketList()
	slot0.isAsc = true
	slot0.sortType = slot0_0.SORT_TYPES.SPEED_UP

	triggerButton(slot0.sortBySpeedupBtn)
end

slot0_0.SetTotalCount = function(slot0)
	if slot0.sortType == slot0_0.SORT_TYPES.VALID then
		slot0:SortByValid()
	elseif slot0.sortType == slot0_0.SORT_TYPES.SPEED_UP then
		slot0:SortBySpeedup()
	end

	slot0.scrollRect:SetTotalCount(#slot0.displays, -1)
end

slot0_0.SortBySpeedup = function(slot0)
	local slot1_1
	slot1_1 = slot0.isAsc and 1 or -1

	table.sort(slot0.displays, CompareFuncs({
		function (slot0)
			return slot1_1 * slot0:GetTime()
		end,
		function (slot0)
			return slot1_1 * (slot0:IsForever() and 1 or 0)
		end,
		function (slot0)
			return slot1_1 * slot0:GetEndTime()
		end,
		function (slot0)
			return slot1_1 * slot0.id
		end
	}))
end

slot0_0.SortByValid = function(slot0)
	local slot1_1
	slot1_1 = slot0.isAsc and 1 or -1

	table.sort(slot0.displays, CompareFuncs({
		function (slot0)
			return slot1_1 * (slot0:IsForever() and 1 or 0)
		end,
		function (slot0)
			return slot1_1 * slot0:GetEndTime()
		end,
		function (slot0)
			return slot1_1 * slot0:GetTime()
		end,
		function (slot0)
			return slot1_1 * slot0.id
		end
	}))
end

slot0_0.OnHide = function(slot0)
	slot0:UnBlurPanel()
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0_0
