slot0 = class("DecodeGameView")

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.controller = slot1
end

slot0.SetUI = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot0_1._tf = slot1
	slot0_1._go = go(slot1)
	slot2 = slot0_1._tf
	slot0_1.mapItemContainer = slot2:Find("game/container")
	slot4 = slot0_1._tf
	slot0_1.itemList = UIItemList.New(slot0_1.mapItemContainer, slot4:Find("game/container/tpl"))
	slot2 = slot0_1._tf
	slot0_1.mapLine = slot2:Find("game/line")

	setActive(slot0_1.mapLine, false)

	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.mapBtns = {
		slot3:Find("btn/btn1"),
		slot3:Find("btn/btn2"),
		slot3:Find("btn/btn3")
	}
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.engines = {
		slot3:Find("tuitong/1"),
		slot3:Find("tuitong/2"),
		slot3:Find("tuitong/3")
	}
	slot2 = slot0_1._tf
	slot0_1.engineBottom = slot2:Find("tuitong/4")
	slot2 = slot0_1._tf
	slot2 = slot2:Find("shuzi/1")
	slot0_1.number1 = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1._tf
	slot2 = slot2:Find("shuzi/2")
	slot0_1.number2 = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1._tf
	slot0_1.awardProgressTF = slot2:Find("zhuanpanxinxi/jindu")
	slot2 = slot0_1._tf
	slot0_1.awardProgress1TF = slot2:Find("zhuanpanxinxi/jindu/zhuanpan")
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.mapProgreeses = {
		slot3:Find("zhuanpanxinxi/deng1"),
		slot3:Find("zhuanpanxinxi/deng2"),
		slot3:Find("zhuanpanxinxi/deng3")
	}
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.mapPasswords = {
		slot3:Find("dengguang/code1/1"),
		slot3:Find("dengguang/code1/2"),
		slot3:Find("dengguang/code1/3"),
		slot3:Find("dengguang/code1/4"),
		slot3:Find("dengguang/code1/5"),
		slot3:Find("dengguang/code1/6")
	}
	slot2 = slot0_1._tf
	slot0_1.encodingPanel = slot2:Find("encoding")
	slot2 = slot0_1._tf
	slot0_1.encodingSlider = slot2:Find("encoding/slider/bar")

	setActive(slot0_1.encodingPanel, false)

	slot2 = slot0_1._tf
	slot0_1.enterAnim = slot2:Find("enter_anim")
	slot2 = slot0_1._tf
	slot0_1.enterAnimTop = slot2:Find("enter_anim/top")
	slot2 = slot0_1._tf
	slot0_1.enterAnimBottom = slot2:Find("enter_anim/bottom")

	setActive(slot0_1.enterAnim, false)

	slot2 = slot0_1._tf
	slot0_1.bookBtn = slot2:Find("btn/mima/unlock")
	slot2 = slot0_1._tf
	slot0_1.mimaLockBtn = slot2:Find("btn/mima/lock")
	slot2 = slot0_1._tf
	slot0_1.mimaLockBlink = slot2:Find("btn/mima/blink")
	slot2 = slot0_1._tf
	slot0_1.code1Panel = slot2:Find("dengguang/code1")
	slot2 = slot0_1._tf
	slot0_1.code2Panel = slot2:Find("dengguang/code2")
	slot2 = slot0_1._tf
	slot0_1.passWordTF = slot2:Find("game/password")
	slot0_1.containerSize = slot0_1.mapItemContainer.sizeDelta
	slot2 = slot0_1._tf
	slot0_1.mosaic = slot2:Find("game/Mosaic")
	slot2 = slot0_1._tf
	slot0_1.lines = slot2:Find("game/grids")
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.code2 = {
		slot3:Find("dengguang/code2/1"),
		slot3:Find("dengguang/code2/2"),
		slot3:Find("dengguang/code2/3"),
		slot3:Find("dengguang/code2/4"),
		slot3:Find("dengguang/code2/5"),
		slot3:Find("dengguang/code2/6"),
		slot3:Find("dengguang/code2/7"),
		slot3:Find("dengguang/code2/8"),
		slot3:Find("dengguang/code2/9")
	}
	slot2 = slot0_1._tf
	slot0_1.lightRight = slot2:Find("dengguang/code2/light_right")
	slot2 = slot0_1._tf
	slot0_1.lightLeft = slot2:Find("dengguang/code2/light_left")
	slot2 = slot0_1._tf
	slot0_1.awardLock = slot2:Find("zhuanpanxinxi/item/lock")
	slot2 = slot0_1._tf
	slot0_1.awardGot = slot2:Find("zhuanpanxinxi/item/got")
	slot0_1.screenHeight = slot0_1._tf.rect.height
	slot0_1.engineBottom.localPosition = Vector3(slot0_1.engineBottom.localPosition.x, -slot0_1.screenHeight / 2, 0)
	slot0_1.code2Panel.localPosition = Vector3(slot0_1.code2Panel.localPosition.x, slot0_1.screenHeight / 2, 0)
	slot2 = slot0_1._tf
	slot0_1.line1 = slot2:Find("game/lines/line1")
	slot0_1.blinkFlag = false
	slot2 = slot0_1._tf
	slot0_1.helperTF = slot2:Find("helper")
	slot2 = slot0_1._tf
	slot0_1.tips = slot2:Find("btn/tips")
	slot0_1.animCallbacks = {}
	slot2 = slot0_1._tf
	slot0_1.decodeTV = slot2:Find("game/zhezhao/DecodeTV")
	slot2 = slot0_1.decodeTV
	slot0_1.anim = slot2:GetComponent(typeof(Animator))
	slot2 = slot0_1.decodeTV
	slot0_1.dftAniEvent = slot2:GetComponent(typeof(DftAniEvent))
	slot2 = slot0_1.dftAniEvent

	slot2:SetEndEvent(function (slot0)
		for slot4, slot5 in ipairs(slot0_1.animCallbacks) do
			slot5()
		end

		slot0_1.animCallbacks = {}

		setActive(slot0_1.decodeTV, false)
	end)

	slot0_1.codeHeight = slot0_1.screenHeight / 2 - slot0_1.code1Panel.anchoredPosition.y
	slot0_1.code2Panel.sizeDelta = Vector2(slot0_1.code2Panel.sizeDelta.x, slot0_1.codeHeight)
	slot0_1.code1Panel.sizeDelta = Vector2(slot0_1.code1Panel.sizeDelta.x, slot0_1.codeHeight)
