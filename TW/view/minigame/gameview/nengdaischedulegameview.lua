local slot6, slot8, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot7_0, slot9_0, slot10_0, slot11_0
slot0_0 = class("NengDaiScheduleGameView", import("view.base.BaseUI"))
slot1_0 = 70
slot2_0 = 105
slot3_0 = 3
slot4_0 = 10
slot5_0 = 2
slot6 = 7
slot7_0 = {
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12
}
slot8 = {
	"read",
	"draw",
	"study",
	"dance",
	"volleyball",
	"run",
	"clean",
	"cook",
	"washClothes",
	"game",
	"walk",
	"sleep"
}
slot9_0 = {
	"study",
	"study",
	"study",
	"sport",
	"sport",
	"sport",
	"housework",
	"housework",
	"housework",
	"entertainment",
	"entertainment",
	"entertainment"
}
slot10_0 = {
	"阅读",
	"画画",
	"学习",
	"舞蹈",
	"排球",
	"跑步",
	"打扫",
	"做饭",
	"洗衣服",
	"游戏",
	"散步",
	"睡觉"
}
slot11_0 = {
	study = "学习",
	sport = "运动",
	housework = "家务",
	entertainment = "娱乐"
}

slot0_0.getUIName = function(slot0)
	return "NengDaiScheduleGameView"
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:readyStart()
	slot0:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
		operationCode = "GAME_READY",
		miniGameId = slot1_0
	})
end

slot0_0.initData = function(slot0_1)
	local slot1, slot5
	slot1 = Application.targetFrameRate
	slot1 = slot1 or 60

	if slot1 > 60 then
		slot1 = 60
	end

	slot0_1.stepCount = 1 / slot1 * 0.9
	slot0_1.realTimeStartUp = Time.realtimeSinceStartup
	slot5 = -1
	slot0_1.timer = Timer.New(function ()
		if slot0_1.stepCount < Time.realtimeSinceStartup - slot0_1.realTimeStartUp then
			slot0_1:onTimer()

			slot0_1.realTimeStartUp = Time.realtimeSinceStartup
		end
	end, 1 / slot1, slot5)

	for slot5 = 1, #slot10_0 do
		slot10_0[slot5] = i18n("dorm3d_nengdai_minigame_behavior" .. slot5)
	end

	slot11_0.study = i18n("dorm3d_nengdai_minigame_behavior_type1")
	slot11_0.sport = i18n("dorm3d_nengdai_minigame_behavior_type2")
	slot11_0.housework = i18n("dorm3d_nengdai_minigame_behavior_type3")
	slot11_0.entertainment = i18n("dorm3d_nengdai_minigame_behavior_type4")
end

slot0_0.onTimer = function(slot0)
	local slot1
	slot0.deltaTime = Time.realtimeSinceStartup - slot0.realTimeStartUp

	if not slot0.startSettlement then
		slot0.gameTime = slot0.gameTime - slot0.deltaTime
		slot0.gameStepTime = slot0.gameStepTime + slot0.deltaTime

		if slot0.gameTime < 0 then
			slot0.gameTime = 0
		end
	end

	if slot0.showFlag then
		slot0.showTime = slot0.showTime + slot0.deltaTime

		if slot3_0 <= slot0.showTime then
			slot0.showTime = slot0.showTime - slot3_0

			slot0:ChangeMotion()
		end
	end

	if slot0.chooseFlag then
		slot0.chooseTime = slot0.chooseTime - slot0.deltaTime

		if slot0.chooseTime <= 0 then
			if #slot0.playerChoosedScheduleList < 3 * slot0.round then
				for slot4 = #slot0.playerChoosedScheduleList + 1, 3 * slot0.round do
					slot0.playerChoosedScheduleList[slot4] = 0
				end
			end

			slot0:ChangeMotion()
		end
	end

	if slot0.roundSettleFlag then
		slot0.roundSettleTime = slot0.roundSettleTime + slot0.deltaTime

		if slot5_0 <= slot0.roundSettleTime then
			slot0.roundSettleTime = slot0.roundSettleTime - slot5_0

			slot0:ChangeMotion()
		end
	end

	slot1 = math.ceil(slot0.gameTime)

	setText(slot0.gameUITime, string.format("%02d", math.floor(slot1 / 60)) .. ":" .. string.format("%02d", slot1 % 60))
	slot0:GamingLogic()

	if slot0.gameTime <= 0 then
		slot0:onGameOver()
	end
