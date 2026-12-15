local slot2, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0
slot0_0 = class("RPSGameLayer", import("..base.BaseUI"))
slot1_0 = 600000000
slot2 = "ui/rpsgameui_atlas"
slot3_0 = 75
slot4_0 = 1
slot5_0 = 2
slot6_0 = 3
slot7_0 = 4
slot8_0 = 5
slot9_0 = 5
slot10_0 = 3
slot11_0 = 0.1
slot12_0 = 0.1
slot13_0 = 2
slot14_0 = 5
slot16_0 = 140 * 0.7
slot17_0 = "event show panel closed"
slot18_0 = "event take card"
slot19_0 = "event compared card end"
slot20_0 = {
	["23"] = "action9",
	["13"] = "action3",
	["33"] = "action4",
	["12"] = "action2",
	["11"] = "action1",
	["32"] = "action6",
	["22"] = "action7",
	["21"] = "action8",
	["31"] = "action5"
}

slot21_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {
		Ctor = function (slot0)
			local slot4, slot5, slot6
			slot0._tf = slot0_1
			slot0._event = slot1_1
			slot0._topCardTpl = slot3_1
			slot0._bottomCardTpl = slot2_1

			setActive(slot0._tf, false)
			GetComponent(findTF(slot0._tf, "top/bg/desc/img"), typeof(Image)):SetNativeSize()

			slot4 = Image

			GetComponent(findTF(slot0._tf, "bottom/bg/desc/img"), typeof(slot4)):SetNativeSize()

			slot0._topContent = findTF(slot0._tf, "top/content")
			slot0._bottomContent = findTF(slot0._tf, "bottom/content")
			slot0.topCards = {}
			slot0.bottomCards = {}

			for slot4 = 1, slot8_0 do
				slot5 = tf(instantiate(slot0._topCardTpl))
				slot6 = tf(instantiate(slot0._bottomCardTpl))

				SetParent(slot5, slot0._topContent)
				SetParent(slot6, slot0._bottomContent)
				setActive(slot5, true)
				setActive(slot6, true)
				table.insert(slot0.topCards, slot5)
				table.insert(slot0.bottomCards, slot6)
			end
		end,
		setCardData = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1.other_cards
			slot3 = slot1.my_cards

			for slot7 = 1, slot8_0 do
				slot0:setCardChildsVisible(findTF(slot0.topCards[slot7], "ad"), false)
				slot0:setCardChildsVisible(findTF(slot0.bottomCards[slot7], "ad"), false)
				setActive(findTF(slot0.topCards[slot7], "ad/" .. slot2[slot7]), true)
				setActive(findTF(slot0.bottomCards[slot7], "ad/" .. slot3[slot7]), true)
			end
		end,
		setCardChildsVisible = function (slot0, slot1, slot2)
			for slot6 = 1, slot1.childCount do
				setActive(slot1:GetChild(slot6 - 1), slot2)
			end
		end,
		start = function (slot0)
			slot0._countTime = slot9_0

			slot0:setVisible(true)
		end,
		step = function (slot0, slot1)
			if slot0._countTime then
				slot0._countTime = slot0._countTime - slot1

				if slot0._countTime <= 0 then
					slot0._countTime = nil

					slot0:setVisible(false)
					slot0._event:emit(slot17_0)

					return
				end
			end
		end,
		setVisible = function (slot0, slot1)
			setActive(slot0._tf, slot1)
		end
	}

	slot4:Ctor()

	return slot4
end