end

slot0.DoEnterAnim = function(slot0_1, slot1_1)
	local slot3
	setActive(slot0_1.enterAnim, true)
	LeanTween.moveLocalY(go(slot0_1.enterAnimTop), slot0_1.screenHeight / 2, 1):setFrom(-75):setDelay(DecodeGameConst.OPEN_DOOR_DELAY)
	LeanTween.moveLocalY(go(slot0_1.enterAnimBottom), -slot0_1.screenHeight / 2, 1):setFrom(75):setDelay(DecodeGameConst.OPEN_DOOR_DELAY):setOnComplete(System.Action(function ()
		slot1_1()
		setActive(slot0_1.enterAnim, false)
	end))

	slot3 = slot0_1._tf:Find("zhuanpanxinxi/item")

	updateDrop(slot3, {
		id = DecodeGameConst.AWARD[2],
		type = DecodeGameConst.AWARD[1],
		count = DecodeGameConst.AWARD[3]
	})
end

slot0.Inited = function(slot0_1, slot1)
	local slot4, slot6, slot5_1
	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("btn/back"), function ()
		slot0_1.controller:ExitGame()
	end, SFX_CANCEL)

	slot4 = slot0_1._tf
	slot6 = SFX_PANEL

	onButton(slot0_1, slot4:Find("btn/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.decodegame_gametip.tip
		})
	end, slot6)

	slot0_1.ison = false

	slot5_1 = function()
		if slot0_1.controller:CanSwitch() then
			slot0_1.ison = not slot0_1.ison

			slot0_1.controller:SwitchToDecodeMap(slot0_1.ison)
			setActive(slot0_1.bookBtn:Find("Image"), slot0_1.ison)
		end
	end

	onButton(slot0_1, slot0_1.bookBtn, slot5_1)

	for slot5_1, slot6 in ipairs(slot0_1.mapBtns) do
		onButton(slot0_1, slot6, function ()
			slot0_1.controller:SwitchMap(slot5_1)
		end)
	end

	setActive(slot0_1.awardLock, not slot1)
	setActive(slot0_1.awardGot, slot1)
