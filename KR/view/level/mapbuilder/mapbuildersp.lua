local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("MapBuilderSP", import(".MapBuilder"))
slot1_0 = import("Mgr/Pool/PoolPlural")
slot0_0.DISPLAY = {
	STORY = 2,
	BATTLE = 1
}
slot0_0.DIFFICULITY = {
	EASY = 1,
	HARD = 2
}

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESP
end

slot0_0.getUIName = function(slot0)
	return "LevelSelectSPUI"
end

slot0_0.OnLoaded = function(slot0)
	setParent(slot0._tf, slot0._parentTf)
	slot0._tf:SetSiblingIndex(4)
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_1.battleLayer = slot0_1._tf:Find("Battle")
	slot0_1.storyLayer = slot0_1._tf:Find("Story")
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1.itemHolder = slot0_1._tf:Find("Battle/Nodes")
	slot0_1.chapterTpl = slot0_1.itemHolder:Find("LevelTpl")
	slot0_1.storyHolder = slot0_1._tf:Find("Story/Nodes")
	slot0_1.storyContainer = slot0_1.storyHolder:Find("Viewport/Content")
	slot0_1.nodes = {}
	slot0_1.progressText = slot0_1._tf:Find("Story/Desc/Text")
	slot0_1.storyAward = slot0_1._tf:Find("Story/Award")
	slot0_1.storyNodeTpl = slot0_1._tf:Find("Story/NodeTemplate")
	slot0_1.oneLineTpl = slot0_1._tf:Find("Story/OneLine")
	slot0_1.branchHeadTpl = slot0_1._tf:Find("Story/BranchHead")
	slot0_1.branchCenterTpl = slot0_1._tf:Find("Story/BranchCenter")
	slot0_1.branchUpTpl = slot0_1._tf:Find("Story/BranchUp")
	slot0_1.branchDownTpl = slot0_1._tf:Find("Story/BranchDown")
	slot0_1.unionTailTpl = slot0_1._tf:Find("Story/UnionTail")
	slot0_1.unionCenterTpl = slot0_1._tf:Find("Story/UnionCenter")
	slot0_1.unionUpTpl = slot0_1._tf:Find("Story/UnionUp")
	slot0_1.unionDownTpl = slot0_1._tf:Find("Story/UnionDown")
	slot1 = slot0_1._tf
	slot0_1.unreleasedNodeTpl = slot1:Find("Story/UnreleasedNode")

	setActive(slot0_1.storyNodeTpl, false)
	setActive(slot0_1.oneLineTpl, false)
	setActive(slot0_1.branchHeadTpl, false)
	setActive(slot0_1.branchCenterTpl, false)
	setActive(slot0_1.branchUpTpl, false)
	setActive(slot0_1.branchDownTpl, false)
	setActive(slot0_1.unionTailTpl, false)
	setActive(slot0_1.unionCenterTpl, false)
	setActive(slot0_1.unionUpTpl, false)
	setActive(slot0_1.unionDownTpl, false)
	setActive(slot0_1.unreleasedNodeTpl, false)

	slot0_1.pools = {
		[slot0_1.storyNodeTpl] = slot1_0.New(go(slot0_1.storyNodeTpl), 0),
		[slot0_1.oneLineTpl] = slot1_0.New(go(slot0_1.oneLineTpl), 0),
		[slot0_1.branchHeadTpl] = slot1_0.New(go(slot0_1.branchHeadTpl), 0),
		[slot0_1.branchCenterTpl] = slot1_0.New(go(slot0_1.branchCenterTpl), 0),
		[slot0_1.branchUpTpl] = slot1_0.New(go(slot0_1.branchUpTpl), 0),
		[slot0_1.branchDownTpl] = slot1_0.New(go(slot0_1.branchDownTpl), 0),
		[slot0_1.unionTailTpl] = slot1_0.New(go(slot0_1.unionTailTpl), 0),
		[slot0_1.unionCenterTpl] = slot1_0.New(go(slot0_1.unionCenterTpl), 0),
		[slot0_1.unionUpTpl] = slot1_0.New(go(slot0_1.unionUpTpl), 0),
		[slot0_1.unionDownTpl] = slot1_0.New(go(slot0_1.unionDownTpl), 0)
	}
	slot0_1.nodeTplWidth = slot0_1.storyNodeTpl.rect.width
	slot0_1.oneLineWidth = slot0_1.oneLineTpl.rect.width
	slot0_1.oneLineHeight = slot0_1.oneLineTpl.rect.height
	slot0_1.branchHeadWidth = slot0_1.branchHeadTpl.rect.width
	slot0_1.branchUpWidth = slot0_1.branchUpTpl.rect.width
	slot0_1.branchUpHeight = slot0_1.branchUpTpl.rect.height
	slot0_1.UnionTailWidth = slot0_1.unionTailTpl.rect.width
	slot0_1.activeItems = {}
	slot0_1.displayChapterIDs = {}
	slot0_1.chapterTFsById = {}
	slot0_1.storyNodeTFsById = {}

	slot0_1:bind(LevelUIConst.SWITCH_SPCHAPTER_DIFFICULTY, function (slot0, slot1)
		slot0_1:SwitchChapter(slot1)
	end)
	onButton(slot0_1, slot0_1.battleLayer:Find("Mask/Story/Switch"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)

		slot0_1.needFocusStory = true

		slot0_1:Move2UnlockStory()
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
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot0_0.super.UpdateButtons(slot0)

	slot1, slot2 = slot0.contextData.map:isActivity()
	slot3 = slot0.contextData.map:isRemaster()

	if slot3 then
		slot0.sceneParent:updateRemasterInfo()
	end

	slot4 = slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0.sceneParent.actExchangeShopBtn, not ActivityConst.HIDE_PT_PANELS and slot4 and not slot3 and slot2 and slot0.sceneParent:IsActShopActive())

	slot5 = slot0.contextData.map and getProxy(ActivityProxy):getActivityById(slot0.contextData.map:getConfig("on_activity"))
	slot5 = slot5 or nil
	slot6 = nil

	if slot5 and not slot5:isEnd() then
		slot6 = slot5:GetConfigClientPTActivity()
	end

	slot0.sceneParent:updatePtActivity(slot6)
	setActive(slot0.sceneParent.rightChapter:Find("event_btns/tickets"), slot3)
	slot0.sceneParent:updateRemasterTicket()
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
	local slot2_1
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

	slot0_1:BuildStoryTree()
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

