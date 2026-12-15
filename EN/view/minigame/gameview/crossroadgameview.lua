local slot0_0, slot1_0
slot0_0 = class("CrossRoadGameView", import("..BaseMiniGameView"))
slot1_0 = 89
slot0_0.LEAVEL_GAME = "leavel game"
slot0_0.OPEN_LEAVEL_UI = "open leave ui"
slot0_0.SUB_LIFE = "sub life"
slot0_0.ADD_LIFE = "add life"
slot0_0.AGAIN = "reGameAgain"

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0._gameVo = CrossRoadGameVo.New(slot1_0)
end

slot0_0.getUIName = function(slot0)
	return CrossRoadGameConst.game_ui
end

slot0_0.getBGM = function(slot0)
	return CrossRoadGameConst.menu_bgm
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initUI()
end

slot0_0.initEvent = function(slot0_1)
	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.OnUpdate, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end

	slot0_1:bind(CrossRoadGameView.LEAVEL_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:resumeGame()
			slot0_1:onGameOver(false)
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(SimpleMGEvent.COUNT_DOWN, function (slot0, slot1, slot2)
		slot0_1:gameStart()
	end)
	slot0_1:bind(SimpleMGEvent.ON_HOME, function (slot0, slot1, slot2)
		slot0_1:emit(BaseUI.ON_HOME)
	end)
	slot0_1:bind(SimpleMGEvent.OPEN_PAUSE_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:PopPauseUI()
	end)
	slot0_1:bind(CrossRoadGameView.OPEN_LEAVEL_UI, function (slot0, slot1, slot2)
		slot0_1.popUI:PopLeaveUI()
	end)
	slot0_1:bind(SimpleMGEvent.PAUSE_GAME, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:pauseGame()
		else
			slot0_1:resumeGame()
		end
	end)
	slot0_1:bind(SimpleMGEvent.BACK_MENU, function (slot0, slot1, slot2)
		slot0_1.gameScene:ShowContainer(false)
		slot0_1:changeBgm(SortGameConst.menu_bgm)
		slot0_1:closeView()
	end)
	slot0_1:bind(SimpleMGEvent.CLOSE_GAME, function (slot0, slot1, slot2)
		slot0_1:closeView()
	end)
	slot0_1:bind(SimpleMGEvent.SHOW_RULE, function (slot0, slot1, slot2)
		local slot3
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.crossroad_minigame_help.tip
		})
	end)
	slot0_1:bind(SimpleMGEvent.READY_START, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(SimpleMGEvent.ADD_SCORE, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1.score)
	end)
	slot0_1:bind(CrossRoadGameView.SUB_LIFE, function (slot0, slot1, slot2)
		slot0_1:changeLife(-1)
	end)
	slot0_1:bind(CrossRoadGameView.ADD_LIFE, function (slot0, slot1, slot2)
		slot0_1:changeLife(CrossRoadGameConst.HONGCHA_GET_LIFE)
	end)
	slot0_1:bind(CrossRoadGameView.AGAIN, function (slot0, slot1, slot2)
		slot0_1:readyStart()
	end)
	slot0_1:bind(SimpleMGEvent.SUBMIT_GAME_SUCCESS, function (slot0, slot1, slot2)
		local slot3
		if not slot0_1.sendSuccessFlag then
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)

			slot3 = getProxy(MiniGameProxy)

			slot3:UpdataHighScore(slot1_0, {
				slot1.num,
				slot1.cnt
			})
		end
	end)
end

slot0_0.initUI = function(slot0)
	setActive(findTF(slot0._tf, "tpl"), false)

	slot0.clickMask = findTF(slot0._tf, "clickMask")
	slot0.menuUIbg1 = findTF(slot0._tf, "ui/bg")
	slot0.menuUIbg2 = findTF(slot0._tf, "ui/bg_1")
	slot0.popUI = CrossRoadPopUI.New(slot0._tf, slot0, slot0._gameVo)

	slot0.popUI:ClearUI()

	slot0.gameUI = CrossRoadGamingUI.New(slot0._tf, slot0, slot0._gameVo)

	slot0.gameUI:Show(false)

	slot0.menuUI = CrossRoadMenuUI.New(slot0._tf, slot0, slot0._gameVo)

	slot0.menuUI:Update()
	slot0.menuUI:Show(true)
	setActive(slot0.menuUIbg1, true)
	setActive(slot0.menuUIbg2, true)

	slot0.gameScene = CrossRoadScene.New(slot0._tf, slot0, slot0._gameVo)

	slot0.gameScene:ShowContainer(true)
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
		slot2 = CrossRoadGameConst.menu_bgm
	elseif slot1 == PipeGameConst.bgm_type_game then
		slot2 = CrossRoadGameConst.game_bgm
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

	slot0._gameVo:Prepare()
	slot0.popUI:ReadyStart()
	slot0.menuUI:Show(false)
	slot0.gameUI:Show(false)
	setActive(slot0.menuUIbg1, false)
	setActive(slot0.menuUIbg2, false)
	slot0.gameScene:Prepare()
end

slot0_0.gameStart = function(slot0)
	slot0.readyStartFlag = false
	slot0.gameStartFlag = true
	slot0.sendSuccessFlag = false

	slot0.popUI:PopCountUI(false)
	slot0.gameUI:Start()
	slot0.gameUI:Show(true)
	slot0.gameScene:Start()
	slot0:timerStart()
	slot0:changeBgm(PipeGameConst.bgm_type_game)
end

slot0_0.gameStep = function(slot0)
	if slot0.gameStartFlag and not slot0.gameStop and not slot0.settlementFlag then
		slot0:stepRunTimeData()
		slot0.gameUI:Step()
		slot0.gameScene:Step()

		if slot0._gameVo:GetTime() <= 0 then
			slot0:onGameOver()
		end
	end
end

slot0_0.timerStart = function(slot0)
	slot0.gamestop = false
end

slot0_0.timerStop = function(slot0)
	slot0.gamestop = true

	slot0.gameScene:Stop()
end

slot0_0.stepRunTimeData = function(slot0)
	slot0._gameVo:Step(Time.deltaTime)
end

slot0_0.addScore = function(slot0, slot1)
	slot0._gameVo:AddScore(slot1)
end

slot0_0.changeLife = function(slot0, slot1)
	if slot0._gameVo:GetLife() + slot1 <= 0 then
		slot0:onGameOver()

		return
	end

	slot0._gameVo:changeLife(slot1)
end

slot0_0.onGameOver = function(slot0_1, slot1)
	local slot2
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot2 = slot0_1._gameVo

	slot2:SetSettlement(true)

	slot0_1.settlementFlag = true
	slot0_1.gameStartFlag = false

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.settlementFlag = false

		slot0_1:clearController()
		slot0_1._gameVo:SetSettlement(false)
		setActive(slot0_1.clickMask, false)
		slot0_1.popUI:UpdateSettlementUI()
		slot0_1.popUI:PopSettlementUI(true)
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
	slot0.popUI:PopPauseUI()
end

slot0_0.clearController = function(slot0)
	slot0.gameScene:Clear()
end

slot0_0.pauseGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	slot0:timerStart()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.gameStartFlag and not slot0.settlementFlag and not slot0.readyStartFlag then
		slot0.popUI:BackPressed()
	end

	if not slot0.gameStartFlag and not slot0.settlementFlag and not slot0.readyStartFlag then
		slot0.menuUI:Show(false)
		slot0:closeView()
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

	Time.timeScale = 1

	if slot0._gameVo then
		slot0._gameVo:Clear()

		slot0._gameVo = nil
	end
end

return slot0_0
