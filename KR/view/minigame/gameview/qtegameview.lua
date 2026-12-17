local slot0_0
slot0_0 = class("QTEGameView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "QTEGameUI"
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.STATE_BEGIN = 1
	slot0_1.STATE_COUNT = 2
	slot0_1.STATE_CLICK = 3
	slot0_1.STATE_SHOW = 4
	slot0_1.STATE_END = 5
	slot0_1.gameState = -1
	slot0_1.typeNum = 3
	slot0_1.idNum = 3
	slot0_1.limitNum = 5
	slot0_1.TYPE_A = 1
	slot0_1.TYPE_B = 2
	slot0_1.TYPE_C = 3
	slot0_1.ITEM_ID_1 = 1
	slot0_1.ITEM_ID_2 = 2
	slot0_1.ITEM_ID_3 = 3
	slot0_1.startUI = slot0_1._tf:Find("start_ui")
	slot0_1.startBtn = slot0_1.startUI:Find("start_btn")
	slot0_1.ruleBtn = slot0_1.startUI:Find("rule_btn")
	slot0_1.qBtn = slot0_1.startUI:Find("q_btn")
	slot0_1.countUI = slot0_1._tf:Find("count_ui")
	slot0_1.countNumTxt = slot0_1.countUI:Find("num")
	slot0_1.endUI = slot0_1._tf:Find("end_ui")
	slot0_1.endExitBtn = slot0_1.endUI:Find("exit_btn")
	slot0_1.endBestTxt = slot0_1.endUI:Find("rope/paper/best_txt")
	slot0_1.endScoreTxt = slot0_1.endUI:Find("rope/paper/score_txt")
	slot0_1.endComboTxt = slot0_1.endUI:Find("rope/paper/combo_txt")
	slot0_1.endMissTxt = slot0_1.endUI:Find("rope/paper/miss_txt")
	slot0_1.endHitTxt = slot0_1.endUI:Find("rope/paper/hit_txt")
	slot0_1.endUIEvent = slot0_1.endUI:Find("rope"):GetComponent("DftAniEvent")
	slot0_1.content = slot0_1._tf:Find("content")
	slot0_1.res = slot0_1._tf:Find("res")
	slot0_1.gameBg = slot0_1.content:Find("game_bg")
	slot0_1.xgmPos = slot0_1.content:Find("xiongguimao_pos")
	slot0_1.guinuPos = slot0_1.content:Find("guinu_pos")
	slot0_1.bucketA = slot0_1._tf:Find("content/bucket_A")
	slot0_1.bucketASpine = slot0_1.bucketA:GetComponent("SpineAnimUI")
	slot0_1.bucketAGraphic = slot0_1.bucketA:GetComponent("SkeletonGraphic")
	slot0_1.bucketB = slot0_1._tf:Find("content/bucket_B")
	slot0_1.bucketBSpine = slot0_1.bucketB:GetComponent("SpineAnimUI")
	slot0_1.bucketBGraphic = slot0_1.bucketB:GetComponent("SkeletonGraphic")
	slot0_1.bucketC = slot0_1._tf:Find("content/bucket_C")
	slot0_1.msHand = slot0_1.bucketC:Find("ani")
	slot0_1.msHandAnimator = slot0_1.msHand:GetComponent("Animator")
	slot0_1.msHandSlot = slot0_1.msHand:Find("slot")
	slot0_1.msHandEvent = slot0_1.msHand:GetComponent("DftAniEvent")
	slot0_1.msBlockList = {}

	slot0_1.msHandEvent:SetEndEvent(function ()
		slot0_1:msClearHold()
		setActive(slot0_1.msHand, false)
	end)

	slot0_1.xgmAnimLength = {
		idle = 1,
		attack = 1
	}
	slot0_1.xgmAnimTargetLength = {
		idle = 1,
		attack = 0.5
	}
	slot0_1.guinuAnimLength = {
		action = 1.333,
		normal = 4.667
	}
	slot0_1.guinuAnimTargetLength = {
		action = 0.5,
		normal = 4.667
	}
	slot0_1.bucketAAnimLength = {
		idle = 0.167,
		attack = 0.8
	}
	slot0_1.bucketAAnimTargetLength = {
		idle = 1,
		attack = 0.6
	}
	slot0_1.bucketBAnimLength = {
		idle = 0.167,
		attack = 0.8
	}
	slot0_1.bucketBAnimTargetLength = {
		idle = 1,
		attack = 0.6
	}
	slot0_1.cut1 = slot0_1.bucketB:Find("cut_1")
	slot0_1.cut2 = slot0_1.bucketB:Find("cut_2")
	slot0_1.cut3 = slot0_1.bucketB:Find("cut_3")
	slot0_1.cut1Animator = slot0_1.cut1:GetComponent("Animator")
	slot0_1.cut2Animator = slot0_1.cut2:GetComponent("Animator")
	slot0_1.cut3Animator = slot0_1.cut3:GetComponent("Animator")
	slot0_1.cut1Event = slot0_1.cut1:GetComponent("DftAniEvent")
	slot0_1.cut2Event = slot0_1.cut2:GetComponent("DftAniEvent")
	slot0_1.cut3Event = slot0_1.cut3:GetComponent("DftAniEvent")

	slot0_1.cut1Event:SetEndEvent(function ()
		setActive(slot0_1.cut1, false)
	end)
	slot0_1.cut2Event:SetEndEvent(function ()
		setActive(slot0_1.cut2, false)
	end)
	slot0_1.cut3Event:SetEndEvent(function ()
		setActive(slot0_1.cut3, false)
	end)

	slot0_1.keyUI = slot0_1.content:Find("key_ui")
	slot0_1.keyBar = slot0_1.keyUI:Find("key_bar")
	slot0_1.aBtn = slot0_1.keyUI:Find("A_btn")
	slot0_1.bBtn = slot0_1.keyUI:Find("B_btn")
	slot0_1.cBtn = slot0_1.keyUI:Find("C_btn")
	slot0_1.comboAni = slot0_1.content:Find("combo_bar/center"):GetComponent("Animator")
	slot0_1.comboTxt = slot0_1.content:Find("combo_bar/center/combo_txt")
	slot0_1.comboAni.enabled = false
	slot0_1.scoreTxt = slot0_1.content:Find("score_bar/txt")
	slot0_1.remainTxt = slot0_1.content:Find("remain_time_bar/txt")
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1.keyBar, {
		pbList = {
			slot0_1.keyBar
		}
	})

	slot0_1.roundTxt = slot0_1.keyUI:Find("round_time_bar/txt")
	slot0_1.firePos = slot0_1._tf:Find("content/pos/fire_pos").anchoredPosition
	slot0_1.hitPos = slot0_1._tf:Find("content/pos/hit_pos").anchoredPosition
	slot0_1.aPos = slot0_1._tf:Find("content/pos/a_pos").anchoredPosition
	slot0_1.bPos = slot0_1._tf:Find("content/pos/b_pos").anchoredPosition
	slot0_1.cPos = slot0_1._tf:Find("content/pos/c_pos").anchoredPosition
	slot0_1.missPos = slot0_1._tf:Find("content/pos/miss_pos").anchoredPosition
	slot0_1.backBtn = slot0_1.content:Find("back_btn")

	slot0_1._loader:GetImageSprite("ui/minigameui/qtegameuiasync_atlas", "background", slot0_1.gameBg, false)
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot0_1:initGame()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:setGameState(slot0_1.STATE_BEGIN)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.qBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ruleBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.qte_game_help.tip
		})
	end)
	onButton(slot0_1, slot0_1.startBtn, function ()
		setButtonEnabled(slot0_1.startBtn, false)
		parallelAsync({
			function (slot0)
				slot0_1:loadXGM(slot0)
			end,
			function (slot0)
				slot0_1:loadGuinu(slot0)
			end
		}, function ()
			slot0_1:setGameState(slot0_1.STATE_COUNT)
		end)
	end, SFX_PANEL)

	if QTEGAME_DEBUG then
		onButton(slot0_1, slot0_1.xgm, function ()
			slot0_1:setGameState(slot0_1.STATE_SHOW)
		end)
	end

	onButton(slot0_1, slot0_1.endExitBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	slot0_1.endUIEvent:SetEndEvent(function ()
		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:SendSuccess(0)
		end

		setActive(slot0_1.endExitBtn, true)
	end)

	slot1_1 = function(slot0)
		if slot0_1.gameState == slot0_1.STATE_CLICK and slot0_1.curShowBlock then
			slot0_1.curShowBlock:select(slot0)

			slot0_1.curShowBlock = slot0_1.curShowBlock.nextBlock

			if slot0_1.curShowBlock == nil then
				slot0_1:managedTween(LeanTween.delayedCall, function ()
					slot0_1:setGameState(slot0_1.STATE_SHOW)
				end, 0.2, nil)
			end
		end
	end

	onButton(slot0_1, slot0_1.aBtn, function ()
		slot1_1(slot0_1.TYPE_A)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bBtn, function ()
		slot1_1(slot0_1.TYPE_B)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cBtn, function ()
		slot1_1(slot0_1.TYPE_C)
	end, SFX_PANEL)
	slot0_1:setGameState(slot0_1.STATE_BEGIN)
	slot0_1:checkHelp()
end

slot0_0.initGame = function(slot0_1)
	local slot1
	slot0_1.curShowBlock = nil
	slot0_1.randomBlockList = nil
	slot1 = slot0_1:GetMGData()
	slot0_1.scorePerHit = slot1:GetSimpleValue("scorePerHit")
	slot1 = slot0_1:GetMGData()
	slot0_1.comboRange = slot1:GetSimpleValue("comboRange")
	slot1 = slot0_1:GetMGData()
	slot0_1.comboAddScore = slot1:GetSimpleValue("comboAddScore")
	slot1 = slot0_1:GetMGData()
	slot0_1.targetCombo = slot1:GetSimpleValue("targetCombo")
	slot1 = slot0_1:GetMGData()
	slot0_1.targetComboScore = slot1:GetSimpleValue("targetComboScore")
	slot0_1.usingBlockList = {}
	slot0_1.blockUniId = 0

	slot0_1:resetGame()

	slot1 = slot0_1.bucketASpine

	slot1:SetActionCallBack(function (slot0)
		if slot0 == "FINISH" then
			slot0_1:setBucketAAction("idle")
		end
	end)

	slot1 = slot0_1.bucketBSpine

	slot1:SetActionCallBack(function (slot0)
		if slot0 == "FINISH" then
			slot0_1:setBucketBAction("idle")
		end
	end)
end

slot0_0.resetGame = function(slot0)
	slot0:setXgmAction("idle")
	slot0:setGuinuAction("normal")
	slot0:setBucketAAction("idle")
	slot0:setBucketBAction("idle")
	setActive(slot0.msHand, false)

	slot0.score = 0
	slot0.bestComboNum = 0
	slot0.comboNum = 0
	slot0.missNum = 0
	slot0.hitNum = 0
	slot0.remainTime = slot0:GetMGData():GetSimpleValue("gameTime")
	slot0.roundTime = slot0:GetMGData():GetSimpleValue("roundTime")

	setText(slot0.comboTxt, 0)
	setText(slot0.scoreTxt, 0)
	setText(slot0.remainTxt, slot0.remainTime .. "S")
	setText(slot0.roundTxt, slot0.roundTime)
	slot0:clearTimer()
	slot0:hideRandomList()
	slot0:clearUsingBlock()
	slot0:cleanManagedTween()
end

slot0_0.setGameState = function(slot0_1, slot1)
	local slot2, slot3, slot4
	if slot1 == slot0_1.gameState then
		return
	end

	slot0_1.gameState = slot1

	slot2 = function(slot0)
		for slot5, slot6 in pairs({
			slot0_1.startUI,
			slot0_1.content,
			slot0_1.endUI,
			slot0_1.countUI,
			slot0_1.keyUI,
			slot0_1.keyBar
		}) do
			setActive(slot6, table.indexof(slot0, slot6) and true)
		end

		if isActive(slot0_1.endUI) then
			pg.UIMgr.GetInstance():BlurPanel(slot0_1.endUI)
		else
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.endUI, slot0_1._tf)
		end
	end

	if slot0_1.gameState == slot0_1.STATE_BEGIN then
		setButtonEnabled(slot0_1.startBtn, true)
		slot2({
			slot0_1.startUI
		})
		slot0_1:resetGame()
	else
		if slot0_1.gameState == slot0_1.STATE_COUNT then
			local slot3_1
			slot2({
				slot0_1.countUI,
				slot0_1.content
			})

			slot3_1 = Time.realtimeSinceStartup
			slot4 = slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_1:startGameTimer()
				slot0_1:setGameState(slot0_1.STATE_CLICK)
			end, 3, nil)

			slot4:setOnUpdate(System.Action_float(function (slot0)
				setText(slot0_1.countNumTxt, math.ceil(3 - (Time.realtimeSinceStartup - slot3_1)))
			end))

			return
		end

		if slot0_1.gameState == slot0_1.STATE_CLICK then
			slot2({
				slot0_1.content,
				slot0_1.keyUI,
				slot0_1.keyBar
			})

			slot0_1.randomBlockList, slot0_1.curShowBlock, slot0_1.firstShowBlock = slot0_1:getRandomList()

			slot0_1:startRoundTimer()
		elseif slot0_1.gameState == slot0_1.STATE_SHOW then
			slot2({
				slot0_1.content
			})
			slot0_1:hideRandomList()
			slot0_1:playArchiveAnim(slot0_1.randomBlockList, slot0_1:getUserResult())
		elseif slot0_1.gameState == slot0_1.STATE_END then
			slot2({
				slot0_1.content,
				slot0_1.endUI
			})
			setActive(slot0_1.endExitBtn, false)

			slot3 = 0
			slot4 = slot0_1:GetMGData():GetRuntimeData("elements")

			if slot4 and #slot4 > 0 then
				slot3 = slot4[1]
			end

			if slot3 < slot0_1.score then
				slot0_1:StoreDataToServer({
					slot0_1.score
				})
			end

			setText(slot0_1.endBestTxt, slot3)
			setText(slot0_1.endScoreTxt, slot0_1.score)
			setText(slot0_1.endComboTxt, slot0_1.bestComboNum)
			setText(slot0_1.endMissTxt, slot0_1.missNum)
			setText(slot0_1.endHitTxt, slot0_1.hitNum)
			slot0_1:clearTimer()
		end
	end