end

slot0.UpdateMap = function(slot0_1, slot1_1)
	local slot2, slot8
	slot0_1.mapItems = {}

	slot0_1.itemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateMapItem(slot2, slot1_1, slot1_1.items[slot1 + 1], slot1 + 1)
		end
	end)
	slot0_1.itemList:align(#slot1_1.items)

	slot2 = _.flatten(slot1_1.password)

	for slot6, slot7 in ipairs(slot0_1.mapPasswords) do
		slot8 = "-"

		if slot1_1.isUnlock then
			slot8 = slot2[slot6]
		end

		slot7:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/DecodeGameNumber_atlas", slot8 .. "-1")
	end

	setActive(slot0_1.mosaic, not slot1_1.isUnlock)
end

slot0.UpdateMapItem = function(slot0_1, slot1, slot2, slot3_1, slot4)
	local slot5, slot6, slot7
	slot5 = slot2.id
	slot1.localPosition = slot3_1.position
	go(slot1).name = slot3_1.index
	slot6 = slot1:Find("rect/icon")
	slot7 = slot6:GetComponent(typeof(Image))
	slot7.sprite = GetSpriteFromAtlas("puzzla/bg_" .. slot5 + DecodeGameConst.MAP_NAME_OFFSET, slot5 .. "-" .. (slot2.isUnlock and slot4 or DecodeGameConst.DISORDER[slot4]))

	slot7:SetNativeSize()

	slot6:GetComponent(typeof(CanvasGroup)).alpha = slot3_1.isUnlock and 1 or 0

	setActive(slot1:Find("rays"), false)
	setActive(slot1:Find("rays/yellow"), false)
	setActive(slot1:Find("rays/blue"), false)
	onButton(slot0_1, slot1, function ()
		slot0_1.controller:Unlock(slot3_1.index)
	end, SFX_PANEL)

	slot0_1.mapItems[slot3_1.index] = slot1
end

slot0.OnMapRepairing = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1.encodingPanel)
	setActive(slot0_1.encodingPanel, true)

	slot2 = LeanTween.value(go(slot0_1.encodingSlider), 0, 1, DecodeGameConst.DECODE_MAP_TIME)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		setFillAmount(slot0_1.encodingSlider, slot0)
	end))

	slot2:setOnComplete(System.Action(function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.encodingPanel, slot0_1._tf)
		setActive(slot0_1.encodingPanel, false)
		slot1_1()
	end))
end

slot0.OnSwitch = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	local slot9, slot11_1, slot12_1
	slot9 = slot0.engines[slot1]

	assert(slot9, slot1)

	slot11_1 = slot9:Find("tui")
	slot12_1 = slot11_1.sizeDelta.y

	LeanTween.moveLocalX(go(slot9:Find("xinx")), slot2, DecodeGameConst.SWITCH_MAP):setFrom(slot3)
	LeanTween.value(go(slot11_1), slot4, slot5, DecodeGameConst.SWITCH_MAP):setOnUpdate(System.Action_float(function (slot0)
		slot11_1.sizeDelta = Vector2(slot0, slot12_1)
	end))
	LeanTween.rotateZ(go(slot0.mapBtns[slot1]), slot6, DecodeGameConst.SWITCH_MAP):setOnComplete(System.Action(slot7))
end

slot0.OnExitMap = function(slot0, slot1, slot2, slot3)
	if slot2 then
		slot0.mapItemContainer.sizeDelta = Vector2(slot0.containerSize.x, 0)
	end

	slot0:OnSwitch(slot1, -11, -150, 158, 23, 0, slot3)
end

slot0.OnEnterMap = function(slot0_1, slot1_1, slot2_1, slot3)
	parallelAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OnSwitch(slot1_1, -150, -11, 23, 158, 90, function ()
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			if not slot2_1 then
				slot0_2()

				return
			end

			setActive(slot0_1.mapLine, true)

			slot1 = LeanTween.value(go(slot0_1.mapItemContainer), 0, slot0_1.containerSize.y, DecodeGameConst.SCAN_MAP_TIME)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.mapItemContainer.sizeDelta = Vector2(slot0_1.containerSize.x, slot0)
			end))

			slot1:setOnComplete(System.Action(function ()
				setActive(slot0_1.mapLine, false)
				slot0_2()
			end))

			slot1 = LeanTween.value(go(slot0_1.mapLine), 286, 286 - slot0_1.containerSize.y, DecodeGameConst.SCAN_MAP_TIME)

			slot1:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.mapLine.localPosition = Vector2(slot0_1.mapLine.localPosition.x, slot0, 0)
			end))
		end
	}, slot3)
