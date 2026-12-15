local slot0_0
slot0_0 = class("MapBuilderSPSeries", import(".MapBuilder"))
slot0_0.DISPLAY = {
	STORY = 2,
	BATTLE = 1
}
slot0_0.DIFFICULITY = {
	EASY = 1,
	HARD = 2
}

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESPSERIES
end

slot0_0.getUIName = function(slot0)
	return "LevelSelectSPSeriesUI"
end

slot0_0.OnLoaded = function(slot0)
	setParent(slot0._tf, slot0._parentTf)
	slot0._tf:SetSiblingIndex(4)
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.battleLayer = slot0_1._tf:Find("Battle")
	slot0_1.storyLayer = slot0_1._tf:Find("Story")
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1.itemHolder = slot0_1._tf:Find("Battle/Nodes")
	slot0_1.chapterTpl = slot0_1.itemHolder:Find("LevelTpl")
	slot0_1.storyHolder = slot0_1._tf:Find("Story/Nodes")
	slot0_1.storyNodeTpl = slot0_1.storyHolder:Find("tpl")

	setActive(slot0_1.storyNodeTpl, false)

	slot0_1.progressText = slot0_1._tf:Find("Story/Desc/Text")
	slot0_1.storyAward = slot0_1._tf:Find("Story/Award")
	slot0_1.activeItems = {}
	slot0_1.displayChapterIDs = {}
	slot0_1.chapterTFsById = {}
	slot0_1.storyNodeTFsById = {}

	slot0_1:bind(LevelUIConst.SWITCH_SPCHAPTER_DIFFICULTY, function (slot0, slot1)
		slot0_1:SwitchChapter(slot1)
	end)
	onButton(slot0_1, slot0_1.battleLayer:Find("Story/Switch"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.storyLayer:Find("Battle/Switch"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.BATTLE)
	end, SFX_PANEL)
	setText(slot0_1.storyLayer:Find("Desc/Desc"), i18n("series_enemy_storyreward"))
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), true)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), true)
	setActive(slot0.sceneParent.topChapter:Find("type_chapter"), true)

	slot0.needFocusStory = true
end

slot0_0.UpdateButtons = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot0_0.super.UpdateButtons(slot0)

	slot1, slot2 = slot0.contextData.map:isActivity()
	slot3 = slot0.contextData.map:isRemaster()
	slot4 = slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0.sceneParent.actExchangeShopBtn, not ActivityConst.HIDE_PT_PANELS and slot4 and not slot3 and slot2 and slot0.sceneParent:IsActShopActive())

	slot5 = slot0.contextData.map and getProxy(ActivityProxy):getActivityById(slot0.contextData.map:getConfig("on_activity"))
	slot5 = slot5 or nil

	slot0.sceneParent:updatePtActivity(slot5 and slot5:GetConfigClientPTActivity() or nil)
	setActive(slot0.sceneParent.ptTotal, not ActivityConst.HIDE_PT_PANELS and not slot3 and slot2 and slot0.sceneParent.ptActivity and not slot0.sceneParent.ptActivity:isEnd() and slot4)
end

slot0_0.OnHide = function(slot0)
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), false)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), false)
	setActive(slot0.sceneParent.topChapter:Find("type_chapter"), false)
	setActive(slot0.sceneParent.ptTotal, false)
	setActive(slot0.sceneParent.actExchangeShopBtn, false)
	slot0_0.super.OnHide(slot0)
end

slot0_0.UpdateMapVO = function(slot0_1, slot1)
	local slot7, slot10, slot2_1
	slot0_0.super.UpdateMapVO(slot0_1, slot1)

	slot0_1.activity = getProxy(ActivityProxy):getActivityById(slot1:getConfig("on_activity"))
	slot2_1 = getProxy(PlayerProxy):getRawData().id
	slot0_1.chapterGroups = _.map(slot1:getConfig("chapterGroups"), function (slot0)
		local slot2
		slot2 = PlayerPrefs.GetInt("spchapter_selected_" .. slot2_1 .. "_" .. slot0[1], slot0_0.DIFFICULITY.EASY)

		return {
			list = slot0,
			index = slot2
		}
	end)
	slot0_1.chapterGroupDict = {}

	_.each(slot0_1.chapterGroups, function (slot0_2)
		_.each(slot0_2.list, function (slot0)
			slot0_1.chapterGroupDict[slot0] = slot0_2
		end)
	end)

	slot0_1.displayChapterIDs = _.map(slot0_1.chapterGroups, function (slot0)
		return slot0.list[slot0.index]
	end)
	slot0_1.storyNodesDict = {}
	slot7 = "config_client"

	for slot7, slot8 in ipairs(slot0_1.activity:getConfig(slot7).storys) do
		slot0_1.storyNodesDict[slot8] = BossRushStoryNode.New({
			id = slot8
		})
		slot10 = slot0_1.storyNodesDict[slot8]:getConfigTable()

		setLocalPosition(slot0_1.storyHolder:Find(tostring(slot8)) or cloneTplTo(slot0_1.storyNodeTpl, slot0_1.storyHolder, slot8), {
			x = 1920 * tonumber(slot10.pos_x),
			y = 1080 * tonumber(slot10.pos_y)
		})
	end
