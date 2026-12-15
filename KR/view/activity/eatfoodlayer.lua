local slot2, slot4, slot18, slot21, slot25, slot26, slot27, slot0_0, slot1_0, slot3_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot19_0, slot20_0, slot22_0, slot23_0, slot24_0, slot28_0, slot29_0
slot0_0 = class("EatFoodLayer", import("..base.BaseUI"))
slot1_0 = {
	"ui-mini_throw",
	"ui-paishou_qing",
	"ui-paishou"
}
slot2 = {
	0,
	0,
	0
}
slot3_0 = 60
slot4 = "ui/eatfoodgameui_atlas"
slot5_0 = 67
slot6_0 = nil
slot7_0 = 4
slot8_0 = 3
slot9_0 = {
	0,
	630
}
slot10_0 = {
	150,
	120,
	100,
	120,
	100,
	80,
	150,
	100,
	90,
	150,
	80,
	150,
	80,
	100,
	70
}
slot11_0 = {
	8,
	10,
	15,
	9,
	12,
	18,
	11,
	13,
	15,
	15,
	8,
	17,
	15,
	10,
	18,
	10,
	18,
	20
}
slot12_0 = {
	{
		-50,
		50
	},
	{
		-80,
		80
	},
	{
		-50,
		90
	},
	{
		-50,
		50
	},
	{
		-50,
		50
	},
	{
		-50,
		100
	},
	{
		-50,
		80
	},
	{
		-50,
		80
	},
	{
		-50,
		70
	},
	{
		-50,
		80
	},
	{
		-50,
		80
	},
	{
		-50,
		80
	},
	{
		-50,
		50
	},
	{
		-50,
		70
	},
	{
		-50,
		90
	}
}
slot13_0 = 400
slot14_0 = 0
slot15_0 = "event touch"
slot16_0 = {
	35,
	100
}
slot17_0 = {
	300,
	10
}
slot18 = {
	"add_1",
	"add_2"
}
slot19_0 = {
	1000
}
slot20_0 = {
	-100
}
slot21 = {
	"sub_1"
}
slot22_0 = {
	{
		126,
		530,
		2
	},
	{
		-100,
		110,
		3
	},
	{
		530,
		1000,
		3
	}
}
slot23_0 = {
	300,
	10,
	-100
}
slot24_0 = {
	"add_1",
	"add_2",
	"sub_1"
}
slot25 = 0.8
slot26 = 0.05
slot27 = 1.4
slot28_0 = 100

slot29_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0)
			slot0._tf = slot0_1
			slot0._event = slot1_1

			setActive(slot0._tf, false)

			slot0.sliderTouch = findTF(slot0._tf, "touch")

			setActive(slot0.sliderTouch, true)

			slot0.sliderRange = findTF(slot0._tf, "range")
			slot0.sliderRange.anchoredPosition = Vector2(0, slot13_0)
		end,
		start = function (slot0)
			slot0.sliderIndex = 1
			slot0.nextSliderTime = slot8_0
			slot0.sliderTouchPos = Vector2(slot9_0[1], 0)

			slot0:setSliderBarVisible(false)
		end,
		step = function (slot0)
			if slot0.nextSliderTime then
				slot0.nextSliderTime = slot0.nextSliderTime - slot6_0

				if slot0.nextSliderTime <= 0 then
					slot0:setSliderBarVisible(true)
					slot0:startSliderBar()

					slot0.nextSliderTime = slot0.nextSliderTime + slot7_0
				end
			end

			if slot0.sliderBeginning then
				slot0.sliderTouchPos.y = slot0.sliderTouchPos.y + slot0.speed
				slot0.sliderTouch.anchoredPosition = slot0.sliderTouchPos

				if slot9_0[2] < slot0.sliderTouchPos.y then
					slot0:touch(false)
				end
			end
		end,
		setSliderBarVisible = function (slot0, slot1)
			setActive(slot0._tf, slot1)
		end,
		startSliderBar = function (slot0)
			if slot0.sliderIndex > #slot10_0 then
				slot0.sliderIndex = #slot10_0
			end

			slot0.sliderWidth = slot10_0[slot0.sliderIndex]
			slot0.speed = slot11_0[slot0.sliderIndex]
			slot0.speed = slot11_0[slot0.sliderIndex]
			slot0.sliderTouchPos.y = slot9_0[1]
			slot0.sliderBeginning = true
			slot0.sliderRange.sizeDelta = Vector2(slot0.sliderRange.sizeDelta.x, slot0.sliderWidth)
			slot0.sliderRange.anchoredPosition = Vector2(0, slot13_0 + math.random(slot12_0[slot0.sliderIndex][1], slot12_0[slot0.sliderIndex][2]))
		end,
		touch = function (slot0, slot1)
			local slot2, slot3, slot4, slot5, slot6, slot7
			if not slot0.sliderBeginning then
				return
			end

			slot0.sliderBeginning = false

			slot0:setSliderBarVisible(false)

			slot2 = false
			slot3 = 0
			slot4 = 1
			slot5 = 1
			slot6 = 1
			slot7 = slot0.sliderTouchPos.y

			if math.abs(slot0.sliderTouchPos.y - slot0.sliderRange.anchoredPosition.y) < slot0.sliderWidth / 2 then
				slot4 = 1
				slot3 = slot23_0[1]
				slot0.sliderIndex = slot0.sliderIndex + 1
				slot2 = true
			else
				for slot12, slot13 in ipairs(slot22_0) do
					if slot13[1] <= slot7 and slot7 <= slot13[2] then
						slot6 = slot13[3]
					end
				end

				slot4 = slot6
				slot3 = slot23_0[slot6]
				slot0.nextSliderTime = slot0.nextSliderTime + slot14_0
				slot2 = false
			end

			pg.CriMgr.GetInstance():PlaySE_V3(slot1_0[slot6])
			slot0._event:emit(slot15_0, {
				flag = slot2,
				score = slot3,
				hit_index = slot4,
				hit_area = slot6
			}, function ()
			end)
		end,
		getSubScore = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot20_0[1]
			slot3 = 1

			for slot7 = #slot19_0, 1, -1 do
				if slot1 < slot19_0[slot7] then
					return slot20_0[slot7], slot7
				end
			end

			return slot2, slot3
		end,
		getScore = function (slot0, slot1)
			local slot2, slot3
			slot2 = 0
			slot3 = #slot16_0

			for slot7 = 1, #slot16_0 do
				if slot1 < slot16_0[slot7] then
					print("hit range" .. slot1)

					return slot17_0[slot7], slot7
				end
			end

			return slot2, slot3
		end,
		destroy = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "EatFoodLayerUI"
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:readyStart()
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot15_0, function (slot0, slot1, slot2)
		if slot1.score and slot1.score ~= 0 then
			slot0_1:addScore(slot1.score, slot1.hit_index, slot1.hit_area)
		end
	end)
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot1 = Application.targetFrameRate
	slot1 = slot1 or 60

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

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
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
		if slot0_1.sliderController then
			slot0_1.sliderController:touch(true)
		end
	end)

	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "top/time/s")
	slot0_1.scoreTf = findTF(slot0_1.gameUI, "top/score")
	slot0_1.scoreTextTf = findTF(slot0_1.scoreTf, "text")
	slot0_1.sceneScoreTf = findTF(slot0_1.sceneTf, "score")

	setActive(slot0_1.sceneScoreTf, false)

	slot0_1.sliderController = slot29_0(findTF(slot0_1.sceneTf, "collider"), slot0_1)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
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
	slot0.playerPosIndex = 2
	slot0.gameStepTime = 0
	slot0.gameTime = slot3_0

	if slot0.sliderController then
		slot0.sliderController:start()
	end

	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.transformColor = function(slot0, slot1)
	return Color.New(tonumber(string.sub(slot1, 1, 2), 16) / 255, tonumber(string.sub(slot1, 3, 4), 16) / 255, tonumber(string.sub(slot1, 5, 6), 16) / 255)
