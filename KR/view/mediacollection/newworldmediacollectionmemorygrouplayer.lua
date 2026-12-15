local slot0_0
slot0_0 = class("NewWorldMediaCollectionMemoryGroupLayer", import(".WorldMediaCollectionSubLayer"))
slot0_0.Role = 3
slot0_0.FORM_MODE = 1
slot0_0.LINE_MODE = -1
slot0_0.index = -1
slot0_0.sort = false

slot0_0.getUIName = function(slot0)
	return "NewWorldMediaCollectionMemoryGroupUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot0_0.super.OnInit(slot0_1)
	assert(slot0_1.viewParent, "Need assign ViewParent for " .. slot0_1.__cname)

	slot1 = underscore(pg.memory_group.all)
	slot1 = slot1:chain()
	slot1 = slot1:map(function (slot0)
		return pg.memory_group[slot0]
	end)
	slot1 = slot1:filter(function (slot0)
		return slot0.type == slot0_0.Role
	end)
	slot0_1.baseMemoryGroups = slot1:value()
	slot0_1.memoryGroups = underscore.to_array(slot0_1.baseMemoryGroups)
	slot1 = slot0_1._tf
	slot1 = slot1:Find("GroupRect")
	slot0_1.memoryGroupList = slot1:GetComponent("LScrollRect")

	slot0_1.memoryGroupList.onInitItem = function(slot0)
		slot0_1:onInitMemoryGroup(slot0)
	end

	slot0_1.memoryGroupList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateMemoryGroup(slot0 + 1, slot1)
	end

	slot0_1.memoryGroupInfos = {}
	slot1 = tf(slot0_1.memoryGroupList)

	setActive(slot1:Find("GroupItem"), false)

	slot2 = tf(slot0_1.memoryGroupList)
	slot0_1.memoryGroupViewport = slot2:Find("Viewport")
	slot2 = tf(slot0_1.memoryGroupList)
	slot2 = slot2:Find("Viewport/Content")
	slot0_1.memoryGroupsGrid = slot2:GetComponent(typeof(GridLayoutGroup))
	slot0_1.loader = AutoLoader.New()
	slot2 = slot0_1._tf
	slot0_1.searchBtn = slot2:Find("ActivityToggle/search_btn/btn")
	slot2 = slot0_1._tf
	slot0_1.nameSearchInput = slot2:Find("ActivityToggle/search_btn/search")
	slot2 = slot0_1._tf
	slot0_1.closeSearch = slot2:Find("ActivityToggle/search_btn/icon")
	slot3 = slot0_1.searchBtn

	setText(slot3:Find("label"), i18n("storyline_memorysearch2"))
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

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("ActivityToggle/search/up"), function ()
		slot0_1.selectAsc = false

		setActive(slot0_1._tf:Find("ActivityToggle/search/up"), slot0_1.selectAsc)
		setActive(slot0_1._tf:Find("ActivityToggle/search/below"), not slot0_1.selectAsc)
		slot0_1:searchFilter()
	end)

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("ActivityToggle/search/below"), function ()
		slot0_1.selectAsc = true

		setActive(slot0_1._tf:Find("ActivityToggle/search/up"), slot0_1.selectAsc)
		setActive(slot0_1._tf:Find("ActivityToggle/search/below"), not slot0_1.selectAsc)
		slot0_1:searchFilter()
	end)

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("ActivityToggle/btn"), function ()
		slot0_1:emit(WorldMediaCollectionMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = CustomIndexMediator,
			viewComponent = RoleStoryCustomIndexLayer,
			data = {
				indexDatas = Clone(slot0_1.contextData.indexDatas),
				customPanels = {
					minHeight = 650,
					sortIndex = {
						isSort = true,
						mode = CustomIndexLayer.Mode.OR,
						options = ShipIndexConst.SortRoleStory,
						names = ShipIndexConst.SortRoleStoryName
					},
					progressIndex = {
						blueSeleted = true,
						mode = CustomIndexLayer.Mode.AND,
						options = ShipIndexConst.RoleProgress,
						names = ShipIndexConst.RoleProgressName
					},
					typeIndex = {
						blueSeleted = true,
						mode = CustomIndexLayer.Mode.AND,
						options = ShipIndexConst.TypeIndexs,
						names = ShipIndexConst.TypeNames
					},
					campIndex = {
						blueSeleted = true,
						mode = CustomIndexLayer.Mode.AND,
						options = ShipIndexConst.CampIndexs,
						names = ShipIndexConst.CampNames
					},
					layoutPos = Vector2(0, -25)
				},
				groupList = {
					{
						dropdown = false,
						titleENTxt = "indexsort_indexeng",
						titleTxt = "indexsort_sort",
						tags = {
							"sortIndex"
						}
					},
					{
						dropdown = false,
						titleENTxt = "indexsort_indexeng",
						titleTxt = "world_collection_2",
						tags = {
							"progressIndex"
						}
					},
					{
						dropdown = false,
						titleENTxt = "indexsort_indexeng",
						titleTxt = "indexsort_index",
						tags = {
							"typeIndex"
						}
					},
					{
						dropdown = false,
						titleENTxt = "indexsort_campeng",
						titleTxt = "indexsort_camp",
						tags = {
							"campIndex"
						}
					}
				},
				callback = function (slot0)
					slot0_1.sortIndex = slot0.sortIndex
					slot0_1.typeIndex = slot0.typeIndex
					slot0_1.campIndex = slot0.campIndex
					slot0_1.progressIndex = slot0.progressIndex

					slot0_1:updateIndexDatas()
					slot0_1:filterCommon()
					slot0_1:searchFilter()
					slot0_1:UpdateFilterBtn()
				end
			}
		}))
	end)

	slot2 = slot0_1._tf
	slot0_1.HallGloryTF = slot2:Find("HonorBtn")

	onButton(slot0_1, slot0_1.HallGloryTF, function ()
		slot0_1.index = 2

		slot0_1.viewParent:ShowHallGloryLayer()
	end)

	if slot0_1.contextData.indexDatas then
		slot0_1.contextData.indexDatas = nil
	end

	triggerButton(slot0_1._tf:Find("ActivityToggle/search/below"))
	slot0_1:UpdateFilterBtn()