slot0_0.BuildStoryTree = function(slot0_1)
	local slot3, slot1_1, slot2_1, slot4_1, slot5_1
	slot1_1 = slot0_1.data
	slot0_1.spStoryIDs = slot1_1:getConfig("story_id")
	slot0_1.spStoryNodeDict = {}
	slot0_1.spStoryNodes = {}
	slot0_1.spStoryUnreleasedNode = nil
	slot1_1 = {}

	_.each(slot0_1.spStoryIDs, function (slot0)
		local slot1, slot2, slot3
		slot1 = ActivitySpStoryNode.New({
			configId = slot0
		})

		if slot1:GetType() ~= ActivitySpStoryNode.NODE_TYPE.UNRELEASED then
			slot0_1.spStoryNodeDict[slot0] = slot1
			slot2 = slot0_1.spStoryNodeDict[slot0]
			slot3 = slot1_1[slot2:GetPreEvent()]
			slot3 = slot3 or {}

			table.insert(slot3, slot0)

			slot1_1[slot2:GetPreEvent()] = slot3
		else
			slot0_1.spStoryUnreleasedNode = slot1
		end
	end)

	slot2_1 = 0

	slot3 = function()
		local slot0_2
		if not slot1_1[slot2_1] then
			return
		end

		tailList = slot1_1[slot2_1]
		slot0_2 = nil

		_.each(tailList, function (slot0)
			table.insert(slot0_1.spStoryNodes, slot0_1.spStoryNodeDict[slot0])

			if slot1_1[slot0] then
				slot0_2 = true
				slot2_1 = slot0
			end
		end)

		return slot0_2
	end

	while slot3() do
	end

	slot4_1 = {}
	slot5_1 = nil

	_.each(slot0_1.spStoryNodes, function (slot0_2)
		local slot1
		slot1 = slot0_2:GetPreNodes()

		if #slot1 == 0 then
			slot5_1 = slot0_2

			return
		end

		_.each(slot1, function (slot0)
			slot4_1[slot0] = slot4_1[slot0] or {}

			table.insert(slot4_1[slot0], slot0_2)
		end)
	end)

	slot0_1.storyTree = {
		root = slot5_1,
		childDict = slot4_1
	}
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	if slot1 == slot0.contextData.displayMode then
		return
	end

	slot0.contextData.displayMode = slot1

	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot4, slot6, slot7, slot8, slot9, slot10, slot11
	slot1 = slot0.contextData.map
	slot2 = string.split(slot1:getConfig("name"), "||")

	if slot0.contextData.displayMode == slot0_0.DISPLAY.STORY then
		setText(slot0.sceneParent.chapterName, string.split(slot2[1], "·")[1] .. i18n("levelscene_title_story"))
	else
		setText(slot0.sceneParent.chapterName, slot2[1])
	end

	slot0.sceneParent.loader:GetSpriteQuiet("chapterno", "chapter" .. slot1:getMapTitleNumber(), slot0.sceneParent.chapterNoTitle, true)

	slot0.contextData.displayMode = slot0.contextData.displayMode or slot0_0.DISPLAY.BATTLE

	slot0_0.super.UpdateView(slot0)

	slot4 = slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0._tf:Find("Battle"), slot4)
	setActive(slot0._tf:Find("Story"), not slot4)
	setActive(slot0.battleLayer:Find("Mask/Story/BattleTip"), false)
	setActive(slot0.storyLayer:Find("Battle/BattleTip"), getProxy(ChapterProxy):IsActivitySPChapterActive(slot1:getConfig("on_activity")) and SettingsProxy.IsShowActivityMapSPTip())

	slot6 = slot0.battleLayer:Find("Mask"):GetComponent(typeof(RectMask2D))

	if type(slot0.spStoryIDs) ~= "table" or #slot0.spStoryIDs == 0 then
		slot7 = slot1:isRemaster()

		if slot7 then
			setActive(slot0.battleLayer:Find("Mask"), false)

			slot8, slot9 = slot1:isActivity()
			slot10 = slot1:isSkirmish()
			slot11 = slot1:isEscort()

			setActive(slot0.sceneParent.remasterBtn, OPEN_REMASTER and (slot7 or not slot8 and not slot11 and not slot10))
		else
			slot6.enabled = true
		end
	end

	slot0:UpdateStoryTask()

	if slot4 then
		slot0:UpdateBonusPtIconPath()
		slot0:UpdateBattle()
		slot0.sceneParent:SwitchMapBG(slot0.contextData.map)
		slot0.sceneParent:PlayBGM()
	else
		slot0:UpdateStoryNodeStatus()
		slot0:UpdateStory()
		slot0:Move2UnlockStory()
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

