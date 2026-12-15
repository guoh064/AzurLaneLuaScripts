local slot0, slot1_0
slot0 = class("ToLoveGameView", import("..BaseMiniGameView"))
slot1_0 = import("view.miniGame.gameView.ToLoveGame.ToLoveGameVo")

slot0.getUIName = function(slot0)
	return "ToLoveGameUI"
end

slot0.didEnter = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:initEvent()
	slot0:changeBgm(ToLoveGameConst.bgm_type_menu)
end

slot0.initData = function(slot0_1)
	local slot1
	slot1_0.Init(slot0_1:GetMGData().id, slot0_1:GetMGHubData().id)

	if slot1_0.frameRate > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)

	slot0_1:GetTaskData()
end

slot0.initUI = function(slot0)
	slot0:initMenuUI()
	slot0:initGamingUI()
	slot0:initPopUI()

	slot0.clickMask = slot0._tf:Find("clickMask")
end

slot0.initMenuUI = function(slot0_1)
	slot0_1.menuUI = slot0_1._tf:Find("ui/menuUI")
	slot0_1.menuBack = slot0_1.menuUI:Find("btnBack")
	slot0_1.menuHome = slot0_1.menuUI:Find("btnHome")
	slot0_1.menuHighestScoreText = slot0_1.menuUI:Find("highestScore/Text")
	slot0_1.menuRule = slot0_1.menuUI:Find("btnRule")
	slot0_1.menuStart = slot0_1.menuUI:Find("btnStart")
	slot0_1.menuRank = slot0_1.menuUI:Find("btnRank")
	slot0_1.menuBuff = slot0_1.menuUI:Find("btnBuff")
	slot0_1.menuTask = slot0_1.menuUI:Find("btnTask")
	slot0_1.menuLastTimesText = slot0_1.menuUI:Find("lastTimes/desc")
	slot0_1.menuAwardList = UIItemList.New(slot0_1.menuUI:Find("awardsScrollView/Viewport/Content"), slot0_1.menuUI:Find("awardsScrollView/Viewport/Content/award"))
	slot0_1.menuStartTip = slot0_1.menuStart:Find("tip")
	slot0_1.menuBuffTip = slot0_1.menuBuff:Find("tip")
	slot0_1.menuTaskTip = slot0_1.menuTask:Find("tip")

	setText(slot0_1.menuUI:Find("awards/Text"), i18n("tolovegame_join_reward"))
	slot0_1.menuUI:Find("title"):GetComponent(typeof(Image)):SetNativeSize()
	slot0_1.menuUI:Find("desc"):GetComponent(typeof(Image)):SetNativeSize()
	setActive(slot0_1.menuUI, true)
	onButton(slot0_1, slot0_1.menuBack, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.menuHome, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)

	if slot0_1:GetMGHubData().highScores[slot1_0.game_id] and slot0_1:GetMGHubData().highScores[slot1_0.game_id][1] then
		slot1_0.highestScore = slot0_1:GetMGHubData().highScores[slot1_0.game_id][1]
	end

	setText(slot0_1.menuHighestScoreText, slot1_0.highestScore)
	onButton(slot0_1, slot0_1.menuRule, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[ToLoveGameConst.rule_tip].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.menuStart, function ()
		slot0_1:readyStart()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.menuRank, function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:ShowRank()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.menuBuff, function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:ShowBuff()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.menuTask, function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:ShowTask()
	end, SFX_PANEL)
	setText(slot0_1.menuLastTimesText, slot0_1:GetMGHubData().count)
	slot0_1:UpdateMenuAwardList()
	setActive(slot0_1.menuStartTip, slot0_1:GetMGHubData().count > 0)
	setActive(slot0_1.menuBuffTip, slot0_1:ShouldShowBuffTip())
	setActive(slot0_1.menuTaskTip, slot0_1.canGetAward)
end