slot22_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Ctor = function (slot0_2)
			local slot5, slot4_2
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2.btnTake = findTF(slot0_2._tf, "btnTake")

			setText(findTF(slot0_2.btnTake, "txt"), i18n("rps_game_take_card"))

			slot4_2 = function()
				slot0_2:takeMyCard()
			end

			onButton(slot0_2._event, slot0_2.btnTake, slot4_2, SFX_CONFIRM)

			slot0_2.myCardTfs = {}

			for slot4_2 = 1, slot8_0 do
				slot5 = findTF(slot0_2._tf, "bottomCard/cardContent/" .. slot4_2)

				table.insert(slot0_2.myCardTfs, slot5)
				onButton(slot0_2._event, slot5, function ()
					if slot0_2.lockSelect then
						return
					end

					slot0_2.cardSelectIndex = slot4_2

					slot0_2:updateSelectCard()
				end, SFX_CONFIRM)
			end

			slot0_2.otherCardTfs = {}

			for slot4 = 1, slot8_0 do
				table.insert(slot0_2.otherCardTfs, findTF(slot0_2._tf, "topCard/cardContent/" .. slot4))
			end

			slot0_2.myHearts = {}
			slot0_2.otherHearts = {}

			for slot4 = 1, slot10_0 do
				table.insert(slot0_2.myHearts, findTF(slot0_2._tf, "bottomStatus/heart/" .. slot4))
				table.insert(slot0_2.otherHearts, findTF(slot0_2._tf, "topStatus/heart/" .. slot4))
			end

			slot0_2.takeTimeText = findTF(slot0_2._tf, "takeTime/text")
			slot0_2.compareTf = findTF(slot0_2._tf, "compare")
			slot0_2.spineAnimTf = findTF(slot0_2._tf, "compare/mask/RPSSpine")
			slot0_2.spineAnim = GetComponent(slot0_2.spineAnimTf, typeof(SpineAnimUI))
		end,
		updateSelectCard = function (slot0)
			local slot5
			for slot4 = 1, #slot0.myCardTfs do
				slot5 = slot0.myCardTfs[slot4].anchoredPosition

				if slot0.cardSelectIndex and slot0.cardSelectIndex == slot4 then
					slot0.myCardTfs[slot4].anchoredPosition = Vector2(slot5.x, 100)

					setActive(findTF(slot0.myCardTfs[slot4], "AD/select"), true)
				else
					slot0.myCardTfs[slot4].anchoredPosition = Vector2(slot5.x, 0)

					setActive(findTF(slot0.myCardTfs[slot4], "AD/select"), false)
				end
			end
		end,
		updateDetail = function (slot0, slot1)
			local slot2, slot3, slot4, slot5
			slot2 = slot1.my_cards
			slot3 = slot1.other_cards
			slot4 = slot1.my_heart
			slot5 = slot1.other_heart
			slot0.myCardNum = #slot2
			slot0.otherCardNum = #slot3

			setActive(slot0.btnTake, #slot2 ~= 0)

			for slot9 = 1, #slot0.myCardTfs do
				if slot9 <= #slot2 then
					slot0:updateCardIndex(slot0.myCardTfs[slot9], slot2[slot9], false)
				end

				setActive(slot0.myCardTfs[slot9], slot9 <= #slot2)
			end

			for slot9 = 1, #slot0.otherCardTfs do
				slot0:updateCardCount(slot0.otherCardTfs[slot9], #slot3)

				if slot0.otherCardNum <= 0 then
					setActive(slot0.otherCardTfs[slot9], false)
				else
					setActive(slot0.otherCardTfs[slot9], slot9 <= 1)
				end
			end

			for slot9 = 1, #slot0.myHearts do
				setActive(slot0.myHearts[slot9], slot9 <= slot4)
			end

			for slot9 = 1, #slot0.otherHearts do
				setActive(slot0.otherHearts[slot9], slot9 <= slot5)
			end

			slot0.takeTimeText.anchoredPosition = Vector2(-(slot8_0 - slot0.myCardNum) * slot16_0, 0)
		end,
		updateCardCount = function (slot0, slot1, slot2)
			setText(findTF(slot1, "text"), tostring(slot2))
		end,
		updateCardIndex = function (slot0, slot1, slot2)
			slot0:setCardChildsVisible(findTF(slot1, "AD"), false)
			setActive(findTF(slot1, "AD/" .. slot2), true)
		end,
		setCardChildsVisible = function (slot0, slot1, slot2)
			for slot6 = 1, slot1.childCount do
				setActive(slot1:GetChild(slot6 - 1), slot2)
			end
		end,
		start = function (slot0)
			slot0.cardSelectIndex = nil

			slot0:updateLock(false)
			slot0:setVisible(false)
			setActive(slot0.compareTf, false)
		end,
		step = function (slot0_2, slot1)
			if slot0_2.myCardTime and not slot0_2.myCardCompared and slot0_2.myCardTime > 0 then
				slot0_2.myCardTime = slot0_2.myCardTime - slot1

				if slot0_2.myCardTime <= 0 then
					slot0_2.myCardTime = nil
					slot0_2.cardSelectIndex = math.random(1, slot0_2.myCardNum)

					slot0_2:takeMyCard()
				end
			end

			if not slot0_2.comparedShowTime and slot0_2.myCardCompared and slot0_2.otherCardCompared then
				slot0_2.comparedShowTime = slot11_0
			end

			if slot0_2.comparedShowTime and slot0_2.comparedShowTime > 0 then
				slot0_2.comparedShowTime = slot0_2.comparedShowTime - slot1

				if slot0_2.comparedShowTime <= 0 then
					slot0_2.comparedShowTime = 0

					setActive(slot0_2.compareTf, true)
					slot0_2:SetActionWithFinishCallback(slot0_2.spineAnim, slot20_0[slot0_2.myCardCompared .. slot0_2.otherCardCompared], 0, function ()
						setActive(slot0_2.compareTf, false)

						slot0_2.comparedStepTime = slot12_0
					end, true, function ()
					end)
				end
			end

			if slot0_2.comparedStepTime and slot0_2.comparedStepTime > 0 then
				slot0_2.comparedStepTime = slot0_2.comparedStepTime - slot1

				if slot0_2.comparedStepTime and slot0_2.comparedStepTime <= 0 then
					slot0_2.comparedStepTime = nil
					slot0_2.comparedShowTime = nil
					slot0_2.myCardCompared = nil
					slot0_2.otherCardCompared = nil

					slot0_2._event:emit(slot19_0)
				end
			end

			if slot0_2.myCardTime then
				setText(slot0_2.takeTimeText, tostring(math.ceil(slot0_2.myCardTime)))
			else
				setText(slot0_2.takeTimeText, "")
			end

			if slot0_2.myCardCompared and isActive(slot0_2.btnTake) then
				setActive(slot0_2.btnTake, false)
			elseif not slot0_2.myCardCompared and not isActive(slot0_2.btnTake) then
				setActive(slot0_2.btnTake, true)
			end
		end,
		startUp = function (slot0)
			slot0.myCardTime = slot14_0

			slot0:setVisible(true)
		end,
		setMyCompareCard = function (slot0, slot1)
			slot0.myCardCompared = slot1
		end,
		setOtherCompareCard = function (slot0, slot1)
			slot0.otherCardCompared = slot1
		end,
		takeMyCard = function (slot0)
			if slot0.lockSelect then
				return
			end

			if slot0.myCardNum == 1 and not slot0.cardSelectIndex then
				slot0.cardSelectIndex = 1
			end

			if slot0.cardSelectIndex then
				slot0._event:emit(slot18_0, slot0.cardSelectIndex)

				slot0.cardSelectIndex = nil

				slot0:updateLock(true)
				slot0:updateSelectCard()
			end
		end,
		updateLock = function (slot0, slot1)
			local slot2
			slot2 = not slot1 and slot14_0
			slot0.myCardTime = slot2 or nil
			slot0.lockSelect = slot1
		end,
		setVisible = function (slot0, slot1)
			setActive(slot0._tf, slot1)
		end,
		SetActionWithFinishCallback = function (slot0, slot1_2, slot2, slot3, slot4_2, slot5, slot6_2)
			if slot4_2 or slot6_2 then
				slot1_2:SetActionCallBack(function (slot0)
					if slot0 == "finish" and slot4_2 then
						slot1_2:SetActionCallBack(nil)
						slot4_2()
					elseif slot0 == "action" and slot6_2 then
						slot6_2()
					end
				end)
			else
				slot1_2:SetActionCallBack(nil)
			end

			slot1_2:SetAction(slot2, slot3)
		end,
		dispose = function (slot0)
			slot0.spineAnim:SetActionCallBack(nil)
		end
	}

	slot2:Ctor()

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "RPSGameUI"
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:readyStart()
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot19_0, function (slot0, slot1, slot2)
		if slot0_1.myTakeCard == slot0_1.otherTakeCard + 1 or slot0_1.myTakeCard + 2 == slot0_1.otherTakeCard then
			slot0_1.gameData.my_heart = slot0_1.gameData.my_heart - 1

			slot0_1:sendGamingNotice(2)
		elseif slot0_1.myTakeCard ~= slot0_1.otherTakeCard then
			slot0_1.gameData.other_heart = slot0_1.gameData.other_heart - 1

			slot0_1:sendGamingNotice(1)
		else
			slot0_1:sendGamingNotice(3)
		end

		slot0_1.detailPanel:updateDetail(slot0_1.gameData)

		if slot0_1.gameData.my_heart == 0 or slot0_1.gameData.other_heart == 0 or #slot0_1.gameData.my_cards == 0 then
			slot0_1.gameState = slot7_0
			slot0_1.gameStartFlag = false

			slot0_1:showSettlement()
		else
			slot0_1.gameState = slot5_0
			slot0_1.otherTakeCard = nil
			slot0_1.myTakeCard = nil

			slot0_1.detailPanel:updateLock(false)
		end
	end)
	slot0_1:bind(slot17_0, function (slot0, slot1, slot2)
		slot0_1.gameState = slot5_0

		if slot0_1.detailPanel then
			slot0_1.detailPanel:startUp()
		end
	end)
	slot0_1:bind(slot18_0, function (slot0, slot1, slot2)
		if slot0_1.gameState == slot5_0 then
			slot0_1.gameState = slot6_0
			slot0_1.myTakeCard = table.remove(slot0_1.gameData.my_cards, slot1)

			slot0_1.detailPanel:setMyCompareCard(slot0_1.myTakeCard)
			slot0_1.detailPanel:updateDetail(slot0_1.gameData)
		end
	end)
end

slot0_0.sendGamingNotice = function(slot0, slot1)
	slot0:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
		operationCode = "GAME_RPS_RESULT",
		index = slot1,
		miniGameId = slot3_0
	})
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot1 = Application.targetFrameRate <= 60 and Application.targetFrameRate
	slot1 = slot1 or 60
	slot0_1.stepCount = 1 / slot1
	slot0_1.realTimeStartUp = Time.realtimeSinceStartup
	slot0_1.timer = Timer.New(function ()
		if slot0_1.stepCount < Time.realtimeSinceStartup - slot0_1.realTimeStartUp then
			slot0_1:onTimer()

			slot0_1.realTimeStartUp = Time.realtimeSinceStartup
		end
	end, 1 / slot1, -1)