slot0_0.RecyclePools = function(slot0)
	local slot5
	for slot4 = #slot0.activeItems, 1, -1 do
		slot5 = slot0.activeItems[slot4]
		slot6 = slot0.pools[slot5.template]

		if slot5.template == slot0.oneLineTpl then
			setSizeDelta(slot5.active, {
				x = slot0.oneLineWidth,
				y = slot0.oneLineHeight
			})
		end

		slot6:Enqueue(slot5.active)
	end

	table.clean(slot0.activeItems)

	slot0.storyNodeTFsById = {}
end

slot2_0 = 1
slot3_0 = 2
slot4_0 = 3

slot0_0.UpdateStoryNodeStatus = function(slot0)
	local slot1, slot2, slot3, slot5, slot10, slot11, slot12, slot14, slot15, slot16, slot4_1
	slot1 = 0
	slot2 = 0
	slot3 = pg.NewStoryMgr.GetInstance()
	slot4_1 = {}

	table.Foreach(slot0.spStoryIDs, function (slot0, slot1)
		slot4_1[slot1] = {}
	end)

	slot5 = slot0.spStoryNodes

	for slot9 = 1, #slot5 do
		local slot13_1
		slot10 = slot5[slot9]
		slot11 = slot10:GetConfigID()
		slot12 = slot10:GetPreEvent()
		slot13_1 = false
		slot13_1 = slot12 == 0 and true or slot4_1[slot12].status == slot4_0
		slot14 = slot2_0
		slot15 = slot10:GetStoryName()
		slot16 = false

		if slot15 and slot15 ~= "" then
			slot1 = slot1 + (slot3:IsPlayed(slot15) and 1 or 0)
			slot2 = slot2 + 1
		end

		if not slot16 and slot13_1 then
			local slot17_1
			slot17_1 = {}

			_.each(slot10:GetUnlockConditions(), function (slot0)
				local slot1, slot2, slot3, slot4, slot5
				slot1 = true

				if slot0[1] == ActivitySpStoryNode.CONDITION.TIME then
					slot1 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0[2]) <= pg.TimeMgr.GetInstance():GetServerTime()
				elseif slot0[1] == ActivitySpStoryNode.CONDITION.PASSCHAPTER then
					slot1 = _.all(slot0[2], function (slot0)
						return getProxy(ChapterProxy):getChapterById(slot0, true):isClear()
					end)
				elseif slot0[1] == ActivitySpStoryNode.CONDITION.PT then
					slot2 = slot0[2][1]
					slot3 = slot0[2][2]
					slot4 = slot0[2][3]
					slot5 = 0

					if slot2 == DROP_TYPE_RESOURCE then
						slot5 = getProxy(PlayerProxy):getRawData():getResource(slot0[2])
					elseif slot2 == DROP_TYPE_ITEM then
						slot5 = getProxy(BagProxy):getItemCountById(slot3)
					end

					slot1 = slot4 <= slot5
				end

				table.insert(slot17_1, slot1)

				slot2 = slot13_1
				slot13_1 = slot2 and slot1
			end)

			slot4_1[slot11].conditionFinishedList = slot17_1
		end

		if slot16 then
			slot14 = slot4_0
		elseif slot13_1 then
			slot14 = slot3_0
		end

		slot4_1[slot11].status = slot14
	end

	slot0.storyNodeStatus = slot4_1
	slot0.storyReadMax = slot2
	slot0.storyReadCount = slot1