end

slot0.UnlockMapItem = function(slot0, slot1, slot2)
	local slot3, slot4, slot5_1
	slot3 = slot0.mapItems[slot1]

	assert(slot3)

	slot4 = slot3:Find("rect/icon")
	slot5_1 = slot4:GetComponent(typeof(CanvasGroup))

	LeanTween.value(go(slot4), 0, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
	end)):setOnComplete(System.Action(slot2))
end

slot0.UpdateCanUseCnt = function(slot0, slot1)
	local slot3
	slot2 = math.floor(slot1 / 10)
	slot3 = slot1 % 10
	slot0.number1.sprite = GetSpriteFromAtlas("ui/DecodeGameNumber_atlas", slot2)
	slot0.number2.sprite = GetSpriteFromAtlas("ui/DecodeGameNumber_atlas", slot3)
	tf(slot0.number1).localPosition = slot2 == 1 and Vector3(-625, -17) or Vector3(-660, -17)
	tf(slot0.number2).localPosition = slot3 == 1 and Vector3(-516.8, -17) or Vector3(-546.3, -17)
end

slot0.UpdateProgress = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot5, slot6
	slot5 = slot1

	if slot5 < DecodeGameConst.MAP_ROW * DecodeGameConst.MAP_COLUMN * DecodeGameConst.MAX_MAP_COUNT then
		setFillAmount(slot0_1.awardProgressTF, slot5 * DecodeGameConst.PROGRESS2FILLAMOUMT)
	else
		setFillAmount(slot0_1.awardProgressTF, 1)
	end

	slot0_1.awardProgress1TF.eulerAngles = Vector3(0, 0, 180 - slot5 * DecodeGameConst.PROGRESS2ANGLE)

	setActive(slot0_1.bookBtn, slot2 == DecodeGameConst.MAX_MAP_COUNT)
	setActive(slot0_1.mapProgreeses[1], slot3[1])
	setActive(slot0_1.mapProgreeses[2], slot3[2])
	setActive(slot0_1.mapProgreeses[3], slot3[3])

	if slot2 == DecodeGameConst.MAX_MAP_COUNT and not slot0_1.blinkFlag then
		slot6 = LeanTween.moveLocalX(go(slot0_1.mimaLockBtn), 150, 0.3)

		slot6:setOnComplete(System.Action(function ()
			local slot0
			setActive(slot0_1.mimaLockBlink, true)

			slot0 = blinkAni(go(slot0_1.mimaLockBlink), 0.2, 2)

			slot0:setOnComplete(System.Action(function ()
				setActive(slot0_1.mimaLockBlink, false)
				slot4_1()
			end))
		end))

		slot0_1.blinkFlag = true
	elseif slot2 == DecodeGameConst.MAX_MAP_COUNT then
		slot0_1.mimaLockBtn.localPosition = Vector3(150, 0, 0)

		setActive(slot0_1.mimaLockBlink, false)
	else
		slot0_1.mimaLockBtn.localPosition = Vector3(0, 0, 0)

		slot4_1()
	end
end

slot0.OnEnterDecodeMapBefore = function(slot0, slot1)
	setActive(slot0.mosaic, true)
	setActive(slot0.lines, false)
	LeanTween.moveLocalY(go(slot0.code1Panel), slot0.screenHeight / 2, DecodeGameConst.SWITCH_TO_DECODE_TIME / 2):setOnComplete(System.Action(slot1))
end

slot0.OnEnterDecodeMap = function(slot0_1, slot1_1, slot2_1)
	parallelAsync({
		function (slot0)
			_.each(slot0_1.code2, function (slot0)
				setActive(slot0, false)
			end)
			LeanTween.moveLocalY(go(slot0_1.engineBottom), -500, DecodeGameConst.SWITCH_TO_DECODE_TIME / 2)
			LeanTween.moveLocalY(go(slot0_1.code2Panel), 303, DecodeGameConst.SWITCH_TO_DECODE_TIME / 2):setOnComplete(System.Action(slot0))
		end
	}, function ()
		setActive(slot0_1.mosaic, false)
		setActive(slot0_1.lines, false)

		for slot3, slot4 in ipairs(slot1_1) do
			slot0_1:UpdatePassWord(slot4, slot3)
		end

		setActive(slot0_1.passWordTF, true)
		slot2_1()
	end)
