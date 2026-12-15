local slot17, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0
slot0_0 = class("RopingCowGameView", import("..BaseMiniGameView"))
slot1_0 = "story-richang-westdaily"
slot2_0 = "event:/ui/ddldaoshu2"
slot3_0 = "event:/ui/niujiao"
slot4_0 = "event:/ui/taosheng"
slot5_0 = 60
slot6_0 = {
	{
		20,
		{
			0,
			0.25
		}
	},
	{
		40,
		{
			0.5,
			0.5
		}
	},
	{
		50,
		{
			0.5,
			1
		}
	},
	{
		60,
		{
			1,
			1.5
		}
	}
}
slot7_0 = {
	{
		speed = 800,
		score = 300
	},
	{
		speed = 700,
		score = 200
	},
	{
		speed = 600,
		score = 100
	},
	{
		speed = 500,
		score = 50
	}
}
slot8_0 = {
	{
		20,
		{
			300,
			300,
			200,
			200
		}
	},
	{
		40,
		{
			200,
			300,
			300,
			200
		}
	},
	{
		50,
		{
			150,
			250,
			300,
			300
		}
	},
	{
		60,
		{
			100,
			100,
			400,
			400
		}
	}
}
slot9_0 = {
	-50,
	50
}
slot10_0 = 0.75
slot11_0 = 1700
slot12_0 = 4
slot13_0 = 0
slot14_0 = 1
slot15_0 = 2
slot16_0 = "cow_event_capture"
slot17 = "player_event_capture"
slot18_0 = "player_event_get"
slot19_0 = "player_event_miss"
slot20_0 = "player_event_cd"
slot21_0 = "idol"
slot22_0 = "miss"
slot23_0 = "get"
slot24_0 = "throw"
slot25_0 = "event_capture"
slot26_0 = "scene_item_type_time"
slot27_0 = "scene_item_type_event"
slot28_0 = {
	{
		name = "backGround/2/jiujiuA",
		type = slot26_0,
		params = {
			15,
			20
		},
		states = {
			1,
			2,
			3
		}
	},
	{
		name = "backGround/2/jiujiuB",
		type = slot26_0,
		params = {
			15,
			20
		},
		states = {
			1,
			2
		}
	},
	{
		name = "backGround/2/jiujiuC",
		trigger = true,
		type = slot26_0,
		params = {
			15,
			20
		}
	},
	{
		name = "backGround/3/jiujiuD",
		trigger = true,
		type = slot26_0,
		params = {
			20,
			22
		}
	},
	{
		name = "backGround/3/train",
		trigger = true,
		type = slot26_0,
		params = {
			20,
			23
		}
	},
	{
		name = "backGround/2/saloon",
		type = slot26_0,
		params = {
			15,
			20
		},
		states = {
			1,
			2,
			3
		}
	},
	{
		name = "backGround/1/meow",
		type = slot26_0,
		params = {
			15,
			20
		},
		states = {
			1,
			2
		}
	},
	{
		name = "backGround/1/sheriff",
		type = slot27_0,
		events = {
			slot19_0,
			slot18_0,
			slot20_0
		},
		states = {
			1,
			2,
			3
		}
	}
}
slot29_0 = "state"
slot30_0 = "trigger"

