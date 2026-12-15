local slot0_0
slot0_0 = class("WorldMediaCollectionMemoryGroupLayer", import(".WorldMediaCollectionSubLayer"))

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionMemoryGroupUI"
end

slot0_0.PAGE_ACTIVITY = 2
slot0_0.FORM_MODE = 1
slot0_0.LINE_MODE = -1

slot0_0.OnInit = function(slot0_1)
	local slot2, slot5_1
	slot0_0.super.OnInit(slot0_1)
	assert(slot0_1.viewParent, "Need assign ViewParent for " .. slot0_1.__cname)

	slot0_1.memoryGroups = _.map(pg.memory_group.all, function (slot0)
		return pg.memory_group[slot0]
	end)
	slot0_1.memoryGroupList = slot0_1._tf:Find("GroupRect"):GetComponent("LScrollRect")

	slot0_1.memoryGroupList.onInitItem = function(slot0)
		slot0_1:onInitMemoryGroup(slot0)
	end

	slot0_1.memoryGroupList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateMemoryGroup(slot0 + 1, slot1)
	end

	slot0_1.memoryGroupInfos = {}

	setActive(tf(slot0_1.memoryGroupList):Find("GroupItem"), false)

	slot0_1.memoryGroupViewport = tf(slot0_1.memoryGroupList):Find("Viewport")
	slot5_1 = GridLayoutGroup
	slot0_1.memoryGroupsGrid = tf(slot0_1.memoryGroupList):Find("Viewport/Content"):GetComponent(typeof(slot5_1))
	slot0_1.memoryTogGroup = slot0_1._tf:Find("Toggles")

	setActive(slot0_1.memoryTogGroup, true)

	slot0_1.memoryToggles = {}

	for slot5_1 = 0, 3 do
		slot0_1.memoryToggles[slot5_1 + 1] = slot0_1.memoryTogGroup:Find(slot5_1)
	end

	slot0_1.memoryFilterIndex = {
		true,
		true,
		false
	}
	slot0_1.groupToggle = slot0_1._tf:Find("ActivityToggle")
	slot0_1.memoryActivityTogGroup = slot0_1._tf:Find("ActivityToggle/ActivityBar")

	setActive(slot0_1.memoryActivityTogGroup, true)

	slot0_1.memoryActivityToggles = {}

	for slot5_1 = 0, 3 do
		local slot6_1
		slot6_1 = slot0_1.memoryActivityToggles
		slot6_1[slot5_1 + 1] = slot0_1.memoryActivityTogGroup:Find(slot5_1)
	end

	slot0_1.activityFilter = 0

	slot0_1:UpdateActivityBar()

	for slot5_1, slot6_1 in ipairs(slot0_1.memoryActivityToggles) do
		onButton(slot0_1, slot6_1, function ()
			if slot5_1 == slot0_1.activityFilter then
				slot0_1.activityFilter = 0
			elseif slot5_1 ~= slot0_1.activityFilter then
				slot0_1.activityFilter = slot5_1
			end

			slot0_1:UpdateActivityBar()
			slot0_1:MemoryFilter()
		end, SFX_UI_TAG)
	end

	setText(slot0_1.memoryActivityToggles[1]:Find("Image1/Text"), i18n("memory_actiivty_ex"))
	setText(slot0_1.memoryActivityToggles[1]:Find("Image2/Text"), i18n("memory_actiivty_ex"))
	setText(slot0_1.memoryActivityToggles[2]:Find("Image1/Text"), i18n("memory_activity_sp"))
	setText(slot0_1.memoryActivityToggles[2]:Find("Image2/Text"), i18n("memory_activity_sp"))
	setText(slot0_1.memoryActivityToggles[3]:Find("Image1/Text"), i18n("memory_activity_daily"))
	setText(slot0_1.memoryActivityToggles[3]:Find("Image2/Text"), i18n("memory_activity_daily"))
	setText(slot0_1.memoryActivityToggles[4]:Find("Image1/Text"), i18n("memory_activity_others"))
	setText(slot0_1.memoryActivityToggles[4]:Find("Image2/Text"), i18n("memory_activity_others"))

	slot0_1.contextData.toggle = slot0_1.contextData.toggle or 1
	slot2 = slot0_1.contextData.toggle

	triggerToggle(slot0_1.memoryToggles[slot2], true)
	slot0_1:SwitchMemoryFilter(slot2)

	for slot6_1, slot7 in ipairs(slot0_1.memoryToggles) do
		onToggle(slot0_1, slot7, function (slot0)
			if not slot0 then
				return
			end

			slot0_1:SwitchMemoryFilter(slot6_1)
			slot0_1:MemoryFilter()
		end, SFX_UI_TAG)
	end

	slot0_1:OverlayPanel(slot0_1.memoryTogGroup, {
		overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
	})

	slot0_1.loader = AutoLoader.New()
	slot0_1.searchBtn = slot0_1._tf:Find("ActivityToggle/search_btn/btn")
	slot0_1.nameSearchInput = slot0_1._tf:Find("ActivityToggle/search_btn/search")
	slot0_1.closeSearch = slot0_1._tf:Find("ActivityToggle/search_btn/icon")

	setText(slot0_1.searchBtn:Find("label"), i18n("storyline_memorysearch2"))
	onButton(slot0_1, slot0_1.searchBtn, function ()
		setActive(slot0_1.nameSearchInput, true)
		setActive(slot0_1.searchBtn, false)
		setText(slot0_1.nameSearchInput:Find("holder"), i18n("storyline_memorysearch1"))

		slot0_1.searchOpen = true
	end)
	onButton(slot0_1, slot0_1.closeSearch, function ()
		if slot0_1.searchOpen then
			setActive(slot0_1.nameSearchInput, false)
			setActive(slot0_1.searchBtn, true)
			setText(slot0_1.searchBtn:Find("label"), i18n("storyline_memorysearch2"))
		else
			triggerButton(slot0_1.searchBtn)
		end
	end)
	setInputText(slot0_1.nameSearchInput, "")
	onInputChanged(slot0_1, slot0_1.nameSearchInput, function ()
		slot0_1:searchFilter()
	end)
	slot0_1:MemoryFilter()

	slot0_1.rectAnchorX = slot0_1._tf:Find("GroupRect").anchoredPosition.x

	slot0_1:UpdateView()

	slot0_1.storyLineBtn = slot0_1._tf:Find("StoryLineBtn")
	slot0_1.storyLineEntranceBtn = slot0_1._tf:Find("StoryLineBtn/entranceBtn")
	slot0_1.storyLineHideBtn = slot0_1._tf:Find("StoryLineBtn/closeBtn")
	slot0_1.currentMode = slot0_0.FORM_MODE

	onButton(slot0_1, slot0_1.storyLineEntranceBtn, function ()
		slot0_1:SwitchStoryLineMode(slot0_0.LINE_MODE)
	end)
	onButton(slot0_1, slot0_1.storyLineHideBtn, function ()
		slot0_1:StoryLineBtnSetActive(false)
	end)
	onButton(slot0_1, slot0_1.storyLineBtn, function ()
		slot0_1:StoryLineBtnSetActive(true)
	end)

	slot0_1.storylineTF = slot0_1._tf:Find("StoryLine")
	slot0_1.storyLineView = WorldMediaCollectionStoryLineView.New(slot0_1.storylineTF)

	slot0_1.storyLineView:ConfigCallback(function (slot0, slot1)
		slot0_1.viewParent:ShowSubMemories(slot0, true, slot1)
		slot0_0.super.Hide(slot0_1)
	end, function (slot0, slot1, slot2)
		slot0_1.viewParent.viewParent:WarpToRecord(slot0, slot1, slot2)
	end)
	slot0_1:InitEasterEgg()
