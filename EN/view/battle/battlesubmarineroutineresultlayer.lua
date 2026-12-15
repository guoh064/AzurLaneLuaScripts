local slot0_0
slot0_0 = class("BattleSubmarineRoutineResultLayer", import(".BattleResultLayer"))

slot0_0.rankAnimaFinish = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot1 = slot1:Find("main/conditions")

	SetActive(slot1, true)
	SetActive(slot1:Find("bg16/bg_extra"), true)

	slot2 = slot0_1.contextData.statistics.subRunResult

	slot0_1:setCondition(i18n("battle_result_base_score"), "+" .. slot2.basePoint, COLOR_BLUE, true)
	slot0_1:setCondition(i18n("battle_result_dead_score", slot2.deadCount), "-" .. slot2.losePoint, COLOR_BLUE, true)
	slot0_1:setCondition(i18n("battle_result_score", slot2.score), "+" .. slot2.point, COLOR_BLUE, true)
	slot0_1:setCondition(i18n("battle_result_score_total"), slot2.total, COLOR_YELLOW)
	table.insert(slot0_1._delayLeanList, LeanTween.delayedCall(1, System.Action(function ()
		slot0_1._stateFlag = slot0_0.STATE_REPORTED

		SetActive(slot0_1._bg:Find("jieuan01/tips"), true)
	end)).id)

	slot0_1._stateFlag = slot0_0.STATE_REPORT
end

slot0_0.setCondition = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot9, slot5_1
	slot5_1 = cloneTplTo(slot0._conditionSubTpl, slot0._conditionContainer)

	setActive(slot5_1, false)

	slot6 = nil
	slot5_1:Find("text"):GetComponent(typeof(Text)).text = setColorStr(slot1, "#FFFFFFFF")
	slot5_1:Find("value"):GetComponent(typeof(Text)).text = setColorStr(slot2, slot3)

	if slot4 then
		slot0:setSpriteTo("resources/condition_check", slot5_1:Find("checkBox"), true)
	else
		setActive(slot5_1:Find("checkBox"), false)
	end

	slot9 = slot0._conditionContainer.childCount - 1

	if slot9 > 0 then
		table.insert(slot0._delayLeanList, LeanTween.delayedCall(slot0_0.CONDITIONS_FREQUENCE * slot9, System.Action(function ()
			setActive(slot5_1, true)
		end)).id)
	else
		setActive(slot5_1, true)
	end
end

slot0_0.displayBG = function(slot0_1)
	local slot1
	slot1 = rtf(slot0_1._grade)

	LeanTween.moveX(rtf(slot0_1._conditions), 1300, slot0_0.DURATION_MOVE)
	LeanTween.scale(slot0_1._grade, Vector3(0.6, 0.6, 0), slot0_0.DURATION_MOVE)
	LeanTween.moveLocal(go(slot1), slot0_1._gradeUpperLeftPos, slot0_0.DURATION_MOVE):setOnComplete(System.Action(function ()
		slot0_1:displayShips()
		slot0_1:displayPlayerInfo()
		slot0_1:playSubExEnter()
	end))
	setActive(slot0_1._bg:Find("jieuan01/Bomb"), false)
end

slot0_0.showRightBottomPanel = function(slot0)
	slot0_0.super.showRightBottomPanel(slot0)
	setText(slot0._playerBonusExp, "+" .. slot0:calcPlayerProgress())
	SetActive(slot0._subToggle, false)
end

return slot0_0
