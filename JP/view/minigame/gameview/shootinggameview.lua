local slot0_0, slot1_0
slot0_0 = class("ShootingGameView", import("..BaseMiniGameView"))
slot0_0.animTime = 0.3333333333333333
slot0_0.moveModulus = 120

slot0_0.getUIName = function(slot0)
	return "ShootingGameUI"
end

slot0_0.init = function(slot0)
	local slot1
	slot0.uiMGR = pg.UIMgr.GetInstance()
	slot0.blurPanel = slot0._tf:Find("noAdaptPanel/blur_panel")
	slot0.top = slot0.blurPanel:Find("top")
	slot0.backBtn = slot0.top:Find("back")
	slot0.scoreTF = slot0.top:Find("score/Text")

	setText(slot0.scoreTF, 0)

	slot0.bestScoreTF = slot0.top:Find("score_heightest/Text")
	slot0.ticketTF = slot0.top:Find("ticket/Text")
	slot0.helpBtn = slot0.top:Find("help_btn")
	slot0.sightTF = slot0.blurPanel:Find("MoveArea/Sight")

	setActive(slot0.sightTF, false)

	slot0.corners = slot0.blurPanel:Find("Corners")
	slot0.shootAreaTF = slot0._tf:Find("noAdaptPanel/ShootArea")
	slot0.targetPanel = slot0.shootAreaTF:Find("target_panel")
	slot0.targetTpl = {}
	slot1 = slot0.shootAreaTF:Find("tpl")

	for slot5 = 1, slot1.childCount do
		slot0.targetTpl[slot5] = slot1:GetChild(slot5 - 1)
	end

	setActive(slot1, false)

	slot0.startMaskTF = slot0.shootAreaTF:Find("start_mask")
	slot0.countdownTF = slot0.startMaskTF:Find("count")
	slot0.lastTimeTF = slot0.shootAreaTF:Find("time_word")
	slot0.bottomTF = slot0._tf:Find("noAdaptPanel/bottom")
	slot0.joyStrickTF = slot0.bottomTF:Find("Stick")
	slot0.fireBtn = slot0.bottomTF:Find("fire/ActCtl")
	slot0.fireBtnDelegate = GetOrAddComponent(slot0.fireBtn, "EventTriggerListener")

	setActive(slot0.fireBtn:Find("block"), false)

	slot0.resultPanel = slot0._tf:Find("result_panel")

	setActive(slot0.resultPanel, false)
end

slot0_0.initData = function(slot0)
	slot0.tempConfig = slot0:GetMGData():getConfig("simple_config_data")
	slot0.tempConfig.waitCountdown = 3
	slot0.tempConfig.half = 56
end

slot0_0.addTimer = function(slot0, slot1, slot2, slot3)
	slot0.timerList = slot0.timerList or {}

	assert(slot0.timerList[slot1] == nil, "error Timers")
	assert(slot2 > 0, "duration must >0")

	slot0.timerList[slot1] = {
		timeMark = Time.realtimeSinceStartup + slot2,
		func = slot3
	}
end

slot0_0.updateTimers = function(slot0)
	slot1 = Time.realtimeSinceStartup

	for slot5, slot6 in pairs(slot0.timerList) do
		if slot6.timeMark < slot1 then
			slot0.timerList[slot5] = nil

			slot6.func()
		end
	end
end

slot0_0.stopTimers = function(slot0)
	slot0.isStopped = true
	slot1 = Time.realtimeSinceStartup

	for slot5, slot6 in pairs(slot0.timerList) do
		slot6.timeMark = slot6.timeMark - slot1
	end
end

slot0_0.restartTimers = function(slot0)
	slot0.isStopped = false
	slot1 = Time.realtimeSinceStartup

	for slot5, slot6 in pairs(slot0.timerList) do
		slot6.timeMark = slot6.timeMark + slot1
	end
end

slot0_0.clearTimers = function(slot0)
	slot0.timerList = {}
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		local slot0
		if slot0_1.isPlaying then
			slot0_1:stopTimers()

			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("tips_summergame_exit"),
				onYes = function ()
					slot0_1:gameFinish(true)
					slot0_1:closeView()
				end,
				onNo = function ()
					slot0_1:restartTimers()
				end
			})
		else
			slot0_1:closeView()
		end
	end)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_summer_shooting.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startMaskTF, function ()
		if not slot0_1.isPlaying then
			slot0_1:gameStart()
		end
	end)
	slot0_1:initData()
	slot0_1:updateCount()
	slot0_1:resetTime()
	slot0_1:initFireFunc()
	slot0_1:setFireLink(false)
	setActive(slot0_1.startMaskTF, true)
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.backBtn)
end

slot1_0 = function(slot0, slot1)
	return Vector2(math.clamp(slot0.x, -slot1.x, slot1.x), math.clamp(slot0.y, -slot1.y, slot1.y))
