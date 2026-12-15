local slot0_0
slot0_0 = class("MapBuilderEscort", import(".MapBuilderPermanent"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPEESCORT
end

slot0_0.getUIName = function(slot0)
	return "escort_levels"
end

slot0_0.OnInit = function(slot0)
	slot0.tpl = slot0._tf:Find("escort_level_tpl")
	slot0.itemHolder = slot0._tf:Find("items")
end

slot0_0.UpdateView = function(slot0)
	local slot3
	slot3 = 1

	if slot0.map.rect.width / slot0.map.rect.height < slot0._parentTf.rect.width / slot0._parentTf.rect.height then
		slot3 = slot0._parentTf.rect.width / 1280
		slot0._tf.localScale = Vector3(slot3, slot3, 1)
	else
		slot3 = slot0._parentTf.rect.height / 720
		slot0._tf.localScale = Vector3(slot3, slot3, 1)
	end

	slot0.scaleRatio = slot3

	setText(slot0.sceneParent.chapterName, string.split(slot0.contextData.map:getConfig("name"), "||")[1])
	slot0.sceneParent.loader:GetSprite("chapterno", "chapterex", slot0.sceneParent.chapterNoTitle, true)
	slot0_0.super.UpdateView(slot0)
end

slot0_0.UpdateEscortInfo = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = getProxy(ChapterProxy)
	slot2 = slot1:getMaxEscortChallengeTimes()
	slot4 = slot0_1.sceneParent.escortBar

	setText(slot4:Find("times/text"), slot2 - slot1.escortChallengeTimes .. "/" .. slot2)
	onButton(slot0_1.sceneParent, slot0_1.sceneParent.mapHelpBtn, function ()
		slot0_1.sceneParent:HandleShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("levelScene_escort_help_tip")
		})
	end, SFX_PANEL)
end

slot0_0.UpdateMapItems = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot0_0.super.UpdateMapItems(slot0_1)
	slot0_1:UpdateEscortInfo()

	slot1 = slot0_1.data
	slot2_1 = getProxy(ChapterProxy)
	slot2_1 = slot2_1:getEscortChapterIds()
	slot3_1 = _.filter(slot1:getChapters(), function (slot0)
		return table.contains(slot2_1, slot0.id)
	end)

	UIItemList.StaticAlign(slot0_1.itemHolder, slot0_1.tpl, #slot3_1, function (slot0, slot1, slot2)
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot0_1:UpdateEscortItem(slot2, slot3_1[slot1 + 1].id, slot3_1[slot1 + 1])
	end)
end

slot0_0.UpdateEscortItem = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot13, slot15_1
	slot4 = pg.escort_template[slot2]

	assert(slot4, "escort template not exist: " .. slot2)

	slot5 = getProxy(ChapterProxy):getActiveChapter(true)
	slot1.name = "chapter_" .. slot3.id
	slot6 = slot0_1.map.rect
	slot1.anchoredPosition = Vector2(slot6.width / slot0_1.scaleRatio * (tonumber(slot4.pos_x) - 0.5), slot6.height / slot0_1.scaleRatio * (tonumber(slot4.pos_y) - 0.5))
	slot8 = slot1
	slot7 = slot1.Find(slot8, "fighting")
	slot8 = slot5 and slot5.id == slot3.id

	setActive(slot7, slot8)
	slot0_1:DeleteTween("fighting" .. slot3.id)

	if slot8 then
		setImageAlpha(slot7, 1)
		slot0_1:RecordTween("fighting" .. slot3.id, LeanTween.alpha(slot7, 0, 0.5):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	GetImageSpriteFromAtlasAsync("levelmap/mapquad/" .. slot4.pic, "", slot1, true)

	slot9 = slot1:Find("anim")
	slot13 = Color.red
	slot13 = ({
		Color.green,
		Color.yellow,
		slot13
	})[table.indexof(getProxy(ChapterProxy):getEscortChapterIds(), slot2) or 1]

	for slot18, slot19 in ipairs(slot9:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot19.color = slot13
	end

	setImageColor(slot1, slot13)

	slot15_1 = slot3.id

	onButton(slot0_1, slot1, function ()
		slot0_1:TryOpenChapterInfo(slot15_1)
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), true)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), true)
	setActive(slot0.sceneParent.topChapter:Find("type_escort"), true)
	setActive(slot0.sceneParent.escortBar, true)
	setActive(slot0.sceneParent.mapHelpBtn, true)
end

slot0_0.OnHide = function(slot0)
	setActive(slot0.sceneParent.mainLayer:Find("title_chapter_lines"), false)
	setActive(slot0.sceneParent.topChapter:Find("title_chapter"), false)
	setActive(slot0.sceneParent.topChapter:Find("type_escort"), false)
	setActive(slot0.sceneParent.escortBar, false)
	setActive(slot0.sceneParent.mapHelpBtn, false)
	slot0_0.super.OnHide(slot0)
end

slot0_0.HideFloat = function(slot0)
	setActive(slot0.itemHolder, false)
end

slot0_0.ShowFloat = function(slot0)
	setActive(slot0.itemHolder, true)
end

return slot0_0
