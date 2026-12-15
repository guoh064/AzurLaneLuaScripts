local slot0_0, slot1_0
slot0_0 = class("BackYardDecorationFurniturePage", import(".BackYardDecorationBasePage"))
slot0_0.SELECTED_FURNITRUE = "BackYardDecorationFurniturePage:SELECTED_FURNITRUE"

slot1_0 = function(slot0)
	if not slot0_0.PageTypeList then
		slot0_0.PageTypeList = {
			0,
			1,
			7,
			2,
			3,
			4,
			5,
			6,
			8
		}
	end

	return slot0_0.PageTypeList[slot0]
end

slot0_0.getUIName = function(slot0)
	return "BackYardDecorationFurniturePage"
end

slot0_0.OnFurnitureUpdated = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.furniture:getConfig("id") == slot1:getConfig("id") then
			slot7, slot8 = slot0:GetPutCntByConfigId(slot0.dorm, slot1:getConfig("id"))

			slot6:Flush(slot1, slot7, slot8)
		end
	end
end

slot0_0.GetPutCntByConfigId = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = 0
	slot4 = {}

	for slot8, slot9 in pairs(slot1:GetThemeList()) do
		slot10 = slot9:GetSameFurnitureCnt(slot2)
		slot3 = slot3 + slot10

		if slot10 > 0 then
			table.insert(slot4, slot8)
		end
	end

	slot5 = 0

	if #slot4 > 1 then
		slot5 = getProxy(DormProxy).floor
	elseif #slot4 == 1 then
		slot5 = slot4[1]
	end

	return slot3, slot5
end

slot0_0.OnDisplayList = function(slot0)
	slot0.displays = slot0:GetDisplays()

	slot0:SortDisplays()
end

slot0_0.SortDisplays = function(slot0)
	if not slot0.contextData.filterPanel:GetLoaded() then
		local slot1_1, slot2_1
		slot1_1 = {}

		for slot5, slot6 in ipairs(slot0.displays) do
			slot1_1[slot6.id] = slot6:GetOwnCnt() <= slot0:GetPutCntByConfigId(slot0.dorm, slot6.configId) and 0 or 1
		end

		slot2_1 = slot0.orderMode

		table.sort(slot0.displays, function (slot0, slot1)
			local slot2, slot3, slot4, slot5
			slot2 = slot1_1[slot0.id]
			slot3 = slot1_1[slot1.id]

			if slot2 == slot3 then
				slot4 = slot0.newFlag and 1 or 0
				slot5 = slot1.newFlag and 1 or 0

				if slot4 == slot5 then
					if slot2_1 == BackYardDecorationFilterPanel.ORDER_MODE_ASC then
						return slot0.id < slot1.id
					elseif slot2_1 == BackYardDecorationFilterPanel.ORDER_MODE_DASC then
						return slot1.id < slot0.id
					end
				else
					return slot5 < slot4
				end
			else
				return slot2 < slot3
			end
		end)
		slot0:SetTotalCount()

		return
	end

	slot0.contextData.filterPanel:setFilterData(slot0:GetDisplays())
	slot0.contextData.filterPanel:filter()
	slot0:OnFilterDone(slot0.contextData.filterPanel:GetFilterData())
end

slot0_0.OnOrderModeUpdated = function(slot0)
	slot0:SortDisplays()
end

slot0_0.change2ScrPos = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("UICamera"):GetComponent("Camera"))
end