slot0.UpdateMenuAwardList = function(slot0_1)
	slot0_1.menuAwardList:make(function (slot0, slot1, slot2)
		local slot3, slot6, slot4_2
		slot3 = slot1_0.drop[slot1 + 1]
		slot4_2 = {
			type = slot3[1],
			id = slot3[2],
			count = slot3[3]
		}

		updateDrop(slot2, slot4_2)
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot4_2)
		end, SFX_PANEL)

		slot6 = slot0_1:GetMGHubData().usedtime

		setActive(slot2:Find("lock"), slot1 + 1 > slot0_1:GetMGHubData().count + slot6)
		setActive(slot2:Find("got"), slot6 >= slot1 + 1)
	end)
	slot0_1.menuAwardList:align(#slot1_0.drop)
end

slot0.ShouldShowBuffTip = function(slot0)
	slot0.unlockBuffCount = 0

	for slot5, slot6 in ipairs(slot1_0.GetBuffList(slot0:GetMGHubData())) do
		if slot6[3] == "" then
			slot0.unlockBuffCount = slot0.unlockBuffCount + 1
		end
	end

	if slot0.unlockBuffCount ~= PlayerPrefs.GetInt("toLoveGameBuffCount", 0) then
		return true
	end

	return false
end

slot0.initGamingUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.gamingUI = slot1:Find("ui/gamingUI")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingBack = slot1:Find("back")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingPause = slot1:Find("pause")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingScoreText = slot1:Find("bgScore/score")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingTimeText = slot1:Find("bgTime/time")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingBuff = slot1:Find("buff")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingOperationArea = slot1:Find("operationArea")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingUp = slot1:Find("operationArea/up")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingDown = slot1:Find("operationArea/down")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingLeft = slot1:Find("operationArea/left")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingRight = slot1:Find("operationArea/right")
	slot1 = slot0_1.gamingUI
	slot0_1.gamingMap = slot1:Find("map")

	setActive(slot0_1.gamingUI, false)
	setActive(slot0_1.gamingOperationArea, false)
	onButton(slot0_1, slot0_1.gamingBack, function ()
		if not slot1_0.startSettlement then
			slot0_1:pauseGame()
			setActive(slot0_1.leaveUI, true)
			setActive(slot0_1.gamingBack, false)
			setActive(slot0_1.gamingPause, false)
			setActive(slot0_1.gamingOperationArea, false)
			setActive(slot0_1.gamingBuff, false)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gamingPause, function ()
		if not slot1_0.startSettlement then
			slot0_1:pauseGame()
			setActive(slot0_1.pauseUI, true)
			setActive(slot0_1.gamingBack, false)
			setActive(slot0_1.gamingPause, false)
			setActive(slot0_1.gamingOperationArea, false)
			setActive(slot0_1.gamingBuff, false)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gamingUp, function ()
		local slot1
		if slot1_0.canMove then
			slot1_0.canMove = false
			slot1 = slot0_1

			slot1:OperateMapPlayer(function (slot0)
				local slot1, slot2_3, slot3_3
				slot1 = slot0:Find("player"):GetComponent(typeof(Animator))
				slot2_3 = slot0:Find("player"):GetComponent(typeof(DftAniEvent))
				slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, 0)
				slot3_3 = slot1_0.currentPlayerPosition[1] - 1

				if slot3_3 == 0 then
					slot3_3 = 5
				end

				slot0_1:OperateMap(ToLoveGameConst.map[slot3_3][slot1_0.currentPlayerPosition[2]], function (slot0)
					slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, -86)
				end)
				slot2_3:SetEndEvent(function ()
					slot2_3:SetEndEvent(nil)
					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), false)
					end)

					slot1_0.currentPlayerPosition[1] = slot3_3

					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), true)
						setActive(slot0:Find("player/arrow"), false)
						setActive(slot0:Find("player/happy"), false)
						setActive(slot0:Find("player/sad"), false)

						if slot1_0.shieldCount > 0 then
							setActive(slot0:Find("player/shield"), true)
						else
							setActive(slot0:Find("player/shield"), false)
						end

						slot0:Find("player"):GetComponent(typeof(Animator)):Play("playerDownBack")
					end)
				end)
				slot1:Play("playerUp")
			end)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gamingDown, function ()
		local slot1
		if slot1_0.canMove then
			slot1_0.canMove = false
			slot1 = slot0_1

			slot1:OperateMapPlayer(function (slot0)
				local slot1, slot2_3, slot3_3
				slot1 = slot0:Find("player"):GetComponent(typeof(Animator))
				slot2_3 = slot0:Find("player"):GetComponent(typeof(DftAniEvent))
				slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, 0)
				slot3_3 = slot1_0.currentPlayerPosition[1] + 1

				if slot3_3 == 6 then
					slot3_3 = 1
				end

				slot0_1:OperateMap(ToLoveGameConst.map[slot3_3][slot1_0.currentPlayerPosition[2]], function (slot0)
					slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, 86)
				end)
				slot2_3:SetEndEvent(function ()
					slot2_3:SetEndEvent(nil)
					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), false)
					end)

					slot1_0.currentPlayerPosition[1] = slot3_3

					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), true)
						setActive(slot0:Find("player/arrow"), false)
						setActive(slot0:Find("player/happy"), false)
						setActive(slot0:Find("player/sad"), false)

						if slot1_0.shieldCount > 0 then
							setActive(slot0:Find("player/shield"), true)
						else
							setActive(slot0:Find("player/shield"), false)
						end

						slot0:Find("player"):GetComponent(typeof(Animator)):Play("playerUpBack")
					end)
				end)
				slot1:Play("playerDown")
			end)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gamingLeft, function ()
		local slot1
		if slot1_0.canMove then
			slot1_0.canMove = false
			slot1 = slot0_1

			slot1:OperateMapPlayer(function (slot0)
				local slot1, slot2_3, slot3_3
				slot1 = slot0:Find("player"):GetComponent(typeof(Animator))
				slot2_3 = slot0:Find("player"):GetComponent(typeof(DftAniEvent))
				slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, 0)
				slot3_3 = slot1_0.currentPlayerPosition[2] - 1

				if slot3_3 == 0 then
					slot3_3 = 5
				end

				slot0_1:OperateMap(ToLoveGameConst.map[slot1_0.currentPlayerPosition[1]][slot3_3], function (slot0)
					slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(82.5, 0)
				end)
				slot2_3:SetEndEvent(function ()
					slot2_3:SetEndEvent(nil)
					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), false)
					end)

					slot1_0.currentPlayerPosition[2] = slot3_3

					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), true)
						setActive(slot0:Find("player/arrow"), false)
						setActive(slot0:Find("player/happy"), false)
						setActive(slot0:Find("player/sad"), false)

						if slot1_0.shieldCount > 0 then
							setActive(slot0:Find("player/shield"), true)
						else
							setActive(slot0:Find("player/shield"), false)
						end

						slot0:Find("player"):GetComponent(typeof(Animator)):Play("playerRightBack")
					end)
				end)
				slot1:Play("playerLeft")
			end)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gamingRight, function ()
		local slot1
		if slot1_0.canMove then
			slot1_0.canMove = false
			slot1 = slot0_1

			slot1:OperateMapPlayer(function (slot0)
				local slot1, slot2_3, slot3_3
				slot1 = slot0:Find("player"):GetComponent(typeof(Animator))
				slot2_3 = slot0:Find("player"):GetComponent(typeof(DftAniEvent))
				slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, 0)
				slot3_3 = slot1_0.currentPlayerPosition[2] + 1

				if slot3_3 == 6 then
					slot3_3 = 1
				end

				slot0_1:OperateMap(ToLoveGameConst.map[slot1_0.currentPlayerPosition[1]][slot3_3], function (slot0)
					slot0:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(-82.5, 0)
				end)
				slot2_3:SetEndEvent(function ()
					slot2_3:SetEndEvent(nil)
					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), false)
					end)

					slot1_0.currentPlayerPosition[2] = slot3_3

					slot0_1:OperateMapPlayer(function (slot0)
						setActive(slot0:Find("player"), true)
						setActive(slot0:Find("player/arrow"), false)
						setActive(slot0:Find("player/happy"), false)
						setActive(slot0:Find("player/sad"), false)

						if slot1_0.shieldCount > 0 then
							setActive(slot0:Find("player/shield"), true)
						else
							setActive(slot0:Find("player/shield"), false)
						end

						slot0:Find("player"):GetComponent(typeof(Animator)):Play("playerLeftBack")
					end)
				end)
				slot1:Play("playerRight")
			end)
		end
	end, SFX_PANEL)