end

slot0_0.initUI = function(slot0_1)
	local slot1, slot4, slot5
	slot0_1.bgTf = slot0_1._tf:Find("bg")
	slot0_1.clickMask = slot0_1._tf:Find("clickMask")
	slot0_1.gameUI = slot0_1._tf:Find("ui/gameUI")
	slot0_1.gameTop = slot0_1.gameUI:Find("top")
	slot0_1.gameUIScore = slot0_1.gameTop:Find("score/text")
	slot0_1.gameUITime = slot0_1.gameTop:Find("time/text")
	slot0_1.gameUILeave = slot0_1.gameUI:Find("btnLeave")

	setActive(slot0_1.gameTop, false)
	onButton(slot0_1, slot0_1.gameUILeave, function ()
		slot0_1:checkGameExit()
	end, SFX_PANEL)

	slot0_1.gamingUI = slot0_1._tf:Find("gamingUI")
	slot0_1.gamingShow = slot0_1.gamingUI:Find("show")
	slot0_1.gamingChoose = slot0_1.gamingUI:Find("choose")
	slot0_1.gamingSettlement = slot0_1.gamingUI:Find("settlement")

	setActive(slot0_1.gamingShow, true)
	setActive(slot0_1.gamingChoose, true)
	setActive(slot0_1.gamingSettlement, false)
	setActive(slot0_1.gamingUI, false)
	setText(slot0_1.gamingSettlement:Find("dayList/Monday"), i18n("dorm3d_nengdai_minigame_day1"))
	setText(slot0_1.gamingSettlement:Find("dayList/Tuesday"), i18n("dorm3d_nengdai_minigame_day2"))
	setText(slot0_1.gamingSettlement:Find("dayList/Wednesday"), i18n("dorm3d_nengdai_minigame_day3"))
	setText(slot0_1.gamingSettlement:Find("dayList/Thursday"), i18n("dorm3d_nengdai_minigame_day4"))
	setText(slot0_1.gamingSettlement:Find("dayList/Friday"), i18n("dorm3d_nengdai_minigame_day5"))
	setText(slot0_1.gamingSettlement:Find("dayList/Saturday"), i18n("dorm3d_nengdai_minigame_day6"))
	setText(slot0_1.gamingSettlement:Find("dayList/Sunday"), i18n("dorm3d_nengdai_minigame_day7"))
	setText(slot0_1.gamingChoose:Find("state1"), i18n("dorm3d_nengdai_minigame_remember"))

	slot4 = "dorm3d_nengdai_minigame_choose"

	setText(slot0_1.gamingChoose:Find("state2/text"), i18n(slot4))

	for slot4 = 0, 8 do
		slot5 = slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot4):GetChild(0)

		for slot9 = 0, 11 do
			setText(slot5:GetChild(slot9):GetChild(0), slot10_0[slot9 + 1])
		end
	end

	slot1 = slot0_1._tf
	slot0_1.count = slot1:Find("count")

	setActive(slot0_1.count, true)

	slot1 = slot0_1.count
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetEndEvent(function ()
		slot0_1:gameStart()
	end)
end

