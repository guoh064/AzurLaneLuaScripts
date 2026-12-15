local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0
slot0_0 = class("BlackWhiteGridLayer", import("...base.BaseUI"))
slot1_0 = "create cell"
slot2_0 = "reach turn cnt"
slot3_0 = "cell type changed"
slot4_0 = "cell check changed"
slot5_0 = "highest score updated"
slot6_0 = "destroy cells"
slot7_0 = "cell tip"
slot8_0 = "map init done"
slot9_0 = 1
slot10_0 = -1
slot11_0 = {
	Color.New(1, 1, 1, 1),
	[-1] = Color.New(0.37, 0.37, 0.37, 1)
}
slot12_0 = Color.New(0.9725490196078431, 0.6509803921568628, 0.8509803921568627, 1)
slot13_0 = 5
slot14_0 = 3
slot15_0 = 5
slot16_0 = pg.activity_event_blackwhite
slot17_0 = nil

slot18_0 = function()
	local slot1_1, slot2_1
	slot1_1 = function(slot0, slot1, slot2, slot3, slot4)
		local slot5, slot6
		slot5 = {}
		slot6 = math.min(slot0 + slot4 - 1, slot3 - 1)
		slot7 = math.min(slot1 + slot4 - 1, slot2 - 1)

		for slot11 = slot0, slot6 do
			for slot15 = slot1, slot7 do
				table.insert(slot5, Vector2(slot11, slot15))
			end
		end

		return slot5
	end

	slot2_1 = function(slot0, slot1)
		local slot2, slot3, slot4
		assert(#slot0 ~= 0 and slot1 <= #slot0)

		slot2 = {}
		slot3 = 0

		while slot1 > slot3 do
			slot4 = math.random(1, #slot0)

			if not table.contains(slot2, slot4) then
				table.insert(slot2, slot4)

				slot3 = slot3 + 1
			end
		end

		slot4 = {}

		for slot8 = 1, #slot0 do
			slot9 = slot0[slot8]

			table.insert(slot4, {
				slot9.x,
				slot9.y,
				table.contains(slot2, slot8) and -1 or 1
			})
		end

		return slot4
	end

	return {
		RandomMap = function (slot0, slot1, slot2, slot3, slot4)
			local slot5_2
			slot5_2 = {}

			for slot9 = 0, slot2 - 1, slot3 do
				for slot13 = 0, slot1 - 1, slot3 do
					_.each(slot2_1(slot1_1(slot9, slot13, slot1, slot2, slot3), slot4), function (slot0)
						table.insert(slot5_2, slot0)
					end)
				end
			end

			return slot5_2
		end,
		Dispose = function (slot0)
		end
	}
end

slot19_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Get = function (slot0)
			local slot1
			slot1 = nil
			slot1 = (#slot0.stack ~= 0 or instantiate(slot0._go)) and table.remove(slot0.stack, 1)

			setActive(slot1, true)

			return slot1
		end,
		Return = function (slot0, slot1)
			setActive(slot1, false)

			if slot0.maxCnt <= #slot0.stack then
				Object.Destroy(slot1)
			else
				table.insert(slot0.stack, slot1)
				setParent(slot1, slot0._root)
			end
		end,
		Dispose = function (slot0)
			for slot4, slot5 in ipairs(slot0.stack) do
				Destroy(slot5)
			end
		end
	}

	(function (slot0)
		slot0._go = slot0_1
		slot0._root = slot1_1
		slot0.maxCnt = 20
		slot0.stack = {}
	end)(slot2)

	return slot2
end

slot20_0 = function(slot0_1)
	local slot1
	slot1 = {
		Get = function (slot0, slot1)
			local slot2
			slot2 = slot0.pools[slot1]

			if not slot2 then
				slot2 = slot19_0(slot0[slot1], slot0.root)
				slot0.pools[slot1] = slot2
			end

			return slot2:Get()
		end,
		Return = function (slot0, slot1, slot2)
			local slot3
			slot3 = slot0.pools[slot1]

			if slot3 then
				slot3:Return(slot2)
			else
				Destroy(slot2)
			end
		end,
		Dispose = function (slot0)
			for slot4, slot5 in pairs(slot0.pools) do
				slot5:Dispose()
			end
		end
	}

	(function (slot0)
		slot0.root = slot0_1
		slot0.white = slot0_1:Find("white")
		slot0.black = slot0_1:Find("black")
		slot0.pools = {}
	end)(slot1)

	return slot1
end

slot21_0 = function(slot0_1)
	local slot1
	slot1 = {
		AddListener = function (slot0, slot1, slot2)
			if not slot0.events[slot1] then
				slot0.events[slot1] = {}
			end

			table.insert(slot0.events[slot1], slot2)
		end,
		RemoveListener = function (slot0, slot1, slot2)
			local slot3
			slot3 = slot0.events[slot1]

			for slot7 = #slot3, 1, -1 do
				if slot3[slot7] == slot2 then
					table.remove(slot3, slot7)
				end
			end
		end,
		Notify = function (slot0, slot1, slot2)
			slot3 = slot0.events[slot1]

			assert(slot3, slot1)

			for slot7, slot8 in ipairs(slot3) do
				slot8(slot0.sender, slot2)
			end
		end
	}

	(function (slot0)
		slot0.events = {}
		slot0.sender = slot0_1
	end)(slot1)

	return slot1
end

slot22_0 = function(slot0_1)
	local slot1
	slot1 = {
		Reset = function (slot0)
			slot0.x = slot0.initData.x
			slot0.y = slot0.initData.y
			slot0.color = slot0.initData.color
			slot0.check = slot0.initData.check

			slot0:Notify(slot3_0, {
				type = slot0.color
			})
		end,
		GetType = function (slot0)
			return slot0.color
		end,
		GetPosition = function (slot0)
			return Vector2(slot0.x, slot0.y)
		end,
		OnAnimDone = function (slot0)
			if slot0.animCb then
				slot0.animCb()
			end
		end,
		SetAnimDoneCallback = function (slot0, slot1)
			slot0.animCb = slot1
		end,
		Reverse = function (slot0)
			if slot9_0 == slot0.color then
				slot0.color = slot10_0
			elseif slot10_0 == slot0.color then
				slot0.color = slot9_0
			end

			slot0:Notify(slot3_0, {
				anim = true,
				type = slot0.color
			})
		end,
		GetCellColorStr = function (slot0)
			if slot9_0 == slot0.color then
				return "white"
			elseif slot10_0 == slot0.color then
				return "black"
			end
		end,
		ClearCheck = function (slot0)
			slot0.check = false

			slot0:Notify(slot4_0, slot0.check)
		end,
		Check = function (slot0)
			slot0.check = true

			slot0:Notify(slot4_0, slot0.check)
		end,
		IsSame = function (slot0, slot1)
			return slot0.x == slot1.x and slot0.y == slot1.y
		end,
		GetScore = function (slot0)
			if slot9_0 == slot0.color then
				return 1
			elseif slot10_0 == slot0.color then
				return -1
			end

			return 0
		end,
		Serialize = function (slot0)
			return string.format("{%d,%d,%d}", slot0.x, slot0.y, slot0:GetType() == slot9_0 and 1 or -1)
		end,
		Dispose = function (slot0)
		end
	}

	(function (slot0)
		slot0.x = slot0_1.x
		slot0.y = slot0_1.y
		slot0.color = slot0_1.color
		slot0.check = false
		slot0.initData = {
			check = false,
			x = slot0.x,
			y = slot0.y,
			color = slot0.color
		}
	end)(slot1)

	return setmetatable(slot1, {
		__index = slot21_0(slot1)
	})
end

slot23_0 = function(slot0)
	local slot1
	slot1 = {
		id = slot0.id,
		maxCount = slot0.maxCount,
		calcStep = slot0.calcStep,
		condition = slot0.condition,
		maps = slot0.maps,
		started = slot0.started or false,
		UpdateData = function (slot0, slot1)
			slot0.highestScore = slot1.highestScore or 0
			slot0.isUnlock = slot1.isUnlock
			slot0.isFinished = slot1.isFinished
		end,
		Init = function (slot0)
			local slot1
			slot0.isInited = true
			slot0.randomer = slot18_0()
			slot1 = slot0.maps

			if not slot1 or #slot1 == 0 then
				slot1 = slot0:GenRandomMap()
			end

			slot0:CreatNewMap(slot1)
			slot0:Notify(slot8_0)
		end,
		CreatNewMap = function (slot0, slot1)
			local slot7
			slot0.cells = {}

			for slot5, slot6 in ipairs(slot1) do
				slot7 = slot0:CreateCell(slot6[1], slot6[2], slot6[3])

				table.insert(slot0.cells, slot7)
				slot0:Notify(slot1_0, slot7)
			end
		end,
		GenRandomMap = function (slot0)
			local slot2
			slot2 = slot16_0[slot0.id].theme

			return slot0.randomer:RandomMap(slot2[1], slot2[2], slot14_0, slot15_0)
		end,
		TriggerTip = function (slot0)
			slot0:Notify(slot7_0, slot0.primaryCell)
		end,
		NeedTip = function (slot0)
			return slot0.primaryCell ~= nil
		end,
		UpdateTurnCnt = function (slot0, slot1)
			local slot2
			slot0.calcStep = slot1

			slot0:Notify(slot2_0, slot0.calcStep)

			if slot0.calcStep == 0 then
				slot2 = slot0:CalcScore()

				if slot0.highestScore < slot2 then
					slot0.highestScore = slot2

					if slot0.isFinished then
						slot0:Notify(slot5_0, slot2)
					end
				end

				slot0.isFinished = true
			end
		end,
		CalcScore = function (slot0)
			local slot1_2
			slot1_2 = 0

			_.each(slot0.cells, function (slot0)
				slot1_2 = slot1_2 + slot0:GetScore()
			end)

			return slot1_2
		end,
		CreateCell = function (slot0, slot1, slot2, slot3)
			return slot22_0({
				x = slot1,
				y = slot2,
				color = slot3
			})
		end,
		GetCellByPosition = function (slot0, slot1_2)
			return _.detect(slot0.cells, function (slot0)
				return slot0:IsSame(slot1_2)
			end)
		end,
		GetAroundCells = function (slot0_2, slot1)
			local slot3, slot2_2
			slot2_2 = {}
			slot3 = slot1:GetPosition()

			_.each({
				Vector2(slot3.x + 1, slot3.y),
				Vector2(slot3.x - 1, slot3.y),
				Vector2(slot3.x, slot3.y - 1),
				Vector2(slot3.x, slot3.y + 1),
				Vector2(slot3.x - 1, slot3.y - 1),
				Vector2(slot3.x + 1, slot3.y + 1),
				Vector2(slot3.x + 1, slot3.y - 1),
				Vector2(slot3.x - 1, slot3.y + 1),
				Vector2(slot3.x, slot3.y)
			}, function (slot0)
				local slot1
				slot1 = slot0_2:GetCellByPosition(slot0)

				if slot1 then
					table.insert(slot2_2, slot1)
				end
			end)

			return slot2_2
		end,
		inProcess = function (slot0)
			return slot0.started
		end,
		Start = function (slot0)
			slot0.started = true
		end,
		Reverse = function (slot0, slot1_2)
			local slot2_2, slot3_2
			slot2_2 = #slot0.primaryCells
			slot3_2 = 0

			_.each(slot0.primaryCells, function (slot0_3)
				slot0_3:SetAnimDoneCallback(function ()
					slot3_2 = slot3_2 + 1

					if slot3_2 == slot2_2 then
						slot1_2()
					end

					slot0_3:SetAnimDoneCallback(nil)
				end)
				slot0_3:Reverse()
			end)
		end,
		Primary = function (slot0_2, slot1)
			local slot2_2
			if slot0_2.isStartReverse then
				return
			end

			slot2_2 = function()
				_.each(slot0_2.primaryCells or {}, function (slot0)
					slot0:ClearCheck()
				end)
			end

			if slot0_2.primaryCells and slot0_2.primaryCell and slot1:IsSame(slot0_2.primaryCell) then
				slot0_2.isStartReverse = true

				slot0_2:Reverse(function ()
					slot2_2()

					slot0_2.primaryCell = nil
					slot0_2.primaryCells = nil

					slot0_2:UpdateTurnCnt(slot0_2.calcStep - 1)

					slot0_2.isStartReverse = false
				end)

				return
			end

			slot0_2.primaryCell = slot1

			slot2_2()

			slot0_2.primaryCells = slot0_2:GetAroundCells(slot1)

			_.each(slot0_2.primaryCells, function (slot0)
				slot0:Check()
			end)
		end,
		ReStart = function (slot0)
			local slot1
			slot0:Notify(slot6_0)

			slot1 = nil

			slot0:CreatNewMap((#slot16_0[slot0.id].map ~= 0 or slot0:GenRandomMap()) and slot16_0[slot0.id].map)
			slot0:UpdateTurnCnt(slot0.maxCount)

			slot0.started = false
		end,
		Serialize = function (slot0)
			local slot1_2
			if not slot0.isInited then
				return ""
			end

			slot1_2 = "{"

			_.each(slot0.cells, function (slot0)
				slot1_2 = slot1_2 .. slot0:Serialize() .. ","
			end)

			slot1_2 = slot1_2 .. "}#" .. slot0.calcStep .. "#" .. (slot0.started and "1" or "0")

			return slot1_2
		end,
		Dispose = function (slot0)
			_.each(slot0.cells, function (slot0)
				slot0:Dispose()
			end)

			slot0.started = false
		end
	}

	return setmetatable(slot1, {
		__index = slot21_0(slot1)
	})
end

slot24_0 = function(slot0_1, slot1_1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = {}

	slot3_1 = function(slot0_2, slot1, slot2)
		if slot2.anim then
			slot0_2.dftAniEvent:SetEndEvent(function ()
				slot0_2.dftAniEvent:SetEndEvent(nil)
				slot0_2.cell:OnAnimDone()
			end)
			slot0_2.animation:Stop()
			slot0_2.animation:Play(slot0_2:GetAnimationKey(slot2.type))
		else
			slot0_2.img.color = slot11_0[slot2.type]
		end
	end

	slot2_1.onCellTypeChanged = function(slot0, slot1)
		slot3_1(slot2_1, slot0, slot1)
	end

	slot4_1 = function(slot0, slot1, slot2)
		if slot2 then
			slot0.animation:Stop()
			slot0.animation:Play("blink")
		else
			slot0:ResetAlhpa()
			slot0.animation:Stop("blink")
		end
	end

	slot2_1.onCellCheckChanged = function(slot0, slot1)
		slot4_1(slot2_1, slot0, slot1)
	end

	slot2_1.SetCheck = function(slot0, slot1)
		setActive(slot0.checkTF, slot1)
	end

	slot2_1.GetSprite = function(slot0)
		local slot1, slot2, slot3
		slot1 = slot0.cell
		slot2 = slot1.x
		slot3 = slot1.y

		if slot0.maxSpriteIndexX < slot2 and slot1.x % slot0.maxSpriteIndexX == 0 then
			slot2 = 0
		elseif slot0.maxSpriteIndexX < slot2 then
			slot2 = slot0.maxSpriteIndexX - slot1.x % slot0.maxSpriteIndexX
		end

		if slot0.maxSpriteIndexY < slot3 then
			slot3 = slot0.maxSpriteIndexY - slot3 % (slot0.maxSpriteIndexY + 1)
		end

		return slot17_0[slot2][slot3]
	end

	slot2_1.GetAnimationKey = function(slot0, slot1)
		local slot2
		slot2 = ""

		if slot1 == slot9_0 then
			slot2 = "b2w"
		elseif slot1 == slot10_0 then
			slot2 = "w2b"
		end

		return slot2
	end

	slot2_1.SetScale = function(slot0)
		local slot1, slot2, slot3
		slot1 = slot0.cell
		slot2 = slot1.x / slot0.maxSpriteIndexX > 1 and -1 or 1
		slot3 = slot1.y / slot0.maxSpriteIndexY > 1 and -1 or 1
		slot0.cellImage.localScale = Vector3(slot2, slot3, 1)
		slot4 = slot0.cellImage.anchoredPosition

		setAnchoredPosition(slot0.cellImage, Vector2(slot4.x * slot2, slot4.y * slot3))
	end

	slot2_1.ResetAlhpa = function(slot0)
		slot1 = slot0.img.color
		slot0.img.color = Color.New(slot1.r, slot1.g, slot1.b, 1)
	end

	slot2_1.SetPosition = function(slot0)
		local slot1, slot6, slot7
		slot1 = slot0.cell:GetPosition()
		go(slot0._tf).name = slot1.x .. "_" .. slot1.y
		slot2 = slot0.width
		slot3 = slot0.height

		if slot0.maxSpriteIndexX < slot1.x then
			slot2 = slot0.width - slot0.offsetX
		end

		if slot0.maxSpriteIndexY < slot1.y then
			slot3 = slot0.height - slot0.offsetY
		end

		slot0._tf.localPosition = Vector3(slot1.x * slot2, -(slot1.y * slot3), 0)
		slot6 = slot0.cellImage.localScale.x
		slot7 = slot0.cellImage.localScale.y

		if slot6 == -1 and slot7 == -1 then
			anchorMax = Vector2(1, 0)
			anchorMin = Vector2(1, 0)
		elseif slot6 == 1 and slot7 == -1 then
			anchorMax = Vector2(0, 0)
			anchorMin = Vector2(0, 0)
		elseif slot6 == -1 and slot7 == 1 then
			anchorMax = Vector2(1, 1)
			anchorMin = Vector2(1, 1)
		else
			anchorMax = Vector2(0, 1)
			anchorMin = Vector2(0, 1)
		end

		slot0.cellImage.anchorMax = anchorMax
		slot0.cellImage.anchorMin = anchorMin
	end

	slot2_1.AddListener = function(slot0)
		slot0.cell:AddListener(slot3_0, slot0.onCellTypeChanged)
		slot0.cell:AddListener(slot4_0, slot0.onCellCheckChanged)
	end

	slot2_1.RemoveListener = function(slot0)
		slot0.cell:RemoveListener(slot3_0, slot0.onCellTypeChanged)
		slot0.cell:RemoveListener(slot4_0, slot0.onCellCheckChanged)
	end

	slot2_1.Dispose = function(slot0)
		slot0:ResetAlhpa()
		slot0.animation:Stop()

		slot0._tf.localPosition = Vector3(0, 0, 0)
		slot0._tf.localScale = Vector3(1, 1, 1)
		slot0.cellImage.localPosition = Vector3(0, 0, 0)
		slot0.cellImage.localScale = Vector3(1, 1, 1)
		slot0.img.sprite = nil
		slot0.img.color = slot11_0[1]

		slot0:RemoveListener()
		removeOnButton(slot0._tf)
		setActive(slot0.checkTF, false)
	end

	(function (slot0)
		slot0.maxSpriteIndexX = #slot17_0
		slot0.maxSpriteIndexY = #slot17_0[#slot17_0]
		slot0.cell = slot1_1
		slot0._tf = slot0_1
		slot0.cellImage = slot0._tf:Find("image")
		slot0.checkTF = slot0.cellImage:Find("check")
		slot0.dftAniEvent = slot0.cellImage:GetComponent(typeof(DftAniEvent))
		slot0.animation = slot0.cellImage:GetComponent(typeof(Animation))

		slot0.animation:Stop()

		slot0.img = slot0.cellImage:GetComponent(typeof(Image))
		slot0.width = slot0._tf.sizeDelta.x
		slot0.height = slot0._tf.sizeDelta.y
		slot0.offsetX = 2
		slot0.offsetY = 0

		slot0:AddListener()

		slot0.img.color = slot11_0[slot0.cell:GetType()]
		slot0.img.sprite = slot0:GetSprite()

		slot0.img:SetNativeSize()
		setAnchoredPosition(slot0.cellImage, Vector2(slot0.cellImage.sizeDelta.x / 2, -slot0.cellImage.sizeDelta.y / 2))
		slot0:SetScale()
		slot0:SetPosition()
	end)(slot2_1)

	return slot2_1
end

slot25_0 = function(slot0_1, slot1_1, slot2)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot3_1 = {
		poolMgr = slot2,
		onFirstFinished = function (slot0, slot1)
		end,
		onHighestScore = function (slot0, slot1)
		end,
		onShowResult = function (slot0, slot1, slot2)
		end
	}

	slot4_1 = function(slot0_2, slot1, slot2_2)
		local slot3
		slot3 = slot0_2:GetCellTpl(slot2_2).transform

		setParent(slot3, slot0_2.cellContainer)
		table.insert(slot0_2.cells, slot24_0(slot3, slot2_2))
		onButton(nil, slot3, function ()
			if slot0_2.tipCellView then
				slot0_2.tipCellView:SetCheck(false)

				slot0_2.tipCellView = nil
			end

			if slot0_2.map.calcStep == 0 then
				slot0_2:ResetMap()

				return
			end

			if not slot0_2.map.primaryCell or slot0_2.map.primaryCell and slot0_2.map.primaryCell ~= slot2_2 then
				slot0_2:AddTipTimer()
			else
				slot0_2:StopTipTimer()
			end

			slot0_2.map:Primary(slot2_2)
		end, SFX_PANEL)
	end

	slot3_1.onCellCreate = function(slot0, slot1)
		slot4_1(slot3_1, slot0, slot1)
	end

	slot5_1 = function(slot0_2, slot1, slot2)
		local slot3
		slot0_2.leftCountTxt.text = slot2
		slot3 = slot0_2.map:CalcScore()

		if slot2 == 0 then
			if not slot0_2.map.isFinished then
				slot0_2.onFirstFinished(slot0_2.map.id, slot3)

				slot0_2.highestScoreTxt.text = slot3
			end

			slot0_2.onShowResult(slot0_2.map.id, slot3, function ()
				slot0_2:Reset()
			end)

			slot0_2.currScoreTxt.text = "-"
		else
			slot0_2.currScoreTxt.text = slot3
		end
	end

	slot3_1.onTurnCntUpdated = function(slot0, slot1)
		slot5_1(slot3_1, slot0, slot1)
	end

	slot6_1 = function(slot0, slot1, slot2)
		slot0.highestScoreTxt.text = slot2

		slot0.onHighestScore(slot0.map.id, slot2)
	end

	slot3_1.onHighestUpdated = function(slot0, slot1)
		slot6_1(slot3_1, slot0, slot1)
	end

	slot7_1 = function(slot0, slot1)
		for slot5, slot6 in ipairs(slot0.cells) do
			slot6:Dispose()
			slot0.poolMgr:Return(slot6.cell:GetType(), slot6._tf.gameObject)
		end

		slot0.cells = {}
	end

	slot3_1.onDestoryCells = function(slot0)
		slot7_1(slot3_1, slot0)
	end

	slot8_1 = function(slot0, slot1, slot2_2)
		local slot3
		slot3 = _.detect(slot0.cells, function (slot0)
			return slot0.cell:IsSame(slot2_2)
		end)

		if slot3 then
			slot0.tipCellView = slot3

			slot3:SetCheck(true)
		end
	end

	slot3_1.onCellTip = function(slot0, slot1)
		slot8_1(slot3_1, slot0, slot1)
	end

	slot9_1 = function(slot0_2, slot1)
		local slot3, slot2_2
		slot0_2.highestScoreTxt.text = slot0_2.map.highestScore
		slot0_2.leftCountTxt.text = slot0_2.map.calcStep
		slot2_2 = slot0_2.map:CalcScore()
		slot3 = slot0_2:ShouldShowStartBg()
		slot0_2.currScoreTxt.text = slot3 and "-" or slot2_2

		setActive(slot0_2.startBg, slot3)
		onButton(nil, slot0_2.startBg, function ()
			if not slot0_2.map.isUnlock then
				return
			end

			setActive(slot0_2.startBg, false)
			slot0_2:RecordStartBg()

			slot0_2.currScoreTxt.text = slot2_2

			setActive(slot0_2.cellContainer, true)
			slot0_2.map:Start()
		end)

		if not slot3 then
			setActive(slot0_2.cellContainer, true)
		end
	end

	slot3_1.onMapInitDone = function(slot0)
		slot9_1(slot3_1, slot0)
	end

	slot3_1.Reset = function(slot0)
		slot0.map:ReStart()
		setActive(slot0.startBg, true)
		setActive(slot0.cellContainer, false)

		slot0.currScoreTxt.text = "-"
	end

	slot3_1.ResetMap = function(slot0_2)
		local slot1
		if slot0_2.map.calcStep == slot0_2.map.maxCount then
			return
		end

		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("black_white_grid_reset"),
			onYes = function ()
				slot0_2:Reset()
			end
		})
	end

	slot3_1.AddTipTimer = function(slot0_2)
		if slot0_2.timer then
			slot0_2.timer:Stop()
		end

		slot0_2.timer = Timer.New(function ()
			if slot0_2.map:NeedTip() then
				slot0_2.map:TriggerTip()
			end
		end, slot13_0, 1)

		slot0_2.timer:Start()
	end

	slot3_1.StopTipTimer = function(slot0)
		if slot0.timer then
			slot0.timer:Stop()

			slot0.timer = nil
		end
	end

	slot3_1.ShouldShowStartBg = function(slot0)
		return not slot0.map:inProcess()
	end

	slot3_1.RecordStartBg = function(slot0)
	end

	slot3_1.GetCellTpl = function(slot0, slot1)
		return slot0.poolMgr:Get(slot1:GetCellColorStr())
	end

	slot3_1.AddListener = function(slot0)
		slot0.map:AddListener(slot1_0, slot0.onCellCreate)
		slot0.map:AddListener(slot2_0, slot0.onTurnCntUpdated)
		slot0.map:AddListener(slot5_0, slot0.onHighestUpdated)
		slot0.map:AddListener(slot6_0, slot0.onDestoryCells)
		slot0.map:AddListener(slot7_0, slot0.onCellTip)
		slot0.map:AddListener(slot8_0, slot0.onMapInitDone)
	end

	slot3_1.RemoveListener = function(slot0)
		slot0.map:RemoveListener(slot1_0, slot0.onCellCreate)
		slot0.map:RemoveListener(slot2_0, slot0.onTurnCntUpdated)
		slot0.map:RemoveListener(slot5_0, slot0.onHighestUpdated)
		slot0.map:RemoveListener(slot6_0, slot0.onDestoryCells)
		slot0.map:RemoveListener(slot7_0, slot0.onCellTip)
		slot0.map:RemoveListener(slot8_0, slot0.onMapInitDone)
	end

	slot3_1.Dispose = function(slot0)
		slot0.map:Dispose()
		removeOnButton(slot0.restartBtn)
		slot0:RemoveListener()
		slot7_1(slot0, nil)
		slot0:StopTipTimer()

		slot0.tipCellView = nil
	end

	(function (slot0_2)
		slot0_2._tf = slot0_1
		slot0_2.cellWhite = slot0_2._tf:Find("cell")
		slot0_2.cellContainer = slot0_2._tf:Find("container")
		slot0_2.restartBtn = slot0_2._tf:Find("restart")
		slot0_2.leftCountTxt = slot0_2._tf:Find("left_count"):GetComponent(typeof(Text))
		slot0_2.highestScoreTxt = slot0_2._tf:Find("highest"):GetComponent(typeof(Text))
		slot0_2.currScoreTxt = slot0_2._tf:Find("curr_score"):GetComponent(typeof(Text))
		slot0_2.startBg = slot0_2._tf:Find("start_bg")
		slot0_2.startBgText = slot0_2.startBg:Find("Text"):GetComponent(typeof(Text))
		slot0_2.startLabel = slot0_2.startBg:Find("Image")
		slot0_2.map = slot1_1
		slot0_2.cells = {}

		slot0_2:AddListener()

		slot0_2.startBgText.text = slot0_2.map.isUnlock and "" or slot0_2.map.condition

		setActive(slot0_2.startLabel, slot0_2.map.isUnlock)
		setActive(slot0_2.cellContainer, false)
		onButton(nil, slot0_2.restartBtn, function ()
			slot0_2:ResetMap()
		end, SFX_PANEL)
	end)(slot3_1)

	return slot3_1
end

slot26_0 = function(slot0)
	slot1 = {
		_tf = slot0,
		Show = function (slot0, slot1, slot2)
			setActive(slot0._tf, true)

			slot0.scoreTxt.text = slot1
			slot0.cb = slot2
		end,
		Hide = function (slot0)
			if slot0.cb then
				slot0.cb()
			end

			setActive(slot0._tf, false)

			slot0.scoreTxt.text = ""
			slot0.cb = nil
		end,
		Dispose = function (slot0)
			slot0:Hide()
		end
	}

	(function (slot0_2)
		local slot1
		setActive(slot0_2._tf, false)

		slot1 = slot0_2._tf
		slot1 = slot1:Find("score/Text")
		slot0_2.scoreTxt = slot1:GetComponent(typeof(Text))

		onButton(nil, slot0_2._tf, function ()
			slot0_2:Hide()
		end, SFX_PANEL)
	end)(slot1)

	return slot1
end

slot0_0.getUIName = function(slot0)
	return "BlackWhiteGridUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, "ui/blackwhitegrid_atlas")
	table.insert(slot1, "clutter/blackwhite_bg")

	return slot1
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = {}

	for slot6 = 0, 4 do
		local slot7_1
		slot7_1 = 0

		for slot10 = slot7_1, 2 do
			local slot11_1
			slot11_1 = table.insert

			slot11_1(slot2, slot6 .. "_" .. slot10)
		end
	end

	slot17_0 = {}
	slot3 = 0

	for slot7_1 = 0, 4 do
		slot17_0[slot7_1] = {}

		for slot11_1 = 0, 2 do
			LoadAnyAsync("ui/blackwhitegrid_atlas", slot2[slot3 + 1], nil, function (slot0)
				slot17_0[slot7_1][slot11_1] = slot0
			end)
		end
	end

	slot0_1.bgSprite = nil

	LoadSpriteAsync("clutter/blackwhite_bg", "", function (slot0)
		slot0_1.bgSprite = slot0

		slot1_1()
	end)
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activityVO = slot1
	slot0.passIds = slot1.data1_list
	slot0.scores = slot1.data2_list

	slot0:updateFur()
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.init = function(slot0)
	slot0.mapTF = slot0._tf:Find("map")
	slot0.backBtn = slot0._tf:Find("back")
	slot0.toggleTFs = slot0._tf:Find("toggles")
	slot0.poolMgr = slot20_0(slot0.mapTF:Find("root"))
	slot0.successMsgbox = slot26_0(slot0._tf:Find("success_bg"))
	slot0.failedMsgbox = slot26_0(slot0._tf:Find("failed_bg"))
	slot0.furGot = slot0._tf:Find("fur/got")
	slot0.helpBtn = slot0._tf:Find("help")
	slot0._tf:GetComponent(typeof(Image)).sprite = slot0.bgSprite
end

slot0_0.didEnter = function(slot0_1)
	local slot4, slot7, slot2_1, slot3_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.black_white_grid_notice.tip
		})
	end, SFX_PANEL)

	slot0_1.selecteds = {}

	slot2_1 = function(slot0)
		eachChild(slot0, function (slot0)
			local slot1
			if go(slot0).name ~= "text" and go(slot0).activeSelf then
				slot1 = slot0:GetComponent(typeof(Image))
				slot1.color = slot12_0

				table.insert(slot0_1.selecteds, slot1)
			end
		end)
	end

	slot3_1 = function()
		for slot3, slot4 in ipairs(slot0_1.selecteds) do
			slot4.color = Color.New(1, 1, 1, 1)
		end

		slot0_1.selecteds = {}
	end

	slot0_1.btns = {}
	slot0_1.maps = {}
	slot7 = "config_data"

	for slot7, slot8_1 in ipairs(slot0_1.activityVO:getConfig(slot7)) do
		local slot9_1, slot10_1
		slot9_1 = slot16_0[slot8_1]
		slot10_1 = slot0_1.toggleTFs
		slot10_1 = slot10_1:GetChild(slot7 - 1)
		slot0_1.maps[slot8_1] = slot0_1:GetMapVO(slot9_1)

		onButton(slot0_1, slot10_1, function ()
			if slot0_1.id == slot8_1 then
				return
			end

			if slot0_1.mapView and slot0_1.mapView.map:inProcess() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("black_white_grid_switch_tip"))

				return
			end

			slot0_1.id = slot8_1

			slot0_1:loadMap(slot0_1:GetMapVO(slot9_1))

			if #slot0_1.selecteds > 0 then
				slot3_1()
			end

			slot2_1(slot10_1)
		end, SFX_PANEL)

		slot0_1.btns[slot8_1] = slot10_1
	end

	slot4 = slot0_1:GetLastestUnlockMap()

	if slot4 then
		triggerButton(slot4)
	end

	slot0_1:updateBtnsState()
