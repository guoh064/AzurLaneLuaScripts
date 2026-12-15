local slot8, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0
slot0_0 = class("GuessForkGameView", import("..BaseMiniGameView"))
slot1_0 = {
	100,
	50
}
slot2_0 = {
	10
}
slot3_0 = {
	20
}
slot4_0 = {
	3,
	3,
	3,
	4,
	4,
	4,
	5,
	5,
	5,
	6,
	6,
	6,
	7,
	7,
	7,
	8,
	8,
	8,
	8,
	9,
	9,
	9,
	9,
	9,
	10,
	10,
	10,
	10,
	10,
	10,
	11,
	11,
	11,
	11,
	11,
	12
}
slot5_0 = {
	1000,
	200
}
slot6_0 = 10000
slot7_0 = 2
slot8 = 2
slot9_0 = "event:/ui/ddldaoshu2"
slot10_0 = "event:/ui/taosheng"
slot11_0 = "event:/ui/zhengque"
slot12_0 = "event:/ui/shibai"
slot13_0 = "backyard"
slot14_0 = {
	"Cup_B",
	"Cup_G",
	"Cup_P",
	"Cup_R",
	"Cup_Y"
}
slot15_0 = 3
slot16_0 = 0.5
slot17_0 = "Thinking_Loop"
slot18_0 = {
	"Select_L",
	"Select_M",
	"Select_R"
}
slot19_0 = {
	"Correct_L",
	"Correct_M",
	"Correct_R"
}
slot20_0 = {
	"Incorrect_L",
	"Incorrect_M",
	"Incorrect_R"
}
slot21_0 = "Manjuu_Correct"
slot22_0 = {
	"Ayanami",
	"Cheshire",
	"Eldridge",
	"Formidable",
	"Javelin",
	"Laffey",
	"LeMalin",
	"Merkuria",
	"PingHai",
	"Roon",
	"Saratoga",
	"Shiratsuyu",
	"Yukikaze",
	"Z23"
}

slot0_0.getUIName = function(slot0)
	return "GuessForkGameUI"
end

slot0_0.getBGM = function(slot0)
	return slot13_0
end