slot0_0.GamingLogic = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot10
	if not slot0_1.hasDone then
		slot0_1.hasDone = true

		if slot0_1.showFlag then
			setActive(slot0_1.gamingChoose:Find("state1"), true)
			setActive(slot0_1.gamingChoose:Find("state2"), false)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0), true, 1)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0), true, 1)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0), true, 1)
			slot0_1:SetScheduleFrame(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0), "")
			slot0_1:SetScheduleFrame(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0), "")
			slot0_1:SetScheduleFrame(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0), "")

			slot4 = "dorm3d_nengdai_minigame_day" .. slot0_1.round

			setText(slot0_1.gamingShow:Find("day"), i18n(slot4))

			for slot4 = 0, 6 do
				setActive(slot0_1.gamingShow:Find("dayEng"):GetChild(slot4), slot4 + 1 == slot0_1.round)
			end

			for slot4 = 0, 8 do
				slot0_1:SetScheduleFrame(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot4):GetChild(0), "")
			end

			for slot4 = 0, 8 do
				slot0_1:ShowSchedule(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot4):GetChild(0), false)
			end

			setActive(slot0_1.gamingShow:Find("scoreAdd"), false)
		elseif slot0_1.chooseFlag then
			setActive(slot0_1.gamingChoose:Find("state1"), false)
			setActive(slot0_1.gamingChoose:Find("state2"), true)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0), true, 0, 0)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0), true, 0, 0)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0), true, 0, 0)

			slot1 = {}
			slot2 = {
				0,
				1,
				2,
				3,
				4,
				5,
				6,
				7,
				8
			}

			while #slot1 < 3 do
				local slot7_1
				slot7_1 = slot2

				table.insert(slot1, table.remove(slot7_1, math.random(#slot2)))
			end

			slot3 = 1

			for slot7_1 = 0, 8 do
				if table.contains(slot1, slot7_1) then
					slot0_1:ShowSchedule(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot7_1):GetChild(0), true, 2, slot0_1.showScheduleList[3 * (slot0_1.round - 1) + slot3])

					slot3 = slot3 + 1
				else
					slot0_1:ShowSchedule(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot7_1):GetChild(0), true, 2)
				end

				slot10 = slot0_1.gamingChoose
				slot10 = slot10:Find("scheduleList")

				onButton(slot0_1, slot10:GetChild(slot7_1), function ()
					if not slot0_1:IsShowing(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0)) then
						slot0_1:ShowSchedule(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0), true, 3, slot0_1.chooseScheduleList[slot7_1 + 1])
						slot0_1:SetScheduleFrame(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot7_1):GetChild(0), "morningChoose")
					elseif not slot0_1:IsShowing(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0)) then
						slot0_1:ShowSchedule(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0), true, 3, slot0_1.chooseScheduleList[slot7_1 + 1])
						slot0_1:SetScheduleFrame(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot7_1):GetChild(0), "noonChoose")
					elseif not slot0_1:IsShowing(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0)) then
						slot0_1:ShowSchedule(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0), true, 3, slot0_1.chooseScheduleList[slot7_1 + 1])
						slot0_1:SetScheduleFrame(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot7_1):GetChild(0), "nightChoose")
						slot0_1:ChangeMotion()
					end

					removeOnButton(slot0_1.gamingChoose:Find("scheduleList"):GetChild(slot7_1))
				end, SFX_PANEL)
			end
		elseif slot0_1.roundSettleFlag then
			setActive(slot0_1.gamingChoose:Find("state1"), false)
			setActive(slot0_1.gamingChoose:Find("state2"), false)
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0), true, 0, slot0_1.showScheduleList[3 * (slot0_1.round - 1) + 1])
			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0), true, 0, slot0_1.showScheduleList[3 * (slot0_1.round - 1) + 2])

			slot5 = 0

			slot0_1:ShowSchedule(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0), true, slot5, slot0_1.showScheduleList[3 * (slot0_1.round - 1) + 3])

			slot1 = 0

			for slot5 = 1, 3 do
				slot6 = "wrong"

				if slot0_1.showScheduleList[3 * (slot0_1.round - 1) + slot5] == slot0_1.playerChoosedScheduleList[3 * (slot0_1.round - 1) + slot5] then
					slot1 = slot1 + 100
					slot6 = "right"
				end

				if slot5 == 1 then
					slot0_1:SetScheduleFrame(slot0_1.gamingShow:Find("morningSchedule"):GetChild(0), slot6)
				elseif slot5 == 2 then
					slot0_1:SetScheduleFrame(slot0_1.gamingShow:Find("noonSchedule"):GetChild(0), slot6)
				elseif slot5 == 3 then
					slot0_1:SetScheduleFrame(slot0_1.gamingShow:Find("nightSchedule"):GetChild(0), slot6)
				end
			end

			slot0_1.scoreNum = slot0_1.scoreNum + slot1

			setText(slot0_1.gameUIScore, slot0_1.scoreNum)

			slot5 = "scoreAdd"

			setActive(slot0_1.gamingShow:Find(slot5), true)

			for slot5 = 0, 3 do
				setActive(slot0_1.gamingShow:Find("scoreAdd"):GetChild(slot5), slot1 == 100 * slot5)
			end

			slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
				operationCode = "ROUND_RESULT",
				success = slot1 >= 200,
				miniGameId = slot1_0
			})
		end
	end

	if slot0_1.showFlag then
		setSlider(slot0_1.gamingChoose:Find("timeSlider"), 0, slot3_0, slot3_0 - slot0_1.showTime)
	end

	if slot0_1.chooseFlag then
		setText(slot0_1.gamingChoose:Find("state2/chooseTime"), math.ceil(slot0_1.chooseTime))
		setSlider(slot0_1.gamingChoose:Find("timeSlider"), 0, slot4_0, slot0_1.chooseTime)
	end
