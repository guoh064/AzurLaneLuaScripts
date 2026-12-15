local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("RyzaMiniGameView", import("view.miniGame.BaseMiniGameView"))
slot0_0.EVENT_CREATE = "RyzaMiniGameView.EVENT_CREATE"
slot0_0.EVENT_DESTROY = "RyzaMiniGameView.EVENT_DESTROY"
slot0_0.EVENT_FINISH = "RyzaMiniGameView.EVENT_FINISH"
slot0_0.EVENT_WINDOW_FOCUS = "RyzaMiniGameView.EVENT_WINDOW_FOCUS"
slot0_0.EVENT_STATUS_SYNC = "RyzaMiniGameView.EVENT_STATUS_SYNC"
slot0_0.EVENT_UPDATE_HIDE = "RyzaMiniGameView.EVENT_UPDATE_HIDE"

slot0_0.getUIName = function(slot0)
	return "RyzaMiniGameUI"
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:initTimer()
	slot0_1:initUI()
	slot0_1:initGameUI()
	onNextTick(function ()
		slot0_1:openUI("main")
	end)
end

slot1_0 = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:GetComponentsInChildren(typeof(Animator), true):ToTable()) do
		slot7.speed = slot1
	end
end

slot0_0.openUI = function(slot0_1, slot1)
	if slot0_1.status then
		setActive(slot0_1.rtTitlePage:Find(slot0_1.status), false)
	end

	if slot1 then
		setActive(slot0_1.rtTitlePage:Find(slot1), true)
	end

	slot0_1.status = slot1

	switch(slot1, {
		main = function ()
			slot0_1:updateMainUI()
		end,
		pause = function ()
			slot0_1:pauseGame()
		end,
		exit = function ()
			slot0_1:pauseGame()
		end,
		result = function ()
			local slot0, slot1, slot2, slot3, slot4
			slot0 = slot0_1:GetMGData():GetRuntimeData("elements")
			slot1 = slot0_1.scoreNum

			if slot0 and true then
				slot2 = #slot0 > 0 and slot0[1]

				if not slot2 then
					slot2 = 0
				end
			end

			slot3 = slot0_1.rtTitlePage:Find("result")

			setActive(slot3:Find("window/now/new"), slot2 < slot1)

			if slot2 <= slot1 then
				slot2 = slot1

				slot0_1:StoreDataToServer({
					slot2
				})
			end

			setText(slot3:Find("window/high/Text"), slot2)
			setText(slot3:Find("window/now/Text"), slot1)

			slot4 = slot0_1:GetMGHubData()

			if slot0_1.stageIndex == slot4.usedtime + 1 and slot4.count > 0 then
				slot0_1:SendSuccess(0)
			end
		end
	})
end

slot0_0.updateMainUI = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot12, slot13
	slot1 = slot0:GetMGHubData()
	slot2 = slot1:getConfig("reward_need")
	slot3 = slot1.usedtime
	slot4 = slot3 + slot1.count
	slot5 = slot3 == slot2 and 8 or math.min(slot1.usedtime + 1, slot4)
	slot6 = slot0.itemList.container
	slot7 = slot6.childCount

	for slot11 = 1, slot7 do
		slot12 = {}

		if slot11 <= slot3 then
			slot12.finish = true
		elseif slot11 <= slot4 then
			-- Nothing
		elseif slot3 == slot2 then
			slot12.finish = false
			slot12.lock = false
		else
			slot12.lock = true
		end

		slot13 = slot6:GetChild(slot11 - 1)

		setActive(slot13:Find("finish"), slot12.finish)
		setActive(slot13:Find("lock"), slot12.lock)
		setToggleEnabled(slot13, slot11 <= slot5)
		triggerToggle(slot13, slot11 == slot5)
	end

	slot9 = slot6.rect.height
	slot10 = slot6:GetComponent(typeof(ScrollRect)).viewport.rect.height

	scrollTo(slot6, nil, 1 - math.clamp(slot6:GetChild(0).anchoredPosition.y - slot6:GetChild(slot5 - 1).anchoredPosition.y, 0, slot9 - slot10) / (slot9 - slot10))
	setActive(slot0.rtTitlePage:Find("main/tip/Image"), slot3 == slot2)
	slot0:checkGet()

	if slot3 == 1 and slot5 == 2 then
		if PlayerPrefs.GetInt("ryza_minigame_guide", 0) == 0 then
			scrollTo(slot6, nil, 1)
			pg.NewGuideMgr.GetInstance():Play("Ryza_MiniGame")
			PlayerPrefs.SetInt("ryza_minigame_guide", 1)
		end
	elseif PlayerPrefs.GetInt("ryza_minigame_help", 0) == 0 then
		triggerButton(slot0.rtTitlePage:Find("main/btn_rule"))
	end
