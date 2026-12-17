local slot0_0
slot0_0 = class("BattleSubmarineRunResultLayer", import("..base.BaseUI"))
slot0_0.DURATION_WIN_FADE_IN = 0.5
slot0_0.DURATION_LOSE_FADE_IN = 1.5
slot0_0.DURATION_GRADE_LAST = 1.5
slot0_0.DURATION_MOVE = 0.7
slot0_0.DURATION_WIN_SCALE = 0.7

slot0_0.getUIName = function(slot0)
	return "BattleResultUI"
end

slot0_0.setPlayer = function(slot0)
end

slot0_0.setShips = function(slot0)
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot0_1._grade = slot0_1._tf:Find("grade")
	slot0_1._levelText = slot0_1._grade:Find("chapterName/Text22")
	slot0_1.clearFX = slot0_1._tf:Find("clear")
	slot0_1._main = slot0_1._tf:Find("main")
	slot0_1._blurConatiner = slot0_1._tf:Find("blur_container")
	slot0_1._bg = slot0_1._tf:Find("main/jiesuanbeijing")
	slot0_1._painting = slot0_1._blurConatiner:Find("painting")
	slot0_1._failPainting = slot0_1._painting:Find("fail")
	slot0_1._chat = slot0_1._painting:Find("chat")
	slot0_1._rightBottomPanel = slot0_1._main:Find("dodgem_confirm")
	slot0_1._exitBtn = slot0_1._rightBottomPanel:Find("confirm_btn")
	slot0_1._skipBtn = slot0_1._tf:Find("skipLayer")
	slot0_1.UIMain = pg.UIMgr.GetInstance().UIMain
	slot0_1.overlay = pg.UIMgr.GetInstance().OverlayMain
	slot1 = {
		"d",
		"c",
		"b",
		"a",
		"s"
	}
	slot2 = slot0_1._tf:Find("grade/Xyz/bg13")
	slot3 = slot0_1._tf:Find("grade/Xyz/bg14")
	slot4, slot5, slot6 = nil
	slot7 = slot0_1.contextData.score
	slot8 = slot7 > 0

	setActive(slot0_1._bg:Find("jieuan01/BG/bg_victory"), slot8)
	setActive(slot0_1._bg:Find("jieuan01/BG/bg_fail"), not slot8)

	if slot8 then
		slot6 = slot1[slot7 + 1]
		slot4 = "battlescore/battle_score_" .. slot6 .. "/letter_" .. slot6
		slot5 = "battlescore/battle_score_" .. slot6 .. "/label_" .. slot6
	else
		slot6 = slot1[1]
		slot4 = "battlescore/battle_score_" .. slot6 .. "/letter_" .. slot6
		slot5 = "battlescore/battle_score_" .. slot6 .. "/label_" .. slot6
	end

	LoadImageSpriteAsync(slot4, "", slot2, false)
	LoadImageSpriteAsync(slot5, "", slot3, false)
	SetActive(slot0_1._levelText, false)

	slot10 = slot0_1._tf

	SetActive(slot10:Find("main/conditions"), false)

	slot0_1._ratioFitter = GetComponent(slot0_1._tf, typeof(AspectRatioFitter))
	slot0_1._ratioFitter.enabled = true
	slot0_1._ratioFitter.aspectRatio = pg.CameraFixMgr.GetInstance().targetRatio
	slot9 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot9:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1._ratioFitter.aspectRatio = slot1
	end)
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	setText(slot0_1._levelText, pg.expedition_data_template[slot0_1.contextData.stageId].name)

	slot3 = rtf(slot0_1._grade)
	slot0_1._gradeUpperLeftPos = slot3.localPosition
	slot3.localPosition = Vector3(0, 25, 0)

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1._grade.transform.localScale = Vector3(1.5, 1.5, 0)

	LeanTween.scale(slot0_1._grade, Vector3(0.88, 0.88, 1), slot0_0.DURATION_WIN_SCALE):setOnComplete(System.Action(function ()
		SetActive(slot0_1._levelText, true)
		slot0_1:rankAnimaFinish()
	end))

	slot0_1._tf:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0.5)
	slot0_1._stateFlag = BattleResultLayer.STATE_RANK_ANIMA

	onButton(slot0_1, slot0_1._skipBtn, function ()
		slot0_1:skip()
	end, SFX_CONFIRM)
	slot0_1:showPainting()
end

slot0_0.rankAnimaFinish = function(slot0)
	slot0._stateFlag = BattleResultLayer.STATE_REPORTED
end

slot0_0.showPainting = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1, slot2, slot3 = nil

	SetActive(slot0_1._painting, true)

	slot0_1.paintingName = "u556"
	slot4 = slot0_1._loader

	slot4:GetPaintingPrefab({
		slot0_1._painting,
		slot0_1.paintingName,
		"jiesuan"
	}, true, function ()
		if findTF(slot0_1._painting, "fitter").childCount > 0 then
			ShipExpressionHelper.SetExpression(findTF(slot0_1._painting, "fitter"):GetChild(0), slot0_1.paintingName, "win_mvp")
		end
	end)
	SetActive(slot0_1._failPainting, false)

	if slot0_1.contextData.score > 1 then
		slot1, slot3, slot2 = ShipWordHelper.GetWordAndCV(900180, ShipWordHelper.WORD_TYPE_MVP)
	else
		slot1, slot3, slot2 = ShipWordHelper.GetWordAndCV(900180, ShipWordHelper.WORD_TYPE_LOSE)
	end

	setText(slot0_1._chat:Find("Text"), slot2)

	slot4 = slot0_1._chat:Find("Text"):GetComponent(typeof(Text))

	if CHAT_POP_STR_LEN < #slot4.text then
		slot4.alignment = TextAnchor.MiddleLeft
	else
		slot4.alignment = TextAnchor.MiddleCenter
	end

	SetActive(slot0_1._chat, true)

	slot0_1._chat.transform.localScale = Vector3.New(0, 0, 0)
	slot5 = LeanTween.moveX(rtf(slot0_1._painting), 50, 0.1)

	slot5:setOnComplete(System.Action(function ()
		LeanTween.scale(rtf(slot0_1._chat.gameObject), Vector3.New(1, 1, 1), 0.1):setEase(LeanTweenType.easeOutBack)
	end))
end

slot0_0.skip = function(slot0)
	if slot0._stateFlag == BattleResultLayer.STATE_RANK_ANIMA then
		-- Nothing
	elseif slot0._stateFlag == BattleResultLayer.STATE_REPORTED then
		slot0:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE)
	end
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0._skipBtn)
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0._tf))
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)
end

return slot0_0
