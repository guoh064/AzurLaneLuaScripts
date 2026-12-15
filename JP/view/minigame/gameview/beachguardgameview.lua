local slot1, slot2, slot3, slot0_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("BeachGuardGameView", import("..BaseMiniGameView"))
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
slot0_0.OPEN_BOOK = "open book"
slot0_0.RECYCLES_CHAR = "RECYCLES CHAR"
slot0_0.RECYCLES_CHAR_CANCEL = "RECYCLES CHAR CANCEL"
slot0_0.DRAG_CHAR = "DRAG CHAR"
slot0_0.PULL_CHAR = "PULL CHAR"
slot0_0.USE_SKILL = "USE SKILL"
slot0_0.ADD_CRAFT = "ADD CRAFT"
slot0_0.ADD_ENEMY = "ADD ENEMY"
slot0_0.CREATE_CHAR_DAMAGE = "create char damage"
slot0_0.REMOVE_CHAR = "REMOVE CHAR"
slot0_0.BULLET_DAMAGE = "BULLET DAMAGE"
slot0_0.GAME_OVER = "GAME OVER"
slot0_0.ENEMY_COMMING = "enemy comming"
slot1 = 1920
slot2 = 1080
slot3 = "bar-soft"
slot4_0 = 6000
slot5_0 = "pvzminigame_help"
slot6_0 = Application.targetFrameRate
slot6_0 = slot6_0 or 60

slot0_0.getUIName = function(slot0)
	return "BeachGuardGameUI"
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0:initEvent()
	slot0:initUI()
	slot0:initController()
	slot0.beachGuardUI:clearUI()
	setActive(slot0.bg, true)
	slot0.menuUI:show(true)
	slot0.menuUI:update(slot0:GetMGHubData())
	slot0:PlayGuider("NG0035")
end

slot0_0.PlayGuider = function(slot0, slot1)
	if not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) then
		pg.NewGuideMgr.GetInstance():Play(slot1)
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = slot1
		})
	end
end

slot0_0.initData = function(slot0_1)
	if slot6_0 > 60 then
		slot6_0 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot6_0, -1)
	slot0_1.gameData = {
		path = "ui/minigameui/beachguardgameui_atlas",
		game_time = slot4_0,
		drop = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop,
		total_times = slot0_1:GetMGHubData():getConfig("reward_need"),
		rule_tip = slot5_0,
		asset = BeachGuardAsset.New(slot0_1._tf)
	}
end

