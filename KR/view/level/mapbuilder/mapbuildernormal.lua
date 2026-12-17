local slot0_0
slot0_0 = class("MapBuilderNormal", import(".MapBuilderPermanent"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPENORMAL
end

slot0_0.getUIName = function(slot0)
	return "levels"
end

slot0_0.Load = function(slot0)
	if slot0._state ~= slot0_0.STATES.NONE then
		return
	end

	slot0._state = slot0_0.STATES.LOADING

	slot0:setAutoLoaderRegister(true)
	pg.UIMgr.GetInstance():LoadingOn()
	slot0:Loaded(slot0.float:Find("levels").gameObject)
	slot0:Init()
end

slot0_0.Destroy = function(slot0)
	if slot0._state == slot0_0.STATES.DESTROY then
		return
	end

	if slot0._state == slot0_0.STATES.LOADING then
		pg.UIMgr.GetInstance():LoadingOff()
	end

	slot0._state = slot0_0.STATES.DESTROY

	if not slot0:GetLoaded() then
		return
	end

	slot0:Hide()
	slot0:OnDestroy()
	pg.DelegateInfo.Dispose(slot0)

	slot0._go = nil

	slot0:disposeEvent()
	slot0:cleanManagedTween()
	slot0:setAutoLoaderRegister(false)
end

slot0_0.OnInit = function(slot0)
	slot0.chapterTpl = slot0._tf:Find("level_tpl")

	setActive(slot0.chapterTpl, false)

	slot0.storyTpl = slot0._tf:Find("story_tpl")

	setActive(slot0.storyTpl, false)

	slot0.itemHolder = slot0._tf:Find("items")
	slot0.storyHolder = slot0._tf:Find("stories")
	slot0.chapterTFsById = {}
	slot0.chaptersInBackAnimating = {}
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), true)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), true)
	setActive(slot0.sceneParent.topChapter:Find("type_chapter"), true)
end

slot0_0.OnHide = function(slot0)
	local slot4
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), false)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), false)

	slot4 = "type_chapter"

	setActive(slot0.sceneParent.topChapter:Find(slot4), false)
	table.clear(slot0.chaptersInBackAnimating)

	for slot4, slot5 in pairs(slot0.chapterTFsById) do
		LeanTween.cancel(rtf(findTF(slot5, "main/info/bk")))
	end

	slot0_0.super.OnHide(slot0)
end

slot0_0.UpdateView = function(slot0)
	setText(slot0.sceneParent.chapterName, string.split(slot0.contextData.map:getConfig("name"), "||")[1])
	slot0._loader:GetImageSprite("chapterno", "chapter" .. slot0.contextData.map:getMapTitleNumber(), slot0.sceneParent.chapterNoTitle, true)
	slot0_0.super.UpdateView(slot0)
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

