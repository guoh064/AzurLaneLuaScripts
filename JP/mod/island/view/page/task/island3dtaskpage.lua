slot0 = class("Island3dTaskPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "Island3dTaskUI"
end

slot0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("adapt/toggles/content")
	slot0.toggleUIList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot2 = slot0._tf:Find("adapt/types/content")
	slot0.typeUIList = UIItemList.New(slot2, slot2:Find("type_tpl"))
	slot0.detailAnim = slot0._tf:Find("adapt/detail"):GetComponent(typeof(Animation))
	slot0.emptyTF = slot0._tf:Find("adapt/detail/empty")
	slot0.detailTF = slot0._tf:Find("adapt/detail/content")
	slot0.titleBg = slot0.detailTF:Find("title")
	slot0.typeIcon = slot0.detailTF:Find("title/icon")
	slot0.nameTF = slot0.detailTF:Find("title/icon/name")
	slot0.timeTF = slot0.detailTF:Find("title/time")
	slot0.descTF = slot0.detailTF:Find("view/Viewport/content/desc")
	slot0.targetTF = slot0.detailTF:Find("view/Viewport/content/targets")

	setText(slot0.targetTF:Find("Text"), i18n("island_task_target"))

	slot0.finishedTargetTF = slot0.targetTF:Find("content/finished")
	slot0.finishedTargetTextTF = slot0.finishedTargetTF:Find("Text")
	slot0.finishedTargetLocTF = slot0.finishedTargetTF:Find("location")
	slot0.targetContent = slot0.targetTF:Find("content/list")
	slot0.targetUIList = UIItemList.New(slot0.targetContent, slot0.targetContent:Find("tpl"))
	slot0.targetBtnUIList = UIItemList.New(slot0.detailTF:Find("view/Viewport/btns"), slot0.detailTF:Find("view/Viewport/btns/tpl"))
	slot0.awardsTF = slot0.detailTF:Find("awards")

	setText(slot0.awardsTF:Find("title/Text"), i18n("island_task_award"))

	slot3 = slot0.awardsTF:Find("view/mask/content")
	slot0.awardUIList = UIItemList.New(slot3, slot3:Find("tpl"))
	slot0.detailBtns = slot0.detailTF:Find("btns")
	slot0.traceBtn = slot0.detailBtns:Find("trace")

	setText(slot0.traceBtn:Find("Text"), i18n("island_task_tracking"))

	slot0.tracedBtn = slot0.detailBtns:Find("traced")

	setText(slot0.tracedBtn:Find("Text"), i18n("island_task_tracked"))
	setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_task_title"))
	setText(slot0._tf:Find("adapt/top/title/Text/en"), i18n("island_task_title_en"))

	slot0.richtext = slot0.descTF:GetComponent("RichText")
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.toggleUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitToggleItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.typeUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTypeItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.targetUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTargetItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.targetBtnUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTargetBtnItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.awardUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.showAwards[slot1 + 1]

			updateCustomDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot3_2
				})
			end)
		end
	end)
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SET_TRACE_TASK_DONE, slot0.FlushDetail)
	slot0:AddListener(GAME.ISLAND_ACCEPT_TASK_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_SUBMIT_TASK_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_UPDATE_TASK_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_GET_RANDOM_REFRESH_TASK_DONE, slot0.Flush)
	slot0:AddListener(IslandTaskAgency.TASK_ADDED, slot0.Flush)
	slot0:AddListener(IslandTaskAgency.TASK_UPDATED, slot0.Flush)
	slot0:AddListener(IslandTaskAgency.TASK_REMOVED, slot0.Flush)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SET_TRACE_TASK_DONE, slot0.FlushDetail)
	slot0:RemoveListener(GAME.ISLAND_ACCEPT_TASK_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_SUBMIT_TASK_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_UPDATE_TASK_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_GET_RANDOM_REFRESH_TASK_DONE, slot0.Flush)
	slot0:RemoveListener(IslandTaskAgency.TASK_ADDED, slot0.Flush)
	slot0:RemoveListener(IslandTaskAgency.TASK_UPDATED, slot0.Flush)
	slot0:RemoveListener(IslandTaskAgency.TASK_REMOVED, slot0.Flush)