end

slot0.initPopUI = function(slot0)
	slot0.popUI = slot0._tf:Find("ui/popUI")

	slot0:initCountUI()
	slot0:initSettlementUI()
	slot0:initLeavelUI()
	slot0:initPauseUI()
	slot0:initRankUI()
	slot0:initBuffUI()
	slot0:initTaskUI()
end

slot0.initCountUI = function(slot0_1)
	local slot1
	slot1 = slot0_1.popUI
	slot0_1.countUI = slot1:Find("countUI")
	slot1 = slot0_1.countUI
	slot0_1.count = slot1:Find("count")
	slot1 = slot0_1.count
	slot0_1.countAnimator = slot1:GetComponent(typeof(Animator))
	slot1 = slot0_1.count
	slot0_1.countDft = slot1:GetComponent(typeof(DftAniEvent))

	setActive(slot0_1.countUI, false)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		slot0_1:gameStart()
	end)
end

slot0.initSettlementUI = function(slot0_1)
	local slot1
	slot1 = slot0_1.popUI
	slot0_1.settlementUI = slot1:Find("settleMentUI")
	slot1 = slot0_1.settlementUI
	slot0_1.settlementCurrentText = slot1:Find("ad/currentText")
	slot1 = slot0_1.settlementUI
	slot0_1.settlementHighText = slot1:Find("ad/highText")
	slot1 = slot0_1.settlementUI
	slot0_1.settlementOverBtn = slot1:Find("ad/btnOver")
	slot1 = slot0_1.settlementUI
	slot0_1.settlementNew = slot1:Find("ad/new")
	slot1 = slot0_1.settlementUI
	slot0_1.settlementClose = slot1:Find("ad/btnClose")
	slot1 = slot0_1.settlementUI
	slot1 = slot1:Find("ad/CurImg")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()

	slot1 = slot0_1.settlementUI
	slot1 = slot1:Find("ad/HighImg")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.settlementUI, false)
	onButton(slot0_1, slot0_1.settlementOverBtn, function ()
		if not slot0_1.sendSuccessFlag then
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)
		end

		setActive(slot0_1.settlementUI, false)
		setActive(slot0_1.menuUI, true)
		setActive(slot0_1.gamingUI, false)
		setText(slot0_1.menuHighestScoreText, slot1_0.highestScore)
		slot0_1:GetTaskData()
		setActive(slot0_1.menuTaskTip, slot0_1.canGetAward)
		slot0_1:changeBgm(ToLoveGameConst.bgm_type_menu)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.settlementClose, function ()
		triggerButton(slot0_1.settlementOverBtn)
	end, SFX_PANEL)
end

slot0.initLeavelUI = function(slot0_1)
	local slot1
	slot1 = slot0_1.popUI
	slot0_1.leaveUI = slot1:Find("leaveUI")
	slot1 = slot0_1.leaveUI
	slot0_1.leaveOkBtn = slot1:Find("ad/btnOk")
	slot1 = slot0_1.leaveUI
	slot0_1.leaveCancelBtn = slot1:Find("ad/btnCancel")
	slot1 = slot0_1.leaveUI
	slot0_1.leaveClose = slot1:Find("ad/btnClose")
	slot1 = slot0_1.leaveUI
	slot1 = slot1:Find("ad/desc")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()

	slot1 = slot0_1.leaveUI
	slot1 = slot1:Find("ad/desc2")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.leaveUI, false)
	onButton(slot0_1, slot0_1.leaveOkBtn, function ()
		setActive(slot0_1.leaveUI, false)
		slot0_1:resumeGame()
		slot0_1:onGameOver()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leaveCancelBtn, function ()
		setActive(slot0_1.leaveUI, false)
		setActive(slot0_1.gamingBack, true)
		setActive(slot0_1.gamingPause, true)

		if slot1_0.playerMoveFlag then
			setActive(slot0_1.gamingOperationArea, true)
		end

		setActive(slot0_1.gamingBuff, true)
		slot0_1:resumeGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leaveClose, function ()
		triggerButton(slot0_1.leaveCancelBtn)
	end, SFX_PANEL)
end

slot0.initPauseUI = function(slot0_1)
	local slot1
	slot1 = slot0_1.popUI
	slot0_1.pauseUI = slot1:Find("pauseUI")
	slot1 = slot0_1.pauseUI
	slot0_1.pauseOkBtn = slot1:Find("ad/btnOk")
	slot1 = slot0_1.pauseUI
	slot0_1.pauseClose = slot1:Find("ad/btnClose")
	slot1 = slot0_1.pauseUI
	slot1 = slot1:Find("ad/desc")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.pauseUI, false)
	onButton(slot0_1, slot0_1.pauseOkBtn, function ()
		setActive(slot0_1.pauseUI, false)
		setActive(slot0_1.gamingBack, true)
		setActive(slot0_1.gamingPause, true)

		if slot1_0.playerMoveFlag then
			setActive(slot0_1.gamingOperationArea, true)
		end

		setActive(slot0_1.gamingBuff, true)
		slot0_1:resumeGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.pauseClose, function ()
		triggerButton(slot0_1.pauseOkBtn)
	end, SFX_PANEL)
end

slot0.initRankUI = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.popUI
	slot0_1.rankUI = slot1:Find("rankUI")
	slot1 = slot0_1.rankUI
	slot0_1.rankCloseBtn = slot1:Find("ad/btnClose")
	slot2 = slot0_1.rankUI
	slot3 = slot0_1.rankUI
	slot0_1.rankPlayerList = UIItemList.New(slot2:Find("ad/Scroll View/Viewport/Content"), slot3:Find("ad/Scroll View/Viewport/Content/playerTpl"))
	slot1 = slot0_1.rankUI
	slot0_1.rankMyself = slot1:Find("ad/myself")
	slot1 = slot0_1.rankUI
	slot0_1.rankDesc = slot1:Find("ad/desc")
	slot2 = slot0_1.rankUI

	setText(slot2:Find("ad/score"), i18n("tolovegame_score"))

	slot2 = slot0_1.rankUI

	setText(slot2:Find("ad/desc"), i18n("tolovegame_rank_tip"))

	slot1 = slot0_1.rankUI
	slot1 = slot1:Find("ad/bg/titleBg/title")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.rankUI, false)
	onButton(slot0_1, slot0_1.rankCloseBtn, function ()
		setActive(slot0_1.rankUI, false)
		setActive(slot0_1.menuUI, true)
	end, SFX_PANEL)