slot0_0.init = function(slot0_1)
	slot0_1.countUI = slot0_1._tf:Find("count_ui")
	slot0_1.countAnimator = slot0_1.countUI:Find("count_bg/count"):GetComponent(typeof(Animator))
	slot0_1.countDft = slot0_1.countUI:Find("count_bg/count"):GetComponent(typeof(DftAniEvent))

	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:startGame()
	end)

	slot0_1.pauseUI = slot0_1._tf:Find("pause_ui")
	slot0_1.resuemBtn = slot0_1.pauseUI:Find("box/sure_btn")

	setText(slot0_1.pauseUI:Find("box/content"), i18n("idolmaster_game_tip1"))

	slot0_1.exitUI = slot0_1._tf:Find("exit_ui")
	slot0_1.exitSureBtn = slot0_1.exitUI:Find("box/sure_btn")
	slot0_1.exitCancelBtn = slot0_1.exitUI:Find("box/cancel_btn")

	setText(slot0_1.exitUI:Find("box/content"), i18n("idolmaster_game_tip2"))

	slot0_1.endUI = slot0_1._tf:Find("end_ui")
	slot0_1.endSureBtn = slot0_1.endUI:Find("box/sure_btn")

	setText(slot0_1.endUI:Find("box/cur_score"), i18n("idolmaster_game_tip3"))

	slot0_1.endScoreTxt = slot0_1.endUI:Find("box/cur_score/score")
	slot0_1.newTag = slot0_1.endScoreTxt:Find("new")

	setText(slot0_1.endUI:Find("box/highest_score"), i18n("idolmaster_game_tip4"))

	slot0_1.highestScoreTxt = slot0_1.endUI:Find("box/highest_score/score")
	slot0_1.gameUI = slot0_1._tf:Find("game_ui")
	slot0_1.returnBtn = slot0_1.gameUI:Find("top/return_btn")
	slot0_1.pauseBtn = slot0_1.gameUI:Find("top/pause_btn")
	slot0_1.roundTxt = slot0_1.gameUI:Find("top/title/round/num")
	slot0_1.roundNum = 0
	slot0_1.curScoreTxt = slot0_1.gameUI:Find("top/title/score_title/score")
	slot0_1.curScore = 0

	setText(slot0_1.curScoreTxt, slot0_1.curScore)

	slot0_1.curTimeTxt = slot0_1.gameUI:Find("top/time_bg/time")
	slot0_1.curTime = 0

	setText(slot0_1.gameUI:Find("top/title/score_title"), i18n("idolmaster_game_tip5"))

	slot0_1.correctBar = slot0_1.gameUI:Find("correct_bar")
	slot0_1.failBar = slot0_1.gameUI:Find("fail_bar")
	slot0_1.manjuu = slot0_1.gameUI:Find("play/manjuu")
	slot0_1.manjuuAnimator = slot0_1.manjuu:GetComponent(typeof(Animator))
	slot0_1.manjuuDft = slot0_1.manjuu:GetComponent(typeof(DftAniEvent))
	slot0_1.result = slot0_1.gameUI:Find("result")
	slot0_1.resultAnimator = slot0_1.result:GetComponent(typeof(Animator))
	slot0_1.resultDft = slot0_1.result:GetComponent(typeof(DftAniEvent))
	slot0_1.scoreAni = slot0_1.gameUI:Find("score")
	slot0_1.cupContainer = slot0_1.gameUI:Find("cup_container")
	slot0_1.fork = slot0_1.gameUI:Find("fork")
	slot0_1.isGuessTime = false
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.pauseBtn, function ()
		setActive(slot0_1.pauseUI, true)
		slot0_1:pauseGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resuemBtn, function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.returnBtn, function ()
		setActive(slot0_1.exitUI, true)
		slot0_1:pauseGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exitSureBtn, function ()
		setActive(slot0_1.exitUI, false)
		slot0_1:enterResultUI()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exitCancelBtn, function ()
		setActive(slot0_1.exitUI, false)
		slot0_1:resumeGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endSureBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	eachChild(slot0_1.cupContainer, function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			if not slot0_1.isGuessTime then
				return
			end

			setActive(slot0_2:Find("select"), true)

			slot0_1.isGuessTime = false
			slot0_1.selectIndex = tonumber(string.gsub(slot0_2.name, "cup_", ""))

			slot0_1:endRound(slot0_1.selectIndex == slot0_1.forkIndex)
		end, SFX_PANEL)
	end)
	slot0_1:initGameData()
	setActive(slot0_1.countUI, true)
	slot0_1.countAnimator:Play("countDown")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot9_0)
end

