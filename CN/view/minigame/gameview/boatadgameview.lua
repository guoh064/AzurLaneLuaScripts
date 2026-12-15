local slot0_0, slot1_0
slot0_0 = class("BoatAdGameView", import("..BaseMiniGameView"))
slot1_0 = import("view.miniGame.gameView.BoatAdGame.BoatAdGameVo")

slot0_0.getUIName = function(slot0)
	return slot1_0.game_ui
end

slot0_0.getBGM = function(slot0)
	return slot1_0.menu_bgm
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0:initEvent()
	slot0:initUI()
	slot0:checkGet()
end

slot0_0.checkGet = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetMGHubData()
	slot2 = slot1.ultimate

	if slot2 and slot2 == 1 then
		return
	end

	if slot1_0.GetGameTimes() == 0 then
		if slot1_0.GetGameUseTimes() < slot1_0.GetGameMaxTimes() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot1_0.Init(slot0_1:GetMGData().id, slot0_1:GetMGHubData().id)
	slot1_0.SetGameTpl(findTF(slot0_1._tf, "tpl"))

	slot1 = Application.targetFrameRate

	if slot1 > 60 then
		slot1 = 60
	end

	slot0_1.stepCount = 1 / slot1 * 0.9
	slot0_1.realTimeStartUp = Time.realtimeSinceStartup
	slot0_1.timer = Timer.New(function ()
		if slot0_1.stepCount < Time.realtimeSinceStartup - slot0_1.realTimeStartUp then
			slot0_1:onTimer()

			slot0_1.realTimeStartUp = Time.realtimeSinceStartup
		end
	end, 1 / slot1, -1)
end

slot0_0.initEvent = function(slot0_1)
	if not slot0_1.handle and IsUnityEditor then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end

	slot0_1:bind(SimpleMGEvent.LEVEL_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:resumeGame()
			slot0_1:onGameOver()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(SimpleMGEvent.USE_SKILL, function (slot0, slot1, slot2)
		slot0_1.gameScene:useSkill(slot1)
	end)
	slot0_1:bind(SimpleMGEvent.COUNT_DOWN, function (slot0, slot1, slot2)
		slot0_1:gameStart()
	end)
	slot0_1:bind(SimpleMGEvent.OPEN_PAUSE_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popPauseUI()
	end)
	slot0_1:bind(SimpleMGEvent.OPEN_LEVEL_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popLeaveUI()
	end)
	slot0_1:bind(SimpleMGEvent.PAUSE_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:pauseGame()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(SimpleMGEvent.BACK_MENU, function (slot0, slot1, slot2)
		local slot3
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

		slot0_1:checkGet()
	end)
	slot0_1:bind(SimpleMGEvent.CLOSE_GAME, function (slot0, slot1, slot2)
		slot0_1:closeView()
	end)
	slot0_1:bind(SimpleMGEvent.BACK_HOME, function (slot0, slot1, slot2)
		slot0_1:emit(BaseUI.ON_HOME)
	end)
	slot0_1:bind(SimpleMGEvent.GAME_OVER, function (slot0, slot1, slot2)
		slot0_1:onGameOver(slot1)
	end)
	slot0_1:bind(SimpleMGEvent.SHOW_RULE, function (slot0, slot1, slot2)
		local slot3
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[slot1_0.rule_tip].tip
		})
	end)
	slot0_1:bind(SimpleMGEvent.READY_START, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(SimpleMGEvent.STORE_SERVER, function (slot0, slot1, slot2)
		slot0_1:StoreDataToServer({
			slot1
		})
	end)
	slot0_1:bind(SimpleMGEvent.SUBMIT_GAME_SUCCESS, function (slot0, slot1, slot2)
		local slot3, slot6, slot11
		if not slot0_1.sendSuccessFlag then
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)
		end

		slot3 = slot1_0.char:getHp()
		slot6 = math.floor(slot1_0.gameStepTime)
		slot11 = slot0_1

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot11:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_SUCCESS_DATA,
			args1 = {
				slot1_0.scoreNum,
				slot1_0.GetGameUseTimes() + 1,
				slot6
			}
		})
	end)
	slot0_1:bind(SimpleMGEvent.ADD_SCORE, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1)
	end)
	slot0_1:bind(BoatAdGameEvent.OPEN_AD_WINDOW, function (slot0, slot1, slot2)
		slot0_1:pauseGame()
		slot0_1.popUI:oepnAd()
	end)
	slot0_1:bind(BoatAdGameEvent.CLOSE_AD_UI, function (slot0, slot1, slot2)
		slot0_1:resumeGame()
	end)
end

slot0_0.initUI = function(slot0)
	if IsUnityEditor then
		setActive(findTF(slot0._tf, "tpl"), false)
	end

	slot0.clickMask = findTF(slot0._tf, "clickMask")
	slot0.popUI = BoatAdGamePopUI.New(slot0._tf, slot0)

	slot0.popUI:clearUI()

	slot0.gameUI = BoatAdGamingUI.New(slot0._tf, slot0)

	slot0.gameUI:show(false)

	slot0.menuUI = BoatAdGameMenuUI.New(slot0._tf, slot0)

	slot0.menuUI:update(slot0:GetMGHubData())
	slot0.menuUI:show(true)

	slot0.gameScene = BoatAdGameScene.New(slot0._tf, slot0)
end

slot0_0.Update = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.S) then
			slot0.gameUI:press(KeyCode.S, true)
		end

		if Input.GetKeyUp(KeyCode.S) then
			slot0.gameUI:press(KeyCode.S, false)
		end

		if Input.GetKeyDown(KeyCode.W) then
			slot0.gameUI:press(KeyCode.W, true)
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
			slot0.gameScene:press(KeyCode.J, true)
		end
	end
end

slot0_0.readyStart = function(slot0)
	slot0.readyStartFlag = true

	slot1_0.Prepare()
	slot0.popUI:readyStart()
	slot0.menuUI:show(false)
	slot0.gameUI:show(false)
	setActive(findTF(slot0._tf, "sceneBg"), false)
end

slot0_0.gameStart = function(slot0)
	slot0.readyStartFlag = false
	slot0.gameStartFlag = true
	slot0.sendSuccessFlag = false

	slot0.popUI:popCountUI(false)
	slot0.gameUI:start()
	slot0.gameUI:show(true)

	if slot0.bgm ~= slot1_0.game_bgm then
		slot0.bgm = slot1_0.game_bgm

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1_0.game_bgm)
	end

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
	slot0.gameScene:step(slot1_0.deltaTime)
	slot0.gameUI:step(slot1_0.deltaTime)

	if slot1_0.gameTime <= 0 then
		slot0:onGameOver()
	end
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.realTimeStartUp = Time.realtimeSinceStartup

		slot0.timer:Start()
	end
end

slot0_0.timerResume = function(slot0)
	if not slot0.timer.running then
		slot0.realTimeStartUp = Time.realtimeSinceStartup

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
	slot1 = Time.realtimeSinceStartup - slot0.realTimeStartUp
	slot1_0.gameTime = slot1_0.gameTime - slot1
	slot1_0.gameStepTime = slot1_0.gameStepTime + slot1
	slot1_0.deltaTime = slot1
end

slot0_0.addScore = function(slot0, slot1)
	slot1_0.scoreNum = slot1_0.scoreNum + slot1
end

slot0_0.onGameOver = function(slot0_1, slot1)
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
	setActive(findTF(slot0_1._tf, "sceneBg"), true)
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
	slot0:timerResume()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.readyStartFlag then
		return
	end

	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)

		return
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

	slot1_0.Clear()
end

return slot0_0