end

slot0_0.initUI = function(slot0_1)
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_container/scene_background")
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene_container/scene")
	slot0_1.bgTf = findTF(slot0_1._tf, "bg")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "btnOver"), function ()
		slot0_1:checkGameExit()
	end, SFX_CANCEL)
	SetActive(slot0_1.settlementUI, false)
end

slot0_0.initGameUI = function(slot0_1)
	local slot1
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")

	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:checkGameExit()
	end)

	slot0_1.dragDelegate = GetOrAddComponent(slot0_1.sceneTf, "EventTriggerListener")
	slot0_1.dragDelegate.enabled = true
	slot1 = slot0_1.dragDelegate

	slot1:AddPointDownFunc(function (slot0, slot1)
	end)

	slot0_1.showPanel = slot21_0(findTF(slot0_1.sceneTf, "showPanel"), slot0_1, findTF(slot0_1.sceneTf, "tpls/card_1"), findTF(slot0_1.sceneTf, "tpls/card_2"))
	slot0_1.detailPanel = slot22_0(findTF(slot0_1.sceneTf, "detailPanel"), slot0_1)
end

slot0_0.Update = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor then
		-- Nothing
	end
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneTf, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.gameUI, false)
end

slot0_0.readyStart = function(slot0)
	slot0:gameStart()