end

slot0_0.ChangeMotion = function(slot0)
	if slot0.showFlag then
		slot0.hasDone = false
		slot0.showFlag = false
		slot0.chooseFlag = true
		slot0.roundSettleFlag = false
		slot0.chooseTime = 10

		table.insertto(slot0.RandomPool, slot7_0)
	elseif slot0.chooseFlag then
		slot0.hasDone = false
		slot0.showFlag = false
		slot0.chooseFlag = false
		slot0.roundSettleFlag = true
	elseif slot0.roundSettleFlag then
		if slot0.round == 7 then
			slot0:onGameOver()
		else
			slot0.hasDone = false
			slot0.showFlag = true
			slot0.chooseFlag = false
			slot0.roundSettleFlag = false
			slot0.round = slot0.round + 1
			slot0.chooseScheduleList = {}
			slot0.RandomPool = Clone(slot7_0)
		end
	end
end

slot0_0.ShowSchedule = function(slot0, slot1, slot2, slot3, slot4)
	if slot2 then
		if not slot4 then
			slot5 = math.random(#slot0.RandomPool)
			slot4 = slot0.RandomPool[slot5]

			table.remove(slot0.RandomPool, slot5)
		end

		if slot3 == 1 then
			table.insert(slot0.showScheduleList, slot4)
		end

		if slot3 == 2 then
			table.insert(slot0.chooseScheduleList, slot4)
		end

		if slot3 == 3 then
			table.insert(slot0.playerChoosedScheduleList, slot4)
		end

		for slot8 = 0, 11 do
			setActive(slot1:GetChild(slot8), slot8 == slot4 - 1)
		end

		setActive(slot1:GetChild(12), false)

		if slot4 == 0 then
			setActive(slot1:GetChild(12), true)
		end
	else
		setActive(slot1:GetChild(12), true)
	end
end

slot0_0.SetScheduleFrame = function(slot0, slot1, slot2)
	for slot6 = 13, slot1.childCount - 1 do
		setActive(slot1:GetChild(slot6), slot1:GetChild(slot6).name == slot2)
	end
end

slot0_0.IsShowing = function(slot0, slot1)
	return not isActive(slot1:GetChild(12))
end

slot0_0.readyStart = function(slot0)
	slot0.scoreNum = 0
	slot0.gameTime = slot2_0
	slot0.gameStepTime = 0
	slot0.showTime = 0
	slot0.roundSettleTime = 0
	slot0.hasDone = false
	slot0.showFlag = true
	slot0.chooseFlag = false
	slot0.roundSettleFlag = false
	slot0.showScheduleList = {}
	slot0.chooseScheduleList = {}
	slot0.playerChoosedScheduleList = {}
	slot0.RandomPool = Clone(slot7_0)
	slot0.round = 1

	slot0.count:GetComponent(typeof(Animator)):Play("count")
end

slot0_0.gameStart = function(slot0)
	slot0.gameStartFlag = true

	setActive(slot0.count, false)
	setActive(slot0.gameTop, true)
	setActive(slot0.gamingUI, true)
	setText(slot0.gameUIScore, slot0.scoreNum)
	slot0:timerStart()
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.realTimeStartUp = Time.realtimeSinceStartup

		slot0.timer:Start()
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.pauseGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	slot0:timerStart()
end

slot0_0.onGameOver = function(slot0_1)
	slot0_1:timerStop()
	setActive(slot0_1.clickMask, true)
	setActive(slot0_1.gameTop, false)
	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:GameSettlement()
		slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
			operationCode = "GAME_RESULT",
			score = slot0_1.scoreNum,
			miniGameId = slot1_0
		})
	end))
end