end

slot0_0.fireBlocks = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot1_1 = slot0_1.opIndex
	slot2_1 = slot0_1.arBlockList[slot1_1].type
	slot3_1 = slot0_1.arBlockList[slot1_1].id
	slot4_1 = slot0_1.opList[slot1_1]
	slot5_1 = slot0_1:getBlock(slot2_1, slot3_1)
	slot6_1 = slot5_1.tf

	slot0_1:addUsingBlock(slot5_1)

	slot7_1 = nil

	if slot4_1 then
		if slot2_1 == slot0_1.TYPE_A then
			slot7_1 = slot0_1.aPos
		elseif slot2_1 == slot0_1.TYPE_B then
			slot7_1 = slot0_1.bPos
		elseif slot2_1 == slot0_1.TYPE_C then
			slot7_1 = slot0_1.cPos
		end
	else
		slot7_1 = slot0_1.missPos
	end

	slot6_1.anchoredPosition = slot0_1.firePos

	slot0_1:hitFly(slot6_1, 0.5, slot0_1.hitPos, function ()
		local slot0, slot1, slot2
		slot6_1.anchoredPosition = slot0_1.hitPos

		if slot4_1 then
			slot0 = 0.4
			slot1 = slot0_1.parabolaMove

			if slot2_1 == slot0_1.TYPE_A then
				slot0 = 0.3
				slot1 = slot0_1.parabolaMove_center

				slot0_1:setBucketAAction("attack")
			elseif slot2_1 == slot0_1.TYPE_B then
				slot2 = slot0_1

				slot2:managedTween(LeanTween.delayedCall, function ()
					slot0_1:setBucketBAction("attack")
				end, 0.2, nil)
			elseif slot2_1 == slot0_1.TYPE_C then
				slot0 = 0.3
				slot1 = slot0_1.parabolaMove_center

				setActive(slot0_1.msHand, true)
				slot0_1.msHandAnimator:Play("mingshi_hand", -1, 0)
			end

			slot1(slot0_1, slot6_1, slot0, slot7_1, function ()
				if slot2_1 == slot0_1.TYPE_A then
					slot0_1:removeUsingBlock(slot5_1)
					slot0_1:showBucketAEffect()
					pg.CriMgr.GetInstance():PlaySE_V3("ui-minigame_hitcake")
				elseif slot2_1 == slot0_1.TYPE_B then
					setActive(slot0_1["cut" .. slot3_1], true)
					slot0_1["cut" .. slot3_1 .. "Animator"]:Play("cut_fruit", -1, 0)
					slot0_1:removeUsingBlock(slot5_1)
					pg.CriMgr.GetInstance():PlaySE_V3("ui-minigame_sword")
				elseif slot2_1 == slot0_1.TYPE_C then
					slot0_1:msClearHold()
					slot0_1:msHoldBlock(slot5_1)
				end

				slot0_1:checkEnd(slot1_1)
			end)
		else
			slot0 = slot0_1

			slot0:hitFly(slot6_1, 0.6, slot7_1, function ()
				slot0_1:removeUsingBlock(slot5_1)
				slot0_1:checkEnd(slot1_1)
			end)
		end

		pg.CriMgr.GetInstance():PlaySE_V3("ui-minigame_hitwood")
		slot0_1:countScore(slot4_1)
	end)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:setGuinuAction("action")
	end, 0.2, nil)
