local slot0_0, slot1_0, slot2_0
slot0_0 = class("WatermelonGameView", import("..BaseMiniGameView"))
slot1_0 = nil
slot2_0 = 76

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0._gameVo = WatermelonGameVo.New(slot2_0)
	slot1_0 = slot0._gameVo
end

slot0_0.getUIName = function(slot0)
	return WatermelonGameConst.game_ui
end

slot0_0.getBGM = function(slot0)
	return WatermelonGameConst.menu_bgm
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initUI()
end

slot0_0.initEvent = function(slot0_1)
	if not slot0_1.handle then
		slot0_1.handle = FixedUpdateBeat:CreateListener(slot0_1.OnUpdate, slot0_1)

		FixedUpdateBeat:AddListener(slot0_1.handle)
	end

	slot0_1:bind(WatermelonGameEvent.LEVEL_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:resumeGame()
			slot0_1:onGameOver(false)
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(WatermelonGameEvent.COUNT_DOWN, function (slot0, slot1, slot2)
		slot0_1:gameStart()
	end)
	slot0_1:bind(WatermelonGameEvent.ON_HOME, function (slot0, slot1, slot2)
		slot0_1:emit(BaseUI.ON_HOME)
	end)
	slot0_1:bind(WatermelonGameEvent.OPEN_PAUSE_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popPauseUI()
	end)
	slot0_1:bind(WatermelonGameEvent.OPEN_LEVEL_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:popLeaveUI()
	end)
	slot0_1:bind(WatermelonGameEvent.PAUSE_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:pauseGame()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(WatermelonGameEvent.BACK_MENU, function (slot0, slot1, slot2)
		slot0_1.menuUI:update(slot0_1:GetMGHubData())
		slot0_1.menuUI:show(true)
		slot0_1.gameUI:show(false)
		slot0_1.gameScene:showContainer(false)
		slot0_1:changeBgm(PipeGameConst.bgm_type_default)
	end)
	slot0_1:bind(WatermelonGameEvent.CLOSE_GAME, function (slot0, slot1, slot2)
		slot0_1:closeView()
	end)
	slot0_1:bind(WatermelonGameEvent.GAME_OVER, function (slot0, slot1, slot2)
		slot0_1:onGameOver(slot1)
	end)
	slot0_1:bind(WatermelonGameEvent.SHOW_RULE, function (slot0, slot1, slot2)
		local slot3
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[WatermelonGameConst.rule_tip].tip
		})
	end)
	slot0_1:bind(WatermelonGameEvent.SHOW_RANK, function (slot0, slot1, slot2)
		slot0_1:getRankData()
		slot0_1.popUI:showRank(true)
	end)
	slot0_1:bind(WatermelonGameEvent.READY_START, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(WatermelonGameEvent.STORE_SERVER, function (slot0, slot1, slot2)
		getProxy(MiniGameProxy):UpdataHighScore(slot1_0.gameId, slot1)
	end)
	slot0_1:bind(WatermelonGameEvent.SUBMIT_GAME_SUCCESS, function (slot0, slot1, slot2)
		if not slot0_1.sendSuccessFlag then
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)
		end
	end)
	slot0_1:bind(WatermelonGameEvent.ADD_SCORE, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1.num)
		slot0_1.gameUI:addScore(slot1)
	end)
	slot0_1:bind(WatermelonGameEvent.UPDATE_NEXT_BALL, function (slot0, slot1, slot2)
		slot0_1.gameUI:updateBallId(slot1)
	end)
end

slot0_0.initUI = function(slot0)
	slot1_0:setGameTpl(findTF(slot0._tf, "tpl"))
	setActive(findTF(slot0._tf, "tpl"), false)

	slot0.clickMask = findTF(slot0._tf, "clickMask")
	slot0.popUI = WatermelonGamePopUI.New(slot0._tf, slot0, slot0._gameVo)

	slot0.popUI:clearUI()

	slot0.gameUI = WatermelonGamingUI.New(slot0._tf, slot0, slot0._gameVo)

	slot0.gameUI:show(false)

	slot0.menuUI = WatermelonGameMenuUI.New(slot0._tf, slot0, slot0._gameVo)

	slot0.menuUI:update(slot0:GetMGHubData())
	slot0.menuUI:show(true)

	slot0.gameScene = WatermelonGameScene.New(slot0._tf, slot0, slot0._gameVo)
end

slot0_0.changeBgm = function(slot0, slot1)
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
		slot2 = WatermelonGameConst.menu_bgm
	elseif slot1 == PipeGameConst.bgm_type_game then
		slot2 = WatermelonGameConst.game_bgm
	end

	if slot0.bgm ~= slot2 then
		slot0.bgm = slot2

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)
	end
end

slot0_0.OnUpdate = function(slot0)
	slot0:gameStep()
end

slot0_0.readyStart = function(slot0)
	slot0.readyStartFlag = true

	slot1_0:prepare()
	slot0.popUI:readyStart()
	slot0.menuUI:show(false)
	slot0.gameUI:show(false)
end

slot0_0.gameStart = function(slot0)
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

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.gameStep = function(slot0)
	if slot0.gameStartFlag and not slot0.gameStop then
		slot0:stepRunTimeData()
		slot0.gameUI:step(slot1_0.deltaTime)
		slot0.gameScene:step(slot1_0.deltaTime)
		Physics2D.Simulate(slot1_0.deltaTime)
	end

	if IsUnityEditor then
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
			slot0.gameUI:press(KeyCode.J, true)
		end
	end
end

slot0_0.timerStart = function(slot0)
	slot0.gamestop = false
end

slot0_0.timerResume = function(slot0)
	slot0.gamestop = false

	slot0.gameScene:resume()
end

slot0_0.timerStop = function(slot0)
	slot0.gamestop = true

	slot0.gameScene:stop()
end

slot0_0.getRankData = function(slot0_1)
	pg.m02:sendNotification(GAME.MINI_GAME_FRIEND_RANK, {
		id = slot1_0.gameId,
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

slot0_0.stepRunTimeData = function(slot0)
	local slot1
	slot1 = Time.fixedDeltaTime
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
	slot0_1:emit(BaseMiniGameMediator.GAME_FINISH_TRACKING, {
		game_id = slot0_1._gameVo.gameId,
		hub_id = slot0_1._gameVo.hubId,
		isComplete = slot1 and 1 or 0
	})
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
		FixedUpdateBeat:RemoveListener(slot0.handle)
	end

	if slot0._tf and LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	Time.timeScale = 1

	slot1_0:clear()
end

return slot0_0
