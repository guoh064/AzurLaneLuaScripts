local slot0_0
slot0_0 = class("CommanderHomeBatchSelPage", import(".CommanderHomeBaseSelPage"))

slot0_0.getUIName = function(slot0)
	return "CatteryBatchSelPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("page/frame/scrollrect"):GetComponent("LScrollRect")
	slot0.okBtn = slot0._tf:Find("page/frame/ok_button")
	slot0.uiList = UIItemList.New(slot0._tf:Find("page/frame/list/content"), slot0._tf:Find("page/frame/comanderTF"))
	slot0.closeBtn = slot0._tf:Find("page/close_btn")
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.okBtn, function ()
		slot0_1:Filter()
	end, SFX_PANEL)
end

slot0_0.Filter = function(slot0_1)
	local slot1, slot2, slot3, slot9, slot10, slot11
	slot1 = slot0_1.home:GetCatteries()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_1.displayCatteries) do
		local slot8_1
		slot8_1 = slot1[slot6]
		slot9 = slot8_1:ExistCommander()
		slot10 = slot8_1:GetCommanderId()
		slot11 = slot8_1:IsLocked()

		if not slot11 and slot9 and slot7.commanderId == slot10 then
			-- Nothing
		elseif slot11 or slot9 or slot7.commanderId ~= 0 then
			table.insert(slot2, {
				pos = slot6,
				id = slot7.commanderId
			})
		end
	end

	slot3 = {}

	for slot7, slot8_1 in ipairs(slot2) do
		table.insert(slot3, function (slot0)
			slot0_1:emit(CommanderHomeMediator.ON_SEL_COMMANDER, slot8_1.pos, slot8_1.id, false, slot0)
		end)
	end

	seriesAsync(slot3)
end

slot0_0.Update = function(slot0, slot1)
	slot0:Show()

	slot0.home = slot1

	slot0:InitList()
	slot0_0.super.Update(slot0)
	slot0:UpdateSelectedList()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:emit(CommanderHomeLayer.DESC_PAGE_OPEN)
end

slot0_0.InitList = function(slot0_1)
	local slot1, slot2, slot9
	slot1 = slot0_1.home:GetCatteries()
	slot0_1.maxCnt = 0
	slot0_1.displayCatteries = {}

	for slot5, slot6 in pairs(slot1) do
		slot9 = slot6:GetState() == Cattery.STATE_LOCK

		table.insert(slot0_1.displayCatteries, {
			isLock = slot9,
			commanderId = slot6:ExistCommander() and slot6:GetCommanderId() or 0
		})

		if not slot9 then
			slot0_1.maxCnt = slot0_1.maxCnt + 1
		end
	end

	slot2 = slot0_1.uiList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateSelectedCard(slot1 + 1, slot2)
		end
	end)
end

slot0_0.UpdateSelectedList = function(slot0)
	slot0.uiList:align(#slot0.displayCatteries)
end

slot0_0.UpdateSelectedCard = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot5_1
	slot3_1 = slot0_1.displayCatteries[slot1_1]
	slot5_1 = getProxy(CommanderProxy):RawGetCommanderById(slot3_1.commanderId)

	if slot5_1 then
		CommanderCard.New(slot2_1):update(slot5_1)
		setActive(slot2_1:Find("info/home"), not slot0_1:CheckIncludeSelf(slot5_1.id))
	end

	if not slot3_1.isLock then
		onButton(slot0_1, slot2_1, function ()
			if slot5_1 then
				slot3_1.commanderId = 0

				slot0_1:UpdateSelectedCard(slot1_1, slot2_1)
				slot0_1:UpdateCardSelected()
			end
		end, SFX_PANEL)
	end

	setActive(slot2_1:Find("info"), slot5_1 ~= nil)
	setActive(slot2_1:Find("lock_b"), slot3_1.isLock)
	setActive(slot2_1:Find("empty_b"), slot5_1 == nil)
	setActive(slot2_1:Find("tip"), false)
	setActive(slot2_1:Find("up"), false)
end

slot0_0.CheckIncludeSelf = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0.home:GetCatteries()) do
		if slot7:GetCommanderId() == slot1 then
			return false
		end
	end

	return true
end

slot0_0.GetSelectedCommanderList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.displayCatteries) do
		if not slot6.isLock and slot6.commanderId ~= 0 then
			table.insert(slot1, slot6.commanderId)
		end
	end

	return slot1
end

slot0_0.GetEmptyPosIndex = function(slot0)
	for slot4, slot5 in pairs(slot0.displayCatteries) do
		if not slot5.isLock and slot5.commanderId == 0 then
			return slot4
		end
	end

	return -1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot4, slot5, slot6
	slot0_0.super.OnUpdateItem(slot0, slot1, slot2)

	slot4 = slot0.displays[slot1 + 1]
	slot5 = slot0.cards[slot2]
	slot6 = slot5.commanderVO and slot5.commanderVO.id
	slot6 = slot6 or 0

	setActive(slot5._tf:Find("sel_b"), table.contains(slot0:GetSelectedCommanderList(), slot6))

	if slot6 > 0 then
		setActive(slot5._tf:Find("info/home"), not slot0:CheckIncludeSelf(slot6))
	end
end

slot0_0.OnSelected = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetEmptyPosIndex()

	if slot2 <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_selected_max", slot0.maxCnt))

		return
	end

	slot3 = slot1.commanderVO

	if not slot3 then
		return
	end

	if not table.contains(slot0:GetSelectedCommanderList(), slot3.id) then
		slot0.displayCatteries[slot2].commanderId = slot3.id
	else
		for slot8, slot9 in ipairs(slot0.displayCatteries) do
			if slot9.commanderId == slot3.id then
				slot0.displayCatteries[slot8].commanderId = 0

				break
			end
		end
	end

	slot0:UpdateCardSelected()
	slot0:UpdateSelectedList()
end

slot0_0.UpdateCardSelected = function(slot0)
	slot1 = slot0:GetSelectedCommanderList()

	for slot5, slot6 in pairs(slot0.cards) do
		setActive(slot6._tf:Find("sel_b"), table.contains(slot1, slot6.commanderVO and slot6.commanderVO.id or 0))
	end
end

slot0_0.Hide = function(slot0)
	slot0:emit(CommanderHomeLayer.DESC_PAGE_CLOSE)
	slot0_0.super.Hide(slot0)
end

return slot0_0
