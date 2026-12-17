local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("RecordableSearchBar")

slot0.CreateData = function(slot0)
	local slot1
	slot1 = {}

	assert(slot0.key, "key is required")
	assert(slot0.parent, "parent is required")

	slot1.uiName = slot0.uiName or "RecordableSearchBarUI"
	slot1.synPosition = slot0.synPosition
	slot1.position = slot0.position or Vector3.zero
	slot1.anchoredPosition = slot0.anchoredPosition or Vector3.zero
	slot1.holder = slot0.holder or "..."
	slot1.onSearch = slot0.onSearch
	slot1.onActive = slot0.onActive
	slot1.onInputChanged = slot0.onInputChanged
	slot1.enabledFlag = slot0.enabledFlag
	slot1.expandParent = slot0.expand_parent
	slot1.refreshPosWhenExpand = slot0.refresh_pos_when_expand
	slot1.key = slot0.key .. "_SearchBar_"
	slot1.parent = slot0.parent

	return slot1
end

slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.enabledFlag = slot1.enabledFlag
	slot0.state = slot1_0
	slot0.data = slot1

	slot0:Load()
end

slot0.IsEmpty = function(slot0)
	return slot0.state == slot1_0 or slot0.state == slot4_0
end

slot0.IsLoaded = function(slot0)
	return slot0.state == slot3_0
end

slot0.IsDestory = function(slot0)
	return slot0.state == slot4_0
end

slot0.Load = function(slot0_1)
	if not slot0_1:IsEmpty() then
		return
	end

	slot0_1.state = slot2_0

	LoadAnyAsync("ui/" .. slot0_1.data.uiName, "", typeof(GameObject), function (slot0)
		if slot0_1:IsDestory() then
			slot0_1:Unload(slot0)

			return
		end

		slot0_1:Init(slot0)
	end, true, true)
end

slot0.Init = function(slot0, slot1)
	local slot2
	slot0._go = slot1
	slot2 = slot0.data

	slot1.transform:SetParent(slot2.parent, false)
	slot0:InitToggle()
	slot0:UpdatePosition()
	slot0:UpdateAnchoredPosition()

	if slot2.synPosition then
		slot0:SyncPosition()
	end

	if slot0.enabledFlag ~= nil then
		setActive(slot0._go, slot0.enabledFlag)

		slot0.enabledFlag = nil
	end

	slot0.state = slot3_0
end

slot0.InitToggle = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.data
	slot0_1.toggle = slot0_1._go.transform:Find("button/Image")
	slot0_1.onTr = slot0_1._go.transform:Find("button/Image/on")
	slot0_1.offTr = slot0_1._go.transform:Find("button/Image/off")
	slot0_1.searchTr = slot0_1._go.transform:Find("button/search")
	slot0_1.holder = slot0_1._go.transform:Find("button/search/holder"):GetComponent(typeof(Text))
	slot0_1.noDrawGraphicCom = slot0_1._go:GetComponent("NoDrawingGraphic")
	slot0_1.historyTr = slot0_1._go.transform:Find("button/history")
	slot0_1.uiHistoryList = UIItemList.New(slot0_1.historyTr, slot0_1.historyTr:Find("Text"))
	slot0_1.mainBtnTr = slot0_1._go.transform:Find("button")
	slot0_1.isSelected = false

	onToggle(slot0_1, slot0_1.toggle, function (slot0)
		setActive(slot0_1.onTr, slot0)
		setActive(slot0_1.searchTr, slot0)
		setActive(slot0_1.offTr, not slot0)

		if slot1_1.onActive then
			slot1_1.onActive(slot0)
		end

		if not slot0 then
			slot0_1:OnUnSelectedInputField()
		end

		slot0_1:Reparent(slot0)
	end, SFX_PANEL)
	triggerToggle(slot0_1.toggle, false)

	slot0_1.etl = slot0_1.searchTr:GetComponent(typeof(EventTriggerListener))

	slot0_1.etl:AddSelectFunc(function (slot0, slot1)
		slot0_1:OnSelectedInputField()
	end)
	onInputEndEdit(slot0_1, slot0_1.searchTr, function ()
		local slot0
		slot0 = getInputText(slot0_1.searchTr)

		slot0_1:RecordSearch(slot0)

		if slot1_1.onSearch then
			slot1_1.onSearch(slot0)
		end
	end)
	onInputChanged(slot0_1, slot0_1.searchTr, function ()
		if slot1_1.onInputChanged then
			slot1_1.onInputChanged(str)
		end
	end)
	onButton(slot0_1, slot0_1._go, function ()
		slot0_1:RecordSearch(getInputText(slot0_1.searchTr))
		slot0_1:OnUnSelectedInputField()
	end, SFX_PANEL)
	slot0_1:UpdateHolder(slot1_1.holder)
end

