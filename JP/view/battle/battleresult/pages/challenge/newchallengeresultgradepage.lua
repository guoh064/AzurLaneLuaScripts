local slot0_0
slot0_0 = class("NewChallengeResultGradePage", import("..NewBattleResultGradePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.challenge = getProxy(ChallengeProxy):getUserChallengeInfo(slot0.contextData.mode)
	slot0.challengeExpire = getProxy(ChallengeProxy):userSeaonExpire(slot0.contextData.mode)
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

slot0_0.GetGetObjectives = function(slot0)
	local slot2
	slot2 = getProxy(ChallengeProxy):getUserChallengeInfo(slot0.contextData.mode)

	if slot2:getMode() == ChallengeProxy.MODE_INFINITE then
		return {}
	else
		slot3 = {}
		slot5, slot6 = NewBattleResultUtil.ColorObjective(true)

		table.insert(slot3, {
			text = setColorStr(i18n("challenge_combat_score", slot2:getLastScore()), slot6),
			icon = slot5
		})
		table.insert(slot3, {
			text = setColorStr(i18n("challenge_current_score", slot2:getScore()), slot6),
			icon = slot5
		})

		return slot3
	end
end

slot0_0.UpdateChapterName = function(slot0)
	local slot1
	slot1 = slot0.contextData

	if getProxy(ChallengeProxy):getUserChallengeInfo(slot1.mode) == ChallengeProxy.MODE_INFINITE then
		setText(slot0.gradeChapterName, pg.expedition_data_template[slot1.stageId].name .. " - ROUND " .. getProxy(ChallengeProxy):getUserChallengeInfo(slot1.mode):getLevel())
	else
		slot0_0.super.UpdateChapterName(slot0)
	end
end

slot0_0.LoadChallengeRes = function(slot0_1, slot1_1)
	local slot3
	slot3 = slot0_1.bgTr

	setActive(slot3:Find("ResultEffect/Tips"), false)
	LoadAnyAsync("BattleResultItems/Challenge", "", nil, function (slot0)
		if slot0_1.exited or IsNil(slot0) then
			if slot1_1 then
				slot1_1()
			end

			return
		end

		slot0_1:UpdateChallengeInfo(Object.Instantiate(slot0, slot0_1._tf).transform)

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.UpdateChallengeInfo = function(slot0, slot1)
	setText(slot1:Find("expire"), slot0.challengeExpire and i18n("challenge_expire_warn") or "")
	setText(findTF(slot1, "continue_btn/text"), i18n("battle_result_continue_battle"))
	setText(findTF(slot1, "quit_btn/text"), i18n("battle_result_quit_battle"))
	setText(findTF(slot1, "share_btn/text"), i18n("battle_result_share_battle"))

	slot0.continueBtn = findTF(slot1, "continue_btn")
	slot0.quitBtn = findTF(slot1, "quit_btn")
	slot0.shareBtn = findTF(slot1, "share_btn")
	slot2 = slot0:isTotalClear()

	SetActive(slot0.continueBtn, not slot2)
	SetActive(slot0.quitBtn, not slot2)
	SetActive(slot0.shareBtn, slot2)
end

slot0_0.RegisterEvent = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			slot0_0.super.RegisterEvent(slot0_1, slot0)
		end,
		function (slot0)
			removeOnButton(slot0_1._tf)
			slot0_1:LoadChallengeRes(slot0)
		end,
		function (slot0)
			slot0_1:RegisterChallengeEvent(slot1_1)
		end
	})
end

slot0_0.RegisterChallengeEvent = function(slot0_1, slot1_1)
	if slot0_1:isTotalClear() then
		onButton(slot0_1, slot0_1.shareBtn, function ()
			slot0_1:emit(NewBattleResultMediator.CHALLENGE_SHARE)
		end, SFX_CONFIRM)
		onButton(slot0_1, slot0_1._tf, slot1_1, SFX_CONFIRM)
	else
		onButton(slot0_1, slot0_1.continueBtn, function ()
			slot0_1:OnContinue(slot1_1)
		end, SFX_CONFIRM)
		onButton(slot0_1, slot0_1.quitBtn, function ()
			slot0_1:OnQuit(slot1_1)
		end, SFX_CONFIRM)
	end
end

slot0_0.OnContinue = function(slot0, slot1)
	if slot0:isFail() then
		slot1()
	else
		slot0.contextData.goToNext = true

		slot0:emit(NewBattleResultMediator.CHALLENGE_DEFEAT_SCENE, {
			callback = slot1
		})
	end
end

slot0_0.OnQuit = function(slot0, slot1)
	if slot0:isFail() then
		slot1()
	else
		slot0:emit(NewBattleResultMediator.CHALLENGE_DEFEAT_SCENE, {
			callback = slot1
		})
	end
end

return slot0_0