end

slot0.InitToggleItem = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot0_1.toggleList[slot1 + 1]
	slot2_1.name = slot3_1
	slot4 = IslandTaskType.ShowTypeNames[slot3_1]

	setText(slot2_1:Find("unsel"), slot4)
	setText(slot2_1:Find("sel/content/Text"), slot4)

	if slot3_1 ~= IslandTaskType.SHOW_ALL then
		LoadImageSpriteAtlasAsync("island/islandtasktype", IslandTaskType.ShowTypeFields[slot3_1], slot2_1:Find("sel/content/Image"), false)
	end

	onToggle(slot0_1, slot2_1, function (slot0)
		if slot0 and (not slot0_1.selectedType or slot0_1.selectedType ~= slot3_1) then
			slot0_1.selectedType = slot3_1

			slot0_1:Flush()
			slot2_1:GetComponent(typeof(Animation)):Play()
		end
	end, SFX_PANEL)
end

slot0.UpdateTypeItem = function(slot0_1, slot1, slot2)
	local slot5, slot3_1
	slot3_1 = slot0_1.showTypeList[slot1 + 1]
	slot2.name = slot3_1

	setText(slot2:Find("title/Text"), IslandTaskType.ShowTypeNames[slot3_1])
	setImageColor(slot2:Find("title"), Color.NewHex(IslandTaskType.ShowTypeColors[slot3_1]))
	LoadImageSpriteAtlasAsync("island/islandtasktype", IslandTaskType.ShowTypeFields[slot3_1], slot2:Find("title/Image"))
	setActive(slot2:Find("line"), slot1 + 1 ~= #slot0_1.showTypeList)

	slot5 = UIItemList.New(slot2:Find("list"), slot2:Find("list"):GetChild(0))

	slot5:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTaskItem(slot2, slot0_1.showTaskDict[slot3_1][slot1 + 1])
		end
	end)
	slot5:align(#(slot0_1.showTaskDict[slot3_1] and slot0_1.showTaskDict[slot3_1] or {}))
end

slot0.UpdateTaskItem = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot1_1.name = slot2_1.id
	slot3 = slot2_1:GetShowType()

	setImageColor(slot1_1:Find("main/line"), Color.NewHex(IslandTaskType.ShowTypeColors[slot3]))

	slot4_1 = slot2_1:IsSeries()

	setText(slot1_1:Find("main/name"), slot4_1 and slot2_1:GetSeriesTitle() or slot2_1:GetName())
	setActive(slot1_1:Find("sub"), slot4_1)
	setActive(slot1_1:Find("main/location"), not slot4_1)

	if slot4_1 then
		LoadImageSpriteAtlasAsync("ui/island3dtaskui_atlas", "color_" .. IslandTaskType.ShowTypeFields[slot3], slot1_1:Find("sub/bg"))
		setText(slot1_1:Find("sub/name"), slot2_1:GetName())
		slot0_1:UpdateLocation(slot1_1:Find("sub/location"), slot2_1)
	else
		slot0_1:UpdateLocation(slot1_1:Find("main/location"), slot2_1)
	end

	onToggle(slot0_1, slot1_1, function (slot0)
		local slot2, slot3
		slot2 = slot1_1
		slot3 = slot2

		setActive(slot2.Find(slot3, "main/selected"), slot0 and not slot4_1)

		slot2 = slot1_1
		slot3 = slot2

		setActive(slot2.Find(slot3, "sub/selected"), slot0 and slot4_1)

		if slot0 and (not slot0_1.selectedTaskId or slot0_1.selectedTaskId ~= slot2_1.id or slot0_1.isOpen) then
			slot0_1.selectedTaskId = slot2_1.id

			slot0_1:FlushDetail()

			slot0_1.isOpen = false
		end
	end, SFX_PANEL)
end

slot0.UpdateLocation = function(slot0, slot1, slot2)
	local slot4, slot5
	setActive(slot1, slot2.id == slot0.trackTaskId)

	if slot2.id == slot0.trackTaskId then
		slot4 = tonumber(slot2:GetTraceParam())

		setActive(slot1, slot4)

		if slot4 then
			slot5 = pg.island_world_objects[slot4].mapId

			setText(slot1:Find("Text"), slot5 == slot0.curMapId and slot0:CalcDistance(slot4) .. "m" or pg.island_map[slot5].name)
		end
	end
end

slot0.CalcDistance = function(slot0, slot1)
	local slot2
	slot2 = _IslandCore:GetView():GetPlayerPosition()

	return math.ceil(Vector3.Distance(slot2, _IslandCore:GetView():GetUnitPosition(slot1) or slot2))
end

slot0.UpdateTargetItem = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot9, slot10
	slot3 = slot0.showTargets[slot1 + 1]

	setText(slot2:Find("content/Text"), slot3:getConfig("name"))

	slot4 = slot3:GetProgress()
	slot5 = slot3:GetTargetNum()

	setText(slot2:Find("content/num"), "(" .. (slot4 < slot5 and setColorStr(slot4, "#dd374e") or slot4) .. "/" .. slot5 .. ")")

	slot6 = slot3:IsFinish()

	setActive(slot2:Find("status/unfinish"), not slot6)
	setActive(slot2:Find("status/finished"), slot6)

	slot7, slot8 = slot0.showVO:GetTraceParam()
	slot10 = slot2
	slot9 = slot2.Find(slot10, "content/location")
	slot10 = slot8 and slot8 == slot1 + 1

	setActive(slot9, slot10)

	if slot10 then
		slot0:UpdateLocation(slot9, slot0.showVO)
	end
end

slot0._SkipBtn = function(slot0, slot1)
	local slot2
	slot2 = pg.island_main_btns[slot1]

	if not getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot2.ability_id) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_taskjump_systemnoopen_tips"))

		return
	end

	if slot2.open_page ~= "" then
		slot0:Hide()
		slot0:emit(IslandMediator.OPEN_PAGE, slot2.open_page, slot2.page_param)
	end
