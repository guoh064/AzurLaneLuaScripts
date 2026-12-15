local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0
slot0_0 = class("IceCreamGameView", import("..BaseMiniGameView"))
slot1_0 = "EVENT_ICE_FINISH"
slot2_0 = "EVENT_UPDATE_WAIT_TIME"
slot3_0 = 0.05
slot4_0 = 2
slot5_0 = {
	{
		6,
		10
	},
	{
		8,
		12
	},
	{
		10,
		14
	}
}
slot6_0 = 60
slot7_0 = {
	750,
	250,
	300
}
slot8_0 = {
	200,
	100
}
slot9_0 = {
	100,
	50,
	20
}
slot10_0 = 20
slot11_0 = {
	point_boost = 100,
	wait_time_boost = 2,
	bullet_time = {
		0.1,
		4,
		0.8,
		5
	}
}
slot12_0 = {
	{
		1
	},
	{
		0,
		1
	},
	{
		1,
		0,
		2
	}
}
slot13_0 = {
	{
		1
	},
	{
		2
	},
	{
		1,
		3
	}
}
slot14_0 = {
	"A",
	"B",
	"C",
	"D"
}
slot15_0 = {
	"H",
	"J",
	"K",
	"I"
}
slot16_0 = nil

slot17_0 = function(slot0)
	local slot1
	if slot16_0 then
		slot16_0:Pause(not slot0)
	elseif slot0 then
		slot1 = pg.CriMgr.GetInstance()

		slot1:PlaySoundEffect_V3("ui-icecream_topping", function (slot0)
			assert(slot0)

			slot16_0 = slot0.playback
		end)
	end
end

slot0_0.getUIName = function(slot0)
	return "IceCreamGameUI"
end

slot0_0.initTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, slot3_0, -1)
end

slot0_0.didEnter = function(slot0)
	slot0:initTimer()
	slot0:initUI()
	slot0:initGameUI()
	slot0:openMainUI()
end