end

slot0_0.addScore = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	setActive(slot0.sceneScoreTf, false)

	if slot1 then
		slot0.scoreNum = slot0.scoreNum + slot1
		slot4 = 1

		setActive(findTF(slot0.sceneScoreTf, "anim/add_1"), false)
		setActive(findTF(slot0.sceneScoreTf, "anim/add_2"), false)
		setActive(findTF(slot0.sceneScoreTf, "anim/sub_1"), false)

		slot5 = nil

		if slot1 >= 0 then
			setActive(findTF(slot0.sceneScoreTf, "anim/" .. slot24_0[slot3]), true)

			slot5 = true
		else
			setActive(findTF(slot0.sceneScoreTf, "anim/" .. slot24_0[slot3]), true)

			slot5 = false
		end

		slot0:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
			operationCode = "GAME_HIT_AREA",
			success = slot5,
			index = slot3,
			miniGameId = slot5_0
		})
		setActive(slot0.sceneScoreTf, true)
	end

	slot0:updateGameUI()
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot6_0 = Time.realtimeSinceStartup - slot0.realTimeStartUp
	slot0.gameTime = slot0.gameTime - slot6_0
	slot0.gameStepTime = slot0.gameStepTime + slot6_0

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0:updateGameUI()

	if slot0.sliderController then
		slot0.sliderController:step()
	end

	if slot0.gameTime <= 0 then
		slot0:onGameOver(0)

		return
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
	setText(slot0.scoreTextTf, slot0.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot0.gameTime))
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
	local slot1, slot2, slot3, slot5
	slot0:emit(Dorm3dMiniGameMediator.GAME_OPERATION, {
		operationCode = "GAME_RESULT",
		win = slot28_0 <= slot0.scoreNum,
		score = slot0.scoreNum,
		miniGameId = slot5_0
	})
	setActive(slot0.settlementUI, true)

	slot1 = slot0.scoreNum
	slot2 = getProxy(PlayerProxy):getPlayerId()
	slot3 = PlayerPrefs.GetInt("mg_score_" .. tostring(slot2) .. "_" .. slot5_0)
	slot3 = slot3 or 0

	setActive(findTF(slot0.settlementUI, "ad/new"), slot3 < slot1)

	if slot3 <= slot1 then
		slot3 = slot1

		PlayerPrefs.SetInt("mg_score_" .. tostring(slot2) .. "_" .. slot5_0, slot3)
	end

	slot5 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot3)
	setText(slot5, slot1)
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
		slot0._mgData = getProxy(MiniGameProxy):GetMiniGameData(slot5_0)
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
			miniGameId = slot5_0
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
						miniGameId = slot5_0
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
						miniGameId = slot5_0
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
