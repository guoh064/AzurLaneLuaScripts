local slot0_0
slot0_0 = class("MapBuilderShinano", import(".MapBuilderPermanent"))

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.chapterTFsById = {}
	slot0.chaptersInBackAnimating = {}
end

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESHINANO
end

slot0_0.getUIName = function(slot0)
	return "Shinano_levels"
end

slot0_0.OnInit = function(slot0)
	slot0.tpl = slot0._tf:Find("level_tpl")

	setActive(slot0.tpl, false)

	slot0.itemHolder = slot0._tf:Find("items")
	slot1 = slot0._tf:Find("preloadResources")
	slot2 = slot1:Find("mengjing_rumeng")

	setAnchoredPosition(slot0._tf:Find("rumeng"), tf(slot2).anchoredPosition)
	setParent(slot2, slot0._tf:Find("rumeng"))
	setAnchoredPosition(slot2, Vector2.zero)
	slot0:InitTransformMapBtn(slot0._tf:Find("rumeng"), 1, slot1:Find("mengjing_rumeng_zhuangchang"))

	slot3 = slot1:Find("mengjing_huigui")

	setAnchoredPosition(slot0._tf:Find("huigui"), tf(slot3).anchoredPosition)
	setParent(slot3, slot0._tf:Find("huigui"))
	setAnchoredPosition(slot3, Vector2.zero)
	slot0:InitTransformMapBtn(slot0._tf:Find("huigui"), -1, slot1:Find("mengjing_huigui_zhuangchang"))
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), true)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), true)
	setActive(slot0.sceneParent.topChapter:Find("type_skirmish"), true)
end

slot0_0.OnHide = function(slot0)
	local slot4
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), false)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), false)

	slot4 = "type_skirmish"

	setActive(slot0.sceneParent.topChapter:Find(slot4), false)
	table.clear(slot0.chaptersInBackAnimating)

	for slot4, slot5 in pairs(slot0.chapterTFsById) do
		LeanTween.cancel(rtf(findTF(slot5, "main/info/bk")))
	end

	slot0_0.super.OnHide(slot0)
end

slot0_0.TrySwitchNextMap = function(slot0, slot1)
	local slot3
	slot3 = getProxy(ChapterProxy):getMapById(slot0.contextData.mapIdx + slot1)

	if not slot3 then
		return
	end

	if slot3:getMapType() == Map.ELITE and not slot3:isEliteEnabled() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_unusable"))

		return
	end

	slot5, slot6 = slot3:isUnlock()

	if not slot5 then
		pg.TipsMgr.GetInstance():ShowTips(slot6)

		return
	end

	return true
end

slot0_0.InitTransformMapBtn = function(slot0_1, slot1_1, slot2_1, slot3_1)
	onButton(slot0_1, slot1_1, function ()
		local slot0_2
		if slot0_1:isfrozen() then
			return
		end

		slot0_2 = nil

		seriesAsync({
			function (slot0)
				local slot2
				if not slot0_1:TrySwitchNextMap(slot2_1) then
					return
				end

				pg.CriMgr.GetInstance():StopBGM()
				pg.CriMgr.GetInstance():PlaySE_V3("ui-qiehuan")

				slot0_2 = slot0_1._tf:Find(slot3_1.name .. "(Clone)") or Instantiate(slot3_1)

				setParent(slot0_2, slot0_1._tf)
				setAnchoredPosition(slot0_2, rtf(slot1_1).anchoredPosition)

				slot2 = Map.bindConfigTable(Map)[slot0_1.contextData.mapIdx + slot2_1]

				if slot2 and #slot2.bg > 0 then
					GetSpriteFromAtlasAsync("levelmap/" .. slot2.bg, "", function (slot0)
					end)
				end

				slot0_1.sceneParent:frozen()
				LeanTween.delayedCall(go(slot1_1), 2.3, System.Action(slot0))
			end,
			function (slot0)
				slot0_1.sceneParent:setMap(slot0_1.contextData.mapIdx + slot2_1)
				LeanTween.delayedCall(go(slot1_1), 0.5, System.Action(slot0))
			end,
			function (slot0)
				if not IsNil(slot0_2) then
					Destroy(slot0_2)
				end

				slot0_1.sceneParent:unfrozen()
			end
		})
	end)
end

slot0_0.UpdateView = function(slot0)
	setText(slot0.sceneParent.chapterName, string.split(slot0.contextData.map:getConfig("name"), "||")[1])
	slot0.sceneParent.loader:GetSpriteQuiet("chapterno", "chapter" .. slot0.contextData.map:getMapTitleNumber(), slot0.sceneParent.chapterNoTitle, true)
	slot0_0.super.UpdateView(slot0)
end

slot0_0.UpdateButtons = function(slot0)
	slot0_0.super.UpdateButtons(slot0)
	slot0:UpdateCustomButtons()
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