end

slot0_0.updateIndexDatas = function(slot0)
	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
	slot0.contextData.indexDatas.sortIndex = slot0.sortIndex
	slot0.contextData.indexDatas.typeIndex = slot0.typeIndex
	slot0.contextData.indexDatas.campIndex = slot0.campIndex
	slot0.contextData.indexDatas.progressIndex = slot0.progressIndex
end

slot0_0.filterCommon = function(slot0_1)
	local slot1, slot2, slot7
	slot1 = slot0_1.sortIndex
	slot0_1.GroupList = {}
	slot0_1.memoryGroups = {}

	if not slot0_1.shipDic then
		slot0_1.shipDic = {}

		for slot5, slot6 in ipairs(slot0_1.baseMemoryGroups) do
			if slot6.ship_group ~= 0 then
				slot0_1.shipDic[slot6.id] = Ship.New({
					configId = ShipGroup.getDefaultShipConfig(slot6.ship_group).id
				})
			end
		end
	end

	for slot5, slot6 in ipairs(slot0_1.baseMemoryGroups) do
		assert(slot6.ship_group ~= 0, "MemoryGroup " .. slot6.id .. " missing ship group")

		slot7 = slot0_1.shipDic[slot6.id]

		if ShipIndexConst.filterByType(slot7, slot0_1.typeIndex) and ShipIndexConst.filterByCamp(slot7, slot0_1.campIndex) and ShipIndexConst.filterRoleProgressBar(slot6, slot0_1.progressIndex) then
			table.insert(slot0_1.memoryGroups, slot6)
		end
	end

	slot2 = ShipIndexConst.getSortName(slot1)

	if slot2 == 1 then
		-- Nothing
	elseif slot2 == 2 then
		table.sort(slot0_1.memoryGroups, CompareFuncs({
			function (slot0)
				local slot1, slot2
				slot1, slot2 = slot0_1:OnSchedule(slot0)

				return slot1 / slot2
			end,
			function (slot0)
				return slot0.id
			end
		}))
	end