slot0.Reparent = function(slot0, slot1)
	local slot2
	slot2 = slot0.data

	if slot2.expandParent then
		slot0._go.transform:SetParent(slot1 and slot2.expandParent or slot2.parent, false)

		if slot2.refreshPosWhenExpand then
			if slot1 then
				slot0.mainBtnTr.position = slot2.parent.position
			else
				slot0:UpdateAnchoredPosition()
			end
		end
	end
end

slot0.UpdatePosition = function(slot0)
	local slot1
	slot1 = slot0.data

	if not slot1.position then
		return
	end

	slot2 = slot0._go.transform:InverseTransformPoint(slot1.position)
	slot0.mainBtnTr.localPosition = Vector3(slot2.x, slot2.y, 0)
end

slot0.UpdateAnchoredPosition = function(slot0)
	local slot1
	slot1 = slot0.data

	if not slot1.anchoredPosition then
		return
	end

	slot0.mainBtnTr.anchoredPosition = slot1.anchoredPosition
end

slot0.SyncPosition = function(slot0_1)
	slot0_1:RemoveSyncPosition()

	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdatePosition()
	end, 0.1, -1)

	slot0_1.timer:Start()
end

slot0.RemoveSyncPosition = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.RecordSearch = function(slot0, slot1)
	local slot3, slot4, slot5
	if not slot1 or slot1 == "" then
		return
	end

	slot2 = slot0.data.key
	slot3 = slot0:GetHistorySearch()

	if table.contains(slot3, slot1) then
		return
	end

	table.insert(slot3, 1, slot1)

	slot4 = {}
	slot5 = math.min(#slot3, 3)

	for slot9 = 1, slot5 do
		table.insert(slot4, slot3[slot9])
	end

	PlayerPrefs.SetString(slot2, table.concat(slot4, "#"))
	PlayerPrefs.Save()
end

slot0.GetHistorySearch = function(slot0)
	local slot2, slot3
	slot2 = PlayerPrefs.GetString(slot0.data.key, "")

	if not slot2 or slot2 == "" then
		return {}
	end

	slot3 = {}

	for slot8, slot9 in ipairs(string.split(slot2, "#")) do
		if slot9 ~= "" then
			table.insert(slot3, slot9)
		end
	end

	return slot3
end

slot0.OnSelectedInputField = function(slot0)
	local slot1
	slot1 = slot0:GetHistorySearch()

	if slot0.isSelected or #slot1 <= 0 then
		return
	end

	slot0.isSelected = true
	slot0.noDrawGraphicCom.raycastTarget = true

	slot0:InitHistorySearch(slot1)
end

slot0.OnUnSelectedInputField = function(slot0)
	if not slot0.isSelected then
		return
	end

	slot0.isSelected = false
	slot0.noDrawGraphicCom.raycastTarget = false

	slot0:CloseHistorySearch()
end

slot0.InitHistorySearch = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.data

	setActive(slot0_1.historyTr, true)

	slot3_1 = slot0_1:GetHistorySearch()

	slot0_1.uiHistoryList:make(function (slot0, slot1, slot2)
		local slot3_2
		slot3_2 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			setText(slot2, slot3_1[slot3_2])
			onButton(slot0_1, slot2, function ()
				setInputText(slot0_1.searchTr, slot3_1[slot3_2])

				if slot2_1.onSearch then
					slot2_1.onSearch(slot3_1[slot3_2])
				end

				slot0_1:OnUnSelectedInputField()
			end, SFX_PANEL)
			setActive(slot2:Find("Image"), slot3_2 ~= #slot3_1)
		end
	end)
	slot0_1.uiHistoryList:align(#slot3_1)
end

slot0.CloseHistorySearch = function(slot0)
	setActive(slot0.historyTr, false)
end

slot0.GetInputText = function(slot0)
	if not slot0:IsLoaded() then
		return ""
	end

	return getInputText(slot0.searchTr)
end

slot0.UpdateHolder = function(slot0, slot1)
	if not slot0:IsLoaded() then
		return
	end

	setText(slot0.holder, slot1)
end

slot0.ClearInputText = function(slot0)
	if not slot0:IsLoaded() then
		return
	end

	setInputText(slot0.searchTr, "")
end

slot0.Unload = function(slot0, slot1)
	Object.Destroy(slot1)
end

slot0.EnableOrDisable = function(slot0, slot1)
	if slot0:IsLoaded() then
		setActive(slot0._go, slot1)
	else
		slot0.enabledFlag = slot1
	end
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	if slot0:IsLoaded() then
		slot0:Unload(slot0._go)
		slot0:OnUnSelectedInputField()

		if slot0.etl then
			ClearEventTrigger(slot0.etl)
		end

		setInputText(slot0.searchTr, "")
		slot0:RemoveSyncPosition()
	end

	slot0.state = slot4_0
	slot0.data = nil
	slot0.enabledFlag = nil
	slot0._go = nil
end

return slot0