end

slot0_0.checkGet = function(slot0)
	local slot1
	slot1 = slot0:GetMGHubData()

	if slot1.ultimate == 0 then
		if slot1.usedtime < slot1:getConfig("reward_need") then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

slot0_0.initUI = function(slot0_1)
	local slot1, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot2_1, slot3_1
	slot1 = slot0_1._tf
	slot0_1.rtTitlePage = slot1:Find("TitlePage")
	slot1 = slot0_1.rtTitlePage
	slot1 = slot1:Find("main")

	onButton(slot0_1, slot1:Find("btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot1:Find("btn_rule"), function ()
		local slot0
		PlayerPrefs.SetInt("ryza_minigame_help", 1)

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ryza_mini_game.tip
		})
	end, SFX_PANEL)

	slot2_1 = slot0_1:GetMGData()
	slot2_1 = slot2_1:GetSimpleValue("story")

	onButton(slot0_1, slot1:Find("btn_start"), function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = checkExist(slot2_1, {
			slot0_1.stageIndex
		}, {
			1
		})

		if slot1_2 then
			table.insert(slot0, function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot1_2, slot0)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:readyStart()
		end)
	end, SFX_CONFIRM)

	slot0_1.stageIndex = 0
	slot3_1 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop_ids
	slot4 = slot1:Find("side_panel/award/content")
	slot0_1.itemList = UIItemList.New(slot4, slot4:GetChild(0))
	slot5 = slot0_1.itemList

	slot5:make(function (slot0, slot1_2, slot2)
		local slot3
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2:Find("IconTpl")
			slot4_2 = {}
			slot4_2.type, slot4_2.id, slot4_2.count = unpack(slot3_1[slot1_2])

			updateDrop(slot3, slot4_2)
			onButton(slot0_1, slot3, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot4_2)
			end, SFX_PANEL)
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.stageIndex = slot1_2
				end
			end)
		end
	end)

	slot5 = slot0_1.itemList

	slot5:align(#slot3_1)

	slot5 = slot0_1:GetMGHubData()
	slot6 = slot5:getConfig("reward_need")

	setActive(slot4:GetChild(slot6), true)
	onToggle(slot0_1, slot4:GetChild(slot6), function (slot0)
		if slot0 then
			slot0_1.stageIndex = 0
		end
	end)

	slot7 = slot0_1.rtTitlePage
	slot7 = slot7:Find("countdown")
	slot8 = slot7:Find("bg/Image")
	slot8 = slot8:GetComponent(typeof(DftAniEvent))

	slot8:SetEndEvent(function ()
		slot0_1:openUI()
		slot0_1:startGame()
	end)

	slot8 = slot0_1.rtTitlePage
	slot8 = slot8:Find("pause")

	onButton(slot0_1, slot8:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1:resumeGame()
	end, SFX_CONFIRM)

	slot9 = slot0_1.rtTitlePage
	slot9 = slot9:Find("exit")

	onButton(slot0_1, slot9:Find("window/btn_cancel"), function ()
		slot0_1:openUI()
		slot0_1:resumeGame()
	end, SFX_CANCEL)
	onButton(slot0_1, slot9:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1:resumeGame()
		slot0_1:endGame()
	end, SFX_CONFIRM)

	slot10 = slot0_1.rtTitlePage
	slot10 = slot10:Find("result")

	onButton(slot0_1, slot10:Find("window/btn_finish"), function ()
		setActive(slot0_1._tf:Find("Viewport"), false)
		slot0_1:openUI("main")
		pg.BgmMgr.GetInstance():Push(slot0_1.__cname, "ryza-5")
	end, SFX_CONFIRM)
end

slot0_0.initGameUI = function(slot0_1)
	local slot1, slot3
	slot0_1.uiMgr = pg.UIMgr.GetInstance()
	slot1 = slot0_1._tf
	slot0_1.rtResource = slot1:Find("Resource")
	slot1 = slot0_1._tf
	slot0_1.rtMain = slot1:Find("Viewport/MainContent")
	slot1 = slot0_1.rtMain
	slot0_1.rtPlane = slot1:Find("plane")
	slot0_1.sprites = {}

	eachChild(slot0_1.rtPlane, function (slot0)
		slot0_1.sprites[slot0.name] = getImageSprite(slot0)
	end)

	slot1 = slot0_1._tf
	slot0_1.rtController = slot1:Find("Controller")
	slot1 = slot0_1.rtController
	slot0_1.rtJoyStick = slot1:Find("bottom/handle_stick")
	slot3 = slot0_1.rtController

	onButton(slot0_1, slot3:Find("bottom/btn_bomb"), function ()
		slot0_1.responder:RyzaBomb()
	end)

	slot1 = slot0_1.rtController
	slot0_1.rtScore = slot1:Find("top/title/SCORE/Text")
	slot1 = slot0_1.rtController
	slot0_1.rtTime = slot1:Find("top/title/TIME/Text")
	slot3 = slot0_1.rtController

	onButton(slot0_1, slot3:Find("top/btn_back"), function ()
		slot0_1:openUI("exit")
	end, SFX_PANEL)

	slot3 = slot0_1.rtController

	onButton(slot0_1, slot3:Find("top/btn_pause"), function ()
		slot0_1:openUI("pause")
	end, SFX_PANEL)

	slot1 = slot0_1.rtController
	slot0_1.rtStatus = slot1:Find("bottom/status")
	slot1 = slot0_1.rtController
	slot0_1.rtRyzaHP = slot1:Find("top/title/HP/heart")
	slot1 = slot0_1.rtController
	slot0_1.rtControllerUI = slot1:Find("UI")

	eachChild(slot0_1.rtControllerUI, function (slot0)
		slot0_1["tplUI" .. slot0.name] = slot0

		setActive(slot0, false)
	end)

	slot0_1.responder = Responder.New(slot0_1)

	slot0_1:bind(slot0_0.EVENT_CREATE, function (slot0, ...)
		slot0_1:CreateReactor(...)
	end)
	slot0_1:bind(slot0_0.EVENT_DESTROY, function (slot0, ...)
		slot0_1:DestroyReactor(...)
	end)
	slot0_1:bind(slot0_0.EVENT_FINISH, function (slot0, slot1)
		slot0_1:endGame(slot1)
	end)
	slot0_1:bind(slot0_0.EVENT_WINDOW_FOCUS, function (slot0, slot1)
		setAnchoredPosition(slot0_1.rtMain, {
			x = math.clamp(-slot1.x, -slot0_1.buffer.x, slot0_1.buffer.x),
			y = math.clamp(-slot1.y, -slot0_1.buffer.y - 48, slot0_1.buffer.y - 48)
		})
	end)
	slot0_1:bind(slot0_0.EVENT_STATUS_SYNC, function (slot0, ...)
		slot0_1:updateControllerStatus(...)
		slot0_1:popRyzaUI(...)
	end)
	slot0_1:bind(slot0_0.EVENT_UPDATE_HIDE, function (slot0, slot1, slot2)
		if isa(slot1, MoveEnemy) then
			GetOrAddComponent(slot0_1.reactorUIs[slot1], typeof(CanvasGroup)).alpha = slot2 and 0 or 1
		end
	end)
end

slot0_0.initTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, RyzaMiniGameConfig.TIME_INTERVAL, -1)
end