end

slot0_0.getRandomList = function(slot0)
	local slot2, slot11
	if not slot0.allList then
		slot0.allList = {}

		for slot4 = 1, slot0.typeNum do
			for slot8 = 1, slot0.idNum do
				slot0.allList[#slot0.allList + 1] = {
					type = slot4,
					id = slot8
				}
			end
		end
	end

	slot1 = Clone(slot0.allList)
	slot2 = {}

	for slot6 = 1, slot0.limitNum do
		slot2[#slot2 + 1] = table.remove(slot1, math.random(1, #slot1))
	end

	slot3, slot4, slot5 = nil

	for slot9, slot10 in ipairs(slot2) do
		slot11 = slot0:getShowBlock(slot10.type, slot10.id)

		if slot3 then
			slot3.nextBlock = slot11
		end

		if slot0.limitNum <= slot9 then
			slot11.nextBlock = nil
		end

		if slot9 == 1 then
			slot4 = slot11
			slot5 = slot11
		end

		slot11:showOrHide(true)

		slot3 = slot11
	end

	return slot2, slot4, slot5
end

slot0_0.hideRandomList = function(slot0)
	local slot1
	slot1 = slot0.firstShowBlock

	while slot1 do
		slot1:showOrHide(false)

		slot1 = slot1.nextBlock
	end
end

slot0_0.countScore = function(slot0, slot1)
	if slot1 then
		slot2 = nil

		for slot6, slot7 in ipairs(slot0.comboRange) do
			if slot0.comboNum < slot7 then
				slot2 = slot6 - 1

				break
			elseif slot6 == #slot0.comboRange then
				slot2 = #slot0.comboRange
			end
		end

		slot0.comboNum = slot0.comboNum + 1
		slot0.score = slot0.score + slot0.scorePerHit + (slot0.comboAddScore[slot2] or 0) + (slot0.targetComboScore[table.indexof(slot0.targetCombo, slot0.comboNum)] or 0)
		slot0.hitNum = slot0.hitNum + 1
		slot0.comboAni.enabled = true

		slot0.comboAni:Play("combo_shake", -1, 0)
	else
		slot0.comboNum = 0
		slot0.missNum = slot0.missNum + 1
	end

	if slot0.bestComboNum < slot0.comboNum then
		slot0.bestComboNum = slot0.comboNum
	end

	setText(slot0.comboTxt, slot0.comboNum < 0 and 0 or slot0.comboNum)
	setText(slot0.scoreTxt, slot0.score)
end

slot0_0.getUserResult = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0.firstShowBlock

	while slot2 do
		slot1[#slot1 + 1] = slot2:isRight()
		slot2 = slot2.nextBlock
	end

	return slot1
end

slot0_0.playArchiveAnim = function(slot0, slot1, slot2)
	slot0.arBlockList = slot1
	slot0.opList = slot2
	slot0.opIndex = 1

	slot0:setXgmAction("attack")
end

slot0_0.checkPlayFinished = function(slot0)
	if slot0.opIndex >= #slot0.opList and slot0.remainTime > 0 then
		slot0:setGameState(slot0.STATE_CLICK)
	end
end

slot0_0.checkEnd = function(slot0, slot1)
	if slot1 >= #slot0.opList and slot0.remainTime <= 0 then
		slot0:setGameState(slot0.STATE_END)
	end
end

slot0_0.parabolaMove = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:managedTween(LeanTween.rotate, nil, slot1, 135, slot2)
	slot0:managedTween(LeanTween.moveX, nil, slot1, slot3.x, slot2):setEase(LeanTweenType.linear)
	slot0:managedTween(LeanTween.moveY, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot1, slot3.y, slot2):setEase(LeanTweenType.easeInQuad)
end

slot0_0.parabolaMove_center = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:managedTween(LeanTween.rotate, nil, slot1, 135, slot2)
	slot0:managedTween(LeanTween.moveX, nil, slot1, slot3.x, slot2):setEase(LeanTweenType.easeOutQuad)
	slot0:managedTween(LeanTween.moveY, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot1, slot3.y, slot2):setEase(LeanTweenType.linear)
end

slot0_0.hitFly = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:managedTween(LeanTween.rotate, nil, slot1, 135, slot2)
	slot0:managedTween(LeanTween.moveX, nil, slot1, slot3.x, slot2):setEase(LeanTweenType.linear)
	slot0:managedTween(LeanTween.moveY, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot1, slot3.y, slot2):setEase(LeanTweenType.easeOutQuad)
end

slot0_0.loadXGM = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.xgm then
		slot1_1()
	else
		slot2 = slot0_1._loader

		slot2:GetPrefab("ui/minigameui/qtegameuiasync_atlas", "xiongguimao", true, function (slot0)
			slot0_1.xgm = tf(slot0)
			slot0_1.xgmSpine = slot0_1.xgm:GetComponent("SpineAnimUI")
			slot0_1.xgmSklGraphic = slot0_1.xgm:GetComponent("SkeletonGraphic")

			setParent(slot0_1.xgm, slot0_1.xgmPos, false)
			slot0_1:initXGM()
			slot1_1()
		end)
	end
end

slot0_0.initXGM = function(slot0_1)
	local slot1
	slot1 = slot0_1.xgmSpine

	slot1:SetActionCallBack(function (slot0)
		if slot0 == "FIRE" then
			slot0_1:fireBlocks()
		elseif slot0 == "FINISH" then
			if slot0_1.opIndex < #slot0_1.opList then
				slot0_1.opIndex = slot0_1.opIndex + 1

				slot0_1:setXgmAction("attack")
			else
				slot0_1:setXgmAction("idle")
				slot0_1:checkPlayFinished()
			end
		end
	end)
end

slot0_0.loadGuinu = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.guinuChar then
		slot1_1()
	else
		slot2 = slot0_1._loader

		slot2:GetSpine("guinu_2", function (slot0)
			slot0_1.guinuChar = slot0
			slot0_1.guinuSklGraphic = slot0:GetSkeletonGraphic()

			slot0_1.guinuChar:SetParent(slot0_1.guinuPos)
			slot0_1:initGuinu()
			slot1_1()
		end)
	end
end

slot0_0.initGuinu = function(slot0_1)
	local slot1
	slot1 = slot0_1.guinuChar

	slot1:SetLocalScale(Vector3.one)
	slot0_1:setGuinuAction("normal")

	slot1 = slot0_1.guinuChar

	slot1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1:setGuinuAction("normal")
		end
	end)
end

slot0_0.setXgmAction = function(slot0, slot1)
	if not slot0.xgm then
		return
	end

	slot0.xgmSklGraphic.skeletonAnimation.timeScale = slot0.xgmAnimLength[slot1] / slot0.xgmAnimTargetLength[slot1]

	slot0.xgmSpine:SetAction(slot1, 0)
end

slot0_0.setGuinuAction = function(slot0, slot1)
	if not slot0.guinuChar then
		return
	end

	slot0.guinuSklGraphic.skeletonAnimation.timeScale = slot0.guinuAnimLength[slot1] / slot0.guinuAnimTargetLength[slot1]

	slot0.guinuChar:SetAction(slot1, 0)
end

slot0_0.setBucketAAction = function(slot0, slot1)
	slot0.bucketAGraphic.skeletonAnimation.timeScale = slot0.bucketAAnimLength[slot1] / slot0.bucketAAnimTargetLength[slot1]

	slot0.bucketASpine:SetAction(slot1, 0)
end

slot0_0.setBucketBAction = function(slot0, slot1)
	slot0.bucketBGraphic.skeletonAnimation.timeScale = slot0.bucketBAnimLength[slot1] / slot0.bucketBAnimTargetLength[slot1]

	slot0.bucketBSpine:SetAction(slot1, 0)
end

slot0_0.showBucketAEffect = function(slot0_1)
	local slot2, slot1_1
	slot0_1.aEffectList = slot0_1.aEffectList or {}
	slot0_1.aEffectUsingList = slot0_1.aEffectUsingList or {}

	slot1_1 = function()
		local slot0_2
		slot0_2 = table.remove(slot0_1.aEffectList, #slot0_1.aEffectList)
		slot0_1.aEffectUsingList[#slot0_1.aEffectUsingList + 1] = slot0_2

		setParent(slot0_2, slot0_1.bucketA, false)

		slot0_2.localScale = Vector3.one

		setActive(slot0_2, true)
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_1:recycleBucketAEffect(slot0_2)
		end, 2, nil)
	end

	if #slot0_1.aEffectList == 0 then
		slot2 = slot0_1._loader

		slot2:GetPrefab("effect/xinnianyouxi_baozha", "", true, function (slot0)
			slot0_1.aEffectList[#slot0_1.aEffectList + 1] = tf(slot0)

			slot1_1()
		end)
	else
		slot1_1()
	end
end

slot0_0.recycleBucketAEffect = function(slot0, slot1)
	for slot5 = #slot0.aEffectUsingList, 1, -1 do
		if slot0.aEffectUsingList[slot5] == slot1 then
			setActive(slot1, false)

			slot0.aEffectList[#slot0.aEffectList + 1] = table.remove(slot0.aEffectUsingList, slot5)
		end
	end
end

slot0_0.getBlock = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1 .. "-" .. slot2

	if not slot0.blockPool then
		slot0.blockPool = {}
		slot0.blockSource = {}

		for slot7 = 1, 3 do
			for slot11 = 1, 3 do
				slot12 = slot7 .. "-" .. slot11
				slot13 = slot0._tf:Find("res/item" .. slot12)
				slot0.blockPool[slot12] = {
					[#slot0.blockPool[slot12] + 1] = slot13
				}
				slot0.blockSource[slot12] = slot13
			end
		end
	end

	slot4 = nil

	if #slot0.blockPool[slot3] > 0 then
		slot4 = table.remove(slot0.blockPool[slot3], #slot0.blockPool[slot3])

		slot4:SetParent(slot0.content, false)
	else
		slot4 = cloneTplTo(slot0.blockSource[slot3], slot0.content)
	end

	setActive(slot4, true)

	slot0.blockUniId = slot0.blockUniId + 1

	return {
		uid = slot0.blockUniId,
		key = slot3,
		tf = slot4
	}
end

slot0_0.recycleBlock = function(slot0, slot1)
	slot2 = slot1.tf
	slot3 = slot0.blockPool[slot1.key]
	slot3[#slot3 + 1] = slot2

	slot2:SetParent(slot0.res, false)
	setActive(slot2, false)
end

slot0_0.msHoldBlock = function(slot0, slot1)
	setParent(slot1.tf, slot0.msHandSlot, false)

	slot1.tf.localPosition = Vector2.zero
	slot0.msBlockList[#slot0.msBlockList + 1] = slot1
end

slot0_0.msClearHold = function(slot0)
	for slot4 = #slot0.msBlockList, 1, -1 do
		slot0:removeUsingBlock(table.remove(slot0.msBlockList, slot4))
	end
end

slot0_0.addUsingBlock = function(slot0, slot1)
	slot0.usingBlockList[#slot0.usingBlockList + 1] = slot1
end

slot0_0.removeUsingBlock = function(slot0, slot1)
	for slot5 = #slot0.usingBlockList, 1, -1 do
		if slot0.usingBlockList[slot5].uid == slot1.uid then
			slot0:recycleBlock(slot0.usingBlockList[slot5])
			table.remove(slot0.usingBlockList, slot5)
		end
	end
end

slot0_0.clearUsingBlock = function(slot0)
	for slot4 = #slot0.usingBlockList, 1, -1 do
		slot0:recycleBlock(slot0.usingBlockList[slot4])
		table.remove(slot0.usingBlockList, slot4)
	end
end

slot0_0.getShowBlock = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = slot1 .. "-" .. slot2
	slot4 = "item" .. slot3
	slot0.showBlockDic = slot0.showBlockDic or {}
	slot5 = nil

	if slot0.showBlockDic[slot3] then
		slot5 = slot0.showBlockDic[slot3]
	else
		slot5 = {
			type = slot1,
			id = slot2,
			goName = slot4
		}
		slot6 = slot0.keyBar
		slot5.tf = slot6:Find(slot4)
		slot6 = slot5.tf
		slot5.wrongTag = slot6:Find("wrong")
		slot6 = slot5.tf
		slot5.rightTag = slot6:Find("right")
		slot5.nextBlock = nil
		slot5.userChoose = nil

		slot5.init = function(slot0)
			setActive(slot0.wrongTag, false)
			setActive(slot0.rightTag, false)

			slot0.userChoose = nil

			slot0.tf:SetAsLastSibling()
		end

		slot5.select = function(slot0, slot1)
			slot0.userChoose = slot1

			setActive(slot0.wrongTag, not slot0:isRight())
			setActive(slot0.rightTag, slot0:isRight())
		end

		slot5.showOrHide = function(slot0, slot1)
			setActive(slot0.tf, slot1)
		end

		slot5.isRight = function(slot0)
			return slot0.userChoose == slot0.type
		end
	end

	slot5:init()

	return slot5
end

slot0_0.startGameTimer = function(slot0_1)
	local slot1
	slot1 = slot0_1:GetMGData()
	slot0_1.remainTime = slot1:GetSimpleValue("gameTime")

	setText(slot0_1.remainTxt, slot0_1.remainTime .. "S")

	slot1 = function()
		slot0_1.remainTime = slot0_1.remainTime - 1

		setText(slot0_1.remainTxt, slot0_1.remainTime .. "S")

		if slot0_1.remainTime <= 0 then
			slot0_1.remainTimer:Stop()
		end
	end

	if slot0_1.remainTimer then
		slot0_1.remainTimer:Reset(slot1, 1, -1)
	else
		slot0_1.remainTimer = Timer.New(slot1, 1, -1)
	end

	slot0_1.remainTimer:Start()
end

slot0_0.startRoundTimer = function(slot0_1)
	local slot1
	slot1 = slot0_1:GetMGData()
	slot0_1.roundTime = slot1:GetSimpleValue("roundTime")

	setText(slot0_1.roundTxt, slot0_1.roundTime)

	slot1 = function()
		slot0_1.roundTime = slot0_1.roundTime - 1

		setText(slot0_1.roundTxt, slot0_1.roundTime)

		if slot0_1.roundTime <= 0 then
			slot0_1.roundTimer:Stop()

			if not QTEGAME_DEBUG then
				slot0_1:setGameState(slot0_1.STATE_SHOW)
			end
		end
	end

	if slot0_1.roundTimer then
		slot0_1.roundTimer:Reset(slot1, 1, -1)
	else
		slot0_1.roundTimer = Timer.New(slot1, 1, -1)
	end

	slot0_1.roundTimer:Start()
end

slot0_0.clearTimer = function(slot0)
	if slot0.remainTimer then
		slot0.remainTimer:Stop()

		slot0.remainTimer = nil
	end

	if slot0.roundTimer then
		slot0.roundTimer:Stop()

		slot0.roundTimer = nil
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	slot2 = slot1.argList

	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE and slot2[1] == 0 then
		slot0:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
			slot0:GetMGData():GetSimpleValue("shrineGameId"),
			1
		})
	end
end

slot0_0.checkHelp = function(slot0)
	if PlayerPrefs.GetInt("QTEGameGuide", 0) == 0 then
		triggerButton(slot0.ruleBtn)
		PlayerPrefs.SetInt("QTEGameGuide", 1)
		PlayerPrefs.Save()
	end
end

slot0_0.willExit = function(slot0)
	slot0:clearTimer()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.endUI, slot0._tf)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.keyBar, slot0.content)

	slot0.xgm = nil
	slot0.xgmSpine = nil
	slot0.xgmSklGraphic = nil
	slot0.guinuChar = nil
	slot0.guinuSklGraphic = nil
end

return slot0_0