end

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "scene_container"), true)
	setActive(findTF(slot0.bgTf, "on"), false)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.gameStepTime = 0
	slot0.gameTime = slot1_0
	slot0.gameData = slot0:createGameData()
	slot0.gameState = slot4_0

	slot0.showPanel:setCardData(slot0.gameData)
	slot0.detailPanel:updateDetail(slot0.gameData)
	slot0:updateGameUI()
	slot0:timerStart()

	if slot0.showPanel then
		slot0.showPanel:start()
	end

	if slot0.detailPanel then
		slot0.detailPanel:start()
	end
end

slot0_0.createGameData = function(slot0)
	local slot1, slot2
	slot1 = {
		1,
		2,
		3
	}
	slot2 = {
		1,
		2,
		3
	}

	for slot6 = 4, slot8_0 do
		table.insert(slot1, math.random(1, 3))
		table.insert(slot2, math.random(1, 3))
	end

	table.sort(slot1, function (slot0, slot1)
		return slot0 < slot1
	end)
	table.sort(slot2, function (slot0, slot1)
		return slot0 < slot1
	end)

	return {
		other_cards = slot1,
		my_cards = slot2,
		my_heart = slot10_0,
		other_heart = slot10_0
	}
end

slot0_0.transformColor = function(slot0, slot1)
	return Color.New(tonumber(string.sub(slot1, 1, 2), 16) / 255, tonumber(string.sub(slot1, 3, 4), 16) / 255, tonumber(string.sub(slot1, 5, 6), 16) / 255)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0.deltaTime = Time.realtimeSinceStartup - slot0.realTimeStartUp
	slot0.gameTime = slot0.gameTime - slot0.deltaTime
	slot0.gameStepTime = slot0.gameStepTime + slot0.deltaTime

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0:updateGameUI()

	if slot0.showPanel then
		slot0.showPanel:step(slot0.deltaTime)
	end

	if slot0.detailPanel then
		slot0.detailPanel:step(slot0.deltaTime)
	end

	slot0:updateOtherTakeCard()

	if slot0.gameTime <= 0 then
		slot0:onGameOver(0)

		return
	end
