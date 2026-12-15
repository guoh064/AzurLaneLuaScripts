local slot0_0
slot0_0 = class("BattleDodgemResultLayer", import(".BattleResultLayer"))

slot0_0.didEnter = function(slot0_1)
	local slot3, slot4
	setText(slot0_1._levelText, pg.expedition_data_template[slot0_1.contextData.stageId].name)
	setText(findTF(slot0_1._conditions, "bg17"), i18n("battle_result_targets"))

	slot3 = rtf(slot0_1._grade)
	slot0_1._gradeUpperLeftPos = slot3.localPosition
	slot3.localPosition = Vector3(0, 25, 0)
	slot4 = pg.UIMgr.GetInstance()

	slot4:BlurPanel(slot0_1._tf)

	slot0_1._grade.transform.localScale = Vector3(1.5, 1.5, 0)
	slot4 = LeanTween.scale(slot0_1._grade, Vector3(0.88, 0.88, 1), slot0_0.DURATION_WIN_SCALE)

	slot4:setOnComplete(System.Action(function ()
		SetActive(slot0_1._levelText, true)
		slot0_1:rankAnimaFinish()
	end))

	slot4 = slot0_1._tf
	slot4:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0.5)
	slot0_1._stateFlag = BattleResultLayer.STATE_RANK_ANIMA

	onButton(slot0_1, slot0_1._skipBtn, function ()
		slot0_1:skip()
	end, SFX_CONFIRM)
end

slot0_0.rankAnimaFinish = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf

	SetActive(slot1:Find("main/conditions"), true)
	SetActive(slot0_1._conditionBGNormal, false)
	SetActive(slot0_1._conditionBGContribute, true)

	slot2 = slot0_1.contextData.statistics.dodgemResult

	slot0_1:setCondition(i18n("battle_result_total_score"), slot2.score, COLOR_BLUE)
	slot0_1:setCondition(i18n("battle_result_max_combo"), slot2.maxCombo, COLOR_YELLOW)
	table.insert(slot0_1._delayLeanList, LeanTween.delayedCall(1, System.Action(function ()
		slot0_1._stateFlag = slot0_0.STATE_REPORTED

		SetActive(slot0_1._bg:Find("jieuan01/tips"), true)
	end)).id)

	slot0_1._stateFlag = slot0_0.STATE_REPORT
end

slot0_0.displayBG = function(slot0_1)
	local slot1
	slot1 = rtf(slot0_1._grade)

	LeanTween.moveX(rtf(slot0_1._conditions), 1300, slot0_0.DURATION_MOVE)
	LeanTween.scale(slot0_1._grade, Vector3(0.6, 0.6, 0), slot0_0.DURATION_MOVE)
	LeanTween.moveLocal(go(slot1), slot0_1._gradeUpperLeftPos, slot0_0.DURATION_MOVE):setOnComplete(System.Action(function ()
		slot0_1:showPainting()
	end))
	setActive(slot0_1._bg:Find("jieuan01/Bomb"), false)
end

slot0_0.setCondition = function(slot0, slot1, slot2, slot3)
	local slot5, slot8, slot4_1
	slot4_1 = cloneTplTo(slot0._conditionContributeTpl, slot0._conditionContainer)

	setActive(slot4_1, false)

	slot5 = nil
	slot4_1:Find("text"):GetComponent(typeof(Text)).text = setColorStr(slot1, "#FFFFFFFF")
	slot4_1:Find("value"):GetComponent(typeof(Text)).text = setColorStr(slot2, slot3)
	slot8 = slot0._conditionContainer.childCount - 1

	if slot8 > 0 then
		table.insert(slot0._delayLeanList, LeanTween.delayedCall(slot0_0.CONDITIONS_FREQUENCE * slot8, System.Action(function ()
			setActive(slot4_1, true)
		end)).id)
	else
		setActive(slot4_1, true)
	end
end

slot0_0.showPainting = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1, slot2, slot3 = nil

	SetActive(slot0_1._painting, true)

	slot0_1.paintingName = "yanzhan"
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
		slot1, slot3, slot2 = ShipWordHelper.GetWordAndCV(205020, ShipWordHelper.WORD_TYPE_MVP)
	else
		slot1, slot3, slot2 = ShipWordHelper.GetWordAndCV(205020, ShipWordHelper.WORD_TYPE_LOSE)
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

	slot0_1._stateFlag = BattleResultLayer.STATE_DISPLAYED
end

slot0_0.skip = function(slot0)
	if slot0._stateFlag == BattleResultLayer.STATE_REPORTED then
		slot0:displayBG()
	elseif slot0._stateFlag == BattleResultLayer.STATE_DISPLAYED then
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