end

slot0.OnEnterNormalMapBefore = function(slot0_1, slot1)
	parallelAsync({
		function (slot0)
			LeanTween.moveLocalY(go(slot0_1.code2Panel), slot0_1.screenHeight / 2, DecodeGameConst.SWITCH_TO_DECODE_TIME / 2):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			LeanTween.moveLocalY(go(slot0_1.engineBottom), -slot0_1.screenHeight / 2, DecodeGameConst.SWITCH_TO_DECODE_TIME / 2):setOnComplete(System.Action(slot0))
		end
	}, slot1)
end

slot0.OnEnterNormalMap = function(slot0_1, slot1_1, slot2)
	seriesAsync({
		function (slot0)
			LeanTween.moveLocalY(go(slot0_1.code1Panel), 303, DecodeGameConst.SWITCH_TO_DECODE_TIME / 2):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			setActive(slot0_1.passWordTF, false)
			slot0()
		end,
		function (slot0)
			local slot6
			slot0_1.mapItemContainer.sizeDelta = slot0_1.containerSize

			for slot4, slot5 in ipairs(slot1_1.passwordIndexs) do
				slot6 = slot0_1.mapItems[slot5]
				slot6:Find("rect/icon"):GetComponent(typeof(CanvasGroup)).alpha = 1

				setActive(slot6:Find("rays"), false)
			end

			slot0()
		end
	}, slot2)
end

slot0.OnDecodeMap = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot7, slot10, slot11, slot12, slot13, slot14, slot3_1, slot5_1
	slot3_1 = {}

	slot4 = function(slot0)
		for slot4, slot5 in ipairs(slot1_1.items) do
			if slot5.index == slot0 then
				return slot5
			end
		end
	end

	for slot8, slot9 in ipairs(slot1_1.passwordIndexs) do
		slot10 = slot0_1.mapItems[slot9]
		slot11 = slot10:Find("rect").sizeDelta
		slot12 = slot10.localPosition
		slot13 = Vector2(slot12.x + slot11.x / 2, slot12.y - slot11.y / 2)
		slot14 = Vector2(slot12.x - slot11.x / 2, slot12.y + slot11.y / 2)

		slot10:SetAsLastSibling()
		table.insert(slot3_1, {
			target = slot10,
			sizeDelta = slot11,
			starPosition = slot13,
			endPosition = slot14,
			item = slot4(slot9)
		})
	end

	slot5_1 = function()
		local slot0, slot7, slot8, slot9, slot10
		slot0 = Vector2(0, slot0_1.line1.localPosition.y)

		for slot4, slot5 in ipairs(slot3_1) do
			slot7 = slot5.starPosition
			slot8 = slot5.endPosition
			slot9 = slot5.target:Find("rect")
			slot10 = slot9.sizeDelta

			if slot7.y <= slot0.y and slot0.y <= slot8.y then
				slot9.sizeDelta = Vector2(slot10.x, slot5.sizeDelta.y - (slot0.y - slot7.y))
			end
		end
	end

	setActive(slot0_1.line1, true)

	slot7 = LeanTween.value(go(slot0_1.line1), 0, DecodeGameConst.BLOCK_SIZE[1] * DecodeGameConst.MAP_ROW, DecodeGameConst.SCAN_GRID_TIME)
	slot7 = slot7:setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.line1, {
			y = slot0
		})
		slot5_1()
	end))

	slot7:setOnComplete(System.Action(function ()
		setActive(slot0_1.line1, false)

		for slot3, slot4 in ipairs(slot3_1) do
			slot4.target:Find("rect/icon"):GetComponent(typeof(CanvasGroup)).alpha = 0
			slot4.target:Find("rect").sizeDelta = slot4.sizeDelta

			setActive(slot4.target:Find("rays"), true)
			setActive(slot4.target:Find("rays/blue"), slot4.item.isUsed)
		end

		slot2_1()
	end))
