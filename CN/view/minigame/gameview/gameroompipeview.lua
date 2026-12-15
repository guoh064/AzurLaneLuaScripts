local slot0, slot1_0
slot0 = class("GameRoomPipeView", import("..BaseMiniGameView"))
slot1_0 = import("view.miniGame.gameView.PipeGame.PipeGameVo")

slot0.getUIName = function(slot0)
	return slot1_0.game_room_ui
end

slot0.getBGM = function(slot0)
	return slot1_0.menu_bgm
end

slot0.didEnter = function(slot0)
	slot0:initData()
	slot0:initEvent()
	slot0:initUI()
end

slot0.initData = function(slot0_1)
	local slot1
	slot1_0.Init(slot0_1:GetMGData().id, slot0_1:GetMGHubData().id)
	slot1_0.SetGameTpl(findTF(slot0_1._tf, "tpl"))

	if slot1_0.frameRate > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)
end

slot0.initEvent = function(slot0_1)
	if not slot0_1.handle and IsUnityEditor then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.UpdateBeat, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end

	slot0_1:bind(PipeGameEvent.LEVEL_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:resumeGame()
			slot0_1.gameScene:setGameOver()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(PipeGameEvent.COUNT_DOWN, function (slot0, slot1, slot2)
		slot0_1:gameStart()
	end)
	slot0_1:bind(PipeGameEvent.ON_HOME, function (slot0, slot1, slot2)
		slot0_1:emit(BaseUI.ON_HOME)
	end)
	slot0_1:bind(PipeGameEvent.OPEN_PAUSE_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popPauseUI()
	end)
	slot0_1:bind(PipeGameEvent.OPEN_LEVEL_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popLeaveUI()
	end)
	slot0_1:bind(PipeGameEvent.PAUSE_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:pauseGame()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(PipeGameEvent.BACK_MENU, function (slot0, slot1, slot2)
		slot0_1.menuUI:update(slot0_1:GetMGHubData())
		slot0_1.menuUI:show(true)
		slot0_1.gameUI:show(false)
		slot0_1.gameScene:showContainer(false)
		slot0_1:changeBgm(PipeGameConst.bgm_type_default)
		slot0_1:openCoinLayer(true)
	end)
	slot0_1:bind(PipeGameEvent.CLOSE_GAME, function (slot0, slot1, slot2)
		slot0_1:closeView()
	end)
	slot0_1:bind(PipeGameEvent.GAME_OVER, function (slot0, slot1, slot2)
		slot0_1:onGameOver()
	end)
	slot0_1:bind(PipeGameEvent.SHOW_RULE, function (slot0, slot1, slot2)
		slot0_1:openCoinLayer(not slot1)
	end)
	slot0_1:bind(PipeGameEvent.SHOW_RANK, function (slot0, slot1, slot2)
		slot0_1:getRankData()
		slot0_1.popUI:showRank(slot1)
	end)
	slot0_1:bind(PipeGameEvent.READY_START, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(PipeGameEvent.STORE_SERVER, function (slot0, slot1, slot2)
		getProxy(MiniGameProxy):UpdataHighScore(slot1_0.game_id, slot1)
	end)
	slot0_1:bind(PipeGameEvent.SUBMIT_GAME_SUCCESS, function (slot0, slot1, slot2)
		slot0_1:SendSuccess(slot1_0.scoreNum)
	end)
	slot0_1:bind(PipeGameEvent.ADD_SCORE, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1.num)
		slot0_1.gameUI:addScore(slot1)
	end)
end

slot0.initUI = function(slot0)
	if IsUnityEditor then
		setActive(findTF(slot0._tf, "tpl"), false)
	end

	slot0.clickMask = findTF(slot0._tf, "clickMask")
	slot0.popUI = PipeGamePopUI.New(slot0._tf, slot0)

	slot0.popUI:clearUI()

	slot0.gameUI = PipeGamingUI.New(slot0._tf, slot0)

	slot0.gameUI:show(false)

	slot0.menuUI = PipeGameMenuUI.New(slot0._tf, slot0)

	slot0.menuUI:update(slot0:GetMGHubData())
	slot0.menuUI:setGameRoomUI(slot0:getGameRoomData() and true or false)
	slot0.menuUI:show(true)

	slot0.gameScene = PipeGameScene.New(slot0._tf, slot0)
end

slot0.changeBgm = function(slot0, slot1)
	local slot2
	slot2 = nil

	if slot1 == PipeGameConst.bgm_type_default then
		slot2 = slot0:getBGM()

		if not slot2 then
			if pg.CriMgr.GetInstance():IsDefaultBGM() then
				slot2 = pg.voice_bgm.NewMainScene.default_bgm
			else
				slot2 = pg.voice_bgm.NewMainScene.bgm
			end
		end
	elseif slot1 == PipeGameConst.bgm_type_menu then
		slot2 = slot1_0.menu_bgm
	elseif slot1 == PipeGameConst.bgm_type_game then
		slot2 = slot1_0.game_bgm
	end

	if slot0.bgm ~= slot2 then
		slot0.bgm = slot2

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)
	end
end

slot0.UpdateBeat = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end
end

slot0.readyStart = function(slot0)
	slot0.readyStartFlag = true

	slot1_0.Prepare()
	slot0.popUI:readyStart()
	slot0.menuUI:show(false)
	slot0.gameUI:show(false)
	slot0:openCoinLayer(false)
end

slot0.gameStart = function(slot0)
	slot0.readyStartFlag = false
	slot0.gameStartFlag = true
	slot0.sendSuccessFlag = false

	slot0.popUI:popCountUI(false)
	slot0.gameUI:start()
	slot0.gameUI:show(true)
	slot0.gameScene:start()
	slot0:timerStart()
	slot0:changeBgm(PipeGameConst.bgm_type_game)
end

slot0.changeSpeed = function(slot0, slot1)
end

slot0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0.gameStep = function(slot0)
	slot0:stepRunTimeData()
	slot0.gameScene:step(slot1_0.deltaTime)
	slot0.gameUI:step(slot1_0.deltaTime)
end

slot0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0.timerResume = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end

	slot0.gameScene:resume()
end

slot0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.gameScene:stop()
end

slot0.stepRunTimeData = function(slot0)
	local slot1
	slot1 = Time.deltaTime
	slot1_0.gameTime = slot1_0.gameTime - slot1

	if not slot1_0.startSettlement then
		slot1_0.gameDragTime = slot1_0.gameDragTime - slot1

		if slot1_0.gameDragTime < 0 then
			slot1_0.gameDragTime = 0
		end
	end

	slot1_0.gameStepTime = slot1_0.gameStepTime + slot1
	slot1_0.deltaTime = slot1
end

slot0.addScore = function(slot0, slot1)
	slot1_0.scoreNum = slot1_0.scoreNum + slot1
end

slot0.onGameOver = function(slot0_1)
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
	slot0.popUI:popPauseUI()
end

slot0.clearController = function(slot0)
	slot0.gameScene:clear()
end

slot0.pauseGame = function(slot0)
	slot0.gameStop = true

	slot0:changeSpeed(0)
	slot0:timerStop()
end

slot0.resumeGame = function(slot0)
	slot0.gameStop = false

	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0.getRankData = function(slot0_1)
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
			slot0_1.popUI:updateRankData(slot1)
		end
	})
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

		slot0.popUI:backPressed()
	end
end

slot0.OnSendMiniGameOPDone = function(slot0, slot1)
end

slot0.willExit = function(slot0)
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

return slot0