end

slot0_0.updateOtherTakeCard = function(slot0)
	if slot0.gameState == slot5_0 or slot0.gameState == slot6_0 then
		if not slot0.otherTakeCard and not slot0.otherTakeTime then
			slot0.otherTakeTime = math.random(1, slot13_0)
		end

		if slot0.otherTakeTime and slot0.otherTakeTime > 0 then
			slot0.otherTakeTime = slot0.otherTakeTime - slot0.deltaTime

			if slot0.otherTakeTime <= 0 then
				slot0.otherTakeCard = table.remove(slot0.gameData.other_cards, math.random(1, #slot0.gameData.other_cards))

				slot0.detailPanel:updateDetail(slot0.gameData)
				slot0.detailPanel:setOtherCompareCard(slot0.otherTakeCard)

				slot0.otherTakeTime = nil
			end
		end
	end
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

slot0_0.updateGameUI = function(slot0)
end

slot0_0.onGameOver = function(slot0_1, slot1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	setActive(findTF(slot0_1._tf, "scene_container"), false)
	setActive(slot0_1.gameUI, false)
	LeanTween.delayedCall(go(slot0_1._tf), slot1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot10_0 - slot0.gameData.other_heart
	slot2 = slot10_0 - slot0.gameData.my_heart

	setText(findTF(slot0.settlementUI, "ad/score/score_1"), slot1)
	setText(findTF(slot0.settlementUI, "ad/score/score_2"), slot2)
	setActive(findTF(slot0.settlementUI, "ad/win"), slot2 <= slot1)
	setActive(findTF(slot0.settlementUI, "ad/defeat"), slot1 < slot2)
	slot0.detailPanel:setVisible(false)

	slot3 = getProxy(PlayerProxy):getPlayerId()
	slot4 = PlayerPrefs.GetInt("mg_score_" .. tostring(slot3) .. "_" .. slot3_0) or 0

	if slot1 >= slot4 then
		slot4 = slot1

		PlayerPrefs.SetInt("mg_score_" .. tostring(slot3) .. "_" .. slot3_0, slot4)
	end

	slot0:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
		operationCode = "GAME_RESULT",
		win = slot2 <= slot1,
		score = slot1,
		high_score = slot4,
		miniGameId = slot3_0
	})
	setActive(slot0.settlementUI, true)
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
end

slot0_0.getMiniGameData = function(slot0)
	if not slot0._mgData then
		slot0._mgData = getProxy(MiniGameProxy):GetMiniGameData(slot3_0)
	end

	return slot0._mgData
end

slot0_0.onBackPressed = function(slot0)
	slot0:checkGameExit()
end

slot0_0.checkGameExit = function(slot0_1)
	local slot1
	if not slot0_1.gameStartFlag then
		slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
			operationCode = "GAME_CLOSE",
			doTrack = true,
			miniGameId = slot3_0
		})
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0_1.gameStop then
			return
		end

		slot0_1:stopGame()

		if slot0_1.contextData.isDorm3d then
			slot1 = pg.NewStyleMsgboxMgr.GetInstance()

			slot1:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
				contentText = i18n("mini_game_leave"),
				onConfirm = function ()
					slot0_1:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
						operationCode = "GAME_CLOSE",
						doTrack = false,
						miniGameId = slot3_0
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
						miniGameId = slot3_0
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

slot0_0.willExit = function(slot0)
	if slot0.detailPanel then
		slot0.detailPanel:dispose()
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