end

slot0_0.updateFur = function(slot0)
	if slot0.furGot then
		slot1 = slot0.activityVO:getConfig("config_data")

		setActive(slot0.furGot, table.contains(slot0.passIds, slot1[#slot1 - 1]))
	end
end

slot0_0.isUnlock = function(slot0, slot1)
	local slot2, slot4, slot7
	slot2 = slot1.unlock[1]
	slot4 = getProxy(ChapterProxy):getChapterById(slot1.unlock[2])
	slot5 = slot4 and slot4:isUnlock() and slot4:isAllAchieve()

	if slot2 ~= 0 then
		slot7 = slot0.passIds
		slot6 = table.contains(slot7, slot2)

		if table.contains(slot7, slot2) then
			slot6 = false
		end
	else
		slot6 = true
	end

	return slot5 and slot6
end

slot0_0.GetLastestUnlockMap = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetMapIndex()

	if slot0.btns[slot1] then
		return slot0.btns[slot1]
	else
		slot2 = nil
		slot3 = 0

		for slot7, slot8 in pairs(slot0.btns) do
			slot3 = slot3 + 1

			if slot0:isUnlock(slot16_0[slot7]) or slot3 == 1 then
				slot2 = slot8
			end
		end

		return slot2
	end
end

slot0_0.updateBtnsState = function(slot0)
	local slot6, slot7
	for slot4, slot5 in pairs(slot0.btns) do
		slot6 = table.contains(slot0.passIds, slot4)
		slot7 = slot0:isUnlock(slot16_0[slot4])

		setActive(slot5:Find("finished"), slot6)
		setActive(slot5:Find("locked"), not slot7)
		setActive(slot5:Find("opening"), not slot6 and slot7)
	end
end

slot0_0.GetMapVO = function(slot0, slot1)
	local slot2, slot3, slot6, slot7, slot8, slot9
	slot2 = nil
	slot3 = table.indexof(slot0.passIds, slot1.id)
	slot6 = {
		highestScore = slot3 and slot0.scores[slot3] or 0,
		isFinished = table.contains(slot0.passIds, slot1.id),
		isUnlock = slot0:isUnlock(slot1)
	}

	if slot0.maps[slot1.id] then
		slot2 = slot0.maps[slot1.id]

		slot2:UpdateData(slot6)
	else
		slot7, slot8, slot9 = slot0:parseMap(slot1)
		slot2 = slot23_0({
			id = slot1.id,
			maps = slot7,
			calcStep = slot8,
			maxCount = slot1.num,
			condition = slot1.condition,
			started = slot9
		})

		slot2:UpdateData(slot6)
	end

	return slot2
end

slot0_0.parseMap = function(slot0, slot1)
	local slot2
	slot2 = PlayerPrefs.GetString("BlackWhiteGridMapData-" .. slot1.id .. "-" .. slot0.player.id, "")

	if not slot2 or slot2 == "" then
		return slot1.map, slot1.num, false
	else
		slot3 = slot2:split("#")

		return loadstring("return " .. slot3[1])(), tonumber(slot3[2]), slot3[3] == "1"
	end
end

slot0_0.SaveMapsData = function(slot0)
	local slot7
	for slot5, slot6 in ipairs(slot0.maps) do
		slot7 = slot6:Serialize()

		if slot7 and slot7 ~= "" then
			PlayerPrefs.SetString("BlackWhiteGridMapData-" .. slot6.id .. "-" .. slot0.player.id, slot7)
		end
	end

	PlayerPrefs.Save()
end

slot0_0.GetMapIndex = function(slot0)
	return PlayerPrefs.GetInt("BlackWhiteGridMapIndex-" .. slot0.player.id, 1)
end

slot0_0.SaveMapIndex = function(slot0)
	PlayerPrefs.SetInt("BlackWhiteGridMapIndex-" .. slot0.player.id, slot0.id or 1)
	PlayerPrefs.Save()
end

slot0_0.loadMap = function(slot0_1, slot1)
	if slot0_1.mapView then
		slot0_1.mapView:Dispose()
	end

	slot0_1.mapView = slot25_0(slot0_1.mapTF, slot1, slot0_1.poolMgr)

	slot0_1.mapView.onFirstFinished = function(slot0, slot1)
		slot0_1:emit(BlackWhiteGridMediator.ON_FINISH, slot0, slot1)
	end

	slot0_1.mapView.onHighestScore = function(slot0, slot1)
		slot0_1:emit(BlackWhiteGridMediator.ON_UPDATE_SCORE, slot0, slot1)
	end

	slot0_1.mapView.onShowResult = function(slot0, slot1, slot2)
		if slot1 >= 0 then
			slot0_1.successMsgbox:Show(slot1, slot2)
		else
			slot0_1.failedMsgbox:Show(slot1, slot2)
		end
	end

	slot1:Init()
end

slot0_0.playStory = function(slot0, slot1)
	local slot2
	slot2 = slot16_0[slot0.mapView.map.id].story

	if slot2 and slot2 ~= "" then
		pg.NewStoryMgr.GetInstance():Play(slot2, slot1, true, true)
	else
		slot1()
	end
end

slot0_0.willExit = function(slot0)
	slot0:SaveMapsData()
	slot0:SaveMapIndex()

	if slot0.mapView then
		slot0.mapView:Dispose()
	end

	slot0.successMsgbox:Dispose()
	slot0.failedMsgbox:Dispose()
	slot0.poolMgr:Dispose()

	slot17_0 = nil
end

return slot0_0
