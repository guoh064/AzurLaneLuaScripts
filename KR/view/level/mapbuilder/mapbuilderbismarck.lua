local slot0_0, slot1_0
slot0_0 = class("MapBuilderBismarck", import(".MapBuilderShinano"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPEBISMARCK
end

slot0_0.getUIName = function(slot0)
	return "Bismarck_levels"
end

slot0_0.GetAtlasPath = function(slot0)
	return "ui/" .. slot0:getUIName() .. "_atlas"
end

slot1_0 = {
	[2100582.0] = "yellow",
	[1720026.0] = "red",
	[2100592.0] = "red",
	[2100591.0] = "blue",
	[1720011.0] = "blue",
	[1720012.0] = "red",
	[1720025.0] = "blue",
	[1720001.0] = "green",
	[1720002.0] = "yellow",
	[2100581.0] = "green"
}

slot0_0.OnInit = function(slot0)
	slot0.tpl = slot0._tf:Find("level_tpl")

	setActive(slot0.tpl, false)

	slot0.itemHolder = slot0._tf:Find("items")
	slot0.buttonUp = slot0._tf:Find("up")
	slot0.effectUp = slot0._tf:Find("upEffect")
	slot0.buttonDown = slot0._tf:Find("down")
	slot0.effectDown = slot0._tf:Find("downEffect")

	pg.ViewUtils.SetSortingOrder(slot0.effectUp:Find("zhongzhijiguang_jiasu"), ChapterConst.LayerWeightMap + 1)
	pg.ViewUtils.SetSortingOrder(slot0.effectDown:Find("zhongzhijiguang_jiasu"), ChapterConst.LayerWeightMap + 1)
	slot0:InitTransformMapBtn(slot0.buttonDown, 1, slot0.effectDown)
	slot0:InitTransformMapBtn(slot0.buttonUp, -1, slot0.effectUp)

	slot0.loader = AutoLoader.New()
end

slot0_0.InitTransformMapBtn = function(slot0_1, slot1_1, slot2_1, slot3_1)
	onButton(slot0_1, slot1_1, function ()
		if slot0_1:isfrozen() then
			return
		end

		seriesAsync({
			function (slot0)
				if not slot0_1:TrySwitchNextMap(slot2_1) then
					return
				end

				pg.CriMgr.GetInstance():StopBGM()
				pg.CriMgr.GetInstance():PlaySE_V3("battle-ship-move")
				setActive(slot3_1, true)
				slot0_1.sceneParent:frozen()
				LeanTween.delayedCall(go(slot1_1), 1.8, System.Action(slot0))
			end,
			function (slot0)
				slot0_1.sceneParent:setMap(slot0_1.contextData.mapIdx + slot2_1)
				LeanTween.delayedCall(go(slot1_1), 0.5, System.Action(slot0))
			end,
			function (slot0)
				slot0_1.sceneParent:unfrozen()
			end
		})
	end)
end

slot0_0.UpdateCustomButtons = function(slot0)
	local slot1, slot5
	slot1 = slot0.contextData.map

	setActive(slot0.buttonUp, false)
	setActive(slot0.effectUp, false)
	setActive(slot0.buttonDown, false)
	setActive(slot0.effectDown, false)

	if not (slot1:getConfig("type") == Map.ACT_EXTRA) then
		setActive(slot0.sceneParent.btnPrev, false)
		setActive(slot0.sceneParent.btnNext, false)

		slot4 = getProxy(ChapterProxy)
		slot5 = tobool(slot4:getMapById(slot1.id - 1))

		setActive(slot0.buttonDown, tobool(slot4:getMapById(slot1.id + 1)))
		setActive(slot0.buttonUp, slot5)
		LeanTween.cancel(go(slot0.buttonUp), true)
		LeanTween.cancel(go(slot0.buttonDown), true)
	end
end

slot0_0.UpdateMapItem = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot25, slot26, slot27, slot24_1, slot30_1, slot28_1_1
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
	slot13 = slot1_0[slot0_1.data:GetConfigID()]

	slot0_1.loader:GetSpriteQuiet(slot0_1:GetAtlasPath(), "stage_bar_" .. slot13, slot4:Find("info/bk"))
	slot0_1.loader:GetSpriteQuiet(slot0_1:GetAtlasPath(), "chapter_progress_bg_" .. slot13, slot4:Find("circle/bk"))
	slot0_1.loader:GetSpriteQuiet(slot0_1:GetAtlasPath(), "chapter_progress_circle_" .. slot13, slot4:Find("circle/progress/Fill/progress"))
	slot0_1.loader:GetSpriteQuiet(slot0_1:GetAtlasPath(), "chapter_progress_wave_" .. slot13, slot4:Find("circle/progress/Mask/Handler/Wave"))
	slot0_1.loader:GetSpriteQuiet(slot0_1:GetAtlasPath(), "clear_text_" .. slot13, slot4:Find("circle/clear_flag"))
	setSlider(slot4:Find("circle/progress"), 0, 1, slot2.progress / 100)

	slot14 = slot8 and "#737373" or "#FFFFFF"

	setText(findTF(slot4, "info/bk/title_form/title_index"), setColorStr(slot3.chapter_name .. "  ", slot14))
	setText(findTF(slot4, "info/bk/title_form/title"), setColorStr(slot12[1], slot14))
	setText(findTF(slot4, "info/bk/title_form/title_en"), setColorStr(slot12[2] or "", slot14))
	setText(slot10, string.format("%d%%", slot2.progress))
	setActive(slot11, slot2:existAchieve())

	if slot2:existAchieve() then
		for slot18, slot19 in ipairs(slot2.achieves) do
			setActive(slot11:Find("star" .. slot18 .. "/light"), ChapterConst.IsAchieved(slot19))
		end
	end

	slot15 = not slot2.active and slot2:isClear()

	setActive(slot6, slot15)
	setActive(slot7, slot8)
	setActive(slot10, not slot15 and not slot8)
	slot0_1:DeleteTween("fighting" .. slot2.id)

	slot16 = findTF(slot4, "circle/fighting")

	setText(findTF(slot16, "Text"), i18n("tag_level_fighting"))

	slot17 = findTF(slot4, "circle/oni")

	setText(findTF(slot17, "Text"), i18n("tag_level_oni"))

	slot18 = findTF(slot4, "circle/narrative")

	setText(findTF(slot18, "Text"), i18n("tag_level_narrative"))
	setActive(slot16, false)
	setActive(slot17, false)
	setActive(slot18, false)

	slot19, slot20 = nil

	if slot2:getConfig("chapter_tag") == 1 then
		slot19 = slot18
	end

	if slot2.active then
		slot19 = slot2:existOni() and slot17 or slot16
	end

	if slot19 then
		setActive(slot19, true)

		slot20 = GetOrAddComponent(slot19, "CanvasGroup")
		slot20.alpha = 1

		slot0_1:RecordTween("fighting" .. slot2.id, LeanTween.alphaCanvas(slot20, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	slot21 = findTF(slot4, "triesLimit")
	slot22 = slot2:isTriesLimit()

	setActive(slot21, slot22)

	if slot22 then
		slot23 = slot2:getConfig("count")

		setText(slot21:Find("label"), i18n("levelScene_chapter_count_tip"))
		setText(slot21:Find("Text"), setColorStr(slot23 - slot2:getTodayDefeatCount() .. "/" .. slot23, slot23 <= slot2:getTodayDefeatCount() and COLOR_RED or COLOR_GREEN))
	end

	slot23 = slot2:GetDailyBonusQuota()
	slot24_1 = findTF(slot4, "mark")
	slot25 = slot24_1:Find("bonus")
	slot26 = slot25:Find("icon")
	slot27 = findTF(slot25, "icon/Image")

	setActive(slot25, slot23)

	slot30_1 = slot23

	setActive(slot24_1, slot30_1)

	if slot26 then
		setActive(slot26, slot23 and slot0_1.bonusPtIconPath)
	end

	if slot23 then
		local slot28_1
		slot28_1 = slot24_1:GetComponent(typeof(CanvasGroup))

		slot0_1.sceneParent.loader:GetSprite("ui/levelmainscene_atlas", slot2:GetDailyBonusIconName(), slot25)

		if slot26 and slot0_1.bonusPtIconPath then
			if slot27 then
				GetImageSpriteFromAtlasAsync(slot0_1.bonusPtIconPath, "", slot27, true)
			else
				GetImageSpriteFromAtlasAsync(slot0_1.bonusPtIconPath, "", slot26, true)
			end
		end

		LeanTween.cancel(go(slot24_1), true)

		slot30_1 = slot24_1.anchoredPosition.y
		slot28_1.alpha = 0

		LeanTween.value(go(slot24_1), 0, 1, 0.2):setOnUpdate(System.Action_float(function (slot0)
			local slot1
			slot28_1.alpha = slot0
			slot1 = slot24_1.anchoredPosition
			slot1.y = slot30_1 * slot0
			slot24_1.anchoredPosition = slot1
		end)):setOnComplete(System.Action(function ()
			local slot0
			slot28_1.alpha = 1
			slot0 = slot24_1.anchoredPosition
			slot0.y = slot30_1
			slot24_1.anchoredPosition = slot0
		end)):setEase(LeanTweenType.easeOutSine):setDelay(0.7)
	end

	slot28_1_1 = slot2.id

	onButton(slot0_1, slot4, function ()
		local slot0
		if slot0_1.chaptersInBackAnimating[slot28_1_1] then
			return
		end

		slot0 = slot1_1.localPosition

		slot0_1:TryOpenChapterInfo(slot28_1_1, Vector3(slot0.x - 10, slot0.y + 150))
	end, SFX_UI_WEIGHANCHOR_SELECT)
end

slot0_0.OnDestroy = function(slot0)
	slot0.loader:Clear()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
