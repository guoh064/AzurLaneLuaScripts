local slot8, slot9, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0
slot0_0 = class("EatFoodGameView", import("..BaseMiniGameView"))
slot1_0 = "xinnong-1"
slot2_0 = "event:/ui/ddldaoshu2"
slot3_0 = "event:/ui/zhengque"
slot4_0 = "event:/ui/shibai2"
slot5_0 = "event:/ui/deshou"
slot6_0 = "event:/ui/shibai"
slot7_0 = 60
slot8 = "ui/eatfoodgameui_atlas"
slot9 = "salvage_tips"
slot10_0 = 2.5
slot11_0 = 3.75
slot12_0 = {
	0,
	600
}
slot13_0 = {
	150,
	150,
	150,
	140,
	140,
	140,
	130,
	130,
	130,
	120,
	120,
	120,
	110,
	110,
	100
}
slot14_0 = {
	8,
	8,
	9,
	9,
	10,
	10,
	11,
	11,
	12,
	12,
	13,
	13,
	14,
	15,
	16,
	17,
	18,
	20
}
slot15_0 = 400
slot16_0 = 1
slot17_0 = "event touch"
slot18_0 = {
	15,
	25,
	40,
	75
}
slot19_0 = {
	500,
	300,
	150,
	50
}
slot20_0 = {
	-400,
	-300,
	-200,
	-100
}
slot21_0 = {
	20,
	40,
	60,
	100
}
slot22_0 = 0.8
slot23_0 = 0.05
slot24_0 = 1.4
slot25_0 = {
	{
		id = 1,
		next_time = {
			3.5,
			4
		}
	},
	{
		id = 2,
		next_time = {
			3.5,
			4
		}
	},
	{
		id = 4,
		next_time = {
			3.5,
			4
		}
	}
}
slot26_0 = 2
slot27_0 = {
	1,
	3
}
slot28_0 = 15
slot29_0 = {
	3,
	6,
	9,
	11,
	13,
	15
}
slot30_0 = 10
slot31_0 = {
	{
		id = 3
	}
}
slot32_0 = "event game over"