end

slot0._SkipObj = function(slot0, slot1)
	local slot2
	slot2 = pg.island_world_objects[slot1].mapId

	if not getProxy(IslandProxy):GetIsland():GetAblityAgency():IsUnlockMap(slot2) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_taskjump_placenoopen_tips"))

		return
	end

	slot0:Hide(false)
	slot0:emit(IslandBaseMediator.SWITCH_MAP, slot2, pg.island_map[slot2].born_object)
end

slot0.UpdateTargetBtnItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8, slot5_1
	slot3 = slot0_1.showTargets[slot1 + 1]
	slot4 = slot2:Find("btn")

	removeOnButton(slot4)
	setActive(slot4, false)

	if slot3 then
		local slot6_1, slot7_1
		slot5 = pg.island_task_target[slot3.id]
		slot6_1 = tonumber(slot5.tips)
		slot7_1 = tonumber(slot5.jump_ui)

		if not slot3:IsFinish() then
			if slot7_1 then
				setActive(slot4, true)
				onButton(slot0_1, slot4, function ()
					slot0_1:_SkipBtn(slot7_1)
				end, SFX_PANEL)
			elseif slot6_1 then
				slot8 = pg.island_world_objects[slot6_1].mapId

				if IslandMainBtnTipHelper.IsUnlock("map") and slot0_1.curMapId ~= slot8 then
					setActive(slot4, true)
					onButton(slot0_1, slot4, function ()
						slot0_1:_SkipObj(slot6_1)
					end, SFX_PANEL)
				end
			end
		end

		return
	end

	setActive(slot4, false)

	slot5_1 = tonumber(slot0_1.showVO:getConfig("complete_data"))

	if slot5_1 and slot5_1 ~= 0 then
		slot6 = pg.island_world_objects[slot5_1].mapId

		if IslandMainBtnTipHelper.IsUnlock("map") and slot0_1.curMapId ~= slot6 then
			setActive(slot4, true)
			onButton(slot0_1, slot4, function ()
				slot0_1:_SkipObj(slot5_1)
			end, SFX_PANEL)
		end
	end