slot0_0.UpdateMapItems = function(slot0_1)
	local slot1, slot2, slot5, slot9, slot11, slot12, slot3_1, slot4_1
	slot0_0.super.UpdateMapItems(slot0_1)

	slot1 = slot0_1.data
	slot2 = slot1:GetChapterInProgress()

	if slot2 and isa(slot2, ChapterStoryGroup) then
		setActive(slot0_1.itemHolder, false)
		setActive(slot0_1.storyHolder, true)
		slot0_1:UpdateStoryGroup()

		return
	end

	setActive(slot0_1.itemHolder, true)
	setActive(slot0_1.storyHolder, false)
	slot0_1:UpdateBonusPtIconPath()

	slot3_1 = getProxy(ChapterProxy)
	slot4_1 = {}

	for slot8, slot9 in pairs(slot1:getChapters()) do
		if (slot9:isUnlock() or slot9:activeAlways()) and (not slot9:ifNeedHide() or slot3_1:GetJustClearChapters(slot9.id)) then
			table.insert(slot4_1, slot9)
		end
	end

	table.clear(slot0_1.chapterTFsById)

	slot9 = function(slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot4_1[slot1 + 1]

		slot0_1:UpdateMapItem(slot2, slot3)

		slot2.name = "Chapter_" .. slot3.id
		slot0_1.chapterTFsById[slot3.id] = slot2
	end

	UIItemList.StaticAlign(slot0_1.itemHolder, slot0_1.chapterTpl, #slot4_1, slot9)

	slot5 = {}

	for slot9, slot10 in pairs(slot4_1) do
		local slot15_1
		slot11 = slot10:getConfigTable()
		slot5[slot11.pos_x] = slot5[slot11.pos_x] or {}
		slot12 = slot5[slot11.pos_x]
		slot12[slot11.pos_y] = slot12[slot11.pos_y] or {}
		slot15_1 = slot12[slot11.pos_y]

		table.insert(slot15_1, slot10)
	end

	for slot9, slot10 in pairs(slot5) do
		for slot14, slot15_1 in pairs(slot10) do
			local slot16_1
			slot16_1 = {}

			seriesAsync({
				function (slot0_2)
					local slot8, slot1_2
					slot1_2 = 0

					for slot5, slot6_2 in pairs(slot15_1) do
						if slot6_2:ifNeedHide() and slot3_1:GetJustClearChapters(slot6_2.id) and slot0_1.chapterTFsById[slot6_2.id] then
							local slot7_2
							slot1_2 = slot1_2 + 1
							slot7_2 = slot0_1.chapterTFsById[slot6_2.id]

							setActive(slot7_2, true)

							slot8 = slot0_1

							slot8:PlayChapterItemAnimationBackward(slot7_2, slot6_2, function ()
								slot1_2 = slot1_2 - 1

								setActive(slot7_2, false)
								slot3_1:RecordJustClearChapters(slot6_2.id, nil)

								if slot1_2 <= 0 then
									slot0_2()
								end
							end)

							slot16_1[slot6_2.id] = true
						elseif slot0_1.chapterTFsById[slot6_2.id] then
							setActive(slot0_1.chapterTFsById[slot6_2.id], false)
						end
					end

					if slot1_2 <= 0 then
						slot0_2()
					end
				end,
				function (slot0_2)
					local slot7, slot1_2
					slot1_2 = 0

					for slot5, slot6 in pairs(slot15_1) do
						if not slot16_1[slot6.id] then
							slot1_2 = slot1_2 + 1

							setActive(slot0_1.chapterTFsById[slot6.id], true)

							slot7 = slot0_1

							slot7:PlayChapterItemAnimation(slot0_1.chapterTFsById[slot6.id], slot6, function ()
								slot1_2 = slot1_2 - 1

								if slot1_2 <= 0 then
									slot0_2()
								end
							end)
						end
					end
				end
			})
		end
	end
end

slot0_0.UpdateMapItem = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot24, slot25, slot26, slot23_1, slot29_1, slot27_1_1
	slot3 = slot2:getConfigTable()

	setLocalPosition(slot1_1, {
		x = 1920 * slot3.pos_x,
		y = 1080 * slot3.pos_y
	})

	slot4 = findTF(slot1_1, "main")

	setActive(slot4, true)

	slot6 = findTF(slot4, "info/bk/fordark")

	setActive(findTF(slot4, "circle/fordark"), slot3.icon_outline == 1)
	setActive(slot6, slot3.icon_outline == 1)

	slot7 = findTF(slot4, "circle/clear_flag")
	slot8 = findTF(slot4, "circle/progress")
	slot9 = findTF(slot4, "circle/progress_text")
	slot10 = findTF(slot4, "circle/stars")
	slot11 = string.split(slot3.name, "|")

	setText(findTF(slot4, "info/bk/title_form/title_index"), slot3.chapter_name .. "  ")
	setText(findTF(slot4, "info/bk/title_form/title"), slot11[1])
	setText(findTF(slot4, "info/bk/title_form/title_en"), slot11[2] or "")
	setFillAmount(slot8, slot2.progress / 100)
	setText(slot9, string.format("%d%%", slot2.progress))
	setActive(slot10, slot2:existAchieve())

	if slot2:existAchieve() then
		for slot15, slot16 in ipairs(slot2.achieves) do
			setActive(slot10:Find("star" .. slot15 .. "/light"), ChapterConst.IsAchieved(slot16))
		end
	end

	slot12 = not slot2.active and slot2:isClear()

	setActive(slot7, slot12)
	setActive(slot9, not slot12)
	slot0_1:DeleteTween("fighting" .. slot2.id)

	slot13 = findTF(slot4, "circle/fighting")

	setText(findTF(slot13, "Text"), i18n("tag_level_fighting"))

	slot14 = findTF(slot4, "circle/oni")

	setText(findTF(slot14, "Text"), i18n("tag_level_oni"))

	slot15 = findTF(slot4, "circle/narrative")

	setText(findTF(slot15, "Text"), i18n("tag_level_narrative"))

	slot16 = findTF(slot4, "circle/auto")

	setText(findTF(slot16, "Text"), i18n("tag_level_autoing"))
	setActive(slot13, false)
	setActive(slot14, false)
	setActive(slot15, false)
	setActive(slot16, false)

	slot17, slot18 = nil

	if slot2:getConfig("chapter_tag") == 1 then
		slot17 = slot15
	end

	if slot2.active then
		slot17 = slot2:existOni() and slot14 or slot13
	end

	slot19 = getProxy(ChapterProxy):GetAutoChapterId()

	if slot19 and slot19 == slot2.id then
		slot17 = slot16
		slot20, slot21 = getProxy(ChapterAutoProxy):GetCntInfo()

		setText(findTF(slot16, "Text"), slot20 < slot21 and i18n("tag_level_autoing") or i18n("tag_level_auto_finish"))
	end

	if slot17 then
		setActive(slot17, true)

		slot18 = GetOrAddComponent(slot17, "CanvasGroup")
		slot18.alpha = 1

		slot0_1:RecordTween("fighting" .. slot2.id, LeanTween.alphaCanvas(slot18, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	slot20 = findTF(slot4, "triesLimit")

	setActive(slot20, false)

	if slot2:isTriesLimit() then
		slot22 = slot2:getConfig("count")

		setText(slot20:Find("label"), i18n("levelScene_chapter_count_tip"))
		setText(slot20:Find("Text"), setColorStr(slot22 - slot2:getTodayDefeatCount() .. "/" .. slot22, slot22 <= slot2:getTodayDefeatCount() and COLOR_RED or COLOR_GREEN))
		setActive(slot20:Find("TipRect"), getProxy(ChapterProxy):IsActivitySPChapterActive(pg.expedition_data_by_map[slot2:getConfig("map")].on_activity) and SettingsProxy.IsShowActivityMapSPTip())
	end

	slot22 = slot2:GetDailyBonusQuota()
	slot23_1 = findTF(slot4, "mark")
	slot24 = slot23_1:Find("bonus")
	slot25 = slot24:Find("icon")
	slot26 = findTF(slot24, "icon/Image")

	setActive(slot24, slot22)

	slot29_1 = slot22

	setActive(slot23_1, slot29_1)

	if slot25 then
		setActive(slot25, slot22 and slot0_1.bonusPtIconPath)
	end

	if slot22 then
		local slot27_1
		slot27_1 = slot23_1:GetComponent(typeof(CanvasGroup))

		slot0_1._loader:GetImageSprite("ui/levelmainscene_atlas", slot2:GetDailyBonusIconName(), slot24)

		if slot25 and slot0_1.bonusPtIconPath then
			if slot26 then
				GetImageSpriteFromAtlasAsync(slot0_1.bonusPtIconPath, "", slot26, true)
			else
				GetImageSpriteFromAtlasAsync(slot0_1.bonusPtIconPath, "", slot25, true)
			end
		end

		LeanTween.cancel(go(slot23_1), true)

		slot29_1 = slot23_1.anchoredPosition.y
		slot27_1.alpha = 0

		LeanTween.value(go(slot23_1), 0, 1, 0.2):setOnUpdate(System.Action_float(function (slot0)
			local slot1
			slot27_1.alpha = slot0
			slot1 = slot23_1.anchoredPosition
			slot1.y = slot29_1 * slot0
			slot23_1.anchoredPosition = slot1
		end)):setOnComplete(System.Action(function ()
			local slot0
			slot27_1.alpha = 1
			slot0 = slot23_1.anchoredPosition
			slot0.y = slot29_1
			slot23_1.anchoredPosition = slot0
		end)):setEase(LeanTweenType.easeOutSine):setDelay(0.7)
	end

	slot27_1_1 = slot2.id

	onButton(slot0_1, slot4, function ()
		local slot0
		if slot0_1.chaptersInBackAnimating[slot27_1_1] then
			return
		end

		slot0 = slot1_1.localPosition

		slot0_1:TryOpenChapterInfo(slot27_1_1, Vector3(slot0.x - 10, slot0.y + 150))
	end, SFX_UI_WEIGHANCHOR_SELECT)
end

slot0_0.PlayChapterItemAnimation = function(slot0, slot1, slot2_1, slot3_1)
	local slot5, slot6, slot7, slot8, slot4_1
	slot4_1 = findTF(slot1, "main")
	slot5 = slot4_1:Find("info")
	slot6 = findTF(slot4_1, "circle")
	slot7 = findTF(slot4_1, "info/bk")

	LeanTween.cancel(go(slot6))

	slot6.localScale = Vector3.zero
	slot8 = LeanTween.scale(slot6, Vector3.one, 0.3)

	slot0:RecordTween(slot8:setDelay(0.3).uniqueId)
	LeanTween.cancel(go(slot7))
	setAnchoredPosition(slot7, {
		x = -1 * slot5.rect.width
	})
	shiftPanel(slot7, 0, nil, 0.4, 0.4, true, true, nil, function ()
		if slot2_1:isTriesLimit() then
			setActive(findTF(slot4_1, "triesLimit"), true)
		end

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.PlayChapterItemAnimationBackward = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5, slot6, slot7
	slot4 = findTF(slot1, "main")
	slot5 = slot4:Find("info")
	slot6 = findTF(slot4, "circle")
	slot7 = findTF(slot4, "info/bk")

	LeanTween.cancel(go(slot6))

	slot6.localScale = Vector3.one

	slot0_1:RecordTween(LeanTween.scale(go(slot6), Vector3.zero, 0.3):setDelay(0.3).uniqueId)

	slot0_1.chaptersInBackAnimating[slot2_1.id] = true

	LeanTween.cancel(go(slot7))
	setAnchoredPosition(slot7, {
		x = 0
	})
	shiftPanel(slot7, -1 * slot5.rect.width, nil, 0.4, 0.4, true, true, nil, function ()
		slot0_1.chaptersInBackAnimating[slot2_1.id] = nil

		if slot3_1 then
			slot3_1()
		end
	end)

	if slot2_1:isTriesLimit() then
		setActive(findTF(slot4, "triesLimit"), false)
	end
end

slot0_0.UpdateChapterTF = function(slot0, slot1)
	local slot2
	slot2 = slot0.chapterTFsById[slot1]

	if slot2 then
		slot3 = getProxy(ChapterProxy):getChapterById(slot1)

		slot0:UpdateMapItem(slot2, slot3)
		slot0:PlayChapterItemAnimation(slot2, slot3)
	end
end

slot0_0.TryOpenChapter = function(slot0, slot1)
	local slot2
	slot2 = slot0.chapterTFsById[slot1]

	if slot2 then
		triggerButton(slot2:Find("main"))
	end
end

slot0_0.UpdateStoryGroup = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.data
	slot1 = slot1:GetChapterInProgress()
	slot2_1 = slot1:GetChapterStories()

	UIItemList.StaticAlign(slot0_1.storyHolder, slot0_1.storyTpl, #slot2_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot2_1[slot1 + 1]

		slot0_1:UpdateMapStory(slot2, slot3)

		slot2.name = "Chapter_" .. slot3:GetName()
	end)
end

slot0_0.UpdateMapStory = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6_1
	slot3 = slot2:GetPosition()

	setAnchoredPosition(slot1, {
		x = slot0_1.mapWidth * slot3[1],
		y = slot0_1.mapHeight * slot3[2]
	})
	setText(slot1:Find("Name"), slot2:GetName())

	slot4, slot5 = slot2:GetIcon()

	slot0_1._loader:GetImageSprite(slot4, slot5, slot1:Find("Icon"), true)

	slot6_1 = slot2:GetStoryName()

	onButton(slot0_1, slot1, function ()
		pg.NewStoryMgr.GetInstance():Play(slot6_1, function ()
			slot0_1.sceneParent:RefreshMapBG()
			slot0_1:UpdateMapItems()
		end)
	end, SFX_PANEL)
	setActive(slot1, not pg.NewStoryMgr.GetInstance():IsPlayed(slot6_1))
end

slot0_0.HideFloat = function(slot0)
	setActive(slot0.itemHolder, false)
	setActive(slot0.storyHolder, false)
end

slot0_0.ShowFloat = function(slot0)
	setActive(slot0.itemHolder, true)
	setActive(slot0.storyHolder, true)
end

return slot0_0