slot33_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0)
			slot0._tf = slot0_1
			slot0._event = slot1_1

			setActive(slot0._tf, false)

			slot0.sliderTouch = findTF(slot0._tf, "touch")

			setActive(slot0.sliderTouch, true)

			slot0.sliderRange = findTF(slot0._tf, "range")
			slot0.sliderRange.anchoredPosition = Vector2(slot15_0, 0)
		end,
		start = function (slot0)
			slot0.sliderIndex = 1
			slot0.nextSliderTime = slot11_0
			slot0.sliderTouchPos = Vector2(slot12_0[1], 0)

			slot0:setSliderBarVisible(false)
		end,
		step = function (slot0)
			if slot0.nextSliderTime then
				slot0.nextSliderTime = slot0.nextSliderTime - Time.deltaTime

				if slot0.nextSliderTime <= 0 then
					slot0:setSliderBarVisible(true)
					slot0:startSliderBar()

					slot0.nextSliderTime = slot0.nextSliderTime + slot10_0
				end
			end

			if slot0.sliderBeginning then
				slot0.sliderTouchPos.x = slot0.sliderTouchPos.x + slot0.speed
				slot0.sliderTouch.anchoredPosition = slot0.sliderTouchPos

				if slot12_0[2] < slot0.sliderTouchPos.x then
					slot0:touch(false)
				end
			end
		end,
		setSliderBarVisible = function (slot0, slot1)
			setActive(slot0._tf, slot1)
		end,
		startSliderBar = function (slot0)
			if slot0.sliderIndex > #slot13_0 then
				slot0.sliderIndex = 1
			end

			slot0.sliderWidth = slot13_0[slot0.sliderIndex]
			slot0.speed = slot14_0[slot0.sliderIndex]
			slot0.sliderTouchPos.x = slot12_0[1]
			slot0.sliderBeginning = true
			slot0.sliderRange.sizeDelta = Vector2(slot0.sliderWidth, slot0.sliderRange.sizeDelta.y)
		end,
		touch = function (slot0, slot1)
			local slot2, slot3, slot4
			if not slot0.sliderBeginning then
				return
			end

			slot0.sliderBeginning = false

			slot0:setSliderBarVisible(false)

			slot2 = false
			slot3 = 0
			slot4 = math.abs(slot0.sliderTouchPos.x - slot15_0)

			if slot4 < slot0.sliderWidth / 2 then
				slot3 = slot0:getScore(slot4)
				slot0.sliderIndex = slot0.sliderIndex + 1
				slot2 = true
			else
				if slot0.sliderTouchPos.x < 100 or slot0.sliderTouchPos.x > slot12_0[2] - 100 then
					slot3 = slot0:getSubScore(slot0.sliderTouchPos.x)
				end

				slot0.nextSliderTime = slot0.nextSliderTime + slot16_0
				slot2 = false
			end

			if slot2 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot5_0)
			else
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot6_0)
			end

			if slot1 then
				slot0._event:emit(slot17_0, {
					flag = slot2,
					score = slot3
				}, function ()
				end)
			end
		end,
		getSubScore = function (slot0, slot1)
			local slot2
			slot2 = nil
			slot2 = slot1 <= 100 and slot1 or slot12_0[2] - slot1

			for slot6 = 1, #slot21_0 do
				if slot2 < slot21_0[slot6] then
					return slot20_0[slot6]
				end
			end

			return 0
		end,
		getScore = function (slot0, slot1)
			for slot5 = 1, #slot18_0 do
				if slot1 < slot18_0[slot5] then
					return slot19_0[slot5]
				end
			end

			return 0
		end,
		destroy = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot34_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {
		ctor = function (slot0)
			slot0._charTpls = slot0_1
			slot0._foodTpl = slot1_1
			slot0._container = slot2_1
			slot0._event = slot3_1
		end,
		start = function (slot0)
			slot0:clear()

			slot0.player = nil
			slot0.chars = {}
			slot0.animateSpeed = slot22_0
			slot0.playerNextStepTimes = {}

			slot0:create()
		end,
		step = function (slot0)
			local slot5
			for slot4 = 1, #slot0.chars do
				slot5 = slot0.chars[slot4]

				if not slot5.nextTime then
					slot5.nextTime = math.random(slot5.next_time[1], slot5.next_time[2])
				else
					slot5.nextTime = slot5.nextTime - Time.deltaTime

					if slot5.nextTime <= 0 then
						slot5.nextTime = nil
						slot5.stepIndex = slot5.stepIndex + 1

						if table.contains(slot29_0, slot5.stepIndex) then
							slot5.tfAnimator:SetTrigger("next")
						end

						if slot5.stepIndex == slot30_0 then
							slot5.tfAnimator:SetBool("eat", false)
							slot5.tfAnimator:SetBool("bite", true)
						end

						if slot28_0 <= slot5.stepIndex then
							slot0:setWinChar(slot5)
						end
					end
				end
			end
		end,
		setWinChar = function (slot0, slot1)
			local slot2, slot7
			slot2 = false

			if slot1 then
				slot2 = slot1.isPlayer
				slot1.foodState = 6

				slot1.foodTfAnimator:SetInteger("state", slot1.foodState)
			end

			if slot0.player == slot1 then
				slot0.player.tfAnimator:SetTrigger("victory")
			else
				slot0.player.tfAnimator:SetTrigger("defeat")
			end

			for slot6 = 1, #slot0.chars do
				slot7 = slot0.chars[slot6]

				if slot7 == slot1 then
					slot7.tfAnimator:SetTrigger("victory")
				else
					slot7.tfAnimator:SetTrigger("defeat")
				end
			end

			slot0._event:emit(slot32_0, slot2, function ()
			end)
		end,
		onPlayerTouch = function (slot0, slot1)
			if slot0.player then
				if slot1.flag then
					slot0.player.stepIndex = slot0.player.stepIndex + 1

					if table.contains(slot29_0, slot0.player.stepIndex) and not table.contains(slot0.playerNextStepTimes, slot0.player.stepIndex) then
						table.insert(slot0.playerNextStepTimes, slot0.player.stepIndex)
						slot0.player.tfAnimator:SetTrigger("next")
					end

					if slot0.player.stepIndex == slot30_0 then
						slot0.player.tfAnimator:SetBool("eat", false)
						slot0.player.tfAnimator:SetBool("bite", true)
					end

					if slot28_0 <= slot0.player.stepIndex then
						slot0:setWinChar(slot0.player)
					end

					slot0.animateSpeed = slot0.animateSpeed + slot23_0

					if slot24_0 < slot0.animateSpeed then
						slot0.animateSpeed = slot24_0
					end

					slot0.player.tfAnimator.speed = slot0.animateSpeed
				else
					slot0.animateSpeed = slot0.animateSpeed - slot23_0

					if slot0.animateSpeed < slot22_0 then
						slot0.animateSpeed = slot22_0
					end

					slot0.player.tfAnimator.speed = slot0.animateSpeed

					slot0.player.tfAnimator:SetTrigger("miss")
				end
			end
		end,
		create = function (slot0)
			local slot1, slot3
			slot1 = Clone(slot31_0)
			slot0.player = slot0:getCharById(table.remove(slot1, math.random(1, #slot1)), slot26_0)
			slot3 = Clone(slot25_0)

			for slot7 = 1, #slot27_0 do
				table.insert(slot0.chars, slot0:getCharById(table.remove(slot3, math.random(1, #slot3)), slot27_0[slot7]))
			end
		end,
		getCharById = function (slot0, slot1, slot2)
			local slot4, slot5, slot6, slot3_2
			slot3_2 = {}
			slot4 = tf(instantiate(findTF(slot0._charTpls, "char" .. slot1.id)))
			slot5 = tf(instantiate(slot0._foodTpl))

			setParent(slot4, findTF(slot0._container, tostring(slot2)))
			setActive(slot4, true)
			setParent(slot5, findTF(slot0._container, tostring(slot2)))
			setActive(slot5, true)

			slot5.anchoredPosition = Vector2(0, -300)
			slot4.anchoredPosition = Vector2(0, 0)
			slot3_2.tf = slot4
			slot3_2.tfAnimator = GetComponent(findTF(slot4, "anim"), typeof(Animator))
			slot3_2.tfAnimator.speed = slot0.animateSpeed
			slot3_2.foodTf = slot5
			slot3_2.foodTfAnimator = GetComponent(findTF(slot5, "anim"), typeof(Animator))
			slot3_2.foodTfAnimator.speed = slot22_0
			slot3_2.next_time = slot1.next_time

			if not slot3_2.next_time then
				slot3_2.isPlayer = true
			else
				slot3_2.nextTime = math.random(0, slot1.next_time[2] - slot1.next_time[1]) + slot1.next_time[1] + slot11_0
			end

			slot3_2.foodState = 0
			slot3_2.stepIndex = 0
			slot6 = GetComponent(findTF(slot4, "anim"), typeof(DftAniEvent))

			slot6:SetStartEvent(function ()
				slot3_2.foodState = slot3_2.foodState + 1

				slot3_2.foodTfAnimator:SetInteger("state", slot3_2.foodState)
			end)
			slot6:SetTriggerEvent(function ()
			end)
			slot6:SetEndEvent(function ()
			end)

			return slot3_2
		end,
		stop = function (slot0)
			if slot0.player then
				slot0.player.tfAnimator.speed = 0
			end

			if slot0.chars and #slot0.chars > 0 then
				for slot4 = 1, #slot0.chars do
					slot0.chars[slot4].tfAnimator.speed = 0
				end
			end
		end,
		resume = function (slot0)
			if slot0.player then
				slot0.player.tfAnimator.speed = slot0.animateSpeed
			end

			if slot0.chars and #slot0.chars > 0 then
				for slot4 = 1, #slot0.chars do
					slot0.chars[slot4].tfAnimator.speed = slot22_0
				end
			end
		end,
		onTimeOut = function (slot0)
			slot1 = slot0.player
			slot2 = slot0.player.stepIndex or 0

			for slot6 = 1, #slot0.chars do
				if slot2 < slot0.chars[slot6].stepIndex then
					slot1 = slot0.chars[slot6]
					slot2 = slot0.chars[slot6].stepIndex
				end
			end

			slot0:setWinChar(slot1)
		end,
		clear = function (slot0)
			if slot0.player then
				destroy(slot0.player.tf)
				destroy(slot0.player.foodTf)
			end

			if slot0.chars then
				for slot4 = 1, #slot0.chars do
					destroy(slot0.chars[slot4].tf)
					destroy(slot0.chars[slot4].foodTf)
				end
			end
		end
	}

	slot4:ctor()

	return slot4
end

slot0_0.getUIName = function(slot0)
	return "EatFoodGameUI"
end

slot0_0.getBGM = function(slot0)
	return slot1_0
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:readyStart()
end

slot0_0.OnGetAwardDone = function(slot0)
	slot0:CheckGet()
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot32_0, function (slot0, slot1, slot2)
		slot0_1:setGameOver(slot1)
	end)
	slot0_1:bind(slot17_0, function (slot0, slot1, slot2)
		if slot1.score and slot1.score ~= 0 then
			slot0_1:addScore(slot1.score)
		end

		if slot0_1.charController then
			slot0_1.charController:onPlayerTouch(slot1)
		end
	end)
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot0_1.dropData = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop
	slot1 = Application.targetFrameRate or 60

	if slot1 > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)
end

slot0_0.initUI = function(slot0_1)
	local slot1
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_container/scene_background")
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene_container/scene")
	slot0_1.bgTf = findTF(slot0_1._tf, "bg")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))
	slot1 = slot0_1.countDft

	slot1:SetTriggerEvent(function ()
	end)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)

		slot0_1.readyStart = false
	end)
	SetActive(slot0_1.countUI, false)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()

		if slot0_1.charController then
			slot0_1.charController:stop()
		end

		slot0_1:onGameOver(0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)
	SetActive(slot0_1.leaveUI, false)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)
	SetActive(slot0_1.pauseUI, false)

	slot0_1.resultUI = findTF(slot0_1._tf, "pop/resultUI")

	SetActive(slot0_1.resultUI, false)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:closeView()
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

	onButton(slot0_1, findTF(slot0_1.gameUI, "topRight/btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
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
	slot0_1.sceneScoreTf = findTF(slot0_1.sceneTf, "score")
	slot0_1.sliderController = slot33_0(findTF(slot0_1.sceneTf, "collider"), slot0_1)
	slot0_1.charController = slot34_0(findTF(slot0_1.sceneTf, "tpls"), findTF(slot0_1.sceneTf, "food"), findTF(slot0_1.sceneTf, "container"), slot0_1)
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

slot0_0.updateMenuUI = function(slot0)
end

slot0_0.CheckGet = function(slot0)
	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

slot0_0.openMenuUI = function(slot0)
	setActive(findTF(slot0._tf, "scene_container"), false)
	setActive(findTF(slot0.bgTf, "on"), true)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneTf, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, false)
	setActive(slot0.gameUI, false)
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)

	slot0.readyStart = true

	slot0:gameStart()
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.getGameUsedTimes = function(slot0)
	return slot0:GetMGHubData().usedtime