slot0_0.UpdateCustomButtons = function(slot0)
	local slot1, slot4, slot5, slot6, slot7, slot8, slot12
	slot1 = slot0.contextData.map
	slot4 = slot0._tf:Find("rumeng")
	slot5 = slot0._tf:Find("huigui")

	setActive(slot4, false)
	setActive(slot5, false)

	if not (slot1:getConfig("type") == Map.ACT_EXTRA) then
		setActive(slot0.sceneParent.btnPrev, false)
		setActive(slot0.sceneParent.btnNext, false)

		slot6 = getProxy(ChapterProxy):getMapById(slot1.id + 1)
		slot7 = getProxy(ChapterProxy):getMapById(slot1.id - 1)

		setActive(slot4, slot6)
		setActive(slot5, slot7)
		LeanTween.cancel(go(slot4), true)
		LeanTween.cancel(go(slot5), true)

		if slot6 then
			local slot9_1, slot10_1, slot11_1
			slot8 = tf(slot4).localScale
			slot9_1 = tf(slot4)
			slot9_1 = slot9_1:GetChild(0)
			slot9_1 = slot9_1:Find("Quad")
			slot9_1 = slot9_1:GetComponent(typeof(MeshRenderer)).sharedMaterial
			slot10_1 = slot9_1:GetColor("_MainColor")
			slot11_1 = Clone(slot10_1)
			slot12 = LeanTween.value(go(slot4), 0, 1, 0.8)
			slot12 = slot12:setOnUpdate(System.Action_float(function (slot0)
				slot11_1.a = slot10_1.a * slot0

				slot9_1:SetColor("_MainColor", slot11_1)
			end))
			slot12 = slot12:setEase(LeanTweenType.easeInCubic)

			slot0:RecordTween("rumengAlphaTween", slot12:setOnComplete(System.Action(function ()
				slot9_1:SetColor("_MainColor", slot10_1)
			end)).id)

			return
		end

		if slot7 then
			local slot9_1_1, slot10_1_1, slot11_1_1
			slot8 = tf(slot5).localScale
			slot9_1_1 = tf(slot5)
			slot9_1_1 = slot9_1_1:GetChild(0)
			slot9_1_1 = slot9_1_1:Find("Quad")
			slot9_1_1 = slot9_1_1:GetComponent(typeof(MeshRenderer)).sharedMaterial
			slot10_1_1 = slot9_1_1:GetColor("_MainColor")
			slot11_1_1 = Clone(slot10_1_1)
			slot12 = LeanTween.value(go(slot5), 0, 1, 0.8)
			slot12 = slot12:setOnUpdate(System.Action_float(function (slot0)
				slot11_1_1.a = slot10_1_1.a * slot0

				slot9_1_1:SetColor("_MainColor", slot11_1_1)
			end))
			slot12 = slot12:setEase(LeanTweenType.easeInCubic)

			slot0:RecordTween("huiguiAlphaTween", slot12:setOnComplete(System.Action(function ()
				slot9_1_1:SetColor("_MainColor", slot10_1_1)
			end)).id)
		end
	end
end