end

slot0_0.StoryLineBtnSetActive = function(slot0, slot1)
	setActive(slot0.storyLineEntranceBtn, slot1)
	setActive(slot0.storyLineHideBtn, slot1)
	setActive(slot0._tf:Find("StoryLineBtn/on"), not slot1)
end

slot0_0.SwitchStoryLineMode = function(slot0, slot1)
	slot0.currentMode = slot1

	if slot1 == slot0_0.FORM_MODE then
		setActive(slot0._tf:Find("GroupRect"), true)
		setActive(slot0.memoryTogGroup, true)
		setActive(slot0.groupToggle, true)
		setActive(slot0.storylineTF, false)
		setActive(slot0.storyLineBtn, true)
		slot0.storyLineView:closeFilter()
		slot0:MemoryFilter()
		pg.BgmMgr.GetInstance():ContinuePlay()
	elseif slot1 == slot0_0.LINE_MODE then
		setActive(slot0._tf:Find("GroupRect"), false)
		setActive(slot0.memoryTogGroup, false)
		setActive(slot0.groupToggle, false)
		setActive(slot0.storylineTF, true)
		setActive(slot0.storyLineBtn, false)
		slot0.storyLineView:refresh()
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	setActive(slot0.memoryTogGroup, slot0.currentMode == slot0_0.FORM_MODE)
end

slot0_0.Hide = function(slot0)
	if slot0.currentMode == slot0_0.FORM_MODE then
		setActive(slot0.memoryTogGroup, false)
		slot0_0.super.Hide(slot0)
	else
		slot0:SwitchStoryLineMode(slot0_0.FORM_MODE)
	end
end

slot0_0.GetCurrentMode = function(slot0)
	return slot0.currentMode
end

