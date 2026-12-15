local slot0_0
slot0_0 = class("BattleChallengeResultLayer", import(".BattleResultLayer"))
slot0_0.DURATION_WIN_FADE_IN = 0.5
slot0_0.DURATION_LOSE_FADE_IN = 1.5
slot0_0.DURATION_GRADE_LAST = 1.5
slot0_0.DURATION_MOVE = 0.7
slot0_0.DURATION_WIN_SCALE = 0.7
slot0_0.STATE_DEFEAT = "state_defeat"
slot0_0.STATE_CLEAR = "state_clear"
slot0_0.STATE_CONTINUE = "state_continue"
slot0_0.STATE_QUIT = "state_quit"

slot0_0.getUIName = function(slot0)
	return "BattleResultUI"
end

slot0_0.setChallengeInfo = function(slot0, slot1, slot2)
	slot0.challenge = slot1
	slot0.challengeExpire = slot2
end

slot0_0.setShips = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.isTotalClear = function(slot0)
	local slot2
	slot2 = ChallengeProxy.MODE_CASUAL

	if slot0.challenge:getMode() == slot2 then
		slot1 = slot0.challenge
		slot2 = slot1
		slot1 = slot1.IsFinish(slot2)
	else
		slot1 = false
	end

	return slot1 or slot0:isFail()
end

slot0_0.isFail = function(slot0)
	return slot0.contextData.score < ys.Battle.BattleConst.BattleScore.S
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0._challengeBottomPanel = slot0._blurConatiner:Find("challenge_confirm")

	setText(findTF(slot0._challengeBottomPanel, "continue_btn/text"), i18n("battle_result_continue_battle"))
	setText(findTF(slot0._challengeBottomPanel, "quit_btn/text"), i18n("battle_result_quit_battle"))
	setText(findTF(slot0._challengeBottomPanel, "share_btn/text"), i18n("battle_result_share_battle"))

	slot0._shareBtn = slot0._challengeBottomPanel:Find("share_btn")
	slot0._continueBtn = slot0._challengeBottomPanel:Find("continue_btn")
	slot0._quitBtn = slot0._challengeBottomPanel:Find("quit_btn")
	slot0._expire = slot0._main:Find("challenge_expire")
	slot0._expireTxt = slot0._expire:Find("text")
end

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)
	onButton(slot0_1, slot0_1._skipBtn, function ()
		slot0_1:skip()
	end, SFX_CONFIRM)
end

slot0_0.setStageName = function(slot0)
	local slot2
	if slot0.contextData.system and slot0.contextData.system == SYSTEM_DUEL then
		setText(slot0._levelText, slot0.rivalVO.name)
	else
		slot2 = pg.expedition_data_template[slot0.contextData.stageId]
	end

	if slot0.challenge:getMode() == ChallengeProxy.MODE_INFINITE then
		setText(slot0._levelText, pg.expedition_data_template[slot0.contextData.stageId].name .. " - ROUND " .. slot0.challenge:getLevel())
	else
		slot0_0.super.setStageName(slot0)
	end
end

slot0_0.rankAnimaFinish = function(slot0_1)
	local slot1, slot6
	slot1 = slot0_1._tf:Find("main/conditions")

	if slot0_1.challenge:getMode() == ChallengeProxy.MODE_INFINITE then
		SetActive(slot1, false)

		slot0_1._stateFlag = slot0_0.STATE_REPORTED
	else
		SetActive(slot1, true)

		slot6 = slot0_1.challenge

		slot0_1:setCondition(i18n("challenge_combat_score", slot6:getLastScore()), true)

		slot6 = slot0_1.challenge

		slot0_1:setCondition(i18n("challenge_current_score", slot6:getScore()), true)
		table.insert(slot0_1._delayLeanList, LeanTween.delayedCall(1, System.Action(function ()
			slot0_1._stateFlag = slot0_0.STATE_REPORTED

			SetActive(slot0_1._bg:Find("jieuan01/tips"), true)
		end)).id)

		slot0_1._stateFlag = slot0_0.STATE_REPORT
	end
end

slot0_0.displayDefeat = function(slot0_1)
	local slot1
	slot1 = function()
		slot0_1:skip()
	end

	if slot0_1:isFail() then
		slot0_1._stateFlag = slot0_0.STATE_QUIT

		slot1()
	else
		slot0_1:emit(BattleResultMediator.ON_CHALLENGE_DEFEAT_SCENE, {
			callback = slot1
		})
	end
end

slot0_0.showRightBottomPanel = function(slot0_1)
	SetActive(slot0_1._expire, slot0_1.challengeExpire)
	setText(slot0_1._expireTxt, i18n("challenge_expire_warn"))
	SetActive(slot0_1._skipBtn, false)

	if not slot0_1:isTotalClear() then
		SetActive(slot0_1._bg:Find("jieuan01/tips"), false)
	end

	SetActive(slot0_1._challengeBottomPanel, true)

	if slot0_1:isTotalClear() then
		SetActive(slot0_1._continueBtn, false)
		SetActive(slot0_1._quitBtn, false)
		SetActive(slot0_1._shareBtn, true)
		onButton(slot0_1, slot0_1._shareBtn, function ()
			slot0_1:emit(BattleResultMediator.ON_CHALLENGE_SHARE)
		end, SFX_CONFIRM)
		onButton(slot0_1, slot0_1._bg, function ()
			slot0_1:skip()

			slot0_1._stateFlag = slot0_0.STATE_CLEAR
		end)
	else
		SetActive(slot0_1._continueBtn, true)
		SetActive(slot0_1._quitBtn, true)
		SetActive(slot0_1._shareBtn, false)
		onButton(slot0_1, slot0_1._continueBtn, function ()
			slot0_1:skip()

			slot0_1._stateFlag = slot0_0.STATE_CONTINUE
		end, SFX_CONFIRM)
		onButton(slot0_1, slot0_1._quitBtn, function ()
			slot0_1:skip()

			slot0_1._stateFlag = slot0_0.STATE_QUIT
		end, SFX_CONFIRM)
	end

	slot0_1._stateFlag = slot0_0.STATE_DEFEAT
end

slot0_0.onBackPressed = function(slot0)
	slot0:skip()
end

slot0_0.skip = function(slot0)
	local slot1
	for slot4, slot5 in ipairs(slot0._delayLeanList) do
		LeanTween.cancel(slot5)
	end

	if slot0._stateFlag == slot0_0.STATE_RANK_ANIMA then
		-- Nothing
	elseif slot0._stateFlag == slot0_0.STATE_REPORT then
		slot1 = slot0._conditionContainer.childCount

		while slot1 > 0 do
			SetActive(slot0._conditionContainer:GetChild(slot1 - 1), true)

			slot1 = slot1 - 1
		end

		SetActive(slot0._bg:Find("jieuan01/tips"), true)

		slot0._stateFlag = slot0_0.STATE_REPORTED
	elseif slot0._stateFlag == slot0_0.STATE_REPORTED then
		slot0:showRightBottomPanel()
	elseif slot0._stateFlag == slot0_0.STATE_DEFEAT then
		if slot0:isTotalClear() then
			slot0:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE, {
				goToNext = false
			})
		else
			slot0:displayDefeat()
		end
	elseif slot0._stateFlag == slot0_0.STATE_CONTINUE then
		slot0:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE, {
			goToNext = true
		})
	elseif slot0._stateFlag == slot0_0.STATE_QUIT or slot0._stateFlag == slot0_0.STATE_CLEAR then
		slot0:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE, {
			goToNext = false
		})
	end
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	LeanTween.cancel(go(slot0._tf))
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