slot0_0.GameSettlement = function(slot0)
	local slot1, slot2, slot3
	setActive(slot0.gamingShow, false)
	setActive(slot0.gamingChoose, false)
	setActive(slot0.gamingSettlement, true)

	for slot4 = 0, 20 do
		slot0:ShowSchedule(slot0.gamingSettlement:Find("scheduleResultList"):GetChild(slot4):GetChild(0), true, 0, slot0.playerChoosedScheduleList[slot4 + 1])
	end

	slot0.scoreNum = slot0.scoreNum + 10 * math.ceil(slot0.gameTime)

	setText(slot0.gamingSettlement:Find("currentScore/Text"), slot0.scoreNum)

	slot1 = getProxy(PlayerProxy):getPlayerId()
	slot2 = PlayerPrefs.GetInt("mg_score_" .. tostring(slot1) .. "_" .. slot1_0)
	slot2 = slot2 or 0

	setActive(slot0.gamingSettlement:Find("currentScore/new"), slot2 < slot0.scoreNum)

	if slot2 < slot0.scoreNum then
		PlayerPrefs.SetInt("mg_score_" .. tostring(slot1) .. "_" .. slot1_0, slot0.scoreNum)
	end

	setText(slot0.gamingSettlement:Find("highestScore/Text"), slot2)

	slot3 = math.ceil(slot0.gameTime)

	setText(slot0.gamingSettlement:Find("remainingTime/Text"), string.format("%02d", math.floor(slot3 / 60)) .. ":" .. string.format("%02d", slot3 % 60))
	setText(slot0.gamingSettlement:Find("result/Text"), slot0:GetEvaluation())
end

slot0_0.GetEvaluation = function(slot0)
	local slot1, slot2, slot8
	slot1 = {
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	}
	slot2 = {
		study = 0,
		sport = 0,
		housework = 0,
		entertainment = 0
	}

	for slot6, slot7 in ipairs(slot0.playerChoosedScheduleList) do
		if slot7 ~= 0 then
			slot1[slot7] = slot1[slot7] + 1
			slot8 = slot9_0[slot7]
			slot2[slot8] = slot2[slot8] + 1
		end
	end

	for slot6, slot7 in ipairs(slot1) do
		if slot7 > 16 then
			return slot10_0[slot6] .. i18n("dorm3d_nengdai_minigame_evaluate2")
		elseif slot7 > 11 then
			return slot10_0[slot6] .. i18n("dorm3d_nengdai_minigame_evaluate1")
		end
	end

	for slot6, slot7 in pairs(slot2) do
		if slot7 > 20 then
			return i18n("dorm3d_nengdai_minigame_evaluate4") .. slot11_0[slot6]
		elseif slot7 > 11 then
			return i18n("dorm3d_nengdai_minigame_evaluate3") .. slot11_0[slot6]
		end
	end

	return i18n("dorm3d_nengdai_minigame_evaluate5")
end

slot0_0.checkGameExit = function(slot0_1)
	local slot1
	if not slot0_1.gameStartFlag then
		slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
			operationCode = "GAME_CLOSE",
			doTrack = true,
			miniGameId = slot1_0
		})
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0_1.gameStop then
			return
		end

		slot0_1:pauseGame()

		if slot0_1.contextData.isDorm3d then
			slot1 = pg.NewStyleMsgboxMgr.GetInstance()

			slot1:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
				contentText = i18n("mini_game_leave"),
				onConfirm = function ()
					slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
						operationCode = "GAME_CLOSE",
						doTrack = false,
						miniGameId = slot1_0
					})
					slot0_1:emit(slot0_0.ON_BACK_PRESSED)
				end,
				onClose = function ()
					slot0_1:resumeGame()
				end
			})
		else
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("mini_game_leave"),
				onYes = function ()
					slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
						operationCode = "GAME_CLOSE",
						doTrack = false,
						miniGameId = slot1_0
					})
					slot0_1:emit(slot0_0.ON_BACK_PRESSED)
				end,
				onNo = function ()
					slot0_1:resumeGame()
				end
			})
		end
	end
end

slot0_0.getMiniGameData = function(slot0)
	if not slot0._mgData then
		slot0._mgData = getProxy(MiniGameProxy):GetMiniGameData(slot1_0)
	end

	return slot0._mgData
end

slot0_0.onBackPressed = function(slot0)
	slot0:checkGameExit()
end

slot0_0.willExit = function(slot0)
	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.timer = nil
end

return slot0_0