end

slot0.UpdatePassWord = function(slot0, slot1, slot2)
	if slot1 == false then
		return
	end

	slot3 = slot0.code2[slot2]
	slot3:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/DecodeGameNumber_atlas", slot1 .. "-1")

	setActive(slot3, true)
end

slot0.OnRightCode = function(slot0_1, slot1, slot2, slot3)
	slot0_1:UpdatePassWord(slot2, slot3)
	setActive(slot0_1.mapItems[slot1]:Find("rays/blue"), true)
	setActive(slot0_1.lightRight, true)

	slot0_1.timer2 = Timer.New(function ()
		setActive(slot0_1.lightRight, false)
	end, 1, 1)

	slot0_1.timer2:Start()
end

slot0.OnFalseCode = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot0_1:RemoveTimers()
	setActive(slot0_1.lightLeft, true)

	slot0_1.timer1 = Timer.New(function ()
		setActive(slot0_1.lightLeft, false)
	end, 1, 1)
	slot2 = slot0_1.timer1

	slot2:Start()

	slot2 = slot0_1.mapItems[slot1]
	slot3_1 = slot2:Find("rays/yellow")

	setActive(slot3_1, true)

	slot4 = blinkAni(slot3_1, 0.2, 2)

	slot4:setOnComplete(System.Action(function (...)
		setActive(slot3_1, false)
	end))
end

slot0.RemoveTimers = function(slot0)
	if slot0.timer1 then
		slot0.timer1:Stop()

		slot0.timer1 = nil
	end

	if slot0.timer2 then
		slot0.timer2:Stop()

		slot0.timer2 = nil
	end
end

slot0.OnSuccess = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot3 = slot0_1.awardLock
	slot2_1 = go(slot3:Find("icon"))
	slot3 = LeanTween.value(slot2_1, 0, -140, DecodeGameConst.GET_AWARD_ANIM_TIME / 2)
	slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
		tf(slot2_1).eulerAngles = Vector3(0, 0, slot0)
	end))

	slot3:setOnComplete(System.Action(function ()
		local slot0
		slot0 = LeanTween.moveLocalX(slot2_1, 132, DecodeGameConst.GET_AWARD_ANIM_TIME / 2)
		slot0 = slot0:setFrom(0)

		slot0:setOnComplete(System.Action(function ()
			setActive(slot0_1.awardLock, false)
			setActive(slot0_1.awardGot, true)
			slot1_1()
		end))
	end))
end

slot0.ShowHelper = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot6
	slot3 = getProxy(PlayerProxy):getRawData().id

	if PlayerPrefs.GetInt("DecodeGameHelpBg" .. slot3 .. slot1, 0) > 0 then
		slot2_1()

		return
	end

	PlayerPrefs.SetInt("DecodeGameHelpBg" .. slot3 .. slot1, 1)
	PlayerPrefs.Save()
	setActive(slot0_1.helperTF, true)

	slot5 = slot0_1.helperTF
	slot5 = slot5:Find("Image")
	slot6 = DecodeGameConst.HELP_BGS[slot1]

	setImageSprite(slot5, LoadSprite("helpbg/" .. slot6[1], ""))

	slot5.sizeDelta = Vector2(slot6[2][1], slot6[2][2])
	slot5.localPosition = Vector3(slot6[3][1], slot6[3][2], 0)

	onButton(slot0_1, slot0_1.helperTF, function ()
		setActive(slot0_1.helperTF, false)
		slot2_1()
	end, SFX_PANEL)
end

slot0.ShowTip = function(slot0, slot1_1)
	eachChild(slot0.tips, function (slot0)
		setActive(slot0, go(slot0).name == tostring(slot1_1))
	end)
end

slot0.PlayVoice = function(slot0, slot1)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1)
end

slot0.OnSwitchMap = function(slot0, slot1)
	slot0:PlayerMapStartAnim(slot1)
end

slot0.PlayerMapStartAnim = function(slot0, slot1)
	setActive(slot0.decodeTV, true)
	table.insert(slot0.animCallbacks, slot1)
	slot0.anim:SetTrigger("trigger")
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	slot0.mapItems = nil

	slot0:RemoveTimers()
	slot0.dftAniEvent:SetEndEvent(nil)

	slot0.animCallbacks = nil
end

return slot0