end

slot0_0.update = function(slot0)
	local slot1, slot2
	slot1 = Time.GetTimestamp()

	if not slot0.isStopped then
		if slot0.isAfterCount and slot0.sightTimeMark then
			if not slot0.moveRect then
				slot2 = tf(slot0.sightTF.parent)
				slot0.moveRect = Vector2(slot2.rect.width - slot0.sightTF.rect.width, slot2.rect.height - slot0.sightTF.rect.height) / 2
			end

			slot0.sightTF.anchoredPosition = slot1_0(slot0.sightTF.anchoredPosition + Vector2(slot0.uiMGR.hrz, slot0.uiMGR.vtc) * slot0.tempConfig.moveSpeed * (slot1 - slot0.sightTimeMark) * slot0_0.moveModulus * (slot0.isDown and 0.5 or 1), slot0.moveRect)
		end

		slot0:updateTimers()
	end

	slot0.sightTimeMark = slot1
end

slot0_0.resetTime = function(slot0)
	slot0.countdown = slot0.tempConfig.waitCountdown

	setText(slot0.countdownTF, slot0.countdown)

	slot0.lastTime = slot0.tempConfig.baseTime

	setText(slot0.lastTimeTF, slot0.lastTime)
end

slot0_0.gameStart = function(slot0_1)
	local slot1, slot2
	slot0_1.isPlaying = true
	slot1 = UpdateBeat

	slot1:Add(slot0_1.update, slot0_1)
	setActive(slot0_1.countdownTF, true)

	slot2 = slot0_1.startMaskTF

	setActive(slot2:Find("word"), false)

	slot1 = function(slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:addTimer("start countdown", 1, function ()
			slot0_1.countdown = slot0_1.countdown - 1

			setText(slot0_1.countdownTF, slot0_1.countdown)

			if slot0_1.countdown > 0 then
				slot0_2(slot0_2)
			else
				slot0_1:afterCountDown()
			end
		end)
	end

	slot1(slot1)
end

slot0_0.afterCountDown = function(slot0_1)
	local slot1
	slot0_1.isAfterCount = true
	slot1 = slot0_1.uiMGR

	slot1:AttachStickOb(slot0_1.joyStrickTF)
	setActive(slot0_1.sightTF, true)
	setAnchoredPosition(slot0_1.sightTF, Vector2.zero)
	slot0_1:setFireLink(true)
	setActive(slot0_1.startMaskTF, false)

	slot0_1.score = 0

	slot0_1:flushTarget(true)

	slot1 = function(slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:addTimer("gamefinish", 1, function ()
			slot0_1.lastTime = slot0_1.lastTime - 1

			setText(slot0_1.lastTimeTF, slot0_1.lastTime)

			if slot0_1.lastTime > 0 then
				slot0_2(slot0_2)
			else
				slot0_1:gameFinish()
			end
		end)
	end

	slot1(slot1)
end

slot0_0.gameFinish = function(slot0_1, slot1)
	if slot0_1.isAfterCount then
		slot0_1:setFireLink(false)
		slot0_1.uiMGR:ClearStick()

		slot0_1.isAfterCount = false
	end

	slot0_1:clearTimers()
	UpdateBeat:Remove(slot0_1.update, slot0_1)
	setActive(slot0_1.sightTF, false)
	setActive(slot0_1.countdownTF, false)
	slot0_1:resetTime()

	slot0_1.isPlaying = false

	if not slot1 then
		for slot5 = 1, 3 do
			for slot9 = 1, 6 do
				if slot0_1.cell[slot5][slot9] then
					slot0_1.targetPanel:Find("line_" .. slot5):GetChild(slot9 - 1):GetChild(0):GetComponent(typeof(Animator)):Play("targetDown")
				end
			end
		end

		Timer.New(function ()
			setActive(slot0_1.startMaskTF, true)
			setActive(slot0_1.startMaskTF:Find("word"), true)
		end, slot0_0.animTime):Start()
		slot0_1:resultFinish()
	end
end

slot0_0.resultFinish = function(slot0)
	local slot1, slot2
	slot1 = slot0.tempConfig.score_level
	slot2 = nil

	for slot6 = 1, #slot1 do
		if slot1[#slot1 - slot6 + 1] <= slot0.score then
			slot2 = slot6

			break
		end
	end

	slot0.awardLevel = slot2

	if slot0:GetMGHubData().count > 0 then
		slot0:SendSuccess(slot2)
	else
		slot0:showResultPanel({})
	end
end

slot0_0.showResultPanel = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	slot3 = function()
		setActive(slot0_1.resultPanel, false)

		if slot2_1 then
			slot2_1()
		else
			slot0_1:updateCount()
		end
	end

	onButton(slot0_1, slot0_1.resultPanel:Find("bg"), slot3)
	onButton(slot0_1, slot0_1.resultPanel:Find("main/btn_confirm"), slot3)

	slot4 = slot0_1.resultPanel:Find("main")

	if slot0_1.bestScore < slot0_1.score then
		slot0_1:StoreDataToServer({
			slot0_1.score
		})
		GetImageSpriteFromAtlasAsync("ui/minigameui/shootinggameui_atlas", "new_recode", slot4:Find("success"), true)
	else
		GetImageSpriteFromAtlasAsync("ui/minigameui/shootinggameui_atlas", "success", slot4:Find("success"), true)
	end

	GetImageSpriteFromAtlasAsync("ui/minigameui/shootinggameui_atlas", "level_" .. #slot0_1.tempConfig.score_level - slot0_1.awardLevel + 1, slot4:Find("success/level"), true)
	setText(slot4:Find("right/score/number"), slot0_1.score)
	setActive(slot4:Find("right/awards/list"), #slot1_1 > 0)
	setActive(slot4:Find("right/awards/nothing"), #slot1_1 == 0)

	slot0_1.itemList = slot0_1.itemList or UIItemList.New(slot4:Find("right/awards/list"), slot4:Find("right/awards/list/item"))

	slot0_1.itemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2, slot1_1[slot1 + 1])
			setText(slot2:Find("number"), "x" .. slot1_1[slot1 + 1].count)
		end
	end)
	slot0_1.itemList:align(#slot1_1)
	setActive(slot0_1.resultPanel, true)
end

slot0_0.updateAfterFinish = function(slot0)
	pg.m02:sendNotification(GAME.MODIFY_MINI_GAME_DATA, {
		id = MiniGameDataCreator.ShrineGameID,
		map = {
			count = (getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.ShrineGameID):GetRuntimeData("count") or 0) + 1
		}
	})
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	local slot2
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot2 = slot0:GetMGHubData()

		if slot2.ultimate == 0 and slot2:getConfig("reward_need") <= slot2.usedtime then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = slot2.id,
				cmd = MiniGameOPCommand.CMD_ULTIMATE,
				args1 = {}
			})
		end
	elseif slot1.cmd == MiniGameOPCommand.CMD_ULTIMATE then
		pg.NewStoryMgr.GetInstance():Play("TIANHOUYUYI2")
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	slot0:updateCount()
end

slot0_0.updateCount = function(slot0)
	setText(slot0.ticketTF, slot0:GetMGHubData().count)

	slot0.bestScore = checkExist(slot0:GetMGData():GetRuntimeData("elements"), {
		1
	}) or 0

	setText(slot0.bestScoreTF, slot0.bestScore)
end

slot0_0.initFireFunc = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1
	slot1 = pg.TipsMgr.GetInstance()
	slot2 = pg.TimeMgr.GetInstance()
	slot3_1 = slot0_1.sightTF
	slot3_1 = slot3_1:Find("sight_base")
	slot4_1 = slot0_1.sightTF
	slot4_1 = slot4_1:Find("sight_ready")

	setImageAlpha(slot3_1, 1)
	setImageAlpha(slot4_1, 0)

	slot5_1 = function()
		local slot0
		setActive(slot0_1.corners, true)

		slot0 = LeanTween.scale(slot3_1, Vector3(1.95, 1.95, 1), 0.1)

		slot0:setOnComplete(System.Action(function ()
			LeanTween.alpha(slot3_1, 0, 0.1)
			LeanTween.alpha(slot4_1, 1, 0.1)
		end))
	end

	slot6_1 = function()
		local slot0
		setActive(slot0_1.corners, false)
		LeanTween.alpha(slot3_1, 1, 0.1)

		slot0 = LeanTween.alpha(slot4_1, 0, 0.1)

		slot0:setOnComplete(System.Action(function ()
			LeanTween.scale(slot3_1, Vector3.one, 0.1)
		end))
	end

	slot0_1._downFunc = function()
		slot5_1()
	end

	slot0_1._upFunc = function()
		local slot0, slot1, slot2, slot3, slot4, slot5
		LeanTween.scale(slot4_1, Vector3(2, 2, 2), 0.03):setOnComplete(System.Action(function ()
			LeanTween.scale(slot4_1, Vector3.one, 0.07):setOnComplete(System.Action(function ()
				slot6_1()
			end))
		end))

		slot0, slot1, slot2 = slot0_1:checkHit()

		if slot0 then
			slot3 = slot0_1.cell[slot1][slot2]
			slot0_1.cell[slot1][slot2] = nil
			slot0_1.score = slot0_1.score + slot0_1.tempConfig.targetScore[slot3]
			slot0_1.targetCount[slot3] = slot0_1.targetCount[slot3] - 1
			slot0_1.lastTime = slot0_1.lastTime + slot0_1.tempConfig.bonusTime

			setText(slot0_1.lastTimeTF, slot0_1.lastTime)

			slot4 = slot0_1.targetPanel
			slot4 = slot4:Find("line_" .. slot1)
			slot4 = slot4:GetChild(slot2 - 1)
			slot4 = slot4:GetChild(0)
			slot4 = slot4:GetComponent(typeof(Animator))

			slot4:Play("targetDown")

			slot5 = slot0_1

			slot5:addTimer("flush call", 0.2 + slot0_0.animTime, function ()
				slot0_1:flushTarget()
			end)

			if not _.any(slot0_1.targetCount, function (slot0)
				return slot0 > 0
			end) then
				slot0_1:gameFinish()
			end
		end

		slot3 = slot0_1

		slot3:setFireLink(false)

		slot3 = slot0_1

		slot3:addTimer("fire cd", slot0_1.tempConfig.fireCD, function ()
			slot0_1:setFireLink(true)
		end)
	end

	slot0_1._cancelFunc = function()
		slot6_1()
	end

	slot0_1._emptyFunc = nil
end

slot0_0.setFireLink = function(slot0_1, slot1)
	local slot2
	if slot1 then
		setButtonEnabled(slot0_1.fireBtn, true)

		if slot0_1._downFunc ~= nil then
			slot2 = slot0_1.fireBtnDelegate

			slot2:AddPointDownFunc(function ()
				slot0_1.isDown = true

				if slot0_1._main_cannon_sound then
					slot0_1._main_cannon_sound:Stop(true)
				end

				slot0_1._main_cannon_sound = pg.CriMgr.GetInstance():PlaySE_V3("battle-cannon-main-prepared")

				slot0_1._downFunc()
			end)
		end

		if slot0_1._upFunc ~= nil then
			slot2 = slot0_1.fireBtnDelegate

			slot2:AddPointUpFunc(function ()
				if slot0_1.isDown then
					if slot0_1._main_cannon_sound then
						slot0_1._main_cannon_sound:Stop(true)
					end

					pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/battle/boom2")

					slot0_1.isDown = false

					slot0_1._upFunc()
				end
			end)
		end

		if slot0_1._cancelFunc ~= nil then
			slot2 = slot0_1.fireBtnDelegate

			slot2:AddPointExitFunc(function ()
				if slot0_1.isDown then
					if slot0_1._main_cannon_sound then
						slot0_1._main_cannon_sound:Stop(true)
					end

					slot0_1.isDown = false

					slot0_1._cancelFunc()
				end
			end)
		end
	else
		if slot0_1.isDown then
			slot0_1.isDown = false

			slot0_1._cancelFunc()
		end

		setButtonEnabled(slot0_1.fireBtn, false)
		slot0_1.fireBtnDelegate:RemovePointDownFunc()
		slot0_1.fireBtnDelegate:RemovePointUpFunc()
		slot0_1.fireBtnDelegate:RemovePointExitFunc()
	end
end

slot0_0.flushTarget = function(slot0, slot1)
	local slot2, slot12, slot13
	if slot1 then
		slot0.targetCount = {
			2,
			4,
			6
		}
	end

	for slot5 = 1, 3 do
		for slot9 = 1, 6 do
			removeAllChildren(slot0.targetPanel:Find("line_" .. slot5):GetChild(slot9 - 1))
		end
	end

	slot2 = {
		0,
		0,
		0
	}
	slot0.cell = {
		{},
		{},
		{}
	}

	for slot6, slot7 in ipairs(slot0.targetCount) do
		for slot11 = 1, slot7 do
			slot12 = math.random(3)
			slot13 = math.random(6)

			while slot0.cell[slot12][slot13] or slot1 and slot2[slot12] >= 4 do
				slot13 = math.random(6)
				slot12 = math.random(3)
			end

			slot2[slot12] = slot2[slot12] + 1
			slot0.cell[slot12][slot13] = slot6

			cloneTplTo(slot0.targetTpl[slot6], slot0.targetPanel:Find("line_" .. slot12):GetChild(slot13 - 1))
		end
	end

	setText(slot0.scoreTF, slot0.score)
end

slot0_0.checkHit = function(slot0)
	for slot4 = 1, 3 do
		for slot8 = 1, 6 do
			if slot0.cell[slot4][slot8] then
				slot9 = slot0.targetPanel:Find("line_" .. slot4):GetChild(slot8 - 1):GetChild(0):Find("icon/face")
				slot10 = slot0.sightTF:InverseTransformPoint(slot9:TransformPoint(slot9.position))

				if slot10.x * slot10.x + slot10.y * slot10.y < slot0.tempConfig.half * slot0.tempConfig.half then
					return true, slot4, slot8
				end
			end
		end
	end
end

slot0_0.willExit = function(slot0)
end

return slot0_0