end

slot0_0.UpdateBonusPtIconPath = function(slot0)
	local slot1, slot2, slot4, slot5
	slot0.bonusPtIconPath = nil
	slot1 = slot0.data
	slot1 = slot1 or slot0.contextData.map

	if not slot1 then
		return
	end

	slot2 = slot1:getConfig("on_activity")

	if not slot2 or slot2 == 0 then
		return
	end

	slot4 = getProxy(ActivityProxy):getActivityById(slot2)

	if not slot4 or slot4:isEnd() then
		return
	end

	slot5 = slot4:GetConfigClientPTActivity()

	if not slot5 then
		return
	end

	slot0.bonusPtIconPath = slot5:GetPTDrop():getIcon()
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	if slot1 == slot0.contextData.displayMode then
		return
	end

	slot0.contextData.displayMode = slot1

	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot3
	slot1 = string.split(slot0.contextData.map:getConfig("name"), "||")

	if slot0.contextData.displayMode == slot0_0.DISPLAY.STORY then
		setText(slot0.sceneParent.chapterName, string.split(slot1[1], "·")[1] .. i18n("levelscene_title_story"))
	else
		setText(slot0.sceneParent.chapterName, slot1[1])
	end

	slot0.sceneParent.loader:GetSpriteQuiet("chapterno", "chapter" .. slot0.contextData.map:getMapTitleNumber(), slot0.sceneParent.chapterNoTitle, true)

	slot0.contextData.displayMode = slot0.contextData.displayMode or slot0_0.DISPLAY.BATTLE

	slot0_0.super.UpdateView(slot0)

	slot3 = slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0._tf:Find("Battle"), slot3)
	setActive(slot0._tf:Find("Story"), not slot3)
	setActive(slot0.battleLayer:Find("Story/BattleTip"), false)
	setActive(slot0.storyLayer:Find("Battle/BattleTip"), getProxy(ChapterProxy):IsActivitySPChapterActive(slot0.contextData.map:getConfig("on_activity")) and SettingsProxy.IsShowActivityMapSPTip())
	slot0:UpdateStoryTask()

	if slot3 then
		slot0:UpdateBonusPtIconPath()
		slot0:UpdateBattle()
		slot0.sceneParent:SwitchMapBG(slot0.contextData.map)
		slot0.sceneParent:PlayBGM()
	else
		slot0:UpdateStory()
		slot0:SwitchStoryMapAndBGM()
	end

	slot0:TrySubmitTask()
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1, slot3_1
	slot1 = getProxy(ChapterProxy)
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0_1.displayChapterIDs) do
		table.insert(slot3_1, slot1:getChapterById(slot8))
	end

	table.clear(slot0_1.chapterTFsById)
	UIItemList.StaticAlign(slot0_1.itemHolder, slot0_1.chapterTpl, #slot3_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot3_1[slot1 + 1]

		slot0_1:UpdateMapItem(slot2, slot3)

		slot2.name = "Chapter_" .. slot3.id
		slot0_1.chapterTFsById[slot3.id] = slot2
	end)
end

slot0_0.HideFloat = function(slot0)
	slot0_0.super.HideFloat(slot0)
	setActive(slot0.itemHolder, false)
end

slot0_0.ShowFloat = function(slot0)
	slot0_0.super.ShowFloat(slot0)
	setActive(slot0.itemHolder, true)
end