end

slot0_0.UpdateStory = function(slot0_1)
	local slot2, slot16, slot17, slot18, slot20, slot21, slot22, slot23, slot25, slot26, slot27, slot28, slot29, slot1_1, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1
	slot0_1:RecyclePools()

	slot1_1 = {
		"162443",
		"ffffff",
		"ffcb5a"
	}
	slot2 = slot0_1.data:getConfig("story_inactive_color")

	if slot2 and #slot2 > 0 then
		slot1_1[1] = slot2
	end

	slot3_1 = 0
	slot5_1 = 150
	slot6_1 = {
		{
			node = slot0_1.storyTree.root,
			nodePos = Vector2.New(150, 0)
		}
	}
	slot7_1 = slot0_1.nodeTplWidth
	slot8_1 = slot0_1.oneLineWidth
	slot9_1 = slot0_1.branchHeadWidth
	slot10_1 = slot0_1.branchUpWidth
	slot11_1 = slot0_1.branchUpHeight
	slot12_1 = slot0_1.UnionTailWidth
	slot13_1 = 75
	slot14_1 = 82
	slot15_1 = 32

	slot16 = function()
		local slot5, slot6, slot7, slot0_2, slot2_2, slot4_2
		slot0_2 = table.remove(slot6_1, 1)
		slot2_2 = slot0_2.node:GetConfigID();

		(function ()
			local slot0
			slot0 = slot0_1:DequeItem(slot0_1.storyNodeTpl)
			slot0.name = slot2_2

			setAnchoredPosition(slot0, slot0_2.nodePos)

			slot0_1.storyNodeTFsById[slot2_2] = {
				nodeTF = tf(slot0)
			}
		end)()

		slot4_2 = slot0_1.storyTree.childDict[slot2_2]
		slot4_2 = slot4_2 or {}

		if #slot4_2 == 0 then
			slot3_1 = slot0_2.nodePos.x + slot7_1 + slot5_1
		elseif #slot4_2 == 1 then
			local slot8_2
			slot5 = slot4_2[1]
			slot6 = slot5:GetConfigID()
			slot7 = slot0_1
			slot7 = slot7:DequeItem(slot0_1.oneLineTpl)
			slot7.name = string.format("Line%s_%s", slot2_2, slot6)

			setAnchoredPosition(slot7, slot0_2.nodePos + Vector2.New(slot7_1 + slot15_1, 0))

			nextPos = tf(slot7).anchoredPosition + Vector2.New(slot8_1 + slot13_1, 0)
			slot8_2 = slot0_1.storyNodeStatus[slot6].status

			eachChild(slot7, function (slot0)
				setImageColor(slot0, Color.NewHex(slot1_1[slot8_2]))
			end)
			table.insert(slot6_1, {
				node = slot5,
				nodePos = nextPos
			})
		elseif #slot4_2 > 1 then
			local slot5_2, slot6_2, slot7_2, slot8_2_1, slot9_2
			slot5_2 = {}
			slot6_2 = nil

			table.Ipairs(slot4_2, function (slot0, slot1)
				local slot4, slot2_3, slot3_3
				slot2_3 = 0
				slot3_3 = slot1

				slot4 = function()
					local slot0, slot1
					slot2_3 = slot2_3 + 1
					slot0 = slot0_1.storyTree.childDict[slot3_3:GetConfigID()]

					if not slot0 then
						return false
					end

					assert(#slot0 <= 1)

					slot1 = slot0[1]

					if slot1 and #slot1:GetPreNodes() == 1 then
						slot3_3 = slot1

						return true
					else
						slot6_2 = slot1
					end
				end

				while slot4() do
				end

				slot5_2[slot0] = slot2_3
			end)

			slot7_2 = _.max(slot5_2)
			slot8_2_1 = slot7_2 * (slot7_1 + slot13_1 + slot15_1) + (slot7_2 - 1) * slot8_1
			slot9_2 = slot0_2.nodePos + Vector2.New(slot7_1 + slot15_1, 0);

			(function ()
				local slot0, slot2, slot1_3
				slot0 = slot0_1
				slot0 = slot0:DequeItem(slot0_1.branchHeadTpl)

				setAnchoredPosition(slot0, slot9_2)

				slot9_2 = slot9_2 + Vector2.New(slot9_1, 0)
				slot2 = slot4_2[1]
				slot1_3 = slot0_1.storyNodeStatus[slot2:GetConfigID()].status

				eachChild(slot0, function (slot0)
					setImageColor(slot0, Color.NewHex(slot1_1[slot1_3]))
				end)
			end)()
			table.Ipairs(slot4_2, function (slot0_3, slot1)
				local slot6, slot8, slot9, slot10, slot12, slot2_3, slot3_3, slot4_3, slot7_3
				slot2_3 = slot8_1

				if slot5_2[slot0_3] < slot7_2 then
					slot3_3 = slot5_2[slot0_3]
					slot2_3 = (slot8_2_1 - slot3_3 * (slot7_1 + slot13_1 + slot15_1)) / (slot3_3 + 1)
				end

				slot3_3 = slot1:GetConfigID()
				slot4_3 = slot9_2;

				(function ()
					local slot0, slot1_4
					slot0 = nil

					if slot0_3 == 1 then
						slot0 = slot0_1:DequeItem(slot0_1.branchUpTpl)

						setAnchoredPosition(slot0, slot4_3)

						slot4_3 = slot4_3 + Vector2.New(slot10_1, slot11_1)

						if slot5_2[slot0_3] < slot7_2 then
							setSizeDelta(slot0, {
								x = slot10_1 + slot2_3,
								y = slot11_1
							})

							slot1_4 = tf(slot0):Find("Line_1").sizeDelta
							slot1_4.x = slot1_4.x + slot2_3

							setSizeDelta(tf(slot0):Find("Line_1"), slot1_4)

							slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
						end
					elseif (slot0_3 == 3 or slot0_3 == 2 and #slot4_2 == 2) and slot0_1.storyTree.childDict[slot4_2[1]:GetConfigID()] then
						slot0 = slot0_1:DequeItem(slot0_1.branchDownTpl)

						setAnchoredPosition(slot0, slot4_3)

						slot4_3 = slot4_3 + Vector2.New(slot10_1, -slot11_1)

						if slot5_2[slot0_3] < slot7_2 then
							setSizeDelta(slot0, {
								x = slot10_1 + slot2_3,
								y = slot11_1
							})

							slot1_4 = tf(slot0):Find("Line_1").sizeDelta
							slot1_4.x = slot1_4.x + slot2_3

							setSizeDelta(tf(slot0):Find("Line_1"), slot1_4)

							slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
						end
					else
						slot0 = slot0_1:DequeItem(slot0_1.branchCenterTpl)

						setAnchoredPosition(slot0, slot4_3)

						slot4_3 = slot4_3 + Vector2.New(slot10_1, 0)

						if slot5_2[slot0_3] < slot7_2 then
							slot1_4 = tf(slot0).sizeDelta
							slot1_4.x = slot1_4.x + slot2_3

							setSizeDelta(slot0, slot1_4)

							slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
						end
					end

					slot0.name = string.format("Branch%s_%s", slot2_2, slot3_3)
					slot1_4 = slot0_1.storyNodeStatus[slot3_3].status

					eachChild(slot0, function (slot0)
						setImageColor(slot0, Color.NewHex(slot1_1[slot1_4]))
					end)
				end)()

				slot4_3 = slot4_3 + Vector2.New(slot13_1, 0)
				slot6 = slot0_1:DequeItem(slot0_1.storyNodeTpl)
				slot6.name = slot3_3

				setAnchoredPosition(slot6, slot4_3)

				slot0_1.storyNodeTFsById[slot3_3] = {
					nodeTF = tf(slot6)
				}
				slot4_3 = slot4_3 + Vector2.New(slot7_1 + slot15_1, 0)
				slot7_3 = slot1

				if slot0_1.storyTree.childDict[slot3_3] then
					local slot8_3
					slot8_3 = slot0_1.storyTree.childDict[slot3_3][1]

					slot9 = function()
						local slot0, slot2, slot3, slot4, slot1_4
						if not slot8_3 or slot8_3 == slot6_2 then
							return
						end

						slot0 = slot0_1:DequeItem(slot0_1.oneLineTpl)
						slot3 = slot7_3
						slot0.name = string.format("Line%s_%s", slot3:GetConfigID(), slot8_3:GetConfigID())

						setAnchoredPosition(slot0, slot4_3)

						slot4_3 = slot4_3 + Vector2.New(slot2_3 + slot13_1, 0)

						setSizeDelta(slot0, {
							x = slot2_3,
							y = slot0_1.oneLineHeight
						})

						slot1_4 = slot0_1.storyNodeStatus[slot8_3:GetConfigID()].status

						eachChild(slot0, function (slot0)
							setImageColor(slot0, Color.NewHex(slot1_1[slot1_4]))
						end)

						slot2 = slot0_1:DequeItem(slot0_1.storyNodeTpl)
						slot2.name = slot8_3:GetConfigID()

						setAnchoredPosition(slot2, slot4_3)

						slot4 = slot8_3:GetConfigID()
						slot0_1.storyNodeTFsById[slot4] = {
							nodeTF = tf(slot2)
						}
						slot4_3 = slot4_3 + Vector2.New(slot7_1 + slot15_1, 0)
						slot3 = slot0_1.storyTree.childDict[slot8_3:GetConfigID()]

						if not slot3 then
							return false
						end

						slot7_3 = slot8_3
						slot8_3 = slot3[1]

						return true
					end

					while slot9() do
					end
				end

				if slot6_2 then
					local slot9_3
					slot8 = nil

					if slot0_3 == 1 then
						slot8 = slot0_1:DequeItem(slot0_1.unionUpTpl)

						setAnchoredPosition(slot8, slot4_3)

						if slot5_2[slot0_3] < slot7_2 then
							setSizeDelta(slot8, {
								x = slot10_1 + slot2_3,
								y = slot11_1
							})

							slot9_3 = tf(slot8):Find("Line_1").sizeDelta
							slot9_3.x = slot9_3.x + slot2_3

							setSizeDelta(tf(slot8):Find("Line_1"), slot9_3)

							slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
						end
					elseif slot0_3 == 3 or slot0_3 == 2 and #slot4_2 == 2 then
						slot8 = slot0_1:DequeItem(slot0_1.unionDownTpl)

						setAnchoredPosition(slot8, slot4_3)

						if slot5_2[slot0_3] < slot7_2 then
							setSizeDelta(slot8, {
								x = slot10_1 + slot2_3,
								y = slot11_1
							})

							slot9_3 = tf(slot8):Find("Line_1").sizeDelta
							slot9_3.x = slot9_3.x + slot2_3

							setSizeDelta(tf(slot8):Find("Line_1"), slot9_3)

							slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
						end
					else
						slot8 = slot0_1:DequeItem(slot0_1.unionCenterTpl)

						setAnchoredPosition(slot8, slot4_3)

						if slot5_2[slot0_3] < slot7_2 then
							slot9_3 = tf(slot8).sizeDelta
							slot9_3.x = slot9_3.x + slot2_3

							setSizeDelta(slot8, slot9_3)

							slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
						end
					end

					slot12 = slot6_2
					slot8.name = string.format("Union%s_%s", slot7_3:GetConfigID(), slot12:GetConfigID())
					slot10 = slot6_2
					slot9_3 = slot0_1.storyNodeStatus[slot10:GetConfigID()].status

					eachChild(slot8, function (slot0)
						setImageColor(slot0, Color.NewHex(slot1_1[slot9_3]))
					end)
				end
			end)

			slot9_2 = slot9_2 + Vector2.New(slot8_2_1 + slot10_1, 0)

			if slot6_2 then
				(function ()
					local slot0, slot2, slot1_3
					slot9_2 = slot9_2 + Vector2.New(slot10_1, 0)
					slot0 = slot0_1
					slot0 = slot0:DequeItem(slot0_1.unionTailTpl)

					setAnchoredPosition(slot0, slot9_2)

					slot9_2 = slot9_2 + Vector2.New(slot12_1 + slot14_1, 0)
					slot2 = slot6_2
					slot1_3 = slot0_1.storyNodeStatus[slot2:GetConfigID()].status

					eachChild(slot0, function (slot0)
						setImageColor(slot0, Color.NewHex(slot1_1[slot1_3]))
					end)
				end)()
				table.insert(slot6_1, {
					node = slot6_2,
					nodePos = slot9_2
				})
			else
				slot3_1 = slot9_2.x + slot5_1
			end
		end

		return next(slot6_1)
	end

	while slot16() do
	end

	setSizeDelta(slot0_1.storyContainer, {
		x = slot3_1
	})

	if slot0_1.spStoryUnreleasedNode then
		local slot17_1
		slot17_1 = cloneTplTo(slot0_1.unreleasedNodeTpl, slot0_1.storyContainer)

		setAnchoredPosition(slot17_1, {
			y = 0,
			x = slot3_1
		})

		slot20 = slot0_1.spStoryUnreleasedNode

		setText(slot17_1:Find("text"), slot20:GetDisplayName())

		slot18 = ResourceMgr.Inst
		slot21 = slot0_1.spStoryUnreleasedNode

		slot18:getAssetAsync("ui/" .. slot21:GetCleanAnimator(), "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			local slot1
			slot1 = Instantiate(slot0)
			tf(slot1).localPosition = Vector3.New(-525, 0, 380)

			setParent(slot1, slot17_1)
		end), true, true)
	end

	slot17 = slot0_1.spStoryNodes

	for slot21_1 = 1, #slot17 do
		local slot22_1, slot24_1
		slot22_1 = slot17[slot21_1]
		slot23 = slot22_1:GetConfigID()
		slot24_1 = slot0_1.storyNodeStatus[slot23].status
		slot25 = slot0_1.storyNodeTFsById[slot23].nodeTF
		slot26 = slot25:Find("info/bk/title_form/title")

		if slot24_1 == slot2_0 then
			slot27 = slot22_1:GetUnlockDesc()
			slot28 = ""

			if type(slot27) == "table" then
				slot29 = slot0_1.storyNodeStatus[slot23].conditionFinishedList or {}
				slot28 = slot27[1] or ""

				for slot33, slot34 in ipairs(slot27) do
					if not slot29[slot33] then
						slot28 = slot34 or ""

						break
					end
				end
			else
				slot28 = slot27 or ""
			end

			setScrollText(slot26, HXSet.hxLan(slot28))
			setTextAlpha(slot26, 0.5)
		else
			setScrollText(slot26, HXSet.hxLan(slot22_1:GetDisplayName()))
			setTextAlpha(slot26, 1)
		end

		slot27 = slot22_1:GetType()

		setActive(slot25:Find("circle/lock"), slot24_1 == slot2_0)

		if slot24_1 == slot2_0 then
			setActive(slot25:Find("circle/Story"), false)
			setActive(slot25:Find("circle/Battle"), false)
			setActive(slot25:Find("circle/Option"), false)
			setText(slot25:Find(""))
		elseif slot27 == ActivitySpStoryNode.NODE_TYPE.STORY then
			setActive(slot25:Find("circle/Option"), false)
			setActive(slot25:Find("circle/Story"), true)
			setActive(slot25:Find("circle/Battle"), false)
			setActive(slot25:Find("circle/Story/Done"), slot24_1 == slot4_0)
		elseif slot27 == ActivitySpStoryNode.NODE_TYPE.OPTION_BRANCH then
			setActive(slot25:Find("circle/Option"), true)
			setActive(slot25:Find("circle/Story"), false)
			setActive(slot25:Find("circle/Battle"), false)
			setActive(slot25:Find("circle/Option/Done"), slot24_1 == slot4_0)
		elseif slot27 == ActivitySpStoryNode.NODE_TYPE.BATTLE then
			setActive(slot25:Find("circle/Story"), false)
			setActive(slot25:Find("circle/Option"), false)
			setActive(slot25:Find("circle/Battle"), slot27 == ActivitySpStoryNode.NODE_TYPE.BATTLE)
			setActive(slot25:Find("circle/Battle/Done"), slot24_1 == slot4_0)
		end

		setActive(slot25:Find("circle/progress"), slot24_1 == slot4_0)

		slot29 = slot22_1:IsRecrew()

		if slot29 == nil then
			setActive(slot25:Find("recrew"), false)
		else
			setActive(slot25:Find("recrew"), true)
			setActive(slot25:Find("recrew/recrewed"), slot29)
			setActive(slot25:Find("recrew/not_recrew"), not slot29)
			setText(slot25:Find("recrew/recrewed/label"), i18n("story_recrewed"))
			setText(slot25:Find("recrew/not_recrew/label"), i18n("story_not_recrew"))
		end

		onButton(slot0_1, slot25, function ()
			local slot0, slot1
			if slot24_1 == slot2_0 then
				return
			end

			slot0 = slot22_1
			slot1 = slot0_1

			slot1:PlayStory(slot0:GetStoryName(), function ()
				slot0_1:UpdateView()

				slot0_1.needFocusStory = true

				slot0_1:Move2UnlockStory()
			end, true)
		end)
	end

	setText(slot0_1.progressText, slot0_1.storyReadCount .. "/" .. slot0_1.storyReadMax)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot21_1
		slot20 = slot0_1.storyTask:getConfig("award_display")
		slot21_1 = Drop.New({
			type = slot20[1][1],
			id = slot20[1][2],
			count = slot20[1][3]
		})

		updateDrop(slot0_1.storyAward:GetChild(0), slot21_1)

		slot22 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("get"), slot22 == 1)
		setActive(slot0_1.storyAward:Find("got"), slot22 == 2)
		onButton(slot0_1, slot0_1.storyAward, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot21_1)
		end)
	end