end

slot0_0.StoryLineBtnSetActive = function(slot0, slot1)
	setActive(slot0.storyLineEntranceBtn, slot1)
	setActive(slot0.storyLineHideBtn, slot1)
	setActive(slot0._tf:Find("StoryLineBtn/on"), not slot1)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
end

slot0_0.GetCurrentMode = function(slot0)
	return slot0.currentMode
end

slot0_0.OnLockRole = function(slot0, slot1)
	slot2 = slot1
	slot4 = false

	for slot9, slot10 in ipairs(getProxy(BayProxy):getShips()) do
		if tonumber(slot10:getGroupId()) == tonumber(slot2.ship_group) then
			slot4 = true

			break
		end
	end

	return slot4
end

slot0_0.OnSchedule = function(slot0, slot1)
	slot2 = slot1

	return _.reduce(slot2.memories, 0, function (slot0, slot1)
		local slot2
		slot2 = pg.memory_template[slot1]

		if slot2.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot2.unlock_pre, true) then
			slot0 = slot0 + 1
		end

		return slot0
	end), #slot2.memories
end

slot0_0.MemoryFilter = function(slot0)
	slot0:searchFilter()
end

slot0_0.searchFilter = function(slot0)
	slot0.searchGroupList = slot0:GetMatchGroupList(getInputText(slot0.nameSearchInput))

	if not slot0.selectAsc then
		slot0.searchGroupList = underscore.reverse(slot0.searchGroupList)
	end

	slot0.memoryGroupList:SetTotalCount(#slot0.searchGroupList, 0)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	slot0.index = -1
end

slot0_0.onInitMemoryGroup = function(slot0_1, slot1_1)
	if slot0_1.exited then
		return
	end

	onButton(slot0_1, slot1_1, function ()
		local slot0
		slot0_1.index = 1
		slot0 = slot0_1.memoryGroupInfos[slot1_1]

		if slot0 then
			PlayerPrefs.DeleteKey("MEMORY_GROUP_NOTIFICATION" .. getProxy(PlayerProxy):getRawData().id .. " " .. slot0.id)
			slot0_1.viewParent:ShowSubMemories(slot0)
		end
	end, SOUND_BACK)
end

slot0_0.onUpdateMemoryGroup = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot9, slot10, slot11
	if slot0.exited then
		return
	end

	slot3 = getProxy(CollectionProxy)
	slot4 = slot0.searchGroupList[slot1]

	assert(slot4, "MemoryGroup Missing Config Index " .. slot1)

	slot0.memoryGroupInfos[slot2] = slot4
	slot6 = _.reduce(slot4.memories, 0, function (slot0, slot1)
		local slot2
		slot2 = pg.memory_template[slot1]

		if slot2.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot2.unlock_pre, true) then
			slot0 = slot0 + 1
		end

		return slot0
	end)
	slot8 = PlayerPrefs.GetInt("MEMORY_GROUP_NOTIFICATION" .. getProxy(PlayerProxy):getRawData().id .. " " .. slot4.id, 0) == 1
	slot10 = slot3 and slot3.shipGroups[slot4.ship_group]
	slot9 = tobool(slot10)
	slot10 = slot9 or slot6 > 0

	setActive(tf(slot2):Find("on"), slot10)

	slot11 = setActive

	slot11(tf(slot2):Find("off"), not slot10)

	slot11 = slot6 == 0 and slot9 and slot4.id ~= 501

	setActive(tf(slot2):Find("Tip"), slot11)
	setActive(tf(slot2):Find("on/get"), slot11)
	setActive(tf(slot2):Find("on/title_get"), slot11)
	setText(tf(slot2):Find("on/title"), slot4.title)
	setText(tf(slot2):Find("off/title"), i18n("memory_filter_option_6"))
	setText(tf(slot2):Find("on/title_get/title"), i18n("memory_filter_option_4"))
	setText(tf(slot2):Find("on/count"), slot6 .. "/" .. #slot4.memories)
	slot0.loader:GetSpriteQuiet("memoryicon/" .. slot4.icon, "", tf(slot2):Find("on/BG"))
	slot0.loader:GetSpriteQuiet("memoryicon/" .. slot4.icon, "", tf(slot2):Find("off/BG"))
end

slot0_0.Return2MemoryGroup = function(slot0)
	local slot1, slot2
	slot1 = slot0.contextData.memoryGroup

	if not slot1 or slot0:GetCurrentMode() == slot0_0.LINE_MODE then
		return
	end

	slot2 = 0

	for slot6, slot7 in ipairs(slot0.searchGroupList) do
		if slot7.id == slot1 then
			slot2 = slot6

			break
		end
	end

	setInputText(slot0.nameSearchInput, "")
	slot0.memoryGroupList:SetTotalCount(#slot0.searchGroupList, slot0:GetIndexRatio(slot2))
end

slot0_0.SwitchReddotMemory = function(slot0)
	local slot1
	slot1 = 0
	slot2 = getProxy(PlayerProxy):getRawData().id

	for slot6, slot7 in ipairs(slot0.searchGroupList) do
		if PlayerPrefs.GetInt("MEMORY_GROUP_NOTIFICATION" .. slot2 .. " " .. slot7.id, 0) == 1 then
			slot1 = slot6

			break
		end
	end

	if slot1 == 0 then
		return
	end

	slot0.memoryGroupList:SetTotalCount(#slot0.searchGroupList, slot0:GetIndexRatio(slot1))
end

slot0_0.GetIndexRatio = function(slot0, slot1)
	slot2 = 0

	if slot1 > 0 then
		slot4 = slot0.memoryGroupsGrid.cellSize.y + slot0.memoryGroupsGrid.spacing.y
		slot5 = slot0.memoryGroupsGrid.constraintCount
		slot2 = Mathf.Clamp01((slot4 * math.floor((slot1 - 1) / slot5) + slot0.memoryGroupList.paddingFront) / (slot4 * math.ceil(#slot0.searchGroupList / slot5) - slot0.memoryGroupViewport.rect.height))
	end

	return slot2
end

slot0_0.GetMatchGroupList = function(slot0, slot1, slot2)
	local slot3
	if not noEmptyStr(slot1) then
		return underscore.to_array(slot0.memoryGroups)
	end

	slot7 = "%%."
	slot1 = string.lower(string.gsub(slot1, "%.", slot7))
	slot3 = {}

	for slot7, slot8 in pairs(slot0.memoryGroups) do
		if string.find(string.lower(slot8.title), slot1) then
			table.insert(slot3, slot8)
		elseif string.find(string.lower(ShipGroup.getDefaultShipNameByGroupID(slot8.ship_group)), slot1) then
			table.insert(slot3, slot8)
		end
	end

	return slot3
end

slot0_0.UpdateFilterBtn = function(slot0)
	local slot1
	slot1 = slot0.contextData.indexDatas

	setActive(slot0._tf:Find("ActivityToggle/btn/active"), slot1 and (slot1.sortIndex ~= ShipIndexConst.SortDefault or slot1.typeIndex ~= ShipIndexConst.TypeAll or slot1.campIndex ~= ShipIndexConst.CampAll or slot1.progressIndex ~= ShipIndexConst.All))
end

slot0_0.UpdateView = function(slot0)
end

return slot0_0