slot0_0.UpdateMapItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot29, slot31, slot32, slot33, slot7_1, slot30_1, slot36_1, slot34_1_1
	slot3 = slot2:getConfigTable()

	setLocalPosition(slot1, {
		x = 1920 * slot3.pos_x,
		y = 1080 * slot3.pos_y
	})

	slot4 = findTF(slot1, "main")

	setActive(slot4, true)

	slot6 = findTF(slot4, "info/bk/fordark")

	setActive(findTF(slot4, "circle/fordark"), slot3.icon_outline == 1)
	setActive(slot6, slot3.icon_outline == 1)

	slot7_1 = slot0_1.chapterGroupDict[slot2.id]

	assert(slot7_1)

	slot8 = {
		"Lock",
		"Normal",
		"Hard"
	}
	slot9 = 1

	if slot2:isUnlock() then
		slot9 = 2

		if #slot7_1.list > 1 then
			slot9 = table.indexof(slot7_1.list, slot2.id) + 1
		elseif slot2:IsSpChapter() or slot2:IsEXChapter() then
			slot9 = 3
		elseif slot0_1.contextData.map:isHardMap() then
			slot9 = 3
		end
	end

	slot10 = findTF(slot4, "circle/bk")

	for slot14, slot15 in ipairs(slot8) do
		setActive(slot10:Find(slot15), slot14 == slot9)
	end

	slot11 = findTF(slot4, "circle/clear_flag")
	slot12 = findTF(slot4, "circle/lock")
	slot13 = findTF(slot4, "circle/progress")
	slot14 = findTF(slot4, "circle/progress_text")
	slot15 = findTF(slot4, "circle/stars")
	slot16 = string.split(slot3.name, "|")

	setText(findTF(slot4, "info/bk/title_form/title_index"), slot3.chapter_name .. "  ")
	setText(findTF(slot4, "info/bk/title_form/title"), slot16[1])
	setText(findTF(slot4, "info/bk/title_form/title_en"), slot16[2] or "")
	setFillAmount(slot13, slot2.progress / 100)
	setText(slot14, string.format("%d%%", slot2.progress))
	setActive(slot15, slot2:existAchieve())

	if slot2:existAchieve() then
		for slot20, slot21 in ipairs(slot2.achieves) do
			slot23 = slot15:GetChild(slot20 - 1):Find("light")

			setActive(slot23, ChapterConst.IsAchieved(slot21))

			for slot27, slot28 in ipairs(slot8) do
				if slot28 ~= "Lock" then
					setActive(slot23:Find(slot28), slot27 == slot9)
				end
			end
		end
	end

	slot17 = findTF(slot4, "info/bk/BG")

	for slot21, slot22 in ipairs(slot8) do
		setActive(slot17:Find(slot22), slot21 == slot9)
	end

	setActive(findTF(slot4, "HardEffect"), slot9 == 3)

	slot18 = not slot2.active and slot2:isClear()
	slot19 = not slot2.active and not slot2:isUnlock()

	setActive(slot11, slot18)
	setActive(slot12, slot19)
	setActive(slot14, not slot18 and not slot19)
	slot0_1:DeleteTween("fighting" .. slot2.id)

	slot20 = findTF(slot4, "circle/fighting")

	setText(findTF(slot20, "Text"), i18n("tag_level_fighting"))

	slot21 = findTF(slot4, "circle/oni")

	setText(findTF(slot21, "Text"), i18n("tag_level_oni"))

	slot22 = findTF(slot4, "circle/narrative")

	setText(findTF(slot22, "Text"), i18n("tag_level_narrative"))

	slot23 = findTF(slot4, "circle/auto")

	setText(findTF(slot23, "Text"), i18n("tag_level_autoing"))
	setActive(slot20, false)
	setActive(slot21, false)
	setActive(slot22, false)
	setActive(slot23, false)

	slot24, slot25 = nil

	if slot2:getConfig("chapter_tag") == 1 then
		slot24 = slot22
	end

	if slot2.active then
		slot24 = slot2:existOni() and slot21 or slot20
	end

	slot26 = getProxy(ChapterProxy):GetAutoChapterId()

	warning(slot26 and slot26 == slot2.id)

	if slot26 and slot26 == slot2.id then
		slot24 = slot23
		slot27, slot28 = getProxy(ChapterAutoProxy):GetCntInfo()

		setText(findTF(slot23, "Text"), slot27 < slot28 and i18n("tag_level_autoing") or i18n("tag_level_auto_finish"))
	end

	if slot24 then
		setActive(slot24, true)

		slot25 = GetOrAddComponent(slot24, "CanvasGroup")
		slot25.alpha = 1

		slot0_1:RecordTween("fighting" .. slot2.id, LeanTween.alphaCanvas(slot25, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	slot27 = findTF(slot4, "triesLimit")
	slot28 = slot2:isTriesLimit()

	setActive(slot27, slot28)

	if slot28 then
		slot29 = slot2:getConfig("count")

		setText(slot27:Find("label"), i18n("levelScene_chapter_count_tip"))
		setText(slot27:Find("Text"), setColorStr(slot29 - slot2:getTodayDefeatCount() .. "/" .. slot29, slot29 <= slot2:getTodayDefeatCount() and COLOR_RED or COLOR_GREEN))
		setActive(slot27:Find("TipRect"), getProxy(ChapterProxy):IsActivitySPChapterActive(pg.expedition_data_by_map[slot2:getConfig("map")].on_activity) and SettingsProxy.IsShowActivityMapSPTip())
	end

	slot29 = slot2:GetDailyBonusQuota()
	slot30_1 = findTF(slot4, "mark")
	slot31 = slot30_1:Find("bonus")
	slot32 = slot31:Find("icon")
	slot33 = findTF(slot31, "icon/Image")

	setActive(slot31, slot29)

	slot36_1 = slot29

	setActive(slot30_1, slot36_1)

	if slot32 then
		setActive(slot32, slot29 and slot0_1.bonusPtIconPath)
	end

	if slot29 then
		local slot34_1
		slot34_1 = slot30_1:GetComponent(typeof(CanvasGroup))

		slot0_1.sceneParent.loader:GetSprite("ui/levelmainscene_atlas", slot2:GetDailyBonusIconName(), slot31)

		if slot32 and slot0_1.bonusPtIconPath then
			if slot33 then
				GetImageSpriteFromAtlasAsync(slot0_1.bonusPtIconPath, "", slot33, true)
			else
				GetImageSpriteFromAtlasAsync(slot0_1.bonusPtIconPath, "", slot32, true)
			end
		end

		LeanTween.cancel(go(slot30_1), true)

		slot36_1 = slot30_1.anchoredPosition.y
		slot34_1.alpha = 0

		LeanTween.value(go(slot30_1), 0, 1, 0.2):setOnUpdate(System.Action_float(function (slot0)
			local slot1
			slot34_1.alpha = slot0
			slot1 = slot30_1.anchoredPosition
			slot1.y = slot36_1 * slot0
			slot30_1.anchoredPosition = slot1
		end)):setOnComplete(System.Action(function ()
			local slot0
			slot34_1.alpha = 1
			slot0 = slot30_1.anchoredPosition
			slot0.y = slot36_1
			slot30_1.anchoredPosition = slot0
		end)):setEase(LeanTweenType.easeOutSine):setDelay(0.7)
	end

	slot34_1_1 = slot2.id

	onButton(slot0_1, slot4, function ()
		slot0_1:TryOpenChapterInfo(slot34_1_1, nil, slot7_1.list)
	end, SFX_UI_WEIGHANCHOR_SELECT)
	slot0_1:PlayerLevelTplAnimation(slot1, {
		status = slot8[slot9],
		chapterVO = slot2
	})
end

slot0_0.PlayerLevelTplAnimation = function(slot0, slot1, slot2)
end

slot0_0.SwitchChapter = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.chapterGroupDict[slot1]

	if not slot2 then
		return
	end

	slot3 = slot2.list[slot2.index]

	if slot3 == slot1 then
		return
	end

	slot4 = table.indexof(slot2.list, slot1)
	slot2.index = slot4

	PlayerPrefs.SetInt("spchapter_selected_" .. getProxy(PlayerProxy):getRawData().id .. "_" .. slot2.list[1], slot4)

	slot0.chapterTFsById[slot3] = nil
	slot0.chapterTFsById[slot1] = slot0.chapterTFsById[slot3]

	slot0:UpdateChapterTF(slot1)
end

slot0_0.UpdateChapterTF = function(slot0, slot1)
	local slot3
	if not slot0.chapterGroupDict[slot1] then
		return
	end

	slot3 = slot0.chapterTFsById[slot1]

	if slot3 then
		slot0:UpdateMapItem(slot3, getProxy(ChapterProxy):getChapterById(slot1))
	end
end

slot0_0.UpdateStory = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot7, slot10
	slot1 = {}
	slot2 = pg.NewStoryMgr.GetInstance()
	slot3 = 0
	slot4 = 0

	for slot8, slot9_1 in pairs(slot0_1.storyNodesDict) do
		local slot12_1
		slot10 = slot0_1.storyHolder:Find(tostring(slot9_1.id))

		setActive(slot10, slot9_1:IsActive(slot0_1.activity, slot0_1.sceneParent.ptActivity))
		setText(slot10:Find("main/char/bg/Text"), slot9_1:GetName())

		slot12_1 = slot9_1:IsReaded()

		setActive(slot10:Find("main/char"), not slot12_1)
		setActive(slot10:Find("main/talk"), slot12_1)
		onButton(slot0_1, slot10, function ()
			if slot12_1 then
				return
			end

			slot0_1:PlayStory(slot9_1:GetStory(), function ()
				slot0_1:UpdateView()
			end)
		end)

		slot3 = slot3 + (slot12_1 and 1 or 0)
		slot4 = slot4 + 1
	end

	setText(slot0_1.progressText, slot3 .. "/" .. slot4)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot6_1
		slot6_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])

		updateDrop(slot0_1.storyAward:GetChild(0), slot6_1)

		slot7 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("get"), slot7 == 1)
		setActive(slot0_1.storyAward:Find("got"), slot7 == 2)
		onButton(slot0_1, slot0_1.storyAward, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot6_1)
		end)
	end
