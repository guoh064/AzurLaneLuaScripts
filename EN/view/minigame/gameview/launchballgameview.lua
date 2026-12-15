local slot1, slot0_0
slot0_0 = class("LaunchBallGameView", import("..BaseMiniGameView"))
slot0_0.LEVEL_GAME = "leavel game"
slot0_0.PAUSE_GAME = "pause game "
slot0_0.OPEN_PAUSE_UI = "open pause ui"
slot0_0.OPEN_LEVEL_UI = "open leave ui"
slot0_0.BACK_MENU = "back menu"
slot0_0.CLOSE_GAME = "close game"
slot0_0.SHOW_RULE = "show rule"
slot0_0.READY_START = "ready start"
slot0_0.COUNT_DOWN = "count down"
slot0_0.STORE_SERVER = "store server"
slot0_0.SUBMIT_GAME_SUCCESS = "submit game success"
slot0_0.ADD_SCORE = "add score"
slot0_0.GAME_OVER = "game over"
slot0_0.JOYSTICK_ACTIVE_CHANGE = "joy stick active change"
slot0_0.PRESS_SKILL = "press skill"
slot1 = true

slot0_0.getUIName = function(slot0)
	return LaunchBallGameVo.game_ui
end

slot0_0.getBGM = function(slot0)
	return LaunchBallGameVo.game_bgm
end

slot0_0.didEnter = function(slot0)
	if not LaunchBallGameVo.gameRoundData then
		LaunchBallGameVo.initRoundData(3, 1)
	end

	slot0:initData()
	slot0:initEvent()
	slot0:initUI()
	slot0:initController()

	if LaunchBallGameVo.gameRoundData.type == LaunchBallGameConst.round_type_zhuanshu then
		LaunchBallGameVo.SetPlayer(LaunchBallGameVo.gameRoundData.player_id)
		slot0:readyStart()
	end
end

slot0_0.initData = function(slot0_1)
	local slot1
	LaunchBallGameVo.Init(slot0_1:GetMGData().id, slot0_1:GetMGHubData().id)

	LaunchBallGameVo.game_room_flag = false

	if LaunchBallGameVo.frameRate > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)
end

slot0_0.initEvent = function(slot0_1)
	if not slot0_1.handle and IsUnityEditor then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end

	slot0_1:bind(slot0_0.LEVEL_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:resumeGame()
			slot0_1:onGameOver()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(slot0_0.COUNT_DOWN, function (slot0, slot1, slot2)
		slot0_1:gameStart()
	end)
	slot0_1:bind(slot0_0.OPEN_PAUSE_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popPauseUI()
	end)
	slot0_1:bind(slot0_0.OPEN_LEVEL_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popLeaveUI()
	end)
	slot0_1:bind(slot0_0.PAUSE_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:pauseGame()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(slot0_0.BACK_MENU, function (slot0, slot1, slot2)
		local slot3
		if LaunchBallGameVo.gameRoundData.type ~= LaunchBallGameConst.round_type_wuxian then
			slot0_1:closeView()

			return
		end

		slot0_1.menuUI:update(slot0_1:GetMGHubData())
		slot0_1.menuUI:show(true)
		slot0_1.gameUI:show(false)
		slot0_1.gameScene:showContainer(false)

		slot3 = slot0_1:getBGM()
		slot3 = slot3 or (not pg.CriMgr.GetInstance():IsDefaultBGM() or pg.voice_bgm.NewMainScene.default_bgm) and pg.voice_bgm.NewMainScene.bgm

		if slot0_1.bgm ~= slot3 then
			slot0_1.bgm = slot3

			pg.BgmMgr.GetInstance():Push(slot0_1.__cname, slot3)
		end
	end)
	slot0_1:bind(slot0_0.CLOSE_GAME, function (slot0, slot1, slot2)
		slot0_1:closeView()
	end)
	slot0_1:bind(slot0_0.GAME_OVER, function (slot0, slot1, slot2)
		slot0_1:onGameOver()
	end)
	slot0_1:bind(slot0_0.SHOW_RULE, function (slot0, slot1, slot2)
		local slot3
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[LaunchBallGameVo.rule_tip].tip
		})
	end)
	slot0_1:bind(slot0_0.READY_START, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(slot0_0.STORE_SERVER, function (slot0, slot1, slot2)
		slot0_1:StoreDataToServer({
			slot1
		})
	end)
	slot0_1:bind(slot0_0.SUBMIT_GAME_SUCCESS, function (slot0, slot1, slot2)
		LaunchBallGameVo.UpdateGameResultData(LaunchBallGameVo.result_player, LaunchBallGameVo.selectPlayer)
		LaunchBallGameVo.UpdateGameResultData(LaunchBallGameVo.result_round, LaunchBallGameVo.gameRoundData.id)
		LaunchBallActivityMgr.GetGameAward(ActivityConst.MINIGAME_ZUMA, LaunchBallGameVo.gameRoundData.type, LaunchBallGameVo.gameRoundData.type_index, LaunchBallGameVo.scoreNum)
		LaunchBallTaskMgr.CheckTaskUpdate(LaunchBallGameVo.gameResultData)
	end)
	slot0_1:bind(slot0_0.ADD_SCORE, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1.num)
		slot0_1.gameUI:addScore(slot1)
	end)
	slot0_1:bind(slot0_0.JOYSTICK_ACTIVE_CHANGE, function (slot0, slot1, slot2)
		if slot0_1.gameStartFlag then
			slot0_1.gameScene:joystickActive(slot1)
		end
	end)
	slot0_1:bind(slot0_0.PRESS_SKILL, function (slot0, slot1, slot2)
		slot0_1.gameScene:useSkill()
	end)