end

slot0.initBuffUI = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.popUI
	slot0_1.buffUI = slot1:Find("buffUI")
	slot1 = slot0_1.buffUI
	slot0_1.buffCloseBtn = slot1:Find("ad/btnClose")
	slot2 = slot0_1.buffUI
	slot3 = slot0_1.buffUI
	slot0_1.buffList = UIItemList.New(slot2:Find("ad/Scroll View/Viewport/Content"), slot3:Find("ad/Scroll View/Viewport/Content/buff"))
	slot1 = slot0_1.buffUI
	slot1 = slot1:Find("ad/bg/titleBg/title")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.buffUI, false)
	onButton(slot0_1, slot0_1.buffCloseBtn, function ()
		setActive(slot0_1.buffUI, false)
		setActive(slot0_1.menuUI, true)
	end, SFX_PANEL)
end

slot0.initTaskUI = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.popUI
	slot0_1.taskUI = slot1:Find("taskUI")
	slot1 = slot0_1.taskUI
	slot0_1.taskCloseBtn = slot1:Find("ad/btnClose")
	slot2 = slot0_1.taskUI
	slot3 = slot0_1.taskUI
	slot0_1.taskTasklist = UIItemList.New(slot2:Find("ad/Scroll View/Viewport/Content"), slot3:Find("ad/Scroll View/Viewport/Content/Tasktpl"))
	slot1 = slot0_1.taskUI
	slot1 = slot1:Find("ad/bg/titleBg/title")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.taskUI, false)
	onButton(slot0_1, slot0_1.taskCloseBtn, function ()
		setActive(slot0_1.taskUI, false)
		setActive(slot0_1.menuUI, true)
		slot0_1:GetTaskData()
		setActive(slot0_1.menuTaskTip, slot0_1.canGetAward)
	end, SFX_PANEL)
end

slot0.onTimer = function(slot0)
	slot0:stepRunTimeData()
	slot0:TimeStep(slot1_0.deltaTime)
	slot0:ShowArrowAndPlayerMove()

	if slot1_0.gameTime <= 0 then
		if slot1_0.buffIndex == 6 then
			if math.random() >= 0.5 then
				slot1_0.gameTime = slot1_0.gameTime + ToLoveGameConst.addTime
			else
				slot0:onGameOver()
			end
		else
			slot0:onGameOver()
		end
	end
end

slot0.stepRunTimeData = function(slot0)
	local slot1
	slot1 = Time.deltaTime

	if not slot1_0.startSettlement then
		slot1_0.gameTime = slot1_0.gameTime - slot1

		if slot1_0.gameTime < 0 then
			slot1_0.gameTime = 0
		end

		slot1_0.gameStepTime = slot1_0.gameStepTime + slot1

		if (slot1_0.showArrowFlag or slot1_0.playerMoveFlag) and ToLoveGameConst.motionTime <= slot1_0.gameStepTime then
			slot1_0.gameStepTime = slot1_0.gameStepTime - ToLoveGameConst.motionTime

			slot1_0.ChangeMotion()
		end

		if slot1_0.waitingFlag and ToLoveGameConst.waitingTime <= slot1_0.gameStepTime then
			slot1_0.gameStepTime = slot1_0.gameStepTime - ToLoveGameConst.waitingTime

			slot1_0.ChangeMotion()
		end

		slot1_0.gameArrowTime = slot1_0.gameArrowTime + slot1
		slot1_0.gameMoveTime = slot1_0.gameMoveTime + slot1
		slot1_0.gameBombTime = slot1_0.gameBombTime + slot1

		if slot1_0.bombBlast then
			slot1_0.gameBombBlastTime = slot1_0.gameBombBlastTime + slot1
		end
	end

	slot1_0.deltaTime = slot1
end

slot0.TimeStep = function(slot0, slot1)
	local slot2
	slot2 = math.floor(slot1_0.gameTime)

	setText(slot0.gamingTimeText, string.format("%02d", math.floor(slot2 / 60)) .. "  :  " .. string.format("%02d", slot2 % 60))
end

slot0.ShowArrowAndPlayerMove = function(slot0_1)
	if slot1_0.showArrowFlag then
		if not slot1_0.hasDone then
			slot1_0.hasDone = true

			setActive(slot0_1.gamingOperationArea, false)
		end

		if slot1_0.doTime <= slot1_0.gameArrowTime then
			slot1_0.gameArrowTime = slot1_0.gameArrowTime - slot1_0.doTime

			slot0_1:OperateMapPlayer(function (slot0)
				setActive(slot0:Find("player/arrow"), true)
				slot0_1:ShowArraw(slot0:Find("player/arrow"), slot1_0.arrowList[slot1_0.nowArrowIndex])

				slot1_0.nowArrowIndex = slot1_0.nowArrowIndex + 1
			end)
		end
	elseif slot1_0.playerMoveFlag then
		if not slot1_0.hasDone then
			slot1_0.hasDone = true

			setActive(slot0_1.gamingOperationArea, true)
			slot0_1:OperateMapPlayer(function (slot0)
				setActive(slot0:Find("player/arrow"), false)
			end)
		end

		if slot1_0.doTime <= slot1_0.gameMoveTime and slot1_0.moveCount > 0 then
			slot1_0.moveCount = slot1_0.moveCount - 1
			slot1_0.gameMoveTime = slot1_0.gameMoveTime - slot1_0.doTime
			slot1_0.canMove = true
		end
	end

	slot0_1:BombBlast()
end