end

slot0.Flush = function(slot0)
	local slot2, slot8
	if not slot0.selectedType then
		slot0.selectedType = IslandTaskType.SHOW_ALL
	end

	slot1 = getProxy(IslandProxy):GetIsland()
	slot0.curMapId = slot1:GetMapId()
	slot0.taskAgency = slot1:GetTaskAgency()
	slot0.trackTaskId = slot0.taskAgency:GetTraceId()
	slot2 = slot0.taskAgency:GetShowTasks()
	slot0.showTaskDict = {}

	for slot6, slot7 in pairs(slot2) do
		slot8 = slot7:GetShowType()

		if slot8 then
			if not slot0.showTaskDict[slot8] then
				slot0.showTaskDict[slot8] = {}
			end

			table.insert(slot0.showTaskDict[slot8], slot7)
		end
	end

	slot0.showTypeList = {
		slot0.selectedType
	}

	if slot0.selectedType == IslandTaskType.SHOW_ALL then
		slot0.showTypeList = slot0:GetShowTypeList()
	end

	table.sort(slot0.showTypeList)
	slot0.typeUIList:align(#slot0.showTypeList)
	slot0:PingFirstTask()
end

slot0.FlushTypeUIList = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.typeUIList

	slot1_1:align(#slot0_1.showTypeList)

	slot1_1 = {}
	slot2 = slot0_1.typeUIList

	slot2:eachActive(function (slot0, slot1_2)
		slot1_2:GetComponent(typeof(CanvasGroup)).alpha = 0

		table.insert(slot1_1, function (slot0_3)
			local slot1
			slot1 = slot1_2
			slot1 = slot1:GetComponent(typeof(Animation))

			slot1:Play()

			slot1 = slot1_2
			slot1:GetComponent(typeof(CanvasGroup)).alpha = 1
			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_3()
			end, 0.06, nil)
		end)
	end)
	seriesAsync(slot1_1)
end

slot0.PingFirstTask = function(slot0_1)
	local slot1
	slot1 = underscore.detect(slot0_1.showTypeList, function (slot0)
		return slot0_1.showTaskDict[slot0] and #slot0_1.showTaskDict[slot0] > 0
	end)

	if slot1 then
		triggerToggle(slot0_1.typeUIList.container:Find(slot1 .. "/list"):GetChild(0), true)
	else
		slot0_1.selectedTaskId = nil

		slot0_1:FlushDetail()
	end
end

slot0.FlushDetail = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot0_1.trackTaskId = slot0_1.taskAgency:GetTraceId()

	setActive(slot0_1.detailTF, slot0_1.selectedTaskId)
	setActive(slot0_1.emptyTF, not slot0_1.selectedTaskId)

	slot0_1.showVO = slot0_1.taskAgency:GetTask(slot0_1.selectedTaskId)

	if slot0_1.selectedTaskId and slot0_1.showVO then
		local slot5_1, slot6_1
		slot0_1.detailAnim:Play()

		slot1 = slot0_1.showVO:GetShowType()
		slot2 = IslandTaskType.ShowTypeFields[slot1]

		LoadImageSpriteAtlasAsync("ui/island3dtaskui_atlas", "title_bg_" .. slot2, slot0_1.titleBg)
		LoadImageSpriteAtlasAsync("ui/island3dtaskui_atlas", "title_icon_" .. slot2, slot0_1.typeIcon)
		setText(slot0_1.nameTF, slot0_1.showVO:GetName())

		slot3 = slot1 == IslandTaskType.SHOW_ACTIVITY and slot0_1.showVO.endTime ~= 0

		setActive(slot0_1.timeTF, slot3)

		if slot3 then
			setText(slot0_1.timeTF:Find("Text"), slot0_1.showVO:GetRemainTimeStr())
		end

		slot0_1.richtext.text = slot0_1.showVO:GetDesc()

		slot0_1.richtext:RemoveAllListeners()
		slot0_1.richtext:AddListener(function (slot0, slot1)
			local slot2, slot3, slot4
			if slot0 == "dropDesHandle" then
				slot2, slot3 = string.match(slot1, "{(%d+),(%d+)}")
				slot4 = Drop.New({
					count = 0,
					type = tonumber(slot2),
					id = tonumber(slot3)
				})

				slot0_1:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot4
				})
			end
		end)

		slot0_1.showTargets = slot0_1.showVO:GetTargetList()
		slot4 = not slot0_1.showVO:IsSubmitImmediately() and slot0_1.showVO:IsFinish()

		slot0_1.targetUIList:align(#slot0_1.showTargets)
		setActive(slot0_1.finishedTargetTF, slot4)

		if slot4 then
			setText(slot0_1.finishedTargetTextTF, slot0_1.showVO:GetFinishedDesc())
			slot0_1:UpdateLocation(slot0_1.finishedTargetLocTF, slot0_1.showVO)
		end

		slot0_1.targetBtnUIList:align(#slot0_1.showTargets + (slot4 and 1 or 0))

		slot0_1.showAwards = slot0_1.showVO:GetAwards()

		slot0_1.awardUIList:align(#slot0_1.showAwards)

		slot5_1 = slot0_1.showVO:GetType() == IslandTaskType.MAIN

		if slot5_1 then
			slot6_1 = IslandTaskTrackCard.TYPES.MAIN

			if not slot6_1 then
				slot6_1 = IslandTaskTrackCard.TYPES.OTHER
			end
		end

		setActive(slot0_1.traceBtn, not slot5_1 and slot0_1.showVO.id ~= slot0_1.trackTaskId)
		onButton(slot0_1, slot0_1.traceBtn, function ()
			slot0_1:emit(IslandMediator.ON_SET_TRACE_ID, slot0_1.showVO.id, slot6_1)
		end, SFX_PANEL)
		setActive(slot0_1.tracedBtn, slot5_1 or slot0_1.showVO.id == slot0_1.trackTaskId)
		onButton(slot0_1, slot0_1.tracedBtn, function ()
			if slot5_1 then
				return
			end

			slot0_1:emit(IslandMediator.ON_SET_TRACE_ID, 0, slot6_1)
		end, SFX_PANEL)
	end
end

slot0.OnShow = function(slot0, slot1, slot2)
	local slot6
	slot0.isOpen = true
	slot0.toggleList = slot0:GetShowTypeList()

	table.insert(slot0.toggleList, 1, IslandTaskType.SHOW_ALL)
	slot0.toggleUIList:align(#slot0.toggleList)
	slot0:Flush()

	slot3 = false

	if slot1 then
		slot6 = slot1

		if slot0.toggleUIList.container:Find(slot6) then
			triggerToggle(slot0.toggleUIList.container:Find(slot1), true)

			slot3 = true
		end
	end

	if getProxy(IslandProxy):GetIsland():GetTaskAgency():GetTask(slot2 or 0) then
		if not slot3 then
			triggerToggle(slot0.toggleUIList.container:GetChild(0), true)
		end

		triggerToggle(slot0.typeUIList.container:Find(IslandTaskType.Type2ShowType[pg.island_task[slot2].type] .. "/list/" .. slot2), true)
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.GetShowTypeList = function(slot0)
	local slot2, slot1_1
	slot1_1 = getProxy(IslandProxy)
	slot1_1 = slot1_1:GetIsland()
	slot1_1 = slot1_1:GetAblityAgency()
	slot2 = underscore.select(underscore.keys(IslandTaskType.ShowTypeUnlockId), function (slot0)
		return slot1_1:HasAbility(IslandTaskType.ShowTypeUnlockId[slot0])
	end)

	table.sort(slot2)

	return slot2
end

slot0.OnHide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0.OnDestroy = function(slot0)
	slot0.richtext:RemoveAllListeners()
	slot0:OnHide()
end

return slot0