slot0_0.initGameData = function(slot0)
	local slot2_1
	slot2_1 = slot14_0[math.random(#slot14_0)]

	eachChild(slot0.cupContainer, function (slot0_2)
		GetSpriteFromAtlasAsync("ui/minigameui/guessforkgameui", slot2_1, function (slot0)
			setImageSprite(slot0_2:Find("front"), slot0, true)
		end)
	end)

	slot0.forkIndex = math.random(slot15_0)
	slot0.selectIndex = nil
	slot0.roundNum = slot0.roundNum + 1

	setText(slot0.roundTxt, slot0.roundNum)

	slot0.curTime = slot3_0[slot0.roundNum] or slot3_0[#slot3_0]

	setText(slot0.curTimeTxt, slot0.curTime)
	setActive(slot0.result, false)
end

slot0_0.startGame = function(slot0_1)
	local slot1_1
	slot0_1.manjuuAnimator:Play(slot17_0)

	slot1_1 = slot4_0[slot0_1.roundNum]
	slot1_1 = slot1_1 or slot4_0[#slot4_0]

	slot0_1:playForkAni(function ()
		slot0_1:startSwap(slot1_1)
	end)

	slot0_1.gameStartFlag = true
end

slot0_0.playForkAni = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.cupContainer
	slot2 = slot2:Find("cup_" .. slot0_1.forkIndex)

	setParent(slot0_1.fork, slot2:Find("fork_node"), false)
	setLocalScale(slot0_1.fork, Vector3.one)
	setLocalPosition(slot0_1.fork, Vector3(0, 50, 0))
	setActive(slot0_1.fork, true)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:managedTween(LeanTween.moveY, function ()
			setActive(slot0_1.fork, false)

			if slot1_1 then
				slot1_1()
			end
		end, slot0_1.fork, -20, slot16_0):setEase(LeanTweenType.linear)
	end, 0.5, nil)
end

slot0_0.startSwap = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	if slot1_1 < 1 then
		slot0_1.isGuessTime = true

		slot0_1:startTimer()

		return
	end

	slot2 = {
		1,
		2,
		3
	}

	table.remove(slot2, math.random(#slot2))

	slot4 = slot0_1.cupContainer
	slot5 = slot0_1.cupContainer

	slot0_1:swapCup(slot4:Find("cup_" .. slot2[1]), slot5:Find("cup_" .. slot2[2]), function ()
		slot0_1:startSwap(slot1_1 - 1)
	end)
end

slot0_0.swapCup = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot6, slot7, slot8
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot10_0)

	slot4 = slot5_0[1] + (slot0.roundNum - 1) * slot5_0[2]
	slot6 = slot2.anchoredPosition
	slot7 = slot1.anchoredPosition
	slot8 = math.abs(slot6.x - slot7.x) / (slot4 < slot6_0 and slot4 or slot6_0)

	slot0:managedTween(LeanTween.moveX, nil, slot1, slot6.x, slot8):setEase(LeanTweenType.linear)
	slot0:managedTween(LeanTween.moveX, function ()
		if slot3_1 then
			slot3_1()
		end
	end, slot2, slot7.x, slot8):setEase(LeanTweenType.linear)
end

slot0_0.startTimer = function(slot0_1)
	local slot1
	slot1 = slot0_1.curTime
	slot0_1.timer = Timer.New(function ()
		slot0_1.curTime = slot0_1.curTime - 1

		if slot0_1.curTime <= 0 then
			slot0_1:endRound(false)
		end

		setText(slot0_1.curTimeTxt, slot0_1.curTime)
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.stopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.pauseGame = function(slot0)
	slot0:pauseManagedTween()

	if slot0.timer then
		slot0.timer:Pause()
	end

	slot0.manjuuAnimator.speed = 0
	slot0.resultAnimator.speed = 0
end

slot0_0.resumeGame = function(slot0)
	slot0:resumeManagedTween()

	if slot0.timer then
		slot0.timer:Resume()
	end

	slot0.manjuuAnimator.speed = 1
	slot0.resultAnimator.speed = 1
end

slot0_0.endRound = function(slot0, slot1)
	slot0:stopTimer()

	if slot0.selectIndex then
		slot0:playManjuuAni(slot1)
	else
		slot0:playTimeOutAni()
		slot0:endGame()
	end
end

slot0_0.playManjuuAni = function(slot0_1, slot1_1)
	local slot5, slot2_1, slot4_1
	slot2_1 = slot0_1.cupContainer
	slot2_1 = slot2_1:Find("cup_" .. slot0_1.selectIndex)
	slot4_1 = (slot2_1.anchoredPosition.x + 480) / 480 + 1
	slot5 = slot0_1.manjuuAnimator

	slot5:Play(slot18_0[slot4_1])

	slot5 = slot0_1.manjuuDft

	slot5:SetEndEvent(function ()
		slot0_1.manjuuDft:SetEndEvent(nil)
		setActive(slot2_1:Find("select"), false)
		slot0_1.manjuuAnimator:Play(slot1_1 and slot19_0[slot4_1] or slot20_0[slot4_1])
		slot0_1:playResultAni(slot1_1)
	end)
end

slot0_0.playResultAni = function(slot0_1, slot1)
	local slot3, slot4
	setParent(slot0_1.result, slot0_1.cupContainer:Find("cup_" .. slot0_1.selectIndex):Find("result_node"), false)
	setLocalScale(slot0_1.result, Vector3.one)
	setLocalPosition(slot0_1.result, Vector3.zero)
	setActive(slot0_1.result, true)

	if slot1 then
		slot3 = pg.CriMgr.GetInstance()

		slot3:PlaySoundEffect_V3(slot11_0)

		slot3 = slot0_1.resultAnimator

		slot3:Play(slot21_0)

		slot3 = slot0_1.resultDft

		slot3:SetEndEvent(function ()
			slot0_1.resultDft:SetEndEvent(nil)
			slot0_1:showCorrectBar()
		end)
	else
		slot3 = pg.CriMgr.GetInstance()

		slot3:PlaySoundEffect_V3(slot12_0)

		slot4 = slot0_1.resultAnimator

		slot4:Play(slot22_0[math.random(#slot22_0)])

		slot4 = slot0_1.resultDft

		slot4:SetEndEvent(function ()
			slot0_1.resultDft:SetEndEvent(nil)
			slot0_1:endGame()
		end)
	end
end

slot0_0.showCorrectBar = function(slot0_1)
	local slot1, slot2, slot4_1
	setActive(slot0_1.correctBar, true)

	slot1 = slot1_0[1] + (slot0_1.roundNum - 1) * slot1_0[2]
	slot0_1.curScore = slot0_1.curScore + slot1

	setText(slot0_1.curScoreTxt, slot0_1.curScore)
	setLocalPosition(slot0_1.scoreAni, Vector3(0, 250, 0))
	setText(slot0_1.scoreAni, "+" .. slot1)
	setActive(slot0_1.scoreAni, true)
	LeanTween.moveY(slot0_1.scoreAni, 300, 1):setOnComplete(System.Action(function ()
		setActive(slot0_1.scoreAni, false)
	end))

	slot2 = 0.5
	slot4_1 = slot0_1.curScore + (slot2_0[slot0_1.roundNum] or slot2_0[#slot2_0]) * slot0_1.curTime

	LeanTween.value(go(slot0_1.curScoreTxt), slot0_1.curScore, slot4_1, slot2):setOnUpdate(System.Action_float(function (slot0)
		setText(slot0_1.curScoreTxt, math.ceil(slot0))
	end)):setOnComplete(System.Action(function ()
		slot0_1.curScore = slot4_1

		setText(slot0_1.curScoreTxt, slot0_1.curScore)
	end))
	LeanTween.value(go(slot0_1.curTimeTxt), slot0_1.curTime, 0, slot2):setOnUpdate(System.Action_float(function (slot0)
		setText(slot0_1.curTimeTxt, math.ceil(slot0))
	end)):setOnComplete(System.Action(function ()
		slot0_1.curScore = slot4_1

		setText(slot0_1.curTimeTxt, 0)
	end))
	onButton(slot0_1, slot0_1.correctBar, function ()
		setActive(slot0_1.correctBar, false)
		setActive(slot0_1.scoreAni, false)
		slot0_1:initGameData()
		slot0_1:startGame()
	end, SFX_PANEL)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		if isActive(slot0_1.correctBar) then
			triggerButton(slot0_1.correctBar)
		end
	end, slot7_0, nil)
end

slot0_0.playTimeOutAni = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.cupContainer
	slot1 = slot1:Find("cup_" .. slot0_1.forkIndex)

	setParent(slot0_1.result, slot1:Find("result_node"), false)
	setLocalScale(slot0_1.result, Vector3.one)
	setLocalPosition(slot0_1.result, Vector3.zero)
	setActive(slot0_1.result, true)

	slot2 = slot0_1.resultAnimator

	slot2:Play(slot21_0)

	slot2 = slot0_1.resultDft

	slot2:SetEndEvent(function ()
		slot0_1.resultDft:SetEndEvent(nil)
	end)
end

slot0_0.endGame = function(slot0_1)
	setActive(slot0_1.failBar, true)
	onButton(slot0_1, slot0_1.failBar, function ()
		setActive(slot0_1.failBar, false)
		slot0_1:enterResultUI()
	end, SFX_PANEL)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		if isActive(slot0_1.failBar) then
			triggerButton(slot0_1.failBar)
		end
	end, slot7_0, nil)
end

slot0_0.enterResultUI = function(slot0)
	local slot1, slot2
	slot0.gameStartFlag = false

	setActive(slot0.endUI, true)
	setText(slot0.endScoreTxt, slot0.curScore)

	slot1 = slot0:GetMGData():GetRuntimeData("elements")

	if slot1 and true then
		slot2 = #slot1 > 0 and slot1[1]

		if not slot2 then
			slot2 = 0
		end
	end

	setActive(slot0.newTag, slot2 < slot0.curScore)

	if slot2 <= slot0.curScore then
		slot0:StoreDataToServer({
			slot0.curScore
		})
	end

	setText(slot0.highestScoreTxt, slot2)

	if slot0:GetMGHubData().count > 0 then
		slot0:SendSuccess(0)
	end
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	local slot2
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot2 = slot0:GetMGHubData()

		if slot2.ultimate == 0 and slot2:getConfig("reward_need") <= slot2.usedtime then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = slot2.id,
				cmd = MiniGameOPCommand.CMD_ULTIMATE,
				args1 = {}
			})
		end
	end
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		setActive(slot0.exitUI, true)
		slot0:pauseGame()
	end
end

return slot0_0