end

slot0_0.SwitchStoryMapAndBGM = function(slot0)
	local slot1, slot2, slot3, slot4, slot9
	slot1 = slot0.data:getConfig("default_background")
	slot2 = slot0.data:getConfig("default_bgm")
	slot3 = nil
	slot4 = underscore.keys(slot0.storyNodesDict)

	table.sort(slot4)

	for slot8 = 1, #slot4 do
		slot9 = slot0.storyNodesDict[slot4[slot8]]

		if slot9:IsReaded() then
			slot1 = defaultValue(slot9:GetCleanBG(), slot1)
			slot2 = defaultValue(slot9:GetCleanBGM(), slot2)
			slot3 = defaultValue(slot9:GetCleanAnimator(), slot3)
		else
			break
		end
	end

	slot0.sceneParent:SwitchBG({
		{
			bgPrefix = "bg",
			BG = slot1,
			Animator = slot3
		}
	})
	pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)
end

slot0_0.TrySubmitTask = function(slot0)
	if underscore.all(underscore.values(slot0.storyNodesDict), function (slot0)
		return slot0:IsReaded()
	end) and slot0.storyTask and slot0.storyTask:getTaskStatus() == 1 then
		slot0:emit(LevelMediator2.ON_SUBMIT_TASK, slot0.storyTask.id)

		return
	end