end

slot0_0.initUI = function(slot0)
	slot0.clickMask = findTF(slot0._tf, "clickMask")
	slot0.popUI = LaunchBallGamePopUI.New(slot0._tf, slot0)

	slot0.popUI:clearUI()

	slot0.gameUI = LaunchBallGamingUI.New(slot0._tf, slot0)

	slot0.gameUI:show(false)

	slot0.menuUI = LaunchBallGameMenuUI.New(slot0._tf, slot0)

	slot0.menuUI:update(slot0:GetMGHubData())
	slot0.menuUI:show(true)
end

slot0_0.initController = function(slot0)
	slot0.gameScene = LaunchBallGameScene.New(slot0._tf, slot0)
end

slot0_0.Update = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.S) and slot0.timer then
			slot0:timerStop()
		end

		if Input.GetKeyUp(KeyCode.S) then
			slot0.gameUI:press(KeyCode.S, false)
		end

		if Input.GetKeyDown(KeyCode.W) and slot0.timer then
			slot0:timerStart()
		end

		if Input.GetKeyUp(KeyCode.W) then
			slot0.gameUI:press(KeyCode.W, false)
		end

		if Input.GetKeyDown(KeyCode.A) then
			slot0.gameUI:press(KeyCode.A, true)
		end

		if Input.GetKeyUp(KeyCode.A) then
			slot0.gameUI:press(KeyCode.A, false)
		end

		if Input.GetKeyDown(KeyCode.D) then
			slot0.gameUI:press(KeyCode.D, true)
		end

		if Input.GetKeyUp(KeyCode.D) then
			slot0.gameUI:press(KeyCode.D, false)
		end

		if Input.GetKeyDown(KeyCode.J) then
			slot0:onTimer()
		end
	end
end

slot0_0.readyStart = function(slot0)
	slot0.readyStartFlag = true

	LaunchBallGameVo.Prepare()
	slot0.popUI:readyStart()
	slot0.menuUI:show(false)
	slot0.gameUI:show(false)
end

slot0_0.gameStart = function(slot0)
	slot1 = LaunchBallGameConst.map_data[LaunchBallGameVo.gameRoundData.map].bgm

	pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1)

	slot0.bgm = slot1
	slot0.readyStartFlag = false
	slot0.gameStartFlag = true
	slot0.sendSuccessFlag = false

	slot0.popUI:popCountUI(false)
	slot0.gameUI:start()
	slot0.gameUI:show(true)
	slot0.gameScene:start()
	slot0:timerStart()
end

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0:stepRunTimeData()
	slot0.gameScene:step()
	slot0.gameUI:step()

	if LaunchBallGameVo.gameTime <= 0 then
		slot0:onGameOver()
	end
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.timerResume = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end

	slot0.gameScene:resume()
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.gameScene:stop()
end

slot0_0.stepRunTimeData = function(slot0)
	local slot1
	slot1 = Time.deltaTime

	if slot1 > 0.016 then
		slot1 = 0.016
	end

	LaunchBallGameVo.gameTime = LaunchBallGameVo.gameTime - slot1
	LaunchBallGameVo.gameStepTime = LaunchBallGameVo.gameStepTime + slot1
	LaunchBallGameVo.deltaTime = slot1
end

slot0_0.addScore = function(slot0, slot1)
	LaunchBallGameVo.scoreNum = LaunchBallGameVo.scoreNum + slot1
end

slot0_0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()
	slot0_1:clearController()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1.popUI:updateSettlementUI()
		slot0_1.popUI:popSettlementUI(true)
	end))
end

slot0_0.OnApplicationPaused = function(slot0)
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
	slot0.popUI:popPauseUI()
end

slot0_0.clearController = function(slot0)
	slot0.gameScene:clear()
end

slot0_0.pauseGame = function(slot0)
	slot0.gameStop = true

	slot0:changeSpeed(0)
	slot0:timerStop()
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.readyStartFlag then
		return
	end

	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.settlementFlag then
			return
		end

		slot0.popUI:backPressed()
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
end

slot0_0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	if slot0._tf and LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

return slot0_0