slot0_0.initEvent = function(slot0_1)
	if not slot0_1.handle and IsUnityEditor then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end

	slot0_1:bind(BeachGuardGameView.LEVEL_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:resumeGame()
			slot0_1:onGameOver()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(BeachGuardGameView.COUNT_DOWN, function (slot0, slot1, slot2)
		slot0_1:gameStart()
	end)
	slot0_1:bind(BeachGuardGameView.OPEN_PAUSE_UI, function (slot0, slot1, slot2)
		slot0_1.beachGuardUI:popPauseUI()
	end)
	slot0_1:bind(BeachGuardGameView.OPEN_LEVEL_UI, function (slot0, slot1, slot2)
		slot0_1.beachGuardUI:popLeaveUI()
	end)
	slot0_1:bind(BeachGuardGameView.PAUSE_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:pauseGame()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(BeachGuardGameView.BACK_MENU, function (slot0, slot1, slot2)
		setActive(slot0_1.sceneContainer, false)
		slot0_1.menuUI:update(slot0_1:GetMGHubData())
		slot0_1.menuUI:show(true)
		slot0_1.gameUI:show(false)
	end)
	slot0_1:bind(BeachGuardGameView.CLOSE_GAME, function (slot0, slot1, slot2)
		slot0_1:closeView()
	end)
	slot0_1:bind(BeachGuardGameView.ENEMY_COMMING, function (slot0, slot1, slot2)
		slot0_1.gameUI:setEnemyComming()
	end)
	slot0_1:bind(BeachGuardGameView.GAME_OVER, function (slot0, slot1, slot2)
		slot0_1:onGameOver()
	end)
	slot0_1:bind(BeachGuardGameView.SHOW_RULE, function (slot0, slot1, slot2)
		local slot3
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[slot5_0].tip
		})
	end)
	slot0_1:bind(BeachGuardGameView.READY_START, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(BeachGuardGameView.STORE_SERVER, function (slot0, slot1, slot2)
		slot0_1:StoreDataToServer({
			slot1
		})
	end)
	slot0_1:bind(BeachGuardGameView.SUBMIT_GAME_SUCCESS, function (slot0, slot1, slot2)
		if not slot0_1.sendSuccessFlag then
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)
		end
	end)
	slot0_1:bind(BeachGuardGameView.RECYCLES_CHAR, function (slot0, slot1, slot2)
		slot0_1:changeRecycles(slot1)
	end)
	slot0_1:bind(BeachGuardGameView.RECYCLES_CHAR_CANCEL, function (slot0, slot1, slot2)
		slot0_1.gameUI:cancelRecycle()
		slot0_1:changeRecycles(false)
	end)
	slot0_1:bind(BeachGuardGameView.DRAG_CHAR, function (slot0, slot1, slot2)
		slot0_1.sceneMgr:setDrag(slot1)
	end)
	slot0_1:bind(BeachGuardGameView.PULL_CHAR, function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot11
		slot4 = slot1.line_index
		slot5 = slot1.grid_index
		slot6 = BeachGuardConst.char_card[slot1.card_id]
		slot7 = slot6.char_id
		slot8 = slot6.cost
		slot9 = slot6.once
		slot11 = slot0_1.runningData.sceneChars

		if slot0_1.runningData.goodsNum < slot8 then
			return
		end

		if slot9 and table.contains(slot11, slot7) then
			return
		end

		if slot0_1.sceneMgr:pullChar(slot7, slot4, slot5) then
			slot0_1:goodsUpdate(-1 * math.abs(slot8))
			slot0_1:pullSceneChar(slot7)
		end
	end)
	slot0_1:bind(BeachGuardGameView.USE_SKILL, function (slot0, slot1, slot2)
		slot0_1.sceneMgr:useSkill(slot1)
	end)
	slot0_1:bind(BeachGuardGameView.ADD_CRAFT, function (slot0, slot1, slot2)
		slot0_1:goodsUpdate(slot1.num)
	end)
	slot0_1:bind(BeachGuardGameView.ADD_ENEMY, function (slot0, slot1, slot2)
		slot0_1.sceneMgr:addEnemy(slot1)
	end)
	slot0_1:bind(BeachGuardGameView.CREATE_CHAR_DAMAGE, function (slot0, slot1, slot2)
		slot0_1.sceneMgr:craeteCharDamage(slot1)
	end)
	slot0_1:bind(BeachGuardGameView.REMOVE_CHAR, function (slot0, slot1, slot2)
		slot0_1:removeSceneChar(slot1:getId())
		slot0_1.sceneMgr:removeChar(slot1)

		if slot1 and slot1:getCamp() == 2 then
			slot0_1:addScore(slot1:getScore())
		end
	end)
	slot0_1:bind(BeachGuardGameView.BULLET_DAMAGE, function (slot0, slot1, slot2)
		slot0_1.sceneMgr:bulletDamage(slot1)
	end)
end

slot0_0.onEventHandle = function(slot0, slot1)
end

slot0_0.initUI = function(slot0)
	slot0.sceneMask = findTF(slot0._tf, "sceneMask")
	slot0.sceneContainer = findTF(slot0._tf, "sceneMask/sceneContainer")
	slot0.clickMask = findTF(slot0._tf, "clickMask")
	slot0.bg = findTF(slot0._tf, "bg")
	slot0.beachGuardUI = BeachGuardUI.New(slot0._tf, slot0.gameData, slot0)
	slot0.gameUI = BeachGuardGameUI.New(slot0._tf, slot0.gameData, slot0)
	slot0.menuUI = BeachGuardMenuUI.New(slot0._tf, slot0.gameData, slot0)
end

slot0_0.initController = function(slot0)
	slot0.sceneMgr = BeachGuardSceneMgr.New(slot0.sceneMask, slot0.gameData, slot0)
end

slot0_0.Update = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor and Input.GetKeyDown(KeyCode.S) then
		-- Nothing
	end