slot0_0.OnLoaded = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot0_1:bind(BackYardDecorationPutlistPage.SELECTED_FURNITRUE, function ()
		slot0_1:ClearMark()
	end)
	slot0_1:bind(BackYardDecrationLayer.INNER_SELECTED_FURNITRUE, function (slot0, slot1)
		slot0_1:Selected(slot1)
	end)

	slot1_1 = slot0_1._tf
	slot0_1.scrollRect = slot1_1:GetComponent("LScrollRect")

	slot1_1 = function()
		if slot0_1.timer then
			slot0_1.timer:Stop()

			slot0_1.timer = nil
		end
	end

	slot2_1 = function(slot0)
		slot0_1.timer = Timer.New(slot0, 0.8, 1)

		slot0_1.timer:Start()
	end

	slot3_1 = function(slot0)
		local slot1, slot2, slot8, slot9, slot10, slot11, slot12
		slot1 = slot0_0.change2ScrPos(slot0_1._tf:Find("content"), slot0.position)
		slot2 = nil

		for slot6, slot7 in pairs(slot0_1.cards) do
			slot8 = slot7._bg
			slot9 = slot7._tf.localPosition.x
			slot10 = slot7._tf.localPosition.y
			slot11 = Vector2(slot9 + slot8.rect.width / 2, slot10 + slot8.rect.height / 2)
			slot12 = Vector2(slot9 + slot8.rect.width / 2, slot10 - slot8.rect.height / 2)

			if Vector2(slot9 - slot8.rect.width / 2, slot10 - slot8.rect.height / 2).x < slot1.x and slot1.x < slot12.x and slot12.y < slot1.y and slot1.y < slot11.y then
				slot2 = slot7

				break
			end
		end

		return slot2
	end

	slot4 = GetOrAddComponent(slot0_1._tf, typeof(EventTriggerListener))

	slot4:AddPointDownFunc(function (slot0, slot1)
		local slot2_2
		slot0_1.downPosition = slot1.position
		slot2_2 = slot3_1(slot1)

		if slot2_2 then
			slot1_1()
			slot2_1(function ()
				slot0_1.lock = true

				slot0_1.contextData.furnitureDescMsgBox:ExecuteAction("SetUp", slot2_2.furniture, slot2_2._tf.position)
			end)
		end
	end)
	slot4:AddPointUpFunc(function (slot0, slot1)
		local slot2, slot3
		slot1_1()

		if slot0_1.lock then
			slot2 = slot0_1.contextData.furnitureDescMsgBox

			slot2:ExecuteAction("Hide")
			onNextTick(function ()
				slot0_1.lock = false
			end)
		else
			if Vector2.Distance(slot1.position, slot0_1.downPosition) > 1 then
				return
			end

			slot3 = slot3_1(slot1)

			if slot3 and slot3:HasMask() and slot3.furniture:isPaper() then
				slot0_1:emit(BackYardDecorationMediator.REMOVE_PAPER, slot3.furniture)
			elseif slot3 and not slot3:HasMask() then
				slot0_1:emit(BackYardDecorationMediator.ADD_FURNITURE, Clone(slot3.furniture))
			elseif slot3 and slot3:HasMask() then
				slot0_1:ClearMark()

				slot0_1.selectedId = slot3.furniture.id

				slot3:UpdateMark(slot0_1.selectedId)
				slot0_1:emit(BackYardDecorationMediator.ON_SELECTED_FURNITRUE, slot3.furniture.id)
				slot0_1:emit(slot0_0.SELECTED_FURNITRUE)
			end
		end
	end)
end

slot0_0.ClearMark = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:UpdateMark(-1)
	end

	slot0.selectedId = nil
end

slot0_0.Selected = function(slot0, slot1)
	slot0:ClearMark()

	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.furniture.id == slot1 then
			slot6:UpdateMark(slot1)
		end
	end

	slot0.selectedId = slot1
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = BackYardDecorationCard.New(slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.lastDiaplys[slot1 + 1]

	if not slot4 then
		return
	end

	slot10, slot11 = slot0:GetPutCntByConfigId(slot0.dorm, slot4:getConfig("id"))

	slot3:Update(slot4, slot10, slot11, slot0.selectedId or -1)
	slot3:PlayEnterAnimation()
end

slot0_0.GetDisplays = function(slot0)
	local slot1, slot2, slot5, slot6, slot10
	slot1 = {}
	slot2 = slot0.dorm:GetPurchasedFurnitures()
	slot5 = ipairs
	slot6 = pg.furniture_data_template.get_id_list_by_tag[slot1_0(slot0.pageType)] or {}

	for slot8, slot9 in slot5(slot6) do
		slot10 = slot2[slot9]

		if slot10 then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.OnFilterDone = function(slot0, slot1)
	slot0.displays = slot1

	slot0:SetTotalCount()
end

slot0_0.SetTotalCount = function(slot0)
	if not slot0.searchKey or slot0.searchKey == "" then
		slot0.lastDiaplys = slot0.displays
	else
		slot0.lastDiaplys = {}

		for slot4, slot5 in ipairs(slot0.displays) do
			if slot5:isMatchSearchKey(slot0.searchKey) then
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
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

return slot0_0