slot0_0.UpdateMapItems = function(slot0_1)
	local slot4, slot8, slot10, slot11, slot2_1, slot3_1
	slot0_0.super.UpdateMapItems(slot0_1)

	slot2_1 = getProxy(ChapterProxy)

	slot0_1:UpdateBonusPtIconPath()
	table.clear(slot0_1.chapterTFsById)

	slot3_1 = {}

	for slot7, slot8 in pairs(slot0_1.data:getChapters()) do
		if (slot8:isUnlock() or slot8:activeAlways()) and (not slot8:ifNeedHide() or slot2_1:GetJustClearChapters(slot8.id)) then
			table.insert(slot3_1, slot8)
		end
	end

	slot8 = function(slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			slot0_1:UpdateMapItem(slot2, slot3)

			slot2.name = "Chapter_" .. slot3.id
			slot0_1.chapterTFsById[slot3.id] = slot2
		end
	end

	UIItemList.StaticAlign(slot0_1.itemHolder, slot0_1.tpl, #slot3_1, slot8)

	slot4 = {}

	for slot8, slot9 in pairs(slot3_1) do
		local slot14_1
		slot10 = slot9:getConfigTable()
		slot4[slot10.pos_x] = slot4[slot10.pos_x] or {}
		slot11 = slot4[slot10.pos_x]
		slot11[slot10.pos_y] = slot11[slot10.pos_y] or {}
		slot14_1 = slot11[slot10.pos_y]

		table.insert(slot14_1, slot9)
	end

	for slot8, slot9 in pairs(slot4) do
		for slot13, slot14_1 in pairs(slot9) do
			local slot15_1
			slot15_1 = {}

			seriesAsync({
				function (slot0_2)
					local slot8, slot1_2
					slot1_2 = 0

					for slot5, slot6_2 in pairs(slot14_1) do
						if slot6_2:ifNeedHide() and slot2_1:GetJustClearChapters(slot6_2.id) and slot0_1.chapterTFsById[slot6_2.id] then
							local slot7_2
							slot1_2 = slot1_2 + 1
							slot7_2 = slot0_1.chapterTFsById[slot6_2.id]

							setActive(slot7_2, true)

							slot8 = slot0_1

							slot8:PlayChapterItemAnimationBackward(slot7_2, slot6_2, function ()
								slot1_2 = slot1_2 - 1

								setActive(slot7_2, false)
								slot2_1:RecordJustClearChapters(slot6_2.id, nil)

								if slot1_2 <= 0 then
									slot0_2()
								end
							end)

							slot15_1[slot6_2.id] = true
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

					for slot5, slot6 in pairs(slot14_1) do
						if not slot15_1[slot6.id] then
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
	local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot22, slot24, slot25, slot26, slot23_1, slot29_1, slot27_1_1
	slot3 = slot2:getConfigTable()

	setLocalPosition(slot1_1, {
		x = 1920 * slot3.pos_x,
		y = 1080 * slot3.pos_y
	})

	slot4 = findTF(slot1_1, "main")

	setActive(slot4, true)
	setActive(findTF(slot4, "info/bk/fordark"), slot3.icon_outline == 1)

	slot6 = findTF(slot4, "circle/clear_flag")
	slot7 = findTF(slot4, "circle/lock")
	slot8 = not slot2.active and not slot2:isUnlock()
	slot9 = findTF(slot4, "circle/progress")
	slot10 = findTF(slot4, "circle/progress_text")
	slot11 = findTF(slot4, "circle/stars")
	slot12 = string.split(slot3.name, "|")
	slot13 = slot8 and "#737373" or "#FFFFFF"

	setText(findTF(slot4, "info/bk/title_form/title_index"), setColorStr(slot3.chapter_name .. "  ", slot13))
	setText(findTF(slot4, "info/bk/title_form/title"), setColorStr(slot12[1], slot13))
	setText(findTF(slot4, "info/bk/title_form/title_en"), setColorStr(slot12[2] or "", slot13))
	setFillAmount(slot9, slot2.progress / 100)
	setText(slot10, string.format("%d%%", slot2.progress))
	setActive(slot11, slot2:existAchieve())

	if slot2:existAchieve() then
		for slot17, slot18 in ipairs(slot2.achieves) do
			setActive(slot11:Find("star" .. slot17 .. "/light"), ChapterConst.IsAchieved(slot18))
		end
	end

	slot14 = not slot2.active and slot2:isClear()

	setActive(slot6, slot14)
	setActive(slot7, slot8)
	setActive(slot10, not slot14 and not slot8)
	slot0_1:DeleteTween("fighting" .. slot2.id)

	slot15 = findTF(slot4, "circle/fighting")

	setText(findTF(slot15, "Text"), i18n("tag_level_fighting"))

	slot16 = findTF(slot4, "circle/oni")

	setText(findTF(slot16, "Text"), i18n("tag_level_oni"))

	slot17 = findTF(slot4, "circle/narrative")

	setText(findTF(slot17, "Text"), i18n("tag_level_narrative"))
	setActive(slot15, false)
	setActive(slot16, false)
	setActive(slot17, false)

	slot18, slot19 = nil

	if slot2:getConfig("chapter_tag") == 1 then
		slot18 = slot17
	end

	if slot2.active then
		slot18 = slot2:existOni() and slot16 or slot15
	end

	if slot18 then
		setActive(slot18, true)

		slot19 = GetOrAddComponent(slot18, "CanvasGroup")
		slot19.alpha = 1

		slot0_1:RecordTween("fighting" .. slot2.id, LeanTween.alphaCanvas(slot19, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	slot20 = findTF(slot4, "triesLimit")

	setActive(slot20, false)

	if slot2:isTriesLimit() then
		slot22 = slot2:getConfig("count")

		setText(slot20:Find("label"), i18n("levelScene_chapter_count_tip"))
		setText(slot20:Find("Text"), setColorStr(slot22 - slot2:getTodayDefeatCount() .. "/" .. slot22, slot22 <= slot2:getTodayDefeatCount() and COLOR_RED or COLOR_GREEN))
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

		slot0_1.sceneParent.loader:GetSprite("ui/levelmainscene_atlas", slot2:GetDailyBonusIconName(), slot24)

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

slot0_0.HideFloat = function(slot0)
	setActive(slot0.itemHolder, false)
end

slot0_0.ShowFloat = function(slot0)
	setActive(slot0.itemHolder, true)
end

return slot0_0