slot0.ShowArraw = function(slot0, slot1, slot2)
	slot1:GetComponent(typeof(Animation)):Play("arrowUp")

	if slot2 == ToLoveGameConst.arrowUp then
		setActive(slot1:Find("up"), true)
		setActive(slot1:Find("down"), false)
		setActive(slot1:Find("left"), false)
		setActive(slot1:Find("right"), false)
	elseif slot2 == ToLoveGameConst.arrowDown then
		setActive(slot1:Find("up"), false)
		setActive(slot1:Find("down"), true)
		setActive(slot1:Find("left"), false)
		setActive(slot1:Find("right"), false)
	elseif slot2 == ToLoveGameConst.arrowLeft then
		setActive(slot1:Find("up"), false)
		setActive(slot1:Find("down"), false)
		setActive(slot1:Find("left"), true)
		setActive(slot1:Find("right"), false)
	elseif slot2 == ToLoveGameConst.arrowRight then
		setActive(slot1:Find("up"), false)
		setActive(slot1:Find("down"), false)
		setActive(slot1:Find("left"), false)
		setActive(slot1:Find("right"), true)
	end

	if slot1_0.arrowVideoCount > 0 then
		slot1_0.arrowVideoCount = slot1_0.arrowVideoCount - 1

		pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-di")
	end
end

slot0.BombBlast = function(slot0_1)
	if slot1_0.nowBombIndex <= #slot1_0.safeList and slot1_0.doTime <= slot1_0.gameBombTime then
		slot1_0.gameBombTime = slot1_0.gameBombTime - slot1_0.doTime
		slot1_0.safeCellPosition = slot1_0.GetSafeCellPosition(slot1_0.safeList[slot1_0.nowBombIndex])
		slot1_0.previousPlayerPosition = Clone(slot1_0.currentPlayerPosition)
		slot1_0.nowBombIndex = slot1_0.nowBombIndex + 1
		slot0_1.isOk = true

		slot0_1:OperateMapOthers(function (slot0)
			setActive(slot0:Find("bomb"), true)

			if isActive(slot0:Find("player")) then
				slot0_1.isOk = false
			end
		end, slot1_0.safeCellPosition)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-ryza-minigame-bomb")

		if slot0_1.isOk then
			slot0_1:AddScore()
			setText(slot0_1.gamingScoreText, slot1_0.score)

			if slot1_0.buffIndex == 4 then
				slot1_0.shieldGetCombo = slot1_0.shieldGetCombo + 1

				if slot1_0.shieldGetCombo == 5 then
					slot1_0.shieldGetCombo = 0

					if slot1_0.shieldCount < 2 then
						slot1_0.shieldCount = slot1_0.shieldCount + 1

						slot0_1:OperateMapPlayer(function (slot0)
							setActive(slot0:Find("player/shield"), true)
						end)
					end
				end
			end

			slot0_1:OperateMapPlayer(function (slot0)
				setActive(slot0:Find("player/happy"), true)
			end)
		else
			if slot1_0.shieldCount > 0 then
				slot1_0.combo = 0
				slot1_0.shieldCount = slot1_0.shieldCount - 1

				slot0_1:OperateMapPlayer(function (slot0)
					if slot1_0.shieldCount > 0 then
						setActive(slot0:Find("player/shield"), true)
					else
						setActive(slot0:Find("player/shield"), false)
					end
				end)
			else
				slot0_1:onGameOver()
			end

			slot0_1:OperateMapPlayer(function (slot0)
				setActive(slot0:Find("player/sad"), true)
			end)
		end

		slot1_0.bombBlast = true
	end

	if slot1_0.bombBlast and ToLoveGameConst.bombBlastTime <= slot1_0.gameBombBlastTime then
		slot1_0.bombBlast = false
		slot1_0.gameBombBlastTime = 0

		slot0_1:OperateMapOthers(function (slot0)
			setActive(slot0:Find("bomb"), false)
		end, slot1_0.safeCellPosition)
	end
end

slot0.readyStart = function(slot0)
	local slot1
	slot0.readyStartFlag = true

	slot1_0.Prepare()
	setActive(slot0.countUI, true)
	setActive(slot0.menuUI, false)
	setActive(slot0.gamingUI, false)

	slot1 = slot0.countAnimator

	slot1:Play("count")

	slot1 = pg.CriMgr.GetInstance()

	slot1:PlaySoundEffect_V3(slot1_0.SFX_COUNT_DOWN)
	slot0:OperateMapAll(function (slot0)
		setActive(slot0:Find("bomb"), false)
	end)
end

slot0.gameStart = function(slot0)
	slot0.readyStartFlag = false
	slot0.gameStartFlag = true
	slot0.sendSuccessFlag = false

	setActive(slot0.countUI, false)
	setActive(slot0.gamingUI, true)
	slot0:ResetMapAndPlayer()
	slot0:timerStart()
	slot0:changeBgm(ToLoveGameConst.bgm_type_game)
	setText(slot0.gamingScoreText, slot1_0.score)
	slot0:SetGamingBuff()
	setActive(slot0.gamingBack, true)
	setActive(slot0.gamingPause, true)
	setActive(slot0.gamingBuff, true)
end

slot0.ResetMapAndPlayer = function(slot0)
	local slot1, slot6
	slot1 = ToLoveGameConst.map[slot1_0.currentPlayerPosition[1]][slot1_0.currentPlayerPosition[2]]

	for slot5 = 0, slot0.gamingMap.childCount - 1 do
		slot6 = slot0.gamingMap:GetChild(slot5)

		setActive(slot6:Find("player/happy"), false)
		setActive(slot6:Find("player/sad"), false)

		slot6:Find("player"):GetComponent(typeof(RectTransform)).anchoredPosition = Vector2(0, 0)

		if slot5 == slot1 then
			setActive(slot6:Find("player"), true)
			setActive(slot6:Find("player/arrow"), false)

			if slot1_0.shieldCount > 0 then
				setActive(slot6:Find("player/shield"), true)
			else
				setActive(slot6:Find("player/shield"), false)
			end
		else
			setActive(slot6:Find("player"), false)
		end
	end
end

slot0.OperateMapAll = function(slot0, slot1)
	for slot5 = 0, slot0.gamingMap.childCount - 1 do
		slot1(slot0.gamingMap:GetChild(slot5))
	end
end

slot0.OperateMapPlayer = function(slot0, slot1)
	local slot2, slot7
	slot2 = ToLoveGameConst.map[slot1_0.currentPlayerPosition[1]][slot1_0.currentPlayerPosition[2]]

	for slot6 = 0, slot0.gamingMap.childCount - 1 do
		slot7 = slot0.gamingMap:GetChild(slot6)

		if slot6 == slot2 then
			slot1(slot7)

			break
		end
	end
end