end

slot0_0.getUltimate = function(slot0)
	return slot0:GetMGHubData().ultimate
end

slot0_0.getGameTotalTime = function(slot0)
	return slot0:GetMGHubData():getConfig("reward_need")
end

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "scene_container"), true)
	setActive(findTF(slot0.bgTf, "on"), false)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.playerPosIndex = 2
	slot0.gameStepTime = 0
	slot0.gameTime = slot7_0

	if slot0.sliderController then
		slot0.sliderController:start()
	end

	if slot0.charController then
		slot0.charController:start()
	end

	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.transformColor = function(slot0, slot1)
	return Color.New(tonumber(string.sub(slot1, 1, 2), 16) / 255, tonumber(string.sub(slot1, 3, 4), 16) / 255, tonumber(string.sub(slot1, 5, 6), 16) / 255)
end

slot0_0.addScore = function(slot0, slot1, slot2)
	setActive(slot0.sceneScoreTf, false)

	if slot1 then
		slot0.scoreNum = slot0.scoreNum + slot1

		setText(findTF(slot0.sceneScoreTf, "img"), slot1 >= 0 and "+" .. slot1 or tostring(slot1))
		setActive(slot0.sceneScoreTf, true)
	end

	slot0:updateGameUI()
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	if not slot0.readyStart then
		slot0.gameTime = slot0.gameTime - Time.deltaTime
		slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime
	end

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0:updateGameUI()

	if slot0.sliderController then
		slot0.sliderController:step()
	end

	if slot0.charController then
		slot0.charController:step()
	end

	if slot0.gameTime <= 0 then
		if slot0.charController then
			slot0.charController:onTimeOut()
		end

		return
	end
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.updateGameUI = function(slot0)
	setText(slot0.scoreTf, slot0.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot0.gameTime))