end

slot0_0.DequeItem = function(slot0, slot1)
	slot2 = slot0.pools[slot1]:Dequeue()

	table.insert(slot0.activeItems, {
		template = slot1,
		active = slot2
	})
	setActive(slot2, true)
	setParent(slot2, slot0.storyContainer)

	return slot2
end

slot0_0.Move2UnlockStory = function(slot0)
	local slot1, slot2, slot8
	if not slot0.needFocusStory then
		return
	end

	slot0.needFocusStory = nil
	slot1 = slot0.spStoryNodes
	slot2 = nil

	for slot6 = #slot1, 1, -1 do
		slot8 = slot1[slot6]:GetConfigID()

		if slot2_0 < slot0.storyNodeStatus[slot8].status then
			slot2 = slot8

			break
		end
	end

	setAnchoredPosition(slot0.storyContainer, {
		x = -math.clamp(slot0.storyNodeTFsById[slot2].nodeTF.anchoredPosition.x + slot0.storyNodeTpl.rect.width * 0.5 - slot0.storyContainer.parent.rect.width * 0.5, 0, math.max(0, slot0.storyContainer.rect.width - slot0.storyContainer.parent.rect.width))
	})
end

slot0_0.SwitchStoryMapAndBGM = function(slot0)
	local slot1, slot2, slot3, slot4, slot9
	slot1 = slot0.data:getConfig("default_background")
	slot2 = slot0.data:getConfig("default_bgm")
	slot3 = nil
	slot4 = slot0.spStoryNodes

	for slot8 = 1, #slot4 do
		slot9 = slot4[slot8]

		if slot0.storyNodeStatus[slot9:GetConfigID()].status == slot4_0 then
			slot2 = slot9:GetCleanBGM()
			slot1 = slot9:GetCleanBG()
			slot3 = slot9:GetCleanAnimator()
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
	local slot1, slot7
	slot1 = true

	for slot5, slot6 in ipairs(slot0.spStoryNodes) do
		slot7 = slot6:GetStoryName()

		if slot7 and slot7 ~= "" then
			slot1 = slot1 and pg.NewStoryMgr.GetInstance():IsPlayed(slot7)
		end

		if not slot1 then
			break
		end
	end

	if slot1 and slot0.storyTask and slot0.storyTask:getTaskStatus() == 1 then
		slot0:emit(LevelMediator2.ON_SUBMIT_TASK, slot0.storyTask.id)

		return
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
				slot4_1:PlayForAcivitySpStory(slot1_1, slot0, slot3_1)
			end
		end,
		function (slot0, ...)
			existCall(slot2_1, ...)
		end
	})
end

slot0_0.UpdateStoryTask = function(slot0)
	local slot1
	slot1 = slot0.activity
	slot1 = slot1 and slot0.activity:getConfig("config_client").task_id

	if not slot1 then
		return
	end

	slot0.storyTask = getProxy(TaskProxy):getTaskVO(slot1) or Task.New({
		submit_time = 1,
		id = slot1
	})
end

slot0_0.OnSubmitTaskDone = function(slot0)
	slot0:UpdateView()
end

slot0_0.OnDestroy = function(slot0)
	slot0:RecyclePools()

	for slot4, slot5 in pairs(slot0.pools) do
		slot5:Clear()
	end
end

return slot0_0