slot0.OperateMapOthers = function(slot0, slot1, slot2)
	slot3 = ToLoveGameConst.map[slot2[1]][slot2[2]]

	for slot7 = 0, slot0.gamingMap.childCount - 1 do
		slot8 = slot0.gamingMap:GetChild(slot7)

		if slot7 ~= slot3 then
			slot1(slot8)
		end
	end
end

slot0.OperateMap = function(slot0, slot1, slot2)
	for slot6 = 0, slot0.gamingMap.childCount - 1 do
		slot7 = slot0.gamingMap:GetChild(slot6)

		if slot6 == slot1 then
			slot2(slot7)

			break
		end
	end
end

slot0.SetGamingBuff = function(slot0)
	for slot4 = 1, 7 do
		setActive(slot0.gamingBuff:GetChild(slot4 - 1), slot1_0.buffIndex == slot4)
	end
end

slot0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0.AddScore = function(slot0)
	local slot1, slot2, slot3
	slot1_0.combo = slot1_0.combo + 1
	slot1 = 100

	for slot5 = #ToLoveGameConst.comboNum, 1, -1 do
		if ToLoveGameConst.comboNum[slot5] <= slot1_0.combo then
			slot1 = slot1 + ToLoveGameConst.comboAdd[slot5]

			break
		end
	end

	slot2 = slot1_0.GetScoreMultiplyRate()
	slot3 = 1

	if slot1_0.buffIndex == 2 or slot1_0.buffIndex == 7 then
		slot3 = 1.2
	elseif slot1_0.buffIndex == 5 then
		slot3 = 1.2 + 0.01 * math.floor(slot1_0.combo / 5)
	end

	slot1_0.score = slot1_0.score + math.ceil(slot1 * slot2 * slot3)
end

slot0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1.settlementFlag = true

	slot0_1:timerStop()

	slot1_0.startSettlement = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 0.2, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:ShowSettlementUI()
	end))
	slot0_1:UpdateTaskProgress()
end

slot0.ShowSettlementUI = function(slot0)
	local slot1
	setActive(slot0.settlementUI, true)
	setActive(slot0.gamingBack, false)
	setActive(slot0.gamingPause, false)
	setActive(slot0.gamingOperationArea, false)
	setActive(slot0.gamingBuff, false)
	setText(slot0.settlementCurrentText, slot1_0.score)
	setActive(slot0.settlementNew, false)

	if slot1_0.highestScore < slot1_0.score then
		slot1_0.highestScore = slot1_0.score

		setActive(slot0.settlementNew, true)

		slot1 = getProxy(MiniGameProxy)

		slot1:UpdataHighScore(slot1_0.game_id, {
			slot1_0.highestScore,
			slot1_0.gameTime
		})
	end

	setText(slot0.settlementHighText, slot1_0.highestScore)
end

slot0.OnSendMiniGameOPDone = function(slot0, slot1)
	local slot2
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot2 = checkExist(slot1_0.story, {
			slot0:GetMGHubData().usedtime
		}, {
			1
		})

		if slot2 then
			pg.NewStoryMgr.GetInstance():Play(slot2)
		end

		setText(slot0.menuLastTimesText, slot0:GetMGHubData().count)
		setActive(slot0.menuStartTip, slot0:GetMGHubData().count > 0)
		slot0:UpdateMenuAwardList()
	end
end

slot0.ShowRank = function(slot0_1)
	pg.m02:sendNotification(GAME.MINI_GAME_FRIEND_RANK, {
		id = slot1_0.game_id,
		callback = function (slot0)
			local slot1, slot6
			slot1 = {}

			for slot5 = 1, #slot0 do
				slot6 = {}

				for slot10, slot11 in pairs(slot0[slot5]) do
					slot6[slot10] = slot11
				end

				table.insert(slot1, slot6)
			end

			table.sort(slot1, function (slot0, slot1)
				if slot0.score ~= slot1.score then
					return slot1.score < slot0.score
				elseif slot0.time_data ~= slot1.time_data then
					return slot1.time_data < slot0.time_data
				else
					return slot0.player_id < slot1.player_id
				end
			end)
			slot0_1:SetRankUI(slot1)
		end
	})
end