end

slot0_0.setGameOver = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot0_1:onGameOver(3.5)

	slot2_1 = nil
	slot3_1 = Application.targetFrameRate
	slot3_1 = slot3_1 or 60

	seriesAsync({
		function (slot0_2)
			local slot1_2
			slot1_2 = 0
			slot2_1 = Timer.New(function ()
				slot1_2 = slot1_2 + 15

				if slot1_2 > 1400 then
					slot0_2()
				end
			end, 1 / slot3_1, -1)

			slot2_1:Start()
		end,
		function (slot0_2)
			local slot2_2
			if slot2_1 then
				slot2_1:Stop()

				slot2_1 = nil
			end

			if slot1_1 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)
			else
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_0)
			end

			setActive(findTF(slot0_1.resultUI, "ad/victory"), slot1_1)
			setActive(findTF(slot0_1.resultUI, "ad/defeat"), not slot1_1)
			setActive(slot0_1.resultUI, true)
			GetComponent(findTF(slot0_1.resultUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

			slot2_2 = 0
			slot2_1 = Timer.New(function ()
				slot2_2 = slot2_2 + 15

				if slot2_2 > 1400 then
					setActive(slot0_1.resultUI, false)
					slot0_2()
				end
			end, 1 / slot3_1, -1)

			slot2_1:Start()
		end
	}, function ()
		if slot2_1 then
			slot2_1:Stop()

			slot2_1 = nil
		end
	end)
end

slot0_0.onGameOver = function(slot0_1, slot1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), slot1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0)
	local slot2, slot3, slot4, slot6
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0:GetMGData():GetRuntimeData("elements")
	slot3 = slot0.scoreNum

	if slot2 and true then
		slot4 = #slot2 > 0 and slot2[1]

		if not slot4 then
			slot4 = 0
		end
	end

	setActive(findTF(slot0.settlementUI, "ad/new"), slot4 < slot3)

	if slot4 <= slot3 then
		slot4 = slot3

		slot0:StoreDataToServer({
			slot4
		})
	end

	slot6 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot4)
	setText(slot6, slot3)

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0.sendSuccessFlag = true

		slot0:SendSuccess(0)

		slot7 = slot0:getGameTotalTime()
		slot8 = slot0:getGameUsedTimes()
	end
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)

	if slot0.charController then
		slot0.charController:resume()
	end

	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	if slot0.charController then
		slot0.charController:stop()
	end

	slot0:timerStop()
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.settlementFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			setActive(slot0.pauseUI, false)
		end

		slot0:stopGame()
		setActive(slot0.leaveUI, true)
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