end

slot0_0.TryOpenChapter = function(slot0, slot1)
	local slot2
	slot2 = slot0.chapterTFsById[slot1]

	if slot2 then
		triggerButton(slot2:Find("main"))
	end
end

slot0_0.PlayStory = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	if not slot1_1 then
		return existCall(slot2_1)
	end

	slot4_1 = pg.NewStoryMgr.GetInstance()
	slot5_1 = slot4_1:IsPlayed(slot1_1)

	seriesAsync({
		function (slot0)
			local slot1
			if slot5_1 and not slot3_1 then
				return slot0()
			end

			slot1 = tonumber(slot1_1)

			if slot1 and slot1 > 0 then
				slot0_1:emit(LevelMediator2.ON_PERFORM_COMBAT, slot1, nil, slot5_1)
			else
				slot4_1:Play(slot1_1, slot0, slot3_1)
			end
		end,
		function (slot0, ...)
			existCall(slot2_1, ...)
		end
	})
end

slot0_0.UpdateStoryTask = function(slot0)
	local slot1, slot2
	slot1 = slot0.activity:getConfig("config_client").task_id
	slot2 = getProxy(TaskProxy):getTaskVO(slot1)

	if not slot2 then
		errorMsg("Missing Activity Task ID : " .. slot1)
	end

	print(slot1)

	slot0.storyTask = slot2 or Task.New({
		id = slot1
	})
end

slot0_0.OnSubmitTaskDone = function(slot0)
	slot0:UpdateView()
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