slot0.SetRankUI = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	setActive(slot0_1.rankUI, true)

	slot2_1 = nil
	slot3_1 = 0

	slot0_1.rankPlayerList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		slot3 = slot1_1[slot1 + 1]

		setText(slot2:Find("rank/count"), slot1 + 1)

		if slot1 + 1 == 1 then
			slot0_1:SetRankColor(slot2, "ea69fd", slot3.name, slot3.score)
		elseif slot1 + 1 == 2 then
			slot0_1:SetRankColor(slot2, "11bfff", slot3.name, slot3.score)
		elseif slot1 + 1 == 3 then
			slot0_1:SetRankColor(slot2, "51edca", slot3.name, slot3.score)
		else
			slot0_1:SetRankColor(slot2, "83919c", slot3.name, slot3.score)
		end

		slot4 = getProxy(PlayerProxy):isSelf(slot3.player_id)

		if slot4 then
			slot2_1 = slot3
			slot3_1 = slot1 + 1
		end

		setActive(slot2:Find("1"), slot1 + 1 == 1)
		setActive(slot2:Find("2"), slot1 + 1 == 2)
		setActive(slot2:Find("3"), slot1 + 1 == 3)
		setActive(slot2:Find("rank/1"), slot1 + 1 == 1)
		setActive(slot2:Find("rank/2"), slot1 + 1 == 2)
		setActive(slot2:Find("rank/3"), slot1 + 1 == 3)
		setActive(slot2:Find("imgMe"), slot4)
	end)
	slot0_1.rankPlayerList:align(#slot1_1)
	setText(slot0_1.rankMyself:Find("nameText"), getProxy(PlayerProxy).data:GetName())

	if slot2_1 then
		setText(slot0_1.rankMyself:Find("rank/count"), slot3_1)

		if slot3_1 == 1 then
			slot0_1:SetRankColor(slot0_1.rankMyself, "ea69fd", slot2_1.name, slot2_1.score)
		elseif slot3_1 == 2 then
			slot0_1:SetRankColor(slot0_1.rankMyself, "11bfff", slot2_1.name, slot2_1.score)
		elseif slot3_1 == 3 then
			slot0_1:SetRankColor(slot0_1.rankMyself, "51edca", slot2_1.name, slot2_1.score)
		else
			slot0_1:SetRankColor(slot0_1.rankMyself, "83919c", slot2_1.name, slot2_1.score)
		end

		setActive(slot0_1.rankMyself:Find("1"), slot3_1 == 1)
		setActive(slot0_1.rankMyself:Find("2"), slot3_1 == 2)
		setActive(slot0_1.rankMyself:Find("3"), slot3_1 == 3)
		setActive(slot0_1.rankMyself:Find("rank/1"), slot3_1 == 1)
		setActive(slot0_1.rankMyself:Find("rank/2"), slot3_1 == 2)
		setActive(slot0_1.rankMyself:Find("rank/3"), slot3_1 == 3)
	end
end

slot0.SetRankColor = function(slot0, slot1, slot2, slot3, slot4)
	setText(slot1:Find("nameText"), "<color=#" .. slot2 .. ">" .. slot3 .. "</color>")
	setText(slot1:Find("score"), "<color=#" .. slot2 .. ">" .. slot4 .. "</color>")
end

slot0.ShowBuff = function(slot0_1)
	local slot1_1
	setActive(slot0_1.buffUI, true)

	slot1_1 = slot1_0.GetBuffList(slot0_1:GetMGHubData())

	slot0_1.buffList:make(function (slot0, slot1_2, slot2_2)
		local slot3, slot7
		slot3 = slot1_1[slot1_2 + 1]

		setText(slot2_2:Find("name"), slot3[1])
		setText(slot2_2:Find("desc"), slot3[2])
		setText(slot2_2:Find("lock/unlockTime"), slot3[3])
		setText(slot2_2:Find("useToggle/onText"), i18n("tolovegame_buff_switch_1"))

		slot7 = "tolovegame_buff_switch_2"

		setText(slot2_2:Find("useToggle/using/offText"), i18n(slot7))

		for slot7 = 1, 7 do
			setActive(slot2_2:Find("buffImg"):GetChild(slot7 - 1), slot1_2 + 1 == slot7)
		end

		onToggle(slot0_1, slot2_2:Find("useToggle"), function (slot0)
			if slot0 then
				PlayerPrefs.SetInt("ToLoveGameBuff", slot1_2 + 1)
				PlayerPrefs.Save()
				setActive(slot2_2:Find("buffImg/select"), true)
				setActive(slot2_2:Find("useToggle/using"), true)
			else
				PlayerPrefs.DeleteKey("ToLoveGameBuff")
				setActive(slot2_2:Find("buffImg/select"), false)
				setActive(slot2_2:Find("useToggle/using"), false)
			end
		end, SFX_PANEL)

		if slot1_2 + 1 == PlayerPrefs.GetInt("ToLoveGameBuff", 0) then
			triggerToggle(slot2_2:Find("useToggle"), true)
		end

		if slot3[3] == "" then
			setActive(slot2_2:Find("name"), true)
			setActive(slot2_2:Find("desc"), true)
			setActive(slot2_2:Find("lock"), false)
			setActive(slot2_2:Find("useToggle"), true)
		else
			setActive(slot2_2:Find("name"), false)
			setActive(slot2_2:Find("desc"), false)
			setActive(slot2_2:Find("lock"), true)
			setActive(slot2_2:Find("useToggle"), false)
		end
	end)
	slot0_1.buffList:align(#slot1_1)
	PlayerPrefs.SetInt("toLoveGameBuffCount", slot0_1.unlockBuffCount)
	setActive(slot0_1.menuBuffTip, slot0_1:ShouldShowBuffTip())
end

slot0.ShowTask = function(slot0_1)
	setActive(slot0_1.taskUI, true)
	slot0_1:GetTaskData()
	slot0_1.taskTasklist:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.taskVOs[slot1 + 1]
			slot5 = slot3_2:getConfig("target_num")
			slot4 = math.min(slot3_2:getProgress(), slot5)

			setText(slot2:Find("frame/progress"), slot4 .. "/" .. slot5)

			slot2:Find("frame/slider"):GetComponent(typeof(Slider)).value = slot4 / slot5

			setText(slot2:Find("frame/go_btn/Text"), i18n("tolovegame_proceed"))
			setText(slot2:Find("frame/get_btn/Text"), i18n("tolovegame_collect"))
			setText(slot2:Find("frame/got_btn/Text"), i18n("tolovegame_collected"))

			slot7 = slot2:Find("frame/awards")

			slot0_1:updateAwards(slot3_2:getConfig("award_display"), slot7, slot7:GetChild(0))

			slot9 = slot2:Find("frame/go_btn")
			slot10 = slot2:Find("frame/get_btn")
			slot11 = slot2:Find("frame/got_btn")
			slot12 = slot2:Find("frame/leftBar")
			slot13 = slot2:Find("frame/leftBarGot")

			if slot3_2:getTaskStatus() == 0 then
				setActive(slot9, true)
				setActive(slot10, false)
				setActive(slot11, false)
				setActive(slot12, true)
				setActive(slot13, false)
				slot0_1:SetTaskColor(slot2, "4de3c2", slot3_2:getConfig("desc"))
			elseif slot3_2:getTaskStatus() == 1 then
				setActive(slot9, false)
				setActive(slot10, true)
				setActive(slot11, false)
				setActive(slot12, true)
				setActive(slot13, false)
				slot0_1:SetTaskColor(slot2, "4de3c2", slot3_2:getConfig("desc"))
			elseif slot3_2:getTaskStatus() == 2 then
				setActive(slot9, false)
				setActive(slot10, false)
				setActive(slot11, true)
				setActive(slot12, false)
				setActive(slot13, true)
				slot0_1:SetTaskColor(slot2, "616161", slot3_2:getConfig("desc"))
			end

			onButton(slot0_1, slot9, function ()
				setActive(slot0_1.taskUI, false)
				slot0_1:ShowBuff()
				slot0_1:GetTaskData()
				setActive(slot0_1.menuTaskTip, slot0_1.canGetAward)
			end, SFX_PANEL)
			onButton(slot0_1, slot10, function ()
				local slot2, slot5, slot7, slot6_3
				slot2 = getProxy(PlayerProxy):getRawData()
				slot5, slot6_3 = Task.StaticJudgeOverflow(slot2.gold, slot2.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot3_2:getConfig("award_display"))
				slot7 = {}

				if slot5 then
					table.insert(slot7, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							type = MSGBOX_TYPE_ITEM_BOX,
							content = i18n("award_max_warning"),
							items = slot6_3,
							onYes = slot0
						})
					end)
				end

				seriesAsync(slot7, function ()
					pg.m02:sendNotification(GAME.SUBMIT_TASK, slot3_2.id)
				end)
			end, SFX_PANEL)
		end
	end)
	slot0_1.taskTasklist:align(#slot0_1.taskVOs)
end

slot0.GetTaskData = function(slot0)
	local slot2
	slot0.taskVOs = {}
	slot0.taskIds = getProxy(ActivityProxy):getActivityById(ActivityConst.TOLOVE_MINIGAME_TASK_ID):getConfig("config_client").task_ids

	for slot5, slot6 in pairs(slot0.taskIds) do
		table.insert(slot0.taskVOs, getProxy(TaskProxy):getTaskVO(slot6))
	end

	slot2 = {}
	slot0.canGetAward = false

	for slot6, slot7 in pairs(slot0.taskVOs) do
		if slot7:getTaskStatus() == 1 then
			table.insert(slot2, slot7)

			slot0.canGetAward = true
		end
	end

	for slot6, slot7 in pairs(slot0.taskVOs) do
		if slot7:getTaskStatus() == 0 then
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in pairs(slot0.taskVOs) do
		if slot7:getTaskStatus() == 2 then
			table.insert(slot2, slot7)
		end
	end

	slot0.taskVOs = slot2
end

slot0.updateAwards = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12
	slot4 = _.slice(slot1, 1, 3)
	slot5 = slot2.childCount

	for slot9 = slot5, #slot4 - 1 do
		cloneTplTo(slot3, slot2)
	end

	slot5 = slot2.childCount

	for slot9 = 1, slot5 do
		slot10 = slot2:GetChild(slot9 - 1)
		slot11 = slot9 <= #slot4

		setActive(slot10, slot11)

		if slot11 then
			local slot13_1
			slot12 = slot4[slot9]
			slot13_1 = {
				type = slot12[1],
				id = slot12[2],
				count = slot12[3]
			}

			updateDrop(slot10, slot13_1)
			onButton(slot0_1, slot10, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)
		end
	end
end

slot0.SetTaskColor = function(slot0, slot1, slot2, slot3)
	setText(slot1:Find("frame/desc"), "<color=#" .. slot2 .. ">" .. slot3 .. "</color>")
end

slot0.pauseGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
end

slot0.resumeGame = function(slot0)
	slot0.gameStop = false

	slot0:timerStart()
end

slot0.UpdateTaskProgress = function(slot0)
	local slot1
	slot1 = getProxy(TaskProxy)

	for slot5 = 1, 7 do
		if slot1_0.buffIndex == slot5 then
			if slot1:getTaskById(slot0.taskIds[slot5]) then
				pg.m02:sendNotification(GAME.MINI_GAME_TASK_PROGRESS_UPDATE, {
					progressAdd = 1,
					taskId = slot0.taskIds[slot5]
				})
			end

			if slot1:getTaskById(slot0.taskIds[slot5 + 7]) then
				slot0:UpdateTaskScore(slot0.taskIds[slot5 + 7])
			end

			break
		end
	end
end

slot0.UpdateTaskScore = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(TaskProxy):getTaskById(slot1).progress

	if slot2 < slot1_0.score then
		slot3 = 0

		pg.m02:sendNotification(GAME.MINI_GAME_TASK_PROGRESS_UPDATE, {
			taskId = slot1,
			progressAdd = slot1_0.score > 2000 and 2000 - slot2 or slot1_0.score - slot2
		})
	end
end

slot0.changeBgm = function(slot0, slot1)
	local slot2
	slot2 = nil

	if slot1 == ToLoveGameConst.bgm_type_default then
		slot2 = slot0:getBGM()

		if not slot2 then
			if pg.CriMgr.GetInstance():IsDefaultBGM() then
				slot2 = pg.voice_bgm.NewMainScene.default_bgm
			else
				slot2 = pg.voice_bgm.NewMainScene.bgm
			end
		end
	elseif slot1 == ToLoveGameConst.bgm_type_menu then
		slot2 = ToLoveGameConst.menu_bgm
	elseif slot1 == ToLoveGameConst.bgm_type_game then
		slot2 = ToLoveGameConst.game_bgm
	end

	if slot0.bgm ~= slot2 then
		slot0.bgm = slot2

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)
	end