slot31_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0)
			local slot6
			slot0._tplCows = slot0_1
			slot0._container = slot1_1
			slot0._event = slot2_1
			slot0.cows = {}
			slot0.cowWeights = {}

			for slot4 = 1, #slot8_0 do
				slot0.cowWeights[slot4] = {}
				slot6 = 0

				for slot10, slot11 in ipairs(slot8_0[slot4][2]) do
					table.insert(slot0.cowWeights[slot4], slot6 + slot11)
				end
			end
		end,
		start = function (slot0)
			slot0.nextCreateTime = 0
			slot0.lastTime = slot5_0

			slot0:clear()
		end,
		step = function (slot0, slot1)
			local slot6, slot7, slot8, slot9
			slot0.lastTime = slot0.lastTime - Time.deltaTime

			if slot0.nextCreateTime < slot1 then
				slot0.nextCreateTime = slot1 + slot0:getNextCreateCowTime()

				slot0:createCow()
			end

			for slot5 = 1, #slot0.cows do
				slot6 = slot0.cows[slot5].tf
				slot8 = slot6.anchoredPosition
				slot8.x = slot8.x - slot0.cows[slot5].data.speed * Time.deltaTime
				slot9 = slot8.x

				if slot6.anchoredPosition.x >= 0 and slot9 <= 0 then
					slot0:setCowAniamtion(slot6, slot15_0)
				end

				slot6.anchoredPosition = slot8
			end

			for slot5 = #slot0.cows, 1, -1 do
				slot6 = slot0.cows[slot5].tf
				slot7 = slot6.anchoredPosition

				if slot6.anchoredPosition.x <= -slot11_0 then
					slot0:cowLeave(table.remove(slot0.cows, slot5).tf)
				end
			end
		end,
		captureCow = function (slot0, slot1)
			local slot2, slot3, slot7, slot8
			slot2 = nil

			for slot6 = #slot0.cows, 1, -1 do
				slot7 = slot0.cows[slot6].tf
				slot8 = slot7.anchoredPosition

				if slot9_0[1] <= slot7.anchoredPosition.x and slot7.anchoredPosition.x <= slot9_0[2] then
					if not slot2 then
						slot2 = slot6
					elseif slot0.cows[slot2].tf.anchoredPosition.x - slot7.anchoredPosition.x >= 0 then
						slot2 = slot6
					end
				end
			end

			if slot2 then
				slot3 = table.remove(slot0.cows, slot2)

				slot0:setCowAniamtion(slot3.tf, slot14_0)

				if slot1 then
					slot1(true)
				end

				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)
				slot0._event:emit(slot16_0, slot3.data.score)
			elseif slot1 then
				slot1(false)
			end
		end,
		clear = function (slot0)
			for slot4 = 1, #slot0.cows do
				Destroy(slot0.cows[slot4].tf)
			end

			slot0.cows = {}
		end,
		destroy = function (slot0)
			slot0:clear()
		end,
		createCow = function (slot0_2)
			local slot2, slot3, slot4, slot6, slot5_2
			slot2 = slot0_2.cowWeights[slot0_2:getCowWeightIndex()]
			slot3 = math.random(0, slot2[#slot2])
			slot4 = nil

			for slot8 = 1, #slot2 do
				if slot3 < slot2[slot8] then
					slot4 = slot8

					break
				end
			end

			slot4 = slot4 or math.random(1, #slot7_0)
			slot5_2 = tf(Instantiate(slot0_2._tplCows[slot4]))

			SetActive(slot5_2, true)
			SetParent(slot5_2, slot0_2._container)

			slot5_2.anchoredPosition = Vector3(slot11_0, 0, 0)

			slot0_2:setCowAniamtion(slot5_2, slot13_0)

			slot6 = Clone(slot7_0[slot4])

			GetOrAddComponent(findTF(slot5_2, "anim"), typeof(DftAniEvent)):SetEndEvent(function ()
				slot0_2:cowLeave(slot5_2)
			end)
			table.insert(slot0_2.cows, {
				tf = slot5_2,
				data = slot6
			})
		end,
		getCowWeightIndex = function (slot0)
			for slot4 = 1, #slot8_0 do
				if slot0.lastTime and slot0.lastTime < slot8_0[slot4][1] then
					return slot4
				end
			end

			return #slot8_0
		end,
		getNextCreateCowTime = function (slot0)
			local slot1
			slot1 = nil

			for slot5 = 1, #slot6_0 do
				if slot0.lastTime < slot6_0[slot5][1] then
					slot1 = slot6_0[slot5][2]

					return 0.3 + slot1[1] + math.random() * (slot1[2] - slot1[1])
				end
			end

			slot1 = slot6_0[#slot6_0][2]

			return math.random(slot1[1], slot1[2])
		end,
		setCowAniamtion = function (slot0, slot1, slot2)
			GetComponent(findTF(slot1, "anim"), typeof(Animator)):SetInteger("state", slot2)
		end,
		cowLeave = function (slot0, slot1)
			Destroy(slot1)
		end
	}

	slot3:ctor()

	return slot3
end

slot32_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			slot0_2._playerTf = slot0_1
			slot0_2._initPosition = slot0_2._playerTf.anchoredPosition
			slot0_2._animator = GetComponent(findTF(slot0_2._playerTf, "img"), typeof(Animator))

			slot0_2:setPlayerAnim(slot21_0)

			slot0_2._event = slot1_1
			slot0_2.playerDft = GetOrAddComponent(findTF(slot0_2._playerTf, "img"), typeof(DftAniEvent))

			slot0_2.playerDft:SetTriggerEvent(function ()
				slot0_2._event:emit(slot25_0, nil, function (slot0)
					if slot0 then
						slot0_2:setPlayerAnim(slot23_0)
						slot0_2._event:emit(slot18_0)
					else
						slot0_2:setPlayerAnim(slot22_0)
					end
				end)
			end)
			slot0_2.playerDft:SetEndEvent(function ()
				slot0_2._event:emit(slot19_0)
			end)
		end,
		throw = function (slot0)
			if slot0.captureCdTime then
				return
			end

			slot0.captureCdTime = slot10_0

			slot0:setPlayerAnim(slot24_0)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_0)
		end,
		setPlayerAnim = function (slot0, slot1)
			slot0._animator:SetTrigger(slot1)
		end,
		start = function (slot0)
			slot0.captureCdTime = 0
		end,
		getThrowTime = function (slot0)
			return slot0.captureCdTime
		end,
		step = function (slot0, slot1)
			if slot0.captureCdTime then
				if slot0.captureCdTime < 0 then
					slot0.captureCdTime = nil

					slot0:setPlayerAnim(slot21_0)
					slot0._event:emit(slot20_0)
				else
					slot0.captureCdTime = slot0.captureCdTime - Time.deltaTime
				end
			end
		end,
		destory = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot33_0 = function(slot0_1)
	local slot1
	slot1 = {
		ctor = function (slot0)
			slot0._backSceneTf = slot0_1

			if not slot0.sceneItems then
				slot0.sceneItems = {}

				for slot4 = 1, #slot28_0 do
					table.insert(slot0.sceneItems, {
						tf = findTF(slot0._backSceneTf, slot28_0[slot4].name),
						data = slot28_0[slot4]
					})
				end
			end
		end,
		onEventHandle = function (slot0, slot1)
			local slot6, slot7
			for slot5 = 1, #slot0.sceneItems do
				slot6 = slot0.sceneItems[slot5].data
				slot7 = slot0.sceneItems[slot5].tf

				if slot6.type == slot27_0 then
					for slot12, slot13 in ipairs(slot6.events) do
						if slot13 == slot1 and slot6.states then
							slot0:changeSceneItemAnim(slot29_0, slot6.states[slot12], slot7)
						end
					end
				end
			end
		end,
		step = function (slot0, slot1)
			local slot6, slot7, slot8
			for slot5 = 1, #slot0.sceneItems do
				slot6 = slot0.sceneItems[slot5]
				slot7 = slot6.data
				slot8 = slot6.tf

				if slot7.type == slot26_0 then
					if not slot6.time then
						slot6.time = math.random(slot7.params[1], slot7.params[2])
					elseif slot6.time > 0 then
						slot6.time = slot6.time - Time.deltaTime
					else
						slot6.time = math.random(slot7.params[1], slot7.params[2])

						if slot7.states then
							slot0:changeSceneItemAnim(slot29_0, slot7.states[math.random(1, #slot7.states)], slot8)
						elseif slot7.trigger then
							slot0:changeSceneItemAnim(slot30_0, nil, slot8)
						end
					end
				end
			end
		end,
		changeSceneItemAnim = function (slot0, slot1, slot2, slot3)
			local slot4
			slot4 = GetComponent(slot3, typeof(Animator))

			if slot1 == slot29_0 then
				slot4:SetInteger("state", slot2)
			elseif slot1 == slot30_0 then
				slot4:SetTrigger("trigger")
			end
		end
	}

	slot1:ctor()

	return slot1
end

slot0_0.getUIName = function(slot0)
	return "RopingCowGameUI"
end

slot0_0.getBGM = function(slot0)
	return slot1_0
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:updateMenuUI()
	slot0:openMenuUI()
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot16_0, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1)
		slot0_1:onEventHandle(slot16_0)
	end)
	slot0_1:bind(slot25_0, function (slot0, slot1, slot2)
		if slot0_1._cowController then
			slot0_1._cowController:captureCow(slot2)
		end

		slot0_1:onEventHandle(slot25_0)
	end)
	slot0_1:bind(slot18_0, function (slot0, slot1, slot2)
		slot0_1:onEventHandle(slot18_0)
	end)
	slot0_1:bind(slot19_0, function (slot0, slot1, slot2)
		slot0_1:onEventHandle(slot19_0)
	end)
	slot0_1:bind(slot20_0, function (slot0, slot1, slot2)
		slot0_1:onEventHandle(slot20_0)
	end)
end

slot0_0.onEventHandle = function(slot0, slot1)
	if slot0._sceneItemController then
		slot0._sceneItemController:onEventHandle(slot1)
	end
end

slot0_0.initData = function(slot0_1)
	local slot1, slot2
	slot0_1.storylist = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.story
	slot1 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.stroy_act
	slot0_1.storyFinal = pg.activity_template[slot1].config_client.story
	slot0_1.storyBefore = pg.activity_template[slot1].config_client.beforestory
	slot2 = Application.targetFrameRate or 60

	if slot2 > 60 then
		slot2 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot2, -1)
end

slot0_0.initUI = function(slot0_1)
	local slot2, slot3, slot10
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_background")
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1:onGameOver()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end, SFX_CANCEL)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.battleScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.cowboy_tips.tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		if slot0_1:getGameTimes() > 0 then
			slot0_1:checkOverflow(pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop[slot0_1:getGameUsedTimes() + 1], function ()
				setActive(slot0_1.menuUI, false)
				slot0_1:readyStart()
			end)
		else
			setActive(slot0_1.menuUI, false)
			slot0_1:readyStart()
		end
	end, SFX_CANCEL)

	slot2 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}
	slot3 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop

	for slot7 = 1, #slot3 do
		local slot8_1, slot11_1
		slot8_1 = tf(instantiate(slot2))
		slot8_1.name = "battleItem_" .. slot7

		setParent(slot8_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))
		GetSpriteFromAtlasAsync("ui/minigameui/ropingcowgameui_atlas", "battleDesc" .. slot7, function (slot0)
			setImageSprite(findTF(slot8_1, "state_open/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot8_1, "state_clear/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot8_1, "state_current/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot8_1, "state_closed/buttomDesc"), slot0, true)
		end)

		slot10 = findTF(slot8_1, "icon")
		slot11_1 = {
			type = slot3[slot7][1],
			id = slot3[slot7][2],
			count = slot3[slot7][3]
		}

		updateDrop(slot10, slot11_1)
		onButton(slot0_1, slot10, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot11_1)
		end, SFX_PANEL)
		table.insert(slot0_1.dropItems, slot10)
		setActive(slot8_1, true)
		table.insert(slot0_1.battleItems, slot8_1)
	end

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.initGameUI = function(slot0_1)
	local slot1, slot2
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")

	onButton(slot0_1, findTF(slot0_1.gameUI, "topRight/btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
	end)

	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "top/time/s")
	slot0_1.scoreTf = findTF(slot0_1.gameUI, "top/score")
	slot0_1.btnCapture = findTF(slot0_1.gameUI, "btnCapture")
	slot0_1.captureButton = GetOrAddComponent(slot0_1.btnCapture, "EventTriggerListener")
	slot1 = slot0_1.captureButton

	slot1:AddPointDownFunc(function (slot0, slot1)
		if slot0_1._playerController then
			slot0_1._playerController:throw()
		end
	end)

	slot1 = findTF(slot0_1.sceneTf, "cowContainer")
	slot2 = {}

	for slot6 = 1, slot12_0 do
		table.insert(slot2, findTF(slot0_1.sceneTf, "cow" .. slot6))
	end

	slot0_1.sceneScoreTf = findTF(slot0_1.sceneTf, "score")
	slot0_1._playerController = slot32_0(findTF(slot0_1.sceneTf, "player"), slot0_1)
	slot0_1._cowController = slot31_0(slot2, slot1, slot0_1)
	slot0_1._sceneItemController = slot33_0(slot0_1.backSceneTf)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor and Input.GetKeyDown(KeyCode.S) and slot0._playerController then
		slot0._playerController:throw()
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()

	for slot6 = 1, #slot0.battleItems do
		setActive(findTF(slot0.battleItems[slot6], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_current"), false)

		if slot6 <= slot1 then
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_clear/icon"))
			setActive(slot0.dropItems[slot6], true)
			setActive(findTF(slot0.battleItems[slot6], "state_clear"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			setActive(findTF(slot0.battleItems[slot6], "state_current"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_current/icon"))
			setActive(slot0.dropItems[slot6], true)
		elseif slot1 < slot6 and slot6 <= slot1 + slot2 then
			setActive(findTF(slot0.battleItems[slot6], "state_open"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_open/icon"))
			setActive(slot0.dropItems[slot6], true)
		else
			setActive(findTF(slot0.battleItems[slot6], "state_closed"), true)
			setActive(slot0.dropItems[slot6], false)
		end
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot4 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot4 > 1 then
		slot4 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot4)
	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot2 > 0)
	slot0:CheckGet()
end

slot0_0.CheckGet = function(slot0)
	setActive(findTF(slot0.menuUI, "got"), false)

	if slot0:getUltimate() and slot0:getUltimate() ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0_0.openMenuUI = function(slot0)
	setActive(findTF(slot0._tf, "scene_front"), false)
	setActive(findTF(slot0._tf, "scene_background"), false)
	setActive(findTF(slot0._tf, "scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	slot0:updateMenuUI()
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
end

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "scene_front"), true)
	setActive(findTF(slot0._tf, "scene_background"), true)
	setActive(findTF(slot0._tf, "scene"), true)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.playerPosIndex = 2
	slot0.gameStepTime = 0
	slot0.heart = 3
	slot0.gameTime = slot5_0

	if slot0._cowController then
		slot0._cowController:start()
	end

	if slot0._playerController then
		slot0._playerController:start()
	end

	slot0:updateGameUI()
	slot0:timerStart()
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

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0.gameTime = slot0.gameTime - Time.deltaTime

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime

	if slot0._cowController then
		slot0._cowController:step(slot0.gameStepTime)
	end

	if slot0._playerController then
		slot0._playerController:step(slot0.gameStepTime)
	end

	if slot0._sceneItemController then
		slot0._sceneItemController:step(slot0.gameStepTime)
	end

	slot0:updateGameUI()

	if slot0.gameTime <= 0 then
		slot0:onGameOver()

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
	local slot1
	setText(slot0.scoreTf, slot0.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot0.gameTime))

	if not slot0.captureCdMaskImg then
		slot0.captureCdMaskImg = GetComponent(findTF(slot0.btnCapture, "cd"), typeof(Image))
	end

	if slot0._playerController then
		slot1 = slot0._playerController:getThrowTime()

		if slot1 and slot1 > 0 then
			slot0.captureCdMaskImg.fillAmount = slot1 / slot10_0
		else
			slot0.captureCdMaskImg.fillAmount = 0
		end
	end
end

slot0_0.addScore = function(slot0, slot1)
	local slot6
	slot0.scoreNum = slot0.scoreNum + slot1

	if slot0.scoreNum < 0 then
		slot0.scoreNum = 0
	end

	setActive(slot0.sceneScoreTf, false)

	for slot5 = 0, slot0.sceneScoreTf.childCount - 1 do
		slot6 = slot0.sceneScoreTf:GetChild(slot5)

		if slot6.name == tostring(slot1) then
			setActive(slot6, true)
		else
			setActive(slot6, false)
		end
	end

	setActive(slot0.sceneScoreTf, true)
end

slot0_0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.sceneScoreTf, false)
	setActive(slot0_1.clickMask, true)

	if slot0_1._cowController then
		slot0_1._cowController:clear()
	end

	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0_1)
	local slot2, slot3, slot4, slot6, slot7, slot9
	setActive(slot0_1.settlementUI, true)
	GetComponent(findTF(slot0_1.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0_1:GetMGData():GetRuntimeData("elements")
	slot3 = slot0_1.scoreNum

	if slot2 and true then
		slot4 = #slot2 > 0 and slot2[1]

		if not slot4 then
			slot4 = 0
		end
	end

	setActive(findTF(slot0_1.settlementUI, "ad/new"), slot4 < slot3)

	if slot4 <= slot3 then
		slot4 = slot3

		slot0_1:StoreDataToServer({
			slot4
		})
	end

	slot6 = findTF(slot0_1.settlementUI, "ad/currentText")

	setText(findTF(slot0_1.settlementUI, "ad/highText"), slot4)
	setText(slot6, slot3)

	if slot0_1:getGameTimes() and slot0_1:getGameTimes() > 0 then
		local slot8_1
		slot7 = slot0_1:getGameUsedTimes() + 1
		slot8_1 = pg.NewStoryMgr.GetInstance()
		slot9 = slot0_1.storylist[slot7] and slot0_1.storylist[slot7][1]
		slot9 = slot9 or nil

		if slot9 and not slot8_1:IsPlayed(slot9) then
			slot0_1.sendSuccessFlag = true

			slot8_1:Play(slot9, function ()
				local slot0, slot1
				slot0 = true

				if not slot8_1:IsPlayed(slot0_1.storyFinal[1][1]) then
					for slot4, slot5 in ipairs(slot0_1.storyBefore) do
						if not slot8_1:IsPlayed(slot5[1]) then
							slot0 = false
						end
					end
				else
					slot0 = false
				end

				if slot0 then
					slot1 = slot8_1

					slot1:Play(slot0_1.storyFinal[1][1], function ()
						slot0_1:SendSuccess(0)
					end)
				else
					slot0_1:SendSuccess(0)
				end
			end)
		else
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)
		end
	end
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)
	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
	slot0:changeSpeed(0)
end

slot0_0.checkOverflow = function(slot0, slot1, slot2)
	local slot9
	slot4 = getProxy(PlayerProxy):getRawData()
	slot7, slot8 = Task.StaticJudgeOverflow(slot4.gold, slot4.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
		slot1
	})

	if slot7 then
		slot9 = pg.MsgboxMgr.GetInstance()

		slot9:ShowMsgBox({
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("award_max_warning_minigame"),
			items = slot8,
			onYes = slot2
		})
	else
		slot2()
	end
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