end

slot0_0.readyStart = function(slot0)
	local slot1, slot3
	slot0.readyStartFlag = true

	slot0.beachGuardUI:readyStart()
	slot0.menuUI:show(false)
	slot0.gameUI:show(false)

	slot1 = slot0:getChapter()
	slot2 = BeachGuardConst.chapater_enemy[slot1].init_goods
	slot3 = BeachGuardConst.chapter_data[slot1]

	if slot3.fog then
		BeachGuardConst.enemy_bullet_width = BeachGuardConst.enemy_bullet_fog
	else
		BeachGuardConst.enemy_bullet_width = BeachGuardConst.enemy_bullet_defaut
	end

	slot0.runningData = {
		scoreNum = 0,
		stepTime = 0,
		gameStepTime = 0,
		gameTime = slot0.gameData.game_time,
		chapter = slot1,
		goodsNum = slot2 or 0,
		sceneChars = {},
		fog = slot3.fog
	}

	slot0.sceneMgr:setData(slot0.runningData)
end

slot0_0.getChapter = function(slot0)
	local slot1
	slot1 = nil
	slot1 = (not slot0:GetMGHubData().usedtime or slot0:GetMGHubData().usedtime == 0) and 1 or slot0:GetMGHubData().count > 0 and slot0:GetMGHubData().usedtime + 1 or slot0:GetMGHubData().usedtime

	print("return chapter is " .. slot1)

	return slot1
end

slot0_0.gameStart = function(slot0)
	slot0.readyStartFlag = false
	slot0.gameStartFlag = true
	slot0.sendSuccessFlag = false

	setActive(slot0.sceneContainer, true)
	setActive(slot0.bg, false)
	slot0.beachGuardUI:popCountUI(false)
	slot0.gameUI:firstUpdate(slot0.runningData)
	slot0.gameUI:show(true)
	slot0.sceneMgr:start()
	slot0:timerStart()
end

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0:stepRunTimeData()
	slot0.sceneMgr:step()
	slot0.gameUI:update(slot0.runningData)

	if slot0.runningData.gameTime <= 0 then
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
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.stepRunTimeData = function(slot0)
	local slot1
	slot1 = Time.deltaTime

	if slot1 > 0.016 then
		slot1 = 0.016
	end

	slot0.runningData.gameTime = slot0.runningData.gameTime - slot1
	slot0.runningData.gameStepTime = slot0.runningData.gameStepTime + slot1
	slot0.runningData.deltaTime = slot1
end

slot0_0.changeRecycles = function(slot0, slot1)
	slot0.runningData.recycles = slot1

	slot0.sceneMgr:changeRecycles(slot1)
	slot0:runningUpdate()
end

slot0_0.addScore = function(slot0, slot1)
	slot0.runningData.scoreNum = slot0.runningData.scoreNum + slot1
end

slot0_0.pullSceneChar = function(slot0, slot1)
	table.insert(slot0.runningData.sceneChars, slot1)
	slot0:runningUpdate()
end

slot0_0.removeSceneChar = function(slot0, slot1)
	for slot5 = #slot0.runningData.sceneChars, 1, -1 do
		if slot0.runningData.sceneChars[slot5] == slot1 then
			table.remove(slot0.runningData.sceneChars, slot5)
		end
	end
end

slot0_0.goodsUpdate = function(slot0, slot1)
	slot0.runningData.goodsNum = slot0.runningData.goodsNum + slot1

	slot0.gameUI:updateGoods(slot1)
end

slot0_0.runningUpdate = function(slot0)
end

slot0_0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()
	slot0_1:clearGame()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1.beachGuardUI:updateSettlementUI(slot0_1:GetMGData(), slot0_1:GetMGHubData(), slot0_1.runningData)
		slot0_1.beachGuardUI:openSettlementUI(true)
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
	slot0.beachGuardUI:popPauseUI()
end

slot0_0.clearGame = function(slot0)
	slot0.sceneMgr:clear()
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

		slot0.beachGuardUI:backPressed()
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

	slot0:destroyController()
	BeachGuardAsset.clear()
end

slot0_0.destroyController = function(slot0)
end

return slot0_0