end

slot0.OnApplicationPaused = function(slot0)
	if not slot0.gameStartFlag then
		return
	end

	if slot0.readyStartFlag then
		return
	end

	if slot0.settlementFlag then
		return
	end

	slot0:pauseGame()
end

slot0.initEvent = function(slot0)
	if not slot0.handle and IsUnityEditor then
		slot0.handle = UpdateBeat:CreateListener(slot0.Update, slot0)

		UpdateBeat:AddListener(slot0.handle)
	end
end

slot0.Update = function(slot0)
	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.W) then
			triggerButton(slot0.gamingUp)
		end

		if Input.GetKeyUp(KeyCode.S) then
			triggerButton(slot0.gamingDown)
		end

		if Input.GetKeyDown(KeyCode.A) then
			triggerButton(slot0.gamingLeft)
		end

		if Input.GetKeyUp(KeyCode.D) then
			triggerButton(slot0.gamingRight)
		end
	end
end

slot0.willExit = function(slot0)
	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.timer = nil

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end
end

slot0.onBackPressed = function(slot0)
	if slot0.readyStartFlag then
		return
	end

	if not slot0.gameStartFlag then
		return
	else
		if slot0.settlementFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			slot0:resumeGame()
			setActive(slot0.pauseUI, false)
		elseif isActive(slot0.leaveUI) then
			slot0:resumeGame()
			setActive(slot0.leaveUI, false)
		elseif not isActive(slot0.pauseUI) and not isActive(slot0.pauseUI) then
			if not slot1_0.startSettlement then
				slot0:pauseGame()
				setActive(slot0.pauseUI, true)
			end
		else
			slot0:resumeGame()
		end
	end
end

return slot0