slot0_0.readyStart = function(slot0)
	slot0:resetGame()
	setActive(slot0._tf:Find("Viewport"), true)
	slot1_0(slot0.rtMain, 1)
	slot0:initConfig()
	slot0:buildMap()
	slot0:initController()
	slot0:openUI("countdown")
end

slot0_0.startGame = function(slot0)
	pg.BgmMgr.GetInstance():Push(slot0.__cname, "ryza-az-battle")

	slot0.gameStartFlag = true

	slot0:startTimer()
end

slot0_0.endGame = function(slot0, slot1)
	if slot1 then
		slot0.scoreNum = slot0.scoreNum + RyzaMiniGameConfig.GetPassGamePoint(slot0.countTime)

		setText(slot0.rtScore, slot0.scoreNum)
	end

	slot0.gameEndFlag = true

	slot0:stopTimer()
	slot0:openUI("result")
end

slot0_0.pauseGame = function(slot0)
	slot0.gamePause = true

	slot0:stopTimer()
	slot0:pauseManagedTween()
end

slot0_0.resumeGame = function(slot0)
	slot0.gamePause = false

	slot0:startTimer()
	slot0:resumeManagedTween()
end

slot0_0.resetGame = function(slot0)
	slot0.gameStartFlag = false
	slot0.gamePause = false
	slot0.gameEndFlag = false
	slot0.scoreNum = 0
	slot0.countTime = 0

	slot0.responder:reset()

	if slot0.reactorUIs then
		for slot4, slot5 in pairs(slot0.reactorUIs) do
			Destroy(slot5)
		end
	end

	slot0.reactorUIs = {}