slot0_0.initUI = function(slot0_1)
	local slot3, slot2_1
	slot0_1.clickMask = slot0_1._tf:Find("ui/click_mask")
	slot0_1.rtResource = slot0_1._tf:Find("Resource")
	slot0_1.mainUI = slot0_1._tf:Find("ui/main_ui")
	slot0_1.listScrollRect = GetComponent(slot0_1.mainUI:Find("right_panel/item_list/content"), typeof(ScrollRect))

	onButton(slot0_1, slot0_1.mainUI:Find("btn_back"), function ()
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("bg/btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.icecreamgame_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("bg/btn_start"), function ()
		slot0_1:readyStart()
	end, SFX_PANEL)

	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.listScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, slot0_1.mainUI:Find("right_panel/arrows_up"), function ()
		local slot0
		slot0 = slot0_1.listScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.listScrollRect, 0, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("right_panel/arrows_down"), function ()
		local slot0
		slot0 = slot0_1.listScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.listScrollRect, 0, slot0)
	end, SFX_PANEL)

	slot2_1 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop_ids
	slot3 = slot0_1.mainUI:Find("right_panel/item_list/content")
	slot0_1.itemList = UIItemList.New(slot3, slot3:GetChild(0))

	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot2.name = slot1

			GetImageSpriteFromAtlasAsync("ui/minigameui/icecreamgameui_atlas", "day_" .. slot1, slot2:Find("text"))

			slot3 = slot2:Find("IconTpl")
			slot4_2 = {}
			slot4_2.type, slot4_2.id, slot4_2.count = unpack(slot2_1[slot1])

			updateDrop(slot3, slot4_2)
			onButton(slot0_1, slot3, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.itemList:align(#slot2_1)

	slot0_1.countUI = slot0_1._tf:Find("ui/count_ui")
	slot0_1.countAnimator = GetComponent(slot0_1.countUI:Find("count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(slot0_1.countUI:Find("count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:startGame()
	end)

	slot0_1.pauseUI = slot0_1._tf:Find("ui/pause_ui")

	onButton(slot0_1, slot0_1.pauseUI:Find("panel/btn_confirm"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.pauseUI, slot0_1._tf:Find("ui"))
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_PANEL)

	slot0_1.returnUI = slot0_1._tf:Find("ui/return_ui")

	onButton(slot0_1, slot0_1.returnUI:Find("panel/btn_confirm"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.returnUI, slot0_1._tf:Find("ui"))
		setActive(slot0_1.returnUI, false)
		slot0_1:resumeGame()
		slot0_1:endGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.returnUI:Find("panel/btn_cancel"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.returnUI, slot0_1._tf:Find("ui"))
		setActive(slot0_1.returnUI, false)
		slot0_1:resumeGame()
	end, SFX_PANEL)

	slot0_1.endUI = slot0_1._tf:Find("ui/end_ui")

	onButton(slot0_1, slot0_1.endUI:Find("panel/btn_finish"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.endUI, slot0_1._tf:Find("ui"))
		setActive(slot0_1.endUI, false)
		slot0_1:openMainUI()
	end, SFX_PANEL)

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.Update = function(slot0)
end

slot0_0.initGameUI = function(slot0_1)
	local slot7, slot4_1
	slot0_1.gameUI = slot0_1._tf:Find("ui/game_ui")
	slot0_1.timeTF = slot0_1.gameUI:Find("Score/time/Text")
	slot0_1.scoreTF = slot0_1.gameUI:Find("Score/point/Text")
	slot0_1.addScoreTF = slot0_1.gameUI:Find("Score/add_score")

	onButton(slot0_1, slot0_1.gameUI:Find("Button/btn_pause"), function ()
		slot0_1:pauseGame()
		pg.UIMgr.GetInstance():OverlayPanel(slot0_1.pauseUI)
		setActive(slot0_1.pauseUI, true)
	end)

	slot4_1 = function()
		slot0_1:pauseGame()
		pg.UIMgr.GetInstance():OverlayPanel(slot0_1.returnUI)
		setActive(slot0_1.returnUI, true)
	end

	onButton(slot0_1, slot0_1.gameUI:Find("Button/btn_back"), slot4_1)

	slot0_1.rtWalk = slot0_1.gameUI:Find("Walk")
	slot0_1.rtMake = slot0_1.gameUI:Find("Make")
	slot0_1.rtTime = slot0_1.gameUI:Find("Time")
	slot0_1.rtButton = slot0_1.gameUI:Find("Button")

	for slot4_1 = 1, 4 do
		slot7 = slot0_1.rtButton

		onButton(slot0_1, slot7:Find("L" .. slot4_1), function ()
			if not slot0_1.iceBuild or slot0_1.iceBuild.isLeftLock then
				return
			end

			if #slot0_1.iceBuild._info[1] == #slot0_1.targetList[slot0_1.targetIndex]._info[1] then
				return
			end

			slot0_1.iceBuild:MakeBall(slot4_1)
		end)

		slot7 = slot0_1.rtButton

		onButton(slot0_1, slot7:Find("R" .. slot4_1), function ()
			local slot0
			if not slot0_1.iceBuild or slot0_1.iceBuild.isRightLock then
				return
			end

			slot0 = slot0_1.targetList[slot0_1.targetIndex]._info

			if #slot0_1.iceBuild._info[2] == #slot0[2] then
				return
			end

			if not slot0_1.iceBuild._info[1][slot13_0[#slot0[1]][#slot0_1.iceBuild._info[2] + 1]] then
				slot0_1.iceBuild:MakeMissTopping(slot4_1)
			else
				slot0_1.iceBuild:MakeTopping(slot4_1)
			end
		end)
	end

	slot0_1:bind(slot1_0, function (slot0, ...)
		slot0_1:ResultTarget(...)
	end)
	slot0_1:bind(slot2_0, function (slot0, slot1_2, ...)
		eachChild(slot0_1.rtTime, function (slot0)
			setActive(slot0, slot0.name == slot1_2)
		end)
		setSlider(slot0_1.rtTime:Find(slot1_2), ...)
	end)
end

slot0_0.updateMainUI = function(slot0)
	local slot1, slot2, slot3, slot4, slot6, slot9
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()
	slot3 = slot0.itemList.container
	slot4 = slot3.childCount

	for slot8 = 1, slot4 do
		slot9 = {
			award = true
		}

		if slot8 <= slot1 then
			slot9.finish = true
		elseif slot8 == slot1 + 1 and slot2 >= 1 then
			-- Nothing
		elseif slot1 >= slot8 or slot8 > slot1 + slot2 then
			slot9.lock = true
			slot9.award = false
		end

		slot10 = slot3:GetChild(slot8 - 1)

		setActive(slot10:Find("finish"), slot9.finish)
		setActive(slot10:Find("lock"), slot9.lock)
		setActive(slot10:Find("IconTpl"), slot9.award)
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot6 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot6 > 1 then
		slot6 = 1
	end

	scrollTo(slot0.listScrollRect, 0, slot6)
	slot0:checkGet()
end

slot0_0.checkGet = function(slot0)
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

slot0_0.openMainUI = function(slot0)
	setActive(slot0.gameUI, false)
	setActive(slot0.mainUI, true)
	slot0:updateMainUI()
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.mainUI, false)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ddldaoshu2")
	slot0:resetGame()
end

slot0_0.resetGame = function(slot0_1)
	slot0_1.gameStartFlag = false
	slot0_1.gamePause = false
	slot0_1.gameEndFlag = false
	slot0_1.scoreNum = 0
	slot0_1.lastTime = slot6_0
	slot0_1.targetNameList = {}
	slot0_1.targetList = {}
	slot0_1.iceBuild = nil
	slot0_1.countList = {
		0,
		0,
		0
	}
	slot0_1.effectTrigger = {
		bullet_time = {
			doingTime = 0,
			waitTime = 0
		},
		wait_time_boost = {
			count = 0
		},
		point_boost = {}
	}

	eachChild(slot0_1.rtResource:Find("Character"), function (slot0)
		table.insert(slot0_1.targetNameList, slot0.name)
	end)
	removeAllChildren(slot0_1.rtWalk)
	setActive(slot0_1.gameUI:Find("BulletTimeMask"), false)
	setActive(slot0_1.rtMake, false)
	setActive(slot0_1.rtTime, false)
	setText(slot0_1.scoreTF, slot0_1.scoreNum)
	setActive(slot0_1.addScoreTF, false)
	slot0_1:setAnimatorSpeed(slot0_1._tf, 1)
end

slot18_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5_1
	slot4 = {}

	slot5_1 = function(slot0, slot1)
		local slot6, slot7
		for slot5 = math.max(#slot1[1], 2), 1, -1 do
			setActive(slot0:Find(slot5), slot1[1][slot5])

			if slot1[1][slot5] then
				slot6 = slot0:Find(slot5)

				GetImageSpriteFromAtlasAsync("ui/minigameui/icecreamgameui_atlas", "Assets/ArtResource/UI/MiniGameUI/IceCreamGameUI/ICE_S/" .. slot14_0[slot1[1][slot5]] .. ".png", slot6:Find("Scoop"), true)

				slot7 = slot1[2][slot12_0[#slot1[1]][slot5]]

				setActive(slot6:Find("Topping"), slot7)

				if slot7 then
					GetImageSpriteFromAtlasAsync("ui/minigameui/icecreamgameui_atlas", "Assets/ArtResource/UI/MiniGameUI/IceCreamGameUI/ICE_S/" .. slot15_0[slot7] .. ".png", slot6:Find("Topping"), true)
				end
			end
		end
	end

	slot4.Ctor = function(slot0_2)
		local slot1_2
		slot0_2._tf = slot0_1
		slot0_2._event = slot1_1
		slot0_2._info = slot2_1
		slot0_2.time = slot3_1
		slot0_2.pointBoost = 100
		slot0_2.result = nil
		slot1_2 = #slot2_1[1] < 3 and "Cone" or "Bowl"

		for slot5, slot6 in ipairs({
			"IceCream",
			"Bubble",
			"BadCream"
		}) do
			eachChild(slot0_1:Find(slot6), function (slot0)
				setActive(slot0, slot0.name == slot1_2)
			end)
		end

		slot5_1(slot0_1:Find("Bubble/" .. slot1_2), slot2_1)
		GetImageSpriteFromAtlasAsync("ui/minigameui/icecreamgameui_atlas", "Assets/ArtResource/UI/MiniGameUI/IceCreamGameUI/ICE_S/bubble_" .. #slot2_1[1] .. ".png", slot0_1:Find("Bubble"), true)
		setActive(slot0_1:Find("Bubble/Boost"), false)

		slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))

		slot0_2._tf:GetComponent(typeof(DftAniEvent)):SetTriggerEvent(function ()
			slot0_2.isLeave = true
		end)
	end

	slot4.Result = function(slot0, slot1, slot2)
		local slot3
		slot0.result = slot1
		slot3 = #slot2[1] < 3 and "Cone" or "Bowl"

		if slot1 == 0 then
			slot0.animator:Play("Bad")
		elseif slot1 == 1 then
			slot5_1(slot0._tf:Find("IceCream/" .. slot3), slot2)
			slot0.animator:Play("Hmm")
		elseif slot1 >= 2 then
			slot5_1(slot0._tf:Find("IceCream/" .. slot3), slot2)
			slot0.animator:Play("Great")
		else
			assert(false)
		end
	end

	slot4:Ctor()

	return slot4
end

slot0_0.CreateTarget = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = table.remove(slot0.targetNameList, math.random(#slot0.targetNameList))
	slot7 = slot2
	slot3 = cloneTplTo(slot0.rtResource:Find("Character/" .. slot7), slot0.rtWalk, slot2)

	setAnchoredPosition(slot3, {
		x = slot1 or -slot7_0[1]
	})

	slot4 = {
		{},
		{}
	}
	slot5 = slot2 == "Agir" and {
		1,
		2
	}
	slot5 = slot5 or {
		1,
		2,
		3
	}

	if #slot0.targetList > 0 then
		table.removebyvalue(slot5, #slot0.targetList[#slot0.targetList]._info[1])
	end

	for slot9 = slot5[math.random(#slot5)], 1, -1 do
		table.insert(slot4[1], math.random(4))
	end

	slot6 = {
		1,
		2,
		3,
		4
	}

	for slot10 = math.max(1, #slot4[1] - 1), 1, -1 do
		table.insert(slot4[2], table.remove(slot6, math.random(#slot6)))
	end

	slot7 = math.clamp(slot5_0[#slot4[1]][2] - slot0.countList[#slot4[1]], unpack(slot5_0[#slot4[1]]))
	slot0.countList[#slot4[1]] = slot0.countList[#slot4[1]] + 1

	table.insert(slot0.targetList, slot18_0(slot3, slot0, slot4, slot7))
end

slot0_0.RemoveTarget = function(slot0)
	assert(#slot0.targetList > 0)

	slot1 = table.remove(slot0.targetList, 1)
	slot0.targetIndex = slot0.targetIndex - 1

	table.insert(slot0.targetNameList, slot1._tf.name)
	Destroy(slot1._tf)
end

slot0_0.ResultTarget = function(slot0_1, slot1, slot2, ...)
	local slot3
	assert(#slot0_1.targetList > 0)
	slot0_1:addScore(math.ceil(slot1 * slot0_1.targetList[slot0_1.targetIndex].pointBoost / 100), slot2)
	slot0_1.targetList[slot0_1.targetIndex]:Result(slot2, ...)
	slot0_1:TriggerSpecialEffect(slot2, ...)

	slot0_1.targetIndex = slot0_1.targetIndex + 1
	slot0_1.iceBuild = nil

	onNextTick(function ()
		setActive(slot0_1.rtMake, false)
		setActive(slot0_1.rtTime, false)
	end)

	slot3 = slot0_1.effectTrigger.bullet_time

	if slot3.doingTime > 0 then
		slot3.doingTime = 0

		slot0_1:setAnimatorSpeed(slot0_1._tf, 1)
		setActive(slot0_1.gameUI:Find("BulletTimeMask"), false)
	end
end

slot0_0.TriggerSpecialEffect = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	if slot1 == 3 then
		slot3 = slot0.targetList[slot0.targetIndex + 1]
		slot4 = slot0.effectTrigger.bullet_time

		if #slot0.targetList[slot0.targetIndex]._info[1] == 3 and slot4.waitTime <= 0 and math.random() < slot11_0.bullet_time[3] then
			slot3.timeBoost = true
		end

		slot5 = slot0.effectTrigger.wait_time_boost
		slot5.count = slot5.count + 1

		if slot5.count == 2 then
			slot5.count = 0
			slot3.time = slot3.time + slot11_0.wait_time_boost
			slot3.isWaitTimeBoost = true
		end

		slot6 = slot0.effectTrigger.point_boost
		slot7 = slot0.targetList[slot0.targetIndex]._tf.name

		if slot6[slot7] == "finish" then
			-- Nothing
		elseif slot6[slot7] == "count" then
			slot3.pointBoost = slot3.pointBoost + slot11_0.point_boost

			setActive(slot3._tf:Find("Bubble/Boost"), true)

			slot6[slot7] = "finish"
		else
			slot6[slot7] = "count"
		end
	else
		slot3 = slot0.effectTrigger.point_boost
		slot4 = slot0.targetList[slot0.targetIndex]._tf.name

		if slot3[slot4] ~= "finish" then
			slot3[slot4] = nil
		end
	end
end

slot19_0 = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = {
		Ctor = function (slot0)
			slot0._tf = slot0_1
			slot0._event = slot1_1
			slot0._info = {
				{},
				{}
			}
			slot0.isLeftLock = false
			slot0.isRightLock = false
			slot0.missToppingMark = {}
			slot0.waitTime = slot3_1
			slot0.isWaitTimeBoost = slot4_1

			slot0:Reset()
			slot0:NextDeal()
		end,
		NextDeal = function (slot0)
			if slot0.isLeftLock or slot0.isRightLock then
				return
			end

			if #slot0._info[1] < #slot2_1[1] then
				slot0:ReadyBall()
			elseif #slot0._info[2] < #slot2_1[2] then
				slot0:ReadyTopping()
			else
				slot0:Result()
			end
		end,
		Result = function (slot0, slot1)
			local slot2, slot3, slot4, slot5
			slot0.isResulted = true

			slot17_0(false)

			slot2 = 0
			slot3 = {
				{
					0,
					0,
					0,
					0
				},
				{
					0,
					0,
					0,
					0
				}
			}

			slot4 = function(slot0, slot1, slot2)
				local slot3
				slot3 = slot0[slot1]
				slot0[slot1] = slot0[slot1] + slot2

				return math.abs(slot0[slot1]) - math.abs(slot3)
			end

			for slot8, slot9 in ipairs(slot0._info) do
				for slot13, slot14 in ipairs(slot9) do
					if slot4(slot3[slot8], slot2_1[slot8][slot13], -1) < 0 then
						slot2 = slot2 + slot9_0[slot8]
					end

					if slot4(slot3[slot8], slot14, 1) < 0 then
						slot2 = slot2 + slot9_0[slot8]
					end

					if slot2_1[slot8][slot13] == slot14 and (slot8 == 1 or not slot0.missToppingMark[slot13]) then
						slot2 = slot2 + slot9_0[3]
					end
				end
			end

			if slot1 then
				slot0.result = slot1
			else
				slot5 = #slot0._info[1] * slot9_0[1] + #slot0._info[2] * slot9_0[2] + (#slot0._info[1] + #slot0._info[2]) * slot9_0[3]

				if slot2 == slot5 then
					slot0.result = 3
				elseif table.equal(slot0._info, slot2_1) then
					slot0.result = 2
				elseif slot2 >= slot5 / 2 then
					slot0.result = 1
				else
					slot0.result = 0
				end
			end

			slot5 = slot0._tf:GetComponent(typeof(Animator))

			if slot0.result == 3 then
				slot0.point = slot2 * (1 + slot10_0 / 100 + slot0.waitTime / slot3_1)

				slot5:Play("Perfect")
				pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-icecream_great")
			elseif slot0.result == 2 then
				slot0.point = slot2 * (1 + slot0.waitTime / slot3_1)

				slot5:Play("Pass")
			elseif slot0.result == 1 then
				slot0.point = slot2 * (1 + slot0.waitTime / slot3_1)

				slot5:Play("Pass")
			elseif slot0.result == 0 then
				slot0.point = 0

				slot5:Play("Fail")
				pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-icecream_fail")
			else
				assert(false)
			end
		end,
		CountDown = function (slot0, slot1, slot2)
			if slot0.isResulted then
				return
			end

			if slot0.waitTime > 0 then
				slot0.waitTime = slot0.waitTime - slot1

				slot0._event:emit(slot2_0, slot2, 0, slot3_1, slot0.waitTime)
			else
				slot0.waitTime = 0

				slot0:Result(0)
			end

			if not slot0.missTime then
				return
			end

			if slot0.missTime > 0 then
				slot0.missTime = slot0.missTime - slot3_0
			else
				slot0.missTime = nil

				slot0:FailMissTopping()
			end
		end,
		Reset = function (slot0_2)
			local slot1
			slot0_2._tf:GetComponent("DftAniEvent"):SetEndEvent(function ()
				onNextTick(function ()
					setActive(slot0_2._tf, false)
				end)
				slot0_2._event:emit(slot1_0, slot0_2.point, slot0_2.result, slot0_2._info)
			end)
			slot0_2._tf:GetComponent("DftAniEvent"):SetTriggerEvent(function ()
				local slot0
				slot0 = slot0_2._tf.name == "Cone" and 2 or 3

				for slot3 = slot0, 1, -1 do
					setActive(slot0_2._tf:Find(slot3), false)
				end

				setActive(slot0_2._tf:Find("Back"), false)

				if slot0_2._tf.name == "Bowl" then
					setActive(slot0_2._tf:Find("Front"), false)
				end
			end)
			setActive(slot0_2._tf:Find("Back"), true)

			if slot0_2._tf.name == "Bowl" then
				setActive(slot0_2._tf:Find("Front"), true)
			end

			slot1 = slot0_2._tf.name == "Cone" and 2 or 3

			for slot4 = slot1, 1, -1 do
				local slot5_2
				slot5_2 = slot0_2._tf:Find(slot4)

				setActive(slot5_2, slot4 <= #slot2_1[1])

				if slot4 <= #slot2_1[1] then
					eachChild(slot5_2, function (slot0)
						setActive(slot0, false)
					end)
					slot5_2:Find("Scoop"):GetComponent("DftAniEvent"):SetEndEvent(function ()
						slot0_2.isLeftLock = false

						if slot0_2.successLeftLight then
							slot0_2.successLeftLight = false

							setAnchoredPosition(slot5_2:Find("Good"), {
								x = 0,
								y = -10
							})
							setActive(slot5_2:Find("Good"), false)
							setActive(slot5_2:Find("Good"), true)
						end

						slot0_2:NextDeal()
					end)
					slot5_2:Find("Topping"):GetComponent("DftAniEvent"):SetEndEvent(function ()
						slot0_2.isRightLock = false

						if slot0_2.successRightLight then
							slot0_2.successRightLight = false

							setAnchoredPosition(slot5_2:Find("Good"), {
								x = 10,
								y = 6
							})
							setActive(slot5_2:Find("Good"), false)
							setActive(slot5_2:Find("Good"), true)
						end

						slot0_2:NextDeal()
					end)
				end
			end
		end,
		ReadyBall = function (slot0)
			setActive(slot0._tf:Find(#slot0._info[1] + 1):Find("Scoop_Next"), true)
		end,
		MakeBall = function (slot0, slot1)
			local slot2
			slot0.isLeftLock = true
			slot2 = slot0._tf:Find(#slot0._info[1] + 1)

			setActive(slot2:Find("Scoop_Next"), false)
			setActive(slot2:Find("Scoop"), true)
			slot2:Find("Scoop"):GetComponent(typeof(Animator)):Play("Scoop_" .. slot14_0[slot1])
			table.insert(slot0._info[1], slot1)

			slot0.successLeftLight = slot0._info[1][#slot0._info[1]] == slot2_1[1][#slot0._info[1]]

			if slot0.temporaryKey and slot13_0[#slot2_1[1]][#slot0._info[2] + 1] == #slot0._info[1] then
				slot0:SafeMissTopping()
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-icecream_flavour")
		end,
		ReadyTopping = function (slot0)
			setActive(slot0._tf:Find(slot13_0[#slot2_1[1]][#slot0._info[2] + 1]):Find("Topping_Next"), true)
		end,
		MakeTopping = function (slot0, slot1)
			local slot2
			slot0.isRightLock = true
			slot2 = slot0._tf:Find(slot13_0[#slot2_1[1]][#slot0._info[2] + 1])

			setActive(slot2:Find("Topping_Next"), false)
			setActive(slot2:Find("Topping"), true)
			slot2:Find("Topping"):GetComponent(typeof(Animator)):Play("Topping_" .. slot15_0[slot1])
			table.insert(slot0._info[2], slot1)

			slot0.successRightLight = slot0._info[2][#slot0._info[2]] == slot2_1[2][#slot0._info[2]]

			pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-icecream_mixer")
		end,
		MakeMissTopping = function (slot0, slot1)
			local slot2
			slot0.isRightLock = true
			slot0.temporaryKey = slot1
			slot0.missTime = slot4_0 * (slot13_0[#slot2_1[1]][#slot0._info[2] + 1] - #slot0._info[1])

			slot17_0(true)

			slot2 = slot0._tf:Find(slot13_0[#slot2_1[1]][#slot0._info[2] + 1])

			setActive(slot2:Find("Topping_Next"), false)
			setActive(slot2:Find("Topping"), true)
			slot2:Find("Topping"):GetComponent(typeof(Animator)):Play("Topping_pre_" .. slot15_0[slot1])
		end,
		FailMissTopping = function (slot0)
			local slot1, slot2
			slot0.isRightLock = true
			slot1 = slot0.temporaryKey
			slot0.temporaryKey = nil
			slot0.missTime = nil

			slot17_0(false)

			slot2 = slot0._tf:Find(slot13_0[#slot2_1[1]][#slot0._info[2] + 1])

			setActive(slot2:Find("Topping_Next"), false)
			setActive(slot2:Find("Topping"), true)
			slot2:Find("Topping"):GetComponent(typeof(Animator)):Play("Topping_Err_" .. slot15_0[slot1])
		end,
		SafeMissTopping = function (slot0)
			local slot1, slot2
			slot0.isRightLock = true
			slot1 = slot0.temporaryKey
			slot0.temporaryKey = nil
			slot0.missTime = nil

			slot17_0(false)

			slot2 = slot0._tf:Find(slot13_0[#slot2_1[1]][#slot0._info[2] + 1])

			setActive(slot2:Find("Topping_Next"), false)
			setActive(slot2:Find("Topping"), true)
			slot2:Find("Topping"):GetComponent(typeof(Animator)):Play("Topping_safe_" .. slot15_0[slot1])
			table.insert(slot0._info[2], slot1)

			slot0.successRightLight = slot0._info[2][#slot0._info[2]] == slot2_1[2][#slot0._info[2]]
			slot0.missToppingMark[#slot0._info[2]] = true

			pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-icecream_mixer")
		end
	}

	slot5:Ctor()

	return slot5
end

slot0_0.DoIceCream = function(slot0)
	local slot1, slot3, slot4, slot2_1
	setActive(slot0.rtTime, true)
	setActive(slot0.rtMake, true)

	slot1 = slot0.targetList[slot0.targetIndex]
	slot2_1 = #slot1._info[1] < 3 and "Cone" or "Bowl"

	eachChild(slot0.rtMake, function (slot0)
		setActive(slot0, slot0.name == slot2_1)
	end)

	slot3 = slot0.rtMake:Find(slot2_1)
	slot4 = slot2_1 == "Cone" and 2 or 3

	for slot7 = slot4, 1, -1 do
		setActive(slot3:Find(slot7), false)
	end

	slot0.iceBuild = slot19_0(slot3, slot0, slot1._info, slot1.time, slot1.isWaitTimeBoost)

	if slot1.timeBoost then
		slot4 = slot0.effectTrigger.bullet_time
		slot4.doingTime = slot11_0.bullet_time[2]
		slot4.waitTime = slot11_0.bullet_time[4]

		slot0:setAnimatorSpeed(slot0._tf, 0.5)
		slot0:setAnimatorSpeed(slot0.rtMake, 1)
		setActive(slot0.gameUI:Find("BulletTimeMask"), true)
	end
end

slot0_0.startGame = function(slot0)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true

	slot0:CreateTarget(-slot7_0[1] / 3)

	slot0.targetIndex = 1

	slot0:RandomBG()
	slot0:timerStart()
end

slot0_0.RandomBG = function(slot0)
	local slot6, slot7
	slot0.poolBG = slot0.poolBG or {
		GroupD = {
			1
		}
	}

	if not slot0.poolBG.GroupAB or #slot0.poolBG.GroupAB == 0 then
		slot0.poolBG.GroupAB = {
			1,
			2,
			3,
			4,
			5,
			6
		}
	end

	if not slot0.poolBG["GroupC/Other"] or #slot0.poolBG["GroupC/Other"] == 0 then
		slot0.poolBG["GroupC/Other"] = {
			1,
			2,
			3,
			4
		}
	end

	slot0.poolBG["GroupC/Manjuu"] = {
		1,
		2,
		3
	}

	for slot4, slot5 in pairs(slot0.poolBG) do
		slot6 = {}
		slot7 = slot4 == "GroupC/Manjuu" and 2 or 1

		for slot10 = slot7, 1, -1 do
			if slot4 == "GroupD" then
				slot6[slot5[1]] = true
				slot5[1] = 3 - slot5[1]
			else
				slot6[table.remove(slot5, math.random(#slot5))] = true
			end
		end

		slot7 = slot0.gameUI:Find("BG/" .. slot4)

		for slot11 = slot7.childCount, 1, -1 do
			setActive(slot7:GetChild(slot11 - 1), slot6[slot11])
		end
	end
end

slot0_0.getIntervalTime = function(slot0)
	if slot0.effectTrigger.bullet_time.doingTime > 0 then
		return slot3_0 * slot11_0.bullet_time[1]
	else
		return slot3_0
	end
end

slot0_0.onTimer = function(slot0)
	local slot1, slot2
	slot1 = slot0.effectTrigger.bullet_time

	if slot1.doingTime > 0 then
		slot1.doingTime = slot1.doingTime - slot3_0

		if slot1.doingTime <= 0 then
			slot0:setAnimatorSpeed(slot0._tf, 1)
			setActive(slot0.gameUI:Find("BulletTimeMask"), false)
		end
	elseif slot1.waitTime > 0 then
		slot1.waitTime = slot1.waitTime - slot3_0
	end

	slot0.lastTime = slot0.lastTime - slot0:getIntervalTime()

	slot0:updateWalker()

	if slot0.lastTime <= 0 then
		slot0:endGame()
	else
		setText(slot0.timeTF, math.floor(slot0.lastTime))

		if not slot0.iceBuild and slot0.targetList[slot0.targetIndex]._tf.anchoredPosition.x > 0 then
			slot0:DoIceCream()
		end

		if #slot0.targetList == slot0.targetIndex then
			slot0:CreateTarget()
		end
	end

	if slot0.iceBuild then
		slot2 = nil

		slot0.iceBuild:CountDown(slot0:getIntervalTime(), slot1.doingTime > 0 and "frozen" or slot0.iceBuild.isWaitTimeBoost and "extend" or "base")
	end
end

slot0_0.updateWalker = function(slot0)
	local slot5, slot6, slot7, slot8
	for slot4 = #slot0.targetList, 1, -1 do
		slot5 = slot0.targetList[slot4]
		slot6 = slot5._tf:GetComponent(typeof(Animator))
		slot7 = slot6:GetCurrentAnimatorStateInfo(0)

		if slot5.result then
			if slot5.isLeave then
				setAnchoredPosition(slot5._tf, {
					x = slot5._tf.anchoredPosition.x + slot0:getIntervalTime() * slot8_0[1]
				})

				if slot7_0[1] < slot5._tf.anchoredPosition.x then
					slot0:RemoveTarget()
				end
			end
		else
			slot8 = slot7_0[3]

			if slot4 > 1 then
				slot8 = math.min(slot8, slot0.targetList[slot4 - 1]._tf.anchoredPosition.x)
			end

			slot8 = slot8 - slot5._tf.anchoredPosition.x

			if slot8 < slot7_0[3] then
				if not slot5.state or slot5.state ~= "Stand" then
					slot5.state = "Stand"

					slot6:Play("Stand")
				end
			elseif slot8 < slot7_0[2] then
				setAnchoredPosition(slot5._tf, {
					x = slot5._tf.anchoredPosition.x + slot0:getIntervalTime() * slot8_0[2]
				})

				if not slot5.state or slot5.state ~= "Walk" then
					slot5.state = "Walk"

					slot6:Play("Walk")
				end
			else
				setAnchoredPosition(slot5._tf, {
					x = slot5._tf.anchoredPosition.x + slot0:getIntervalTime() * slot8_0[1]
				})

				if not slot5.state or slot5.state ~= "Run" then
					slot5.state = "Run"

					slot6:Play("Run")
				end
			end
		end
	end
end

slot0_0.setAnimatorSpeed = function(slot0, slot1, slot2)
	for slot7, slot8 in ipairs(slot1:GetComponentsInChildren(typeof(Animator), true):ToTable()) do
		slot8.speed = slot2
	end
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end

	if slot0.effectTrigger.bullet_time.doingTime > 0 then
		slot0:setAnimatorSpeed(slot0._tf, 0.5)
		slot0:setAnimatorSpeed(slot0.rtMake, 1)
	else
		slot0:setAnimatorSpeed(slot0._tf, 1)
	end

	if slot0.iceBuild and slot0.iceBuild.missTime then
		slot17_0(true)
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0:setAnimatorSpeed(slot0._tf, 0)

	if slot0.iceBuild and slot0.iceBuild.missTime then
		slot17_0(false)
	end
end

slot0_0.addScore = function(slot0, slot1, slot2)
	local slot3
	slot0.scoreNum = slot0.scoreNum + slot1

	setText(slot0.scoreTF, slot0.scoreNum)
	setActive(slot0.addScoreTF, false)
	setActive(slot0.addScoreTF, true)

	slot3 = slot0.addScoreTF:Find("score_tf")

	setText(slot3, "+" .. slot1)

	if slot2 == 0 then
		setTextColor(slot3, Color.NewHex("ED666DFF"))
	elseif slot2 == 1 then
		setTextColor(slot3, Color.NewHex("FAB149FF"))
	elseif slot2 == 2 then
		setTextColor(slot3, Color.NewHex("C6CC15FF"))
	elseif slot2 == 3 then
		setTextColor(slot3, Color.NewHex("80BF1CFF"))
	else
		assert(false)
	end
end

slot0_0.pauseGame = function(slot0)
	slot0.gamePause = true

	slot0:timerStop()
	slot0:pauseManagedTween()
end

slot0_0.resumeGame = function(slot0)
	slot0.gamePause = false

	slot0:timerStart()
	slot0:resumeManagedTween()
end

slot0_0.endGame = function(slot0_1)
	if slot0_1.gameEndFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.gameEndFlag = true

	setActive(slot0_1.clickMask, true)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1.gameEndFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showEndUI()
	end, 0.1, nil)
end

slot0_0.showEndUI = function(slot0)
	local slot1, slot2, slot3, slot5
	pg.UIMgr.GetInstance():OverlayPanel(slot0.endUI)
	setActive(slot0.endUI, true)

	slot1 = slot0:GetMGData():GetRuntimeData("elements")
	slot2 = slot0.scoreNum

	if slot1 and true then
		slot3 = #slot1 > 0 and slot1[1]

		if not slot3 then
			slot3 = 0
		end
	end

	setActive(slot0.endUI:Find("panel/now/Text/new"), slot3 < slot2)

	if slot3 <= slot2 then
		slot3 = slot2

		slot0:StoreDataToServer({
			slot3
		})
	end

	slot5 = slot0.endUI:Find("panel/now/Text")

	setText(slot0.endUI:Find("panel/max/Text"), slot3)
	setText(slot5, slot2)

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0:SendSuccess(0)
	end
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

slot0_0.OnApplicationPaused = function(slot0, slot1)
	if slot1 and not slot0.gameEndFlag and slot0.gameStartFlag and not slot0.gamePause then
		slot0:pauseGame()
		pg.UIMgr.GetInstance():OverlayPanel(slot0.pauseUI)
		setActive(slot0.pauseUI, true)
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.gameEndFlag then
		return
	end

	if isActive(slot0.pauseUI) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.pauseUI, slot0._tf:Find("ui"))
		setActive(slot0.pauseUI, false)
		slot0:resumeGame()

		return
	end

	if isActive(slot0.returnUI) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.returnUI, slot0._tf:Find("ui"))
		setActive(slot0.returnUI, false)
		slot0:resumeGame()

		return
	end

	if isActive(slot0.endUI) then
		return
	end

	if slot0.gameStartFlag then
		slot0:pauseGame()
		pg.UIMgr.GetInstance():OverlayPanel(slot0.pauseUI)
		setActive(slot0.pauseUI, true)

		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	slot0:cleanManagedTween()

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

return slot0_0