slot0_0.SwitchMemoryFilter = function(slot0, slot1)
	if slot1 == 1 then
		slot0.memoryFilterIndex = {
			true,
			true,
			false
		}
	else
		for slot5 in ipairs(slot0.memoryFilterIndex) do
			slot0.memoryFilterIndex[slot5] = slot1 - 1 == slot5
		end

		if slot1 - 1 == slot0_0.PAGE_ACTIVITY then
			slot0.activityFilter = 0

			slot0:UpdateActivityBar()
		end
	end
end

slot0_0.MemoryFilter = function(slot0)
	local slot2, slot8
	table.clear(slot0.memoryGroups)

	slot2 = not _.all(slot0.memoryFilterIndex, function (slot0)
		return slot0
	end) and slot0.memoryFilterIndex[slot0_0.PAGE_ACTIVITY]

	for slot6, slot7 in ipairs(pg.memory_group.all) do
		slot8 = pg.memory_group[slot7]

		if slot0.memoryFilterIndex[slot8.type] then
			if slot2 then
				if slot0.activityFilter == 0 or slot0.activityFilter == slot8.subtype then
					table.insert(slot0.memoryGroups, slot8)
				end
			else
				table.insert(slot0.memoryGroups, slot8)
			end
		end
	end

	table.sort(slot0.memoryGroups, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0:searchFilter()
	setActive(slot0.memoryActivityTogGroup, slot2)
end

slot0_0.searchFilter = function(slot0)
	local slot1
	slot1 = getInputText(slot0.nameSearchInput)

	if not slot1 or slot1 == "" then
		slot0.searchGroupList = nil

		slot0.memoryGroupList:SetTotalCount(#slot0.memoryGroups, 0)
	else
		slot0.searchGroupList = slot0:GetMatchGroupList(slot1)

		slot0.memoryGroupList:SetTotalCount(#slot0.searchGroupList, 0)
	end
end

slot0_0.onInitMemoryGroup = function(slot0_1, slot1_1)
	if slot0_1.exited then
		return
	end

	onButton(slot0_1, slot1_1, function ()
		local slot0
		slot0 = slot0_1.memoryGroupInfos[slot1_1]

		if slot0 then
			PlayerPrefs.DeleteKey("MEMORY_GROUP_NOTIFICATION" .. getProxy(PlayerProxy):getRawData().id .. " " .. slot0.id)
			slot0_1.viewParent:ShowSubMemories(slot0)
		end
	end, SOUND_BACK)
end

slot0_0.onUpdateMemoryGroup = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.searchGroupList and slot0.searchGroupList[slot1]
	slot3 = slot3 or slot0.memoryGroups[slot1]

	assert(slot3, "MemoryGroup Missing Config Index " .. slot1)

	slot0.memoryGroupInfos[slot2] = slot3

	setText(tf(slot2):Find("title"), slot3.title)
	slot0.loader:GetSpriteQuiet("memoryicon/" .. slot3.icon, "", tf(slot2):Find("BG"))
	setActive(tf(slot2):Find("Tip"), PlayerPrefs.GetInt("MEMORY_GROUP_NOTIFICATION" .. getProxy(PlayerProxy):getRawData().id .. " " .. slot3.id, 0) == 1)
	setText(tf(slot2):Find("count"), _.reduce(slot3.memories, 0, function (slot0, slot1)
		local slot2
		slot2 = pg.memory_template[slot1]

		if slot2.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot2.unlock_pre, true) then
			slot0 = slot0 + 1
		end

		return slot0
	end) .. "/" .. #slot3.memories)
end

slot0_0.Return2MemoryGroup = function(slot0)
	local slot1, slot2
	slot1 = slot0.contextData.memoryGroup

	if not slot1 or slot0:GetCurrentMode() == slot0_0.LINE_MODE then
		return
	end

	slot2 = 0

	for slot6, slot7 in ipairs(slot0.memoryGroups) do
		if slot7.id == slot1 then
			slot2 = slot6

			break
		end
	end

	setInputText(slot0.nameSearchInput, "")
	slot0.memoryGroupList:SetTotalCount(#slot0.memoryGroups, slot0:GetIndexRatio(slot2))
end

slot0_0.SwitchReddotMemory = function(slot0)
	local slot1
	slot1 = 0
	slot2 = getProxy(PlayerProxy):getRawData().id

	for slot6, slot7 in ipairs(slot0.memoryGroups) do
		if PlayerPrefs.GetInt("MEMORY_GROUP_NOTIFICATION" .. slot2 .. " " .. slot7.id, 0) == 1 then
			slot1 = slot6

			break
		end
	end

	if slot1 == 0 then
		return
	end

	setInputText(slot0.nameSearchInput, "")
	slot0.memoryGroupList:SetTotalCount(#slot0.memoryGroups, slot0:GetIndexRatio(slot1))
end

slot0_0.GetIndexRatio = function(slot0, slot1)
	slot2 = 0

	if slot1 > 0 then
		slot4 = slot0.memoryGroupsGrid.cellSize.y + slot0.memoryGroupsGrid.spacing.y
		slot5 = slot0.memoryGroupsGrid.constraintCount
		slot2 = Mathf.Clamp01((slot4 * math.floor((slot1 - 1) / slot5) + slot0.memoryGroupList.paddingFront) / (slot4 * math.ceil(#slot0.memoryGroups / slot5) - slot0.memoryGroupViewport.rect.height))
	end

	return slot2
end

slot0_0.UpdateView = function(slot0)
	local slot3, slot5_1
	slot3 = slot0._tf:Find("GroupRect")
	slot5_1 = WorldMediaCollectionScene.WorldRecordLock() and 0 or slot0.rectAnchorX

	setAnchoredPosition(slot3, {
		x = slot5_1
	})

	for slot5_1, slot6 in ipairs(slot0.memoryActivityToggles) do
		setActive(slot6, _.any(pg.memory_group.all, function (slot0)
			return pg.memory_group[slot0].subtype == slot5_1
		end))
	end
end

slot0_0.UpdateActivityBar = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(slot0.memoryActivityToggles) do
		slot6 = slot0.activityFilter == slot4

		setActive(slot5:Find("Image1"), not slot6)
		setActive(slot5:Find("Image2"), slot6)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:ExitEasterEgg()
	slot0_0.super.OnDestroy(slot0)
	slot0.storyLineView:Dispose()
	slot0:UnOverlayPanel(slot0.memoryTogGroup, slot0._tf)
end

slot0_0.GetMatchGroupList = function(slot0, slot1, slot2)
	local slot3
	slot7 = "%%."
	slot1 = string.lower(string.gsub(slot1, "%.", slot7))
	slot3 = {}

	for slot7, slot8 in pairs(slot0.memoryGroups) do
		if string.find(string.lower(slot8.title), slot1) then
			table.insert(slot3, slot8)
		end
	end

	return slot3
end

slot0_0.Scroll2MemoryGroup = function(slot0_1, slot1, slot2)
	local slot3, slot9, slot10, slot11, slot13
	if slot0_1.currentMode ~= slot0_0.FORM_MODE or not slot0_1.memoryGroupList or not slot0_1.memoryGroupList.isStart then
		return
	end

	slot3 = slot0_1.searchGroupList or slot0_1.memoryGroups or {}

	for slot7, slot8 in ipairs(slot3) do
		if slot8.id == slot1 then
			slot9 = math.clamp(slot0_1.memoryGroupList:HeadIndexToValue(slot7 - 1), 0, 1)
			slot10 = slot0_1.memoryGroupList.value
			slot11 = go(slot0_1.memoryGroupList)

			LeanTween.cancel(slot11)
			slot0_1.memoryGroupList:StopMovement()

			if math.abs(slot9 - slot10) < 0.001 then
				return
			end

			if slot2 then
				slot0_1.memoryGroupList:ScrollTo(slot9, false)

				break
			end

			slot13 = LeanTween.value(slot11, slot10, slot9, math.clamp(math.abs(slot9 - slot10) * 1.5, 0.2, 0.8))
			slot13 = slot13:setEase(LeanTweenType.easeInOutCirc)

			slot13:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.memoryGroupList:ScrollTo(slot0, false)
			end))

			break
		end
	end
end

slot0_0.InitEasterEgg = function(slot0_1)
	local slot3, slot4
	if EasterEggTools.IsEnabled(EasterEggTools.GetActivity(), EasterEggConst.SCENE.CollectionMemory) then
		slot0_1.easterEggView = EasterEggView.New(findTF(slot0_1._tf, "GroupRect/easterEggBtn"), slot0_1, EasterEggConst.SCENE.CollectionMemory)
		slot3 = nil
		slot4 = slot0_1.easterEggView

		slot4:SetEasterEggCallBack(function (slot0, slot1)
			slot1()
		end, function (slot0_2)
			local slot1
			slot1 = pg.UIMgr.GetInstance()

			slot1:LoadingOn(false)

			slot1 = slot0_1

			slot1:Scroll2MemoryGroup(EasterEggConst.MEMORY_GROUP_ID, true)

			slot1 = slot0_1.easterEggView

			slot1:AddHideEasterEggTimer(EasterEggConst.SCROLL_FREZZE_TIME, function ()
				pg.UIMgr.GetInstance():LoadingOff()
				slot0_2()
			end)
		end)
	end
end

slot0_0.ShowEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:ShowEasterEgg()
	end
end

slot0_0.HideEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:HideEasterEgg()
	end
end

slot0_0.ExitEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:willExit()
	end
end

return slot0_0
