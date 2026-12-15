local slot0_0, slot1_0, slot2_0
slot0_0 = class("BackYardDecorationThemePage", import(".BackYardDecorationBasePage"))

slot0_0.getUIName = function(slot0)
	return "BackYardDecorationThemePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.msgbox = BackYardDecorationMsgBox.New(slot0._parentTf.parent.parent.parent.parent.parent, slot0.event, slot0.contextData)
	slot0.refreshList = {}
end

slot0_0.OnDisplayList = function(slot0)
	slot0:InitList()
end

slot0_0.InitList = function(slot0)
	local slot3
	slot0.displays = {}
	slot1 = slot0.dorm:GetPurchasedFurnitures()

	for slot6, slot7 in ipairs(getProxy(DormProxy):GetSystemThemes()) do
		if slot7:IsPurchased(slot1) then
			table.insert(slot0.displays, slot7)
		end
	end

	slot3 = 0

	if slot0.customTheme then
		for slot7, slot8 in pairs(slot0.customTheme) do
			slot3 = slot3 + 1

			table.insert(slot0.displays, slot8)
		end
	end

	if slot3 < BackYardConst.MAX_USER_THEME then
		table.insert(slot0.displays, {
			id = "",
			isEmpty = true
		})
	end

	slot0:SortDisplays()
end

slot1_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0.isEmpty and 1 or 0
	slot3 = slot1.isEmpty and 1 or 0

	if slot2 == slot3 then
		slot4 = slot0:IsSystem() and 1 or 0
		slot5 = slot1:IsSystem() and 1 or 0

		if slot4 == slot5 then
			if slot0.order == slot1.order then
				return slot1.id < slot0.id
			else
				return slot1.order < slot0.order
			end
		else
			return slot4 < slot5
		end
	else
		return slot3 < slot2
	end
end

slot2_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0.isEmpty and 1 or 0
	slot3 = slot1.isEmpty and 1 or 0

	if slot2 == slot3 then
		slot4 = slot0:IsSystem() and 1 or 0
		slot5 = slot1:IsSystem() and 1 or 0

		if slot4 == slot5 then
			if slot0.order == slot1.order then
				return slot0.id < slot1.id
			else
				return slot0.order < slot1.order
			end
		else
			return slot5 < slot4
		end
	else
		return slot3 < slot2
	end
end

slot0_0.SortDisplays = function(slot0_1)
	table.sort(slot0_1.displays, function (slot0, slot1)
		if slot0_1.orderMode == BackYardDecorationFilterPanel.ORDER_MODE_ASC then
			return slot2_0(slot0, slot1)
		else
			return slot1_0(slot0, slot1)
		end
	end)
	slot0_1:SetTotalCount()
end

slot0_0.OnOrderModeUpdated = function(slot0)
	slot0:SortDisplays()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = BackYardDecorationThemeCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		if slot2_1:HasMask() then
			return
		end

		slot0_1.msgbox:ExecuteAction("Show", slot2_1.themeVO, true)
	end)
	onButton(slot0_1, slot2_1.add, function ()
		slot0_1.msgbox:ExecuteAction("Show", {
			id = getProxy(DormProxy):GetTemplateNewID()
		}, false)
	end)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.lastDiaplys[slot1 + 1], false)
end

slot0_0.OnThemeUpdated = function(slot0)
	slot0.currHouse = nil

	slot0:InitList()
end

slot0_0.OnApplyThemeBefore = function(slot0)
	slot0.currHouse = nil

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Update(slot5.themeVO, false)
	end

	slot0.temps = {}
end

slot0_0.OnApplyThemeAfter = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.themeVO.id == slot1 then
			slot6:Update(slot6.themeVO, false)
		end
	end
end

slot0_0.SetTotalCount = function(slot0)
	if not slot0.searchKey or slot0.searchKey == "" then
		slot0.lastDiaplys = slot0.displays
	else
		slot0.lastDiaplys = {}

		for slot4, slot5 in ipairs(slot0.displays) do
			if slot5.id == "" or slot5:MatchSearchKey(slot0.searchKey) then
				table.insert(slot0.lastDiaplys, slot5)
			end
		end
	end

	slot0.scrollRect.enabled = true

	slot0.scrollRect:SetTotalCount(#slot0.lastDiaplys)
end

slot0_0.OnSearchKeyChanged = function(slot0)
	slot0:SetTotalCount()
end

slot0_0.OnDestroy = function(slot0)
	slot0.msgbox:Destroy()

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

slot0_0.OnBackPressed = function(slot0)
	if slot0:GetLoaded() and slot0.msgbox:GetLoaded() and slot0.msgbox:isShowing() then
		slot0.msgbox:Hide()

		return true
	end

	return false
end

return slot0_0