end

slot0_0.initConfig = function(slot0)
	local slot1, slot2, slot3, slot4, slot16, slot17
	slot1 = slot0.stageIndex == 0 and math.random(7)
	slot1 = slot1 or slot0.stageIndex
	slot2 = 0
	slot3 = underscore.to_array(RyzaMiniGameConfig.ENEMY_TYPE_LIST)
	slot4 = {}
	slot5 = pg.MiniGameTileMgr.GetInstance():getDataLayers("BoomGame", "BoomLevel_" .. slot1)
	slot0.config = {
		mapSize = NewPos(slot5[1].width, slot5[1].height),
		reactorList = {}
	}

	for slot9, slot10 in ipairs(slot5) do
		for slot14, slot15 in ipairs(slot10.layer) do
			if slot15.item then
				slot16 = {
					name = slot15.item
				}

				if slot0.stageIndex == 0 and isa(RyzaMiniGameConfig.CreateInfo(slot16.name), TargetMove) then
					if slot16.name ~= "Ryza" then
						slot17 = math.random(#slot3)

						if string.find(slot3[slot17], "BOSS_") then
							slot16.name = table.remove(slot3, slot17)

							if slot2 + 1 == RyzaMiniGameConfig.FREE_MAP_BOSS_LIMIT[slot1] then
								while string.find(slot3[#slot3], "BOSS_") do
									table.remove(slot3)
								end
							end
						else
							slot16.name = slot3[slot17]
						end

						table.insert(slot4, #slot0.config.reactorList + 1)
					end
				elseif slot15.prop then
					for slot20, slot21 in pairs(slot15.prop) do
						slot16[slot20] = slot21
					end
				end

				slot16.pos = {
					(slot15.index - 1) % slot0.config.mapSize.x,
					math.floor((slot15.index - 1) / slot0.config.mapSize.x)
				}

				table.insert(slot0.config.reactorList, slot16)
			end
		end
	end

	if slot0.stageIndex == 0 and slot2 == 0 then
		slot6 = math.random(#slot4)
		slot7 = slot0.config.reactorList[slot6]
		slot0.config.reactorList[slot6] = {
			name = "BOSS_" .. slot7.name,
			pos = slot7.pos
		}
	end
end

slot0_0.buildMap = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot10, slot5_1
	setSizeDelta(slot0_1.rtMain, slot0_1.config.mapSize * 32)
	eachChild(slot0_1.rtMain:Find("bg/NW"), function (slot0)
		setActive(slot0, slot0.name == tostring(math.floor((slot0_1.stageIndex - 1) % 8 / 2) + 1))
	end)

	slot1 = slot0_1._tf:Find("Viewport").rect
	slot2 = slot0_1.rtMain.rect
	slot0_1.buffer = NewPos(math.max(slot2.width + 256 - slot1.width, 0), math.max(slot2.height + 160 - slot1.height, 0)) * 0.5
	slot3 = Time.realtimeSinceStartup
	slot5_1 = slot0_1.config.mapSize.y
	slot6 = UIItemList.New(slot0_1.rtPlane, slot0_1.rtPlane:GetChild(0))

	slot6:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot2.name = slot1 % slot5_1 .. "_" .. math.floor(slot1 / slot5_1)

			if math.random() < RyzaMiniGameConfig.GRASS_CHAGNE_RATE then
				setImageAlpha(slot2, 1)
				setImageSprite(slot2, slot0_1.sprites["Grass_" .. 3 + math.random(3)])
			else
				setImageAlpha(slot2, 0)
			end
		end
	end)
	slot6:align(slot0_1.config.mapSize.x * slot5_1)

	slot10 = slot0_1.config.mapSize

	slot0_1:soilMapPartition(Vector2.zero, slot10)

	for slot10, slot11 in ipairs(slot0_1.config.reactorList) do
		slot0_1:CreateReactor(slot11)
	end
end

slot0_0.initController = function(slot0)
	setText(slot0.rtScore, slot0.scoreNum)
	setText(slot0.rtTime, string.format("%02d:%02d", math.floor(slot0.countTime / 60), math.floor(slot0.countTime % 60)))

	slot1 = slot0.responder.reactorRyza

	slot0:updateControllerStatus(slot1, "hp", {
		num = slot1.hp
	})
	slot0:updateControllerStatus(slot1, "bomb", {
		num = slot1.bomb
	})
	slot0:updateControllerStatus(slot1, "power", {
		num = slot1.power
	})
	slot0:updateControllerStatus(slot1, "speed", {
		num = slot1.speed
	})
end

slot0_0.updateControllerStatus = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot6
	slot4 = slot0.reactorUIs[slot1]

	if isa(slot1, MoveRyza) then
		if slot2 == "hp" then
			eachChild(slot0.rtRyzaHP, function (slot0)
				setActive(slot0:Find("active"), tonumber(slot0.name) <= slot3_1.num)
			end)
		else
			slot6 = slot0.rtStatus

			eachChild(slot6:Find(string.upper(slot2) .. "/bit"), function (slot0)
				setActive(slot0, tonumber(slot0.name) <= slot3_1.num)
			end)
		end
	elseif isa(slot1, MoveEnemy) then
		setSlider(slot4:Find("hp"), 0, slot3_1.max, slot3_1.num)
	end
end

slot0_0.popRyzaUI = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	if isa(slot1, MoveRyza) then
		slot4 = slot0.reactorUIs[slot1]

		if slot2 == "hp" then
			slot5 = slot4:Find("pop/hp_" .. (slot3.delta > 0 and "up" or "down"))

			for slot9 = 1, 2 do
				setActive(slot5:Find(slot9), slot9 * slot9 == slot3.delta * slot3.delta)
			end

			setActive(slot5, false)
			setActive(slot5, true)
		else
			slot5 = slot4:Find("pop/" .. slot2 .. "_up")

			setActive(slot5, false)
			setActive(slot5, true)
		end
	end
end

slot0_0.CreateReactor = function(slot0, slot1)
	local slot5, slot7
	slot2, slot3, slot4 = RyzaMiniGameConfig.CreateInfo(slot1.name)

	if not slot2 then
		warning(slot1.name)

		return
	end

	slot5 = slot2.New(slot1, cloneTplTo(slot0.rtResource:Find(slot3), slot0.rtMain:Find(slot4)), slot0.responder)

	if isa(slot5, MoveRyza) then
		slot0.reactorUIs[slot5] = cloneTplTo(slot0.tplUIRyza, slot0.rtControllerUI)
		slot7 = slot0.reactorUIs[slot5]

		eachChild(slot7:Find("pop"), function (slot0_2)
			local slot1
			slot1 = slot0_2:GetComponent(typeof(DftAniEvent))

			slot1:SetEndEvent(function ()
				setActive(slot0_2, false)
			end)
		end)

		slot0.reactorUIs[slot5].position = slot5._tf.position
	elseif isa(slot5, MoveEnemy) then
		slot0.reactorUIs[slot5] = cloneTplTo(slot0.tplUIEnemy, slot0.rtControllerUI)
		slot7 = slot0.reactorUIs[slot5]:Find("hp")

		setAnchoredPosition(slot7, {
			y = slot5:GetUIHeight()
		})

		slot0.reactorUIs[slot5].position = slot5._tf.position
	end
end

slot0_0.DestroyReactor = function(slot0, slot1, slot2)
	if slot0.reactorUIs[slot1] then
		Destroy(slot0.reactorUIs[slot1])

		slot0.reactorUIs[slot1] = nil
	end

	slot0.scoreNum = slot0.scoreNum + slot2

	setText(slot0.rtScore, slot0.scoreNum)
end

slot0_0.soilMapPartition = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot10, slot11, slot12, slot13
	slot3 = RyzaMiniGameConfig.SOIL_RANDOM_CONFIG
	slot4 = math.floor(math.min(slot2.x, slot2.y) * (slot3.size_rate[1] + math.random() * (slot3.size_rate[2] - slot3.size_rate[1])))

	if slot4 < 2 then
		return
	end

	slot5 = math.random(4) % 4
	slot7 = slot0
	slot6 = slot0.dealSoilMap
	slot8 = NewPos
	slot9 = slot1.x
	slot10 = slot5 % 2 > 0 and slot2.x - slot4
	slot9 = slot9 + (slot10 or 0)
	slot10 = slot1.y
	slot11 = slot5 > 1 and slot2.y - slot4

	slot6(slot7, slot8(slot9, slot10 + (slot11 or 0)), slot4)

	slot6 = slot4 + math.ceil((slot2.x - slot4) * slot3.spacer_rate)
	slot7 = slot4 + math.ceil((slot2.y - slot4) * slot3.spacer_rate)

	if slot2.y < slot2.x then
		slot0:soilMapPartition(NewPos(slot1.x + (slot5 % 2 > 0 and 0 or slot6), slot1.y), NewPos(slot2.x - slot6, slot2.y))

		slot9 = slot0
		slot8 = slot0.soilMapPartition
		slot10 = NewPos
		slot11 = slot1.x
		slot12 = slot5 % 2 > 0 and slot2.x - slot4

		slot8(slot9, slot10(slot11 + (slot12 or 0), slot1.y + (slot5 > 1 and 0 or slot7)), NewPos(slot4, slot2.y - slot7))
	else
		slot9 = slot0
		slot8 = slot0.soilMapPartition
		slot10 = NewPos
		slot11 = slot1.x + (slot5 % 2 > 0 and 0 or slot6)
		slot12 = slot1.y
		slot13 = slot5 > 1 and slot2.y - slot4

		slot8(slot9, slot10(slot11, slot12 + (slot13 or 0)), NewPos(slot2.x - slot6, slot4))
		slot0:soilMapPartition(NewPos(slot1.x, slot1.y + (slot5 > 1 and 0 or slot7)), NewPos(slot2.x, slot2.y - slot7))
	end
end

slot2_0 = {
	{
		0,
		1
	},
	{
		1,
		0
	},
	{
		0,
		-1
	},
	{
		-1,
		0
	}
}
slot3_0 = {
	{
		0,
		1
	},
	{
		1,
		0
	},
	{
		0,
		-1
	},
	{
		-1,
		0
	},
	{
		1,
		1
	},
	{
		1,
		-1
	},
	{
		-1,
		-1
	},
	{
		-1,
		1
	}
}

slot0_0.dealSoilMap = function(slot0, slot1_1, slot2_1)
	local slot3, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot17, slot22, slot23, slot4_1, slot5_1, slot6_1
	slot3 = {}

	for slot7 = 0, 3 do
		table.insert(slot3, slot1_1 + NewPos(slot7 % 2 > 0 and slot2_1 - 1 or 0, slot7 > 1 and slot2_1 - 1 or 0))
	end

	slot4_1 = function(slot0)
		if slot0.x < slot1_1.x or slot0.y < slot1_1.y or slot0.x >= slot1_1.x + slot2_1 or slot0.y >= slot1_1.y + slot2_1 then
			return false
		else
			return true
		end
	end

	slot5_1 = {}

	slot6_1 = function(slot0)
		local slot1, slot2, slot8
		slot1 = 0
		slot2 = 1

		for slot6, slot7 in ipairs(slot3_0) do
			slot8 = slot0 + NewPos(unpack(slot7))

			if slot4_1(slot8) and defaultValue(slot5_1[slot8.x .. "_" .. slot8.y], true) then
				slot1 = slot1 + slot2
			end

			slot2 = slot2 + slot2
		end

		return slot1
	end

	slot7 = function(slot0)
		local slot6
		for slot4, slot5 in ipairs(slot3_0) do
			slot6 = slot0 + NewPos(unpack(slot5))

			if slot4_1(slot6) and defaultValue(slot5_1[slot6.x .. "_" .. slot6.y], true) and not RyzaMiniGameConfig.SOIL_SPRITES_DIC[slot6_1(slot6)] then
				return false
			end
		end

		return true
	end

	slot8 = 0
	slot9 = RyzaMiniGameConfig.SOIL_RANDOM_CONFIG.cancel_rate
	slot10 = nil
	slot11 = 0

	while slot11 < #slot3 do
		slot10 = slot3[slot11 + 1]
		slot5_1[slot10.x .. "_" .. slot10.y] = false

		if math.random() < slot9[1] + slot9[2] * (1 - slot8 / slot2_1 / slot2_1) * (1 - slot8 / slot2_1 / slot2_1) and slot7(slot10) then
			slot8 = slot8 + 1
		else
			slot5_1[slot10.x .. "_" .. slot10.y] = true
		end

		for slot15, slot16 in ipairs(slot2_0) do
			slot17 = slot10 + NewPos(unpack(slot16))

			if slot4_1(slot17) and slot5_1[slot17.x .. "_" .. slot17.y] == nil then
				table.insert(slot3, slot17)
			end
		end
	end

	slot12 = slot0.config.mapSize.x
	slot13 = slot0.config.mapSize.y

	for slot17 = slot1_1.x, slot1_1.x + slot2_1 - 1 do
		for slot21 = slot1_1.y, slot1_1.y + slot2_1 - 1 do
			if defaultValue(slot5_1[slot17 .. "_" .. slot21], true) then
				slot22 = RyzaMiniGameConfig.SOIL_SPRITES_DIC[slot6_1(NewPos(slot17, slot21))]

				assert(slot22)

				slot23 = slot0.rtPlane:GetChild(slot21 * slot12 + slot17)

				setImageAlpha(slot23, 1)
				setImageSprite(slot23, slot0.sprites[slot22])
			end
		end
	end
end

slot0_0.startTimer = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end

	slot0.uiMgr:AttachStickOb(slot0.rtJoyStick)
	slot1_0(slot0.rtMain, 1)
end

slot0_0.stopTimer = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.uiMgr:ClearStick()
	slot1_0(slot0.rtMain, 0)
end

slot0_0.onTimer = function(slot0)
	local slot1, slot2
	slot0.countTime = slot0.countTime + RyzaMiniGameConfig.TIME_INTERVAL
	slot4 = "%02d:%02d"
	slot5 = math.floor(slot0.countTime / 60)

	setText(slot0.rtTime, string.format(slot4, slot5, math.floor(slot0.countTime % 60)))
	slot0.responder:TimeFlow(RyzaMiniGameConfig.TIME_INTERVAL)

	for slot4, slot5 in pairs(slot0.reactorUIs) do
		slot5.position = slot4._tf.position
	end

	slot1 = slot0.responder:GetJoyStick()

	if slot1.x ~= 0 or slot1.y ~= 0 then
		slot1 = RyzaMiniGameConfig.ReSetDir(slot1)
		slot2 = slot0.reactorUIs[slot0.responder.reactorRyza]:Find("dir")

		if slot1.x == 0 then
			setLocalEulerAngles(slot2, {
				z = slot1.y > 0 and 270 or 90
			})
		else
			setLocalEulerAngles(slot2, {
				z = math.atan2(-slot1.y, slot1.x) / math.pi * 180
			})
		end
	end
end

slot0_0.OnApplicationPaused = function(slot0, slot1)
	if slot1 then
		-- Nothing
	end
end

slot0_0.onBackPressed = function(slot0_1)
	switch(slot0_1.status, {
		main = function ()
			slot0_0.super.onBackPressed(slot0_1)
		end,
		countdown = function ()
		end,
		pause = function ()
			slot0_1:openUI()
			slot0_1:resumeGame()
		end,
		exit = function ()
			slot0_1:openUI()
			slot0_1:resumeGame()
		end,
		result = function ()
		end
	}, function ()
		assert(slot0_1.gameStartFlag, "game start false")
		slot0_1:openUI("pause")
	end)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
