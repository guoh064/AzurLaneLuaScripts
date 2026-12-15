local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = class("GameRoomRollingView", import("..BaseMiniGameView"))
slot1_0 = "event:/ui/ddldaoshu2"
slot2_0 = "event:/ui/boat_drag"
slot3_0 = "event:/ui/break_out_full"
slot4_0 = "event:/ui/sx-good"
slot5_0 = "event:/ui/sx-perfect"
slot6_0 = "event:/ui/sx-jishu"
slot7_0 = "event:/ui/furnitrue_save"

slot0_0.getUIName = function(slot0)
	return "GameRoomRollingUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot7
	slot1 = slot0_1:GetMGData()
	slot2 = slot0_1:GetMGHubData()
	slot0_1.tplScoreTip = findTF(slot0_1._tf, "tplScoreTip")
	slot0_1.tplRemoveEffect = findTF(slot0_1._tf, "sanxiaoxiaoshi")
	slot0_1.effectUI = findTF(slot0_1._tf, "effectUI")
	slot0_1.tplEffect = findTF(slot0_1._tf, "tplEffect")
	slot0_1.effectPoolTf = findTF(slot0_1._tf, "effectPool")
	slot0_1.effectPool = {}
	slot0_1.effectDatas = {}
	slot0_1.effectTargetPosition = findTF(slot0_1.effectUI, "effectTargetPos").localPosition
	slot0_1.rollingUI = findTF(slot0_1._tf, "rollingUI")
	slot0_1.rollingEffectUI = findTF(slot0_1._tf, "rollingEffectUI")
	slot0_1.tplGrid = findTF(slot0_1._tf, "tplRollingGrid")
	slot0_1.gridPoolTf = findTF(slot0_1._tf, "gridPool")
	slot0_1.gridsPool = {}
	slot0_1.gridDic = {}
	slot0_1.fillGridDic = {}
	slot0_1.startFlag = false
	slot0_1.dragAlphaGrid = RollingBallGrid.New(findTF(slot0_1.rollingUI, "dragAlphaGrid"))
	slot5 = slot0_1.dragAlphaGrid

	setActive(slot5:getTf(), false)

	slot7 = -1
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 0.016666666666666666, slot7)

	for slot7 = 1, RollingBallConst.horizontal do
		slot0_1.gridDic[slot7] = {}
		slot0_1.fillGridDic[slot7] = {}

		for slot11 = 1, RollingBallConst.vertical do
			table.insert(slot0_1.gridDic[slot7], false)
		end
	end

	slot4 = slot0_1._tf
	slot0_1.goodEffect = slot4:Find("sanxiaoGood")
	slot4 = slot0_1._tf
	slot0_1.greatEffect = slot4:Find("sanxiaoGreat")
	slot4 = slot0_1._tf
	slot0_1.perfectEffect = slot4:Find("sanxiaoPerfect")
	slot0_1.caidaiTf = findTF(slot0_1._tf, "zhuanzhu_caidai")

	setActive(slot0_1.caidaiTf, false)

	slot0_1.startUI = findTF(slot0_1._tf, "startUI")

	onButton(slot0_1, findTF(slot0_1.startUI, "btnStart"), function ()
		if not slot0_1.startFlag then
			setActive(slot0_1.startUI, false)
			slot0_1:gameStart()
			slot0_1:openCoinLayer(false)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1.startUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1:getGameRoomData().game_help
		})
	end, SFX_CONFIRM)
	setActive(slot0_1.startUI, true)

	slot0_1.scoreUI = findTF(slot0_1._tf, "scoreUI")
	slot0_1.labelCurScore = findTF(slot0_1.scoreUI, "labelCur")
	slot0_1.labelHigh = findTF(slot0_1.scoreUI, "labelHigh")
	slot0_1.scoreNew = findTF(slot0_1.scoreUI, "new")

	onButton(slot0_1, findTF(slot0_1.scoreUI, "btnEnd"), function ()
		setActive(slot0_1.scoreUI, false)
		setActive(slot0_1.startUI, true)
		slot0_1:openCoinLayer(true)
	end, SFX_CANCEL)
	setActive(slot0_1.scoreUI, false)

	slot0_1.downProgress = findTF(slot0_1._tf, "downProgress")
	slot4 = findTF(slot0_1.downProgress, "Slider")
	slot0_1.downTimeSlider = slot4:GetComponent(typeof(Slider))
	slot0_1.labelGameTime = findTF(slot0_1._tf, "labelGameTime")
	slot0_1.labelGameScore = findTF(slot0_1._tf, "labelGameScore")
	slot0_1.endLess = findTF(slot0_1._tf, "endLess")

	setActive(slot0_1.endLess, true)

	slot0_1.closeUI = findTF(slot0_1._tf, "closeUI")

	setActive(slot0_1.closeUI, false)
	onButton(slot0_1, findTF(slot0_1.closeUI, "btnOk"), function ()
		if not slot0_1.countStart then
			slot0_1.gameTime = 0

			setActive(slot0_1.overLight, false)

			slot0_1.stopFlag = true
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1.closeUI, "btnCancel"), function ()
		setActive(slot0_1.closeUI, false)
	end, SFX_CANCEL)

	slot0_1.overLight = findTF(slot0_1._tf, "overLight")

	setActive(slot0_1.overLight, false)
	onButton(slot0_1, findTF(slot0_1._tf, "btnClose"), function ()
		if not slot0_1.startFlag then
			slot0_1:closeView()
		else
			setActive(slot0_1.closeUI, true)
		end
	end, SFX_CANCEL)
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.showScoreUI = function(slot0, slot1)
	local slot2
	slot2 = getProxy(GameRoomProxy):getRoomScore(slot0:getGameRoomData().id)

	if slot2 < slot1 then
		setActive(slot0.scoreNew, true)
	else
		setActive(slot0.scoreNew, false)
	end

	slot2 = slot1 < slot2 and slot2 or slot1

	setActive(slot0.scoreUI, true)
	setText(slot0.labelCurScore, slot1)
	setText(slot0.labelHigh, slot2)
	slot0:StoreDataToServer({
		slot2
	})
	slot0:SendSuccess(slot1)
end

slot0_0.showCountStart = function(slot0_1, slot1_1)
	local slot3, slot4, slot2_1
	slot2_1 = findTF(slot0_1._tf, "count")

	setActive(slot2_1, true)

	slot0_1.countIndex = 3
	slot0_1.countStart = true
	slot3 = pg.CriMgr.GetInstance()

	slot3:PlaySoundEffect_V3(slot1_0)

	slot3 = function(slot0)
		local slot1_2, slot2_2, slot3_2
		slot1_2 = slot0_1.countIndex
		slot0_1.countIndex = slot0_1.countIndex - 1
		slot2_2 = findTF(slot2_1, "show")
		slot3_2 = GetComponent(slot2_2, typeof(CanvasGroup))

		seriesAsync({
			function (slot0_3)
				local slot1
				GetSpriteFromAtlasAsync(RollingBallConst.ui_atlas, "count_" .. slot1_2, function (slot0)
					setImageSprite(slot2_2, slot0, true)
				end)

				slot1 = LeanTween.value(go(slot2_2), 0, 1, 0.5)
				slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
					slot3_2.alpha = slot0
				end))

				slot1:setOnComplete(System.Action(function ()
					slot0_3()
				end))
			end,
			function (slot0_3)
				local slot1
				slot1 = LeanTween.value(go(slot2_2), 1, 0, 0.5)
				slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
					slot3_2.alpha = slot0
				end))

				slot1:setOnComplete(System.Action(function ()
					slot0_3()
				end))
			end
		}, slot0)
	end

	slot4 = {}

	for slot8 = 1, 3 do
		table.insert(slot4, slot3)
	end

	seriesAsync(slot4, function ()
		slot0_1.countStart = false

		setActive(slot2_1, false)
		slot1_1()
	end)
end

slot0_0.gameStart = function(slot0_1)
	slot0_1.startFlag = true

	seriesAsync({
		function (slot0)
			slot0_1:showCountStart(slot0)
		end,
		function (slot0)
			slot0_1.moveDatas = {}
			slot0_1.selectGrid = nil
			slot0_1.selectEnterGrid = nil
			slot0_1.dragOffsetPos = Vector3(0, 0, 0)
			slot0_1.changeGridsDic = nil
			slot0_1.downTime = RollingBallConst.downTime
			slot0_1.comboAmount = 0
			slot0_1.stopFlag = false
			slot0_1.onBeginDragTime = nil

			if slot0_1:getGameTimes() > 0 then
				slot0_1.gameTime = RollingBallConst.gameTime
			else
				slot0_1.gameTime = RollingBallConst.finishGameTime
			end

			slot0_1.gameTimeReal = Time.realtimeSinceStartup
			slot0_1.gameTimeFlag = true

			setActive(slot0_1.endLess, false)

			slot0_1.gameScore = 0

			slot0_1:firstInitGrid()
			slot0_1:moveGridsBySelfPos(slot0_1.gridDic)
			slot0_1:timerStart()
		end
	}, nil)
end

slot0_0.gameStop = function(slot0)
	slot0:timerStop()
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot7_0)

	for slot4 = #slot0.effectDatas, 1, -1 do
		slot0:returnEffect(slot0.effectDatas[slot4].tf)
		table.remove(slot0.effectDatas, slot4)
	end

	for slot4 = 1, RollingBallConst.horizontal do
		for slot8 = 1, RollingBallConst.vertical do
			if slot0.gridDic[slot4][slot8] then
				slot0.gridDic[slot4][slot8]:setEventActive(false)
			end
		end
	end

	slot0:clearUI()
	slot0:showScoreUI(slot0.gameScore)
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

slot0_0.fallingGridDic = function(slot0_1)
	local slot1, slot11
	slot1 = function(slot0, slot1)
		for slot5 = slot1 + 1, RollingBallConst.vertical do
			if slot0_1.gridDic[slot0][slot5] then
				return slot5
			end
		end

		return 0
	end

	for slot5 = 1, RollingBallConst.horizontal do
		for slot9 = 1, RollingBallConst.vertical do
			if not slot0_1.gridDic[slot5][slot9] and RollingBallConst.vertical - slot9 > 0 then
				slot11 = slot1(slot5, slot9)

				if slot11 > 0 then
					slot0_1.gridDic[slot5][slot11] = false
					slot0_1.gridDic[slot5][slot9] = slot0_1.gridDic[slot5][slot11]

					slot0_1.gridDic[slot5][slot9]:setPosData(slot5, slot9)
				end
			end
		end
	end
end

slot0_0.firstInitGrid = function(slot0)
	local slot9
	for slot4 = 1, RollingBallConst.horizontal do
		slot0.fillGridDic[slot4] = {}

		for slot8 = 1, RollingBallConst.vertical do
			if not slot0.gridDic[slot4][slot8] then
				slot9 = {}

				if slot4 > 2 and slot0.gridDic[slot4 - 2][slot8]:getType() == slot0.gridDic[slot4 - 1][slot8]:getType() then
					table.insert(slot9, slot0.gridDic[slot4 - 2][slot8]:getType())
				end

				if slot8 > 2 and slot0.gridDic[slot4][slot8 - 2]:getType() == slot0.gridDic[slot4][slot8 - 1]:getType() then
					table.insert(slot9, slot0.gridDic[slot4][slot8 - 2]:getType())
				end

				slot10 = slot0:createGrid(slot0:getRandomType(slot9), slot4, slot8)
				slot0.gridDic[slot4][slot8] = slot10

				slot0:setFillGridPosition(slot10, slot4, #slot0.fillGridDic[slot4])
				table.insert(slot0.fillGridDic[slot4], slot10)
			end
		end
	end
end

slot0_0.fillEmptyGrid = function(slot0)
	for slot4 = 1, RollingBallConst.horizontal do
		slot0.fillGridDic[slot4] = {}

		for slot8 = 1, RollingBallConst.vertical do
			if not slot0.gridDic[slot4][slot8] then
				slot9 = slot0:createGrid(slot0:getRandomType(), slot4, slot8)
				slot0.gridDic[slot4][slot8] = slot9

				slot0:setFillGridPosition(slot9, slot4, #slot0.fillGridDic[slot4])
				table.insert(slot0.fillGridDic[slot4], slot9)
			end
		end
	end
end

slot0_0.setFillGridPosition = function(slot0, slot1, slot2, slot3)
	slot1:setPosition((slot2 - 1) * RollingBallConst.grid_width, (RollingBallConst.vertical + slot3) * RollingBallConst.grid_height)
end

slot0_0.onTimer = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot2_1
	for slot4 = #slot0_1.moveDatas, 1, -1 do
		slot5 = slot0_1.moveDatas[slot4]
		slot6 = slot5.grid
		slot7 = slot6:getPosition().x
		slot8 = slot6:getPosition().y
		slot9 = slot5.endX
		slot10 = slot5.endY

		if slot7 == slot9 and slot8 == slot10 then
			slot6:setEventActive(true)
			table.remove(slot0_1.moveDatas, slot4)
		else
			slot11, slot12 = nil

			if math.abs(slot9 - slot7) < RollingBallConst.moveSpeed or slot9 == slot7 then
				slot11 = slot9 - slot7
			elseif slot7 < slot9 then
				slot11 = RollingBallConst.moveSpeed
			elseif slot9 < slot7 then
				slot11 = -RollingBallConst.moveSpeed
			end

			if math.abs(slot10 - slot8) < RollingBallConst.moveSpeed or slot8 == slot10 then
				slot12 = 0
				slot8 = slot10
			elseif slot8 < slot10 then
				slot12 = RollingBallConst.moveSpeed
			elseif slot10 < slot8 then
				slot12 = -RollingBallConst.moveSpeed
			end

			slot6:setPosition(slot7 + slot11, slot8 + slot12)
		end
	end

	for slot4 = #slot0_1.effectDatas, 1, -1 do
		slot5 = slot0_1.effectDatas[slot4]
		slot6 = slot5.tf.localPosition
		slot5.ax = (slot0_1.effectTargetPosition.x - slot6.x) * 0.002
		slot5.ay = (slot0_1.effectTargetPosition.y - slot6.y) * 0.002
		slot5.vx = slot5.vx + slot5.ax
		slot5.vy = slot5.vy + slot5.ay
		slot6.x = slot6.x + slot5.vx
		slot6.y = slot6.y + slot5.vy
		slot5.tf.localPosition = slot6

		if slot6.x < slot0_1.effectTargetPosition.x then
			slot0_1:returnEffect(slot5.tf)
			table.remove(slot0_1.effectDatas, slot4)
		end
	end

	if slot0_1.onBeginDragTime and slot0_1.downTime > 0 then
		slot0_1.downTime = slot0_1.downTime - (Time.realtimeSinceStartup - slot0_1.onBeginDragTime) * 1000
		slot0_1.onBeginDragTime = Time.realtimeSinceStartup

		if slot0_1.downTime <= 0 then
			slot0_1.downTime = 0

			if slot0_1.selectGrid then
				slot2_1 = slot0_1.selectGrid

				slot2_1:onEndDrag()
				slot0_1:onGridUp(slot2_1)
				slot2_1:addUpCallback(function (slot0, slot1)
					slot0_1:onGridUp(slot2_1)
				end)
				slot2_1:addDragCallback(function (slot0, slot1)
					slot0_1:onGridDrag(slot2_1, slot0, slot1)
				end)
			end
		end
	end

	slot0_1.downTimeSlider.value = slot0_1.downTime / RollingBallConst.downTime

	if slot0_1.gameTimeFlag and slot0_1.gameTime > 0 and not isActive(slot0_1.closeUI) then
		slot0_1.gameTime = slot0_1.gameTime - (Time.realtimeSinceStartup - slot0_1.gameTimeReal) * 1000

		if slot0_1.gameTime > 0 and slot0_1.gameTime <= 8000 and not isActive(slot0_1.overLight) then
			setActive(slot0_1.overLight, true)
		end

		if slot0_1.gameTime <= 0 then
			slot0_1.gameTime = 0

			setActive(slot0_1.overLight, false)

			slot0_1.stopFlag = true
		end
	end

	slot0_1.gameTimeReal = Time.realtimeSinceStartup
	slot1 = math.floor(slot0_1.gameTime / 60000)

	if slot1 < 10 then
		slot1 = "0" .. slot1 or slot1
	end

	slot2 = math.floor(slot0_1.gameTime % 60000 / 1000)

	if slot2 < 10 then
		slot2_1 = "0" .. slot2 or slot2
	end

	slot3 = math.floor(math.floor(slot0_1.gameTime % 1000) / 10)

	if slot3 < 10 then
		slot3 = "0" .. slot3 or slot3
	end

	setText(slot0_1.labelGameTime, slot1 .. ":" .. slot2 .. ":" .. slot3)

	if #slot0_1.moveDatas == 0 then
		if slot0_1.stopFlag then
			slot0_1:gameStop()

			return
		end

		if slot0_1.checkSuccesFlag then
			slot0_1.checkSuccesFlag = false

			slot0_1:checkSuccessGrid()
		end

		if slot0_1.isMoveing then
			slot0_1.isMoveing = false
		end
	elseif not slot0_1.isMoveing then
		slot0_1.isMoveing = true
	end
end

slot0_0.moveGridsByChangeDic = function(slot0)
	local slot5, slot10
	slot0.moveDatas = {}

	for slot4 = 1, #slot0.changeGridsDic do
		slot5 = slot0.changeGridsDic[slot4]

		for slot9 = 1, #slot5 do
			slot10 = slot5[slot9]

			if slot10.grid ~= slot0.selectGrid then
				slot0:moveGridToPos(slot10.grid, slot10.posX, slot10.posY)
			end
		end
	end

	if #slot0.moveDatas > 0 then
		slot0:timerStart()
	end
end

slot0_0.moveGridsBySelfPos = function(slot0, slot1, slot2)
	local slot11
	slot0.moveDatas = {}

	for slot6 = 1, #slot1 do
		for slot10 = 1, #slot1[slot6] do
			slot11 = slot1[slot6][slot10]

			if slot11 and slot11 ~= slot2 then
				slot0:moveGridToPos(slot11, slot11:getPosData())
			end
		end
	end

	if #slot0.moveDatas > 0 then
		slot0:timerStart()
	end
end

slot0_0.moveGridToPos = function(slot0, slot1, slot2, slot3)
	local slot6, slot7
	slot4 = slot1:getPosition().x
	slot5 = slot1:getPosition().y
	slot6 = (slot2 - 1) * RollingBallConst.grid_width
	slot7 = (slot3 - 1) * RollingBallConst.grid_height

	if math.floor(slot6) == math.floor(slot2) and math.floor(slot7) == math.floor(slot3) then
		return
	end

	slot1:setEventActive(false)
	table.insert(slot0.moveDatas, {
		grid = slot1,
		endX = slot6,
		endY = slot7
	})
end

slot0_0.updateMoveGridDic = function(slot0)
	local slot5, slot10
	for slot4 = 1, #slot0.changeGridsDic do
		slot5 = slot0.changeGridsDic[slot4]

		for slot9 = 1, #slot5 do
			slot10 = slot5[slot9]

			if slot10.grid then
				slot10.grid:setPosData(slot10.posX, slot10.posY)
			end
		end
	end

	slot0:sortGridDic()
end

slot0_0.sortGridDic = function(slot0)
	local slot2, slot11, slot12, slot1_1
	slot1_1 = {}

	slot2 = function(slot0, slot1)
		local slot6, slot7
		for slot5 = 1, #slot1_1 do
			slot6, slot7 = slot1_1[slot5]:getPosData()

			if slot6 == slot0 and slot7 == slot1 then
				return table.remove(slot1_1, slot5)
			end
		end

		return nil
	end

	for slot6 = 1, #slot0.gridDic do
		for slot10 = 1, #slot0.gridDic[slot6] do
			slot12 = nil

			if slot0.gridDic[slot6][slot10] ~= slot6 or slot12 ~= slot10 then
				table.insert(slot1_1, slot0.gridDic[slot6][slot10])

				slot0.gridDic[slot6][slot10] = false
			end
		end
	end

	for slot6 = 1, #slot0.gridDic do
		for slot10 = 1, #slot0.gridDic[slot6] do
			if slot0.gridDic[slot6][slot10] == false then
				slot11 = slot2(slot6, slot10)

				assert(slot11 ~= nil, "异常，位置x:" .. slot6 .. "y:" .. slot10 .. "处珠子不存在，考虑是否在交换位置时设置了错误的格子数据")

				slot0.gridDic[slot6][slot10] = slot11
			end
		end
	end
end

slot0_0.checkSuccessGrid = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = nil

	slot0_1:updateRemoveFlag()

	slot0_1.gameTimeFlag = false
	slot2_1 = {}

	seriesAsync({
		function (slot0)
			local slot9, slot10, slot11, slot12
			for slot4 = 1, RollingBallConst.horizontal do
				for slot8 = 1, RollingBallConst.vertical do
					slot9 = slot0_1.gridDic[slot4][slot8]

					slot9:setEventActive(false)

					if slot9:getRemoveFlagV() or slot9:getRemoveFlagH() then
						slot10 = slot9:getRemoveId()
						slot11, slot12 = slot9:getPosData()

						if not slot2_1[slot10] then
							slot2_1[slot10] = {
								amount = 0,
								posList = {}
							}
						end

						slot2_1[slot10].amount = slot2_1[slot10].amount + 1

						table.insert(slot2_1[slot10].posList, {
							x = slot11,
							y = slot12
						})
						slot0_1:returnGrid(slot9)

						slot0_1.gridDic[slot4][slot8] = false

						if not slot1_1 then
							slot1_1 = true
						end
					end
				end
			end

			slot0()
		end,
		function (slot0_2)
			if slot1_1 then
				LeanTween.delayedCall(go(slot0_1.rollingUI), 0.2, System.Action(function ()
					slot0_2()
				end))
				slot0_1:updateScore(slot2_1)
				slot0_1:updateCombo()
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)
			else
				slot0_1.comboAmount = 0

				slot0_2()
			end
		end,
		function (slot0)
			if not slot0_1.stopFlag then
				slot0_1:fallingGridDic()
				slot0_1:fillEmptyGrid()
				slot0_1:moveGridsBySelfPos(slot0_1.gridDic, nil)

				if slot1_1 then
					slot0_1.checkSuccesFlag = true
				end
			end

			slot0()
		end
	}, function ()
		slot0_1.gameTimeFlag = true
	end)
end

slot0_0.updateCombo = function(slot0_1)
	setActive(slot0_1.goodEffect, false)
	setActive(slot0_1.greatEffect, false)
	setActive(slot0_1.perfectEffect, false)

	if slot0_1.comboAmount == 2 then
		setActive(slot0_1.goodEffect, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_0)
	elseif slot0_1.comboAmount == 3 then
		setActive(slot0_1.greatEffect, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_0)
	elseif slot0_1.comboAmount >= 4 then
		setActive(slot0_1.perfectEffect, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot5_0)
	end

	if slot0_1.comboAmount > 1 then
		if LeanTween.isTweening(go(slot0_1.caidaiTf)) then
			LeanTween.cancel(go(slot0_1.caidaiTf))
		end

		LeanTween.delayedCall(go(slot0_1.caidaiTf), 3, System.Action(function ()
			setActive(slot0_1.caidaiTf, false)
		end))
		setActive(slot0_1.caidaiTf, true)
	end
end

slot0_0.updateScore = function(slot0_1, slot1)
	local slot2, slot9, slot10, slot3_1
	for slot5, slot6 in pairs(slot1) do
		slot0_1.comboAmount = slot0_1.comboAmount + 1
	end

	slot2 = 10 * slot0_1.comboAmount
	slot3_1 = 0

	for slot7, slot8 in pairs(slot1) do
		slot9 = nil
		slot9 = slot8.amount == 3 and 1 or slot8.amount == 4 and 1.5 or 2
		slot3_1 = slot3_1 + slot2 * slot9 * slot8.amount
		slot10 = slot2 * slot9

		for slot14 = 1, #slot8.posList do
			slot0_1:addGridScoreTip(slot8.posList[slot14], slot10)
			slot0_1:addRemoveEffect(slot8.posList[slot14])
		end
	end

	LeanTween.delayedCall(go(slot0_1.labelGameScore), 0.2, System.Action(function ()
		local slot1_2
		if LeanTween.isTweening(go(slot0_1.labelGameScore)) then
			LeanTween.cancel(go(slot0_1.labelGameScore))
		end

		slot1_2 = slot0_1.gameScore + slot3_1

		LeanTween.value(go(slot0_1.labelGameScore), slot0_1.gameScore, slot1_2, 1.7):setOnUpdate(System.Action_float(function (slot0)
			setText(slot0_1.labelGameScore, math.floor(slot0))
		end)):setOnComplete(System.Action(function ()
			setText(slot0_1.labelGameScore, slot1_2)
		end))

		slot0_1.gameScore = slot1_2

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot6_0)
	end))
end

slot0_0.updateRemoveFlag = function(slot0)
	for slot4 = 1, RollingBallConst.horizontal do
		for slot8 = 1, RollingBallConst.vertical do
			slot0:checkGridRemove(slot0.gridDic[slot4][slot8], slot4, slot8)
		end
	end
end

slot0_0.checkGridRemove = function(slot0, slot1, slot2, slot3)
	local slot4, slot7
	if not slot1:getRemoveFlagH() and slot2 < RollingBallConst.horizontal - 1 then
		slot4 = 0
		slot5 = true
		slot6 = nil
		slot7 = {}

		for slot11 = slot2, RollingBallConst.horizontal do
			if slot1:getType() == slot0.gridDic[slot11][slot3]:getType() and slot5 then
				slot4 = slot4 + 1

				table.insert(slot7, slot0.gridDic[slot11][slot3])

				if slot0.gridDic[slot11][slot3]:getRemoveId() then
					slot6 = slot0.gridDic[slot11][slot3]:getRemoveId()
				end
			else
				slot5 = false
			end
		end

		if slot4 and slot4 >= 3 then
			slot6 = slot6 or slot0:getGridRemoveId()

			for slot11 = 1, #slot7 do
				slot7[slot11]:setRemoveFlagH(true, slot6)
			end
		end
	end

	if not slot1:getRemoveFlagV() and slot3 < RollingBallConst.vertical - 1 then
		slot4 = 0
		slot5 = true
		slot6 = nil
		slot7 = {}

		for slot11 = slot3, RollingBallConst.vertical do
			if slot1:getType() == slot0.gridDic[slot2][slot11]:getType() and slot5 then
				slot4 = slot4 + 1

				table.insert(slot7, slot0.gridDic[slot2][slot11])

				if slot0.gridDic[slot2][slot11]:getRemoveId() then
					slot6 = slot0.gridDic[slot2][slot11]:getRemoveId()
				end
			else
				slot5 = false
			end
		end

		if slot4 and slot4 >= 3 then
			slot6 = slot6 or slot0:getGridRemoveId()

			for slot11 = 1, #slot7 do
				slot7[slot11]:setRemoveFlagV(true, slot6)
			end
		end
	end
end

slot0_0.onGridDown = function(slot0, slot1)
	if slot0.isMoveing or slot0.selectGrid or #slot0.moveDatas > 0 then
		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)

	slot0.selectGrid = slot1

	slot0.selectGrid:getTf():SetAsLastSibling()
end

slot0_0.onGridUp = function(slot0, slot1)
	slot0.selectGrid = nil

	if slot0.changeGridsDic then
		slot0:updateMoveGridDic()

		slot0.changeGridsDic = nil
	end

	slot0:clearDragAlpha()

	slot0.onBeginDragTime = nil

	slot0:moveGridsBySelfPos(slot0.gridDic, nil)

	slot0.checkSuccesFlag = true
	slot0.downTime = RollingBallConst.downTime
end

slot0_0.checkChangePos = function(slot0, slot1)
	slot2, slot3 = slot1:getPosData()
	slot4, slot5 = slot0.selectGrid:getPosData()

	if slot1 == slot0.selectGrid or slot4 ~= slot2 and slot5 ~= slot3 then
		slot0:moveGridsBySelfPos(slot0.gridDic, slot0.selectGrid)

		slot0.selectEnterGrid = nil
		slot0.changeGridsDic = nil
		slot0.changePosY = nil
		slot0.changePosX = nil
	else
		if slot0.changePosX == slot2 and slot0.changePosY == slot3 then
			return
		end

		slot0.changePosY = slot3
		slot0.changePosX = slot2

		slot0:updateEnterGrid(slot0.changePosX, slot0.changePosY)
		slot0:moveGridsByChangeDic()
	end
end

slot0_0.onGridBeginDrag = function(slot0, slot1, slot2, slot3)
	if slot0.isMoveing or not slot0.selectGrid or slot1 ~= slot0.selectGrid then
		return
	end

	slot0.onBeginDragTime = Time.realtimeSinceStartup
	slot0.downTime = RollingBallConst.downTime
	slot4 = slot0.selectGrid:getTf()
	slot5, slot6 = slot0.selectGrid:getPosData()

	slot0:setDragAlpha(slot5, slot6, slot0.selectGrid:getType())

	slot0.changePosY = nil
	slot0.changePosX = nil
	slot0.dragOffsetPos.x = slot3.position.x - slot4.transform.localPosition.x
	slot0.dragOffsetPos.y = slot3.position.y - slot4.transform.localPosition.y
end

slot0_0.onGridDrag = function(slot0, slot1, slot2, slot3)
	local slot6, slot7, slot8, slot13, slot14
	if not slot0.selectGrid or slot1 ~= slot0.selectGrid then
		return
	end

	if not slot0.uiCam then
		slot0.uiCam = GameObject.Find("UICamera"):GetComponent("Camera")
	end

	slot5 = slot0.rollingUI:InverseTransformPoint(slot0.uiCam:ScreenToWorldPoint(slot3.position))
	slot6 = slot5.x - RollingBallConst.grid_width / 2
	slot7 = slot5.y - RollingBallConst.grid_height / 2

	if slot6 < 0 then
		slot6 = 0
	end

	if slot7 < 0 then
		slot7 = 0
	end

	if slot6 > (RollingBallConst.horizontal - 1) * RollingBallConst.grid_width then
		slot6 = (RollingBallConst.horizontal - 1) * RollingBallConst.grid_width
	end

	if slot7 > (RollingBallConst.vertical - 1) * RollingBallConst.grid_height then
		slot7 = (RollingBallConst.vertical - 1) * RollingBallConst.grid_height
	end

	slot0.selectGrid:changePosition(slot6, slot7)

	slot8 = slot0:getGridByPosition(slot0.selectGrid:getPosition())

	if slot8 and slot8 ~= slot0.selectGrid then
		slot9, slot10 = slot8:getPosData()
		slot11, slot12 = slot0.selectGrid:getPosData()
		slot13 = slot9 - slot11
		slot14 = slot10 - slot12

		if math.abs(slot13) + math.abs(slot14) == 1 then
			slot0:updateMove(slot9, slot10)
		elseif math.abs(slot14) < math.abs(slot13) then
			if slot13 > 0 then
				slot9 = slot11 + 1
			end

			if slot13 < 0 then
				slot9 = slot11 - 1
			end

			slot0:updateMove(slot9, slot12)
		else
			if slot14 > 0 then
				slot10 = slot12 + 1
			end

			if slot14 < 0 then
				slot10 = slot12 - 1
			end

			slot0:updateMove(slot11, slot10)
		end
	end
end

slot0_0.updateMove = function(slot0, slot1, slot2)
	if RollingBallConst.horizontal < slot1 or RollingBallConst.vertical < slot2 then
		return
	end

	slot0:changeDragGrid(slot1, slot2)
	slot0:updateMoveGridDic()

	slot0.changeGridsDic = nil

	slot0:moveGridsBySelfPos(slot0.gridDic, slot0.selectGrid)
	slot0:setDragAlpha(slot1, slot2, slot0.selectGrid:getType())
end

slot0_0.getGridByPosition = function(slot0, slot1)
	local slot2, slot3
	slot2 = math.floor((slot1.x + RollingBallConst.grid_width / 2) / RollingBallConst.grid_width) + 1
	slot3 = math.floor((slot1.y + RollingBallConst.grid_height / 2) / RollingBallConst.grid_height) + 1

	if slot2 >= 1 and slot2 <= RollingBallConst.horizontal and slot3 >= 1 and slot3 <= RollingBallConst.vertical then
		return slot0.gridDic[slot2][slot3]
	end

	return nil
end

slot0_0.updateEnterGrid = function(slot0, slot1, slot2)
	slot3, slot4 = slot0.selectGrid:getPosData()
	slot0.changeGridsDic = {}

	for slot8 = 1, #slot0.gridDic do
		slot0.changeGridsDic[slot8] = {}

		for slot12 = 1, #slot0.gridDic[slot8] do
			if slot8 ~= slot3 and slot12 ~= slot4 then
				table.insert(slot0.changeGridsDic[slot8], {
					grid = slot0.gridDic[slot8][slot12],
					posX = slot8,
					posY = slot12
				})
			elseif slot8 == slot3 and slot12 == slot4 then
				table.insert(slot0.changeGridsDic[slot8], {
					grid = slot0.gridDic[slot8][slot12],
					posX = slot1,
					posY = slot2
				})
			elseif slot8 == slot3 then
				if slot4 < slot12 and slot12 <= slot2 then
					table.insert(slot0.changeGridsDic[slot8], {
						grid = slot0.gridDic[slot8][slot12],
						posX = slot8,
						posY = slot12 - 1
					})
				elseif slot12 < slot4 and slot2 <= slot12 then
					table.insert(slot0.changeGridsDic[slot8], {
						grid = slot0.gridDic[slot8][slot12],
						posX = slot8,
						posY = slot12 + 1
					})
				else
					table.insert(slot0.changeGridsDic[slot8], {
						grid = slot0.gridDic[slot8][slot12],
						posX = slot8,
						posY = slot12
					})
				end
			elseif slot12 == slot4 then
				if slot3 < slot8 and slot8 <= slot1 then
					table.insert(slot0.changeGridsDic[slot8], {
						grid = slot0.gridDic[slot8][slot12],
						posX = slot8 - 1,
						posY = slot12
					})
				elseif slot8 < slot3 and slot1 <= slot8 then
					table.insert(slot0.changeGridsDic[slot8], {
						grid = slot0.gridDic[slot8][slot12],
						posX = slot8 + 1,
						posY = slot12
					})
				else
					table.insert(slot0.changeGridsDic[slot8], {
						grid = slot0.gridDic[slot8][slot12],
						posX = slot8,
						posY = slot12
					})
				end
			end
		end
	end
end

slot0_0.changeDragGrid = function(slot0, slot1, slot2)
	slot3, slot4 = slot0.selectGrid:getPosData()
	slot0.changeGridsDic = {}

	for slot8 = 1, #slot0.gridDic do
		slot0.changeGridsDic[slot8] = {}

		for slot12 = 1, #slot0.gridDic[slot8] do
			if slot8 == slot1 and slot12 == slot2 then
				table.insert(slot0.changeGridsDic[slot8], {
					grid = slot0.gridDic[slot8][slot12],
					posX = slot3,
					posY = slot4
				})
			elseif slot8 == slot3 and slot12 == slot4 then
				table.insert(slot0.changeGridsDic[slot8], {
					grid = slot0.gridDic[slot8][slot12],
					posX = slot1,
					posY = slot2
				})
			else
				table.insert(slot0.changeGridsDic[slot8], {
					grid = slot0.gridDic[slot8][slot12],
					posX = slot8,
					posY = slot12
				})
			end
		end
	end
end

slot0_0.createGrid = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot4_1
	slot4_1 = nil
	slot5 = #slot0_1.gridsPool

	if #slot0_1.gridsPool > 0 then
		slot4_1 = table.remove(slot0_1.gridsPool, 1)
	else
		slot4_1 = RollingBallGrid.New(tf(Instantiate(slot0_1.tplGrid)))

		slot4_1:addDownCallback(function (slot0, slot1)
			slot0_1:onGridDown(slot4_1)
		end)
		slot4_1:addUpCallback(function (slot0, slot1)
			slot0_1:onGridUp(slot4_1)
		end)
		slot4_1:addBeginDragCallback(function (slot0, slot1)
			slot0_1:onGridBeginDrag(slot4_1, slot0, slot1)
		end)
		slot4_1:addDragCallback(function (slot0, slot1)
			slot0_1:onGridDrag(slot4_1, slot0, slot1)
		end)
		setActive(slot4_1:getTf(), true)
	end

	slot4_1:setParent(slot0_1.rollingUI)
	slot4_1:setType(slot1)
	slot4_1:setPosData(slot2, slot3)

	return slot4_1
end

slot0_0.setDragAlpha = function(slot0, slot1, slot2, slot3)
	slot0.dragAlphaGrid:setPosition((slot1 - 1) * RollingBallConst.grid_width, (slot2 - 1) * RollingBallConst.grid_height)
	slot0.dragAlphaGrid:setType(slot3)
	setActive(slot0.dragAlphaGrid:getTf(), true)
end

slot0_0.clearDragAlpha = function(slot0)
	setActive(slot0.dragAlphaGrid:getTf(), false)
end

slot0_0.returnGrid = function(slot0, slot1)
	slot0:removeGrid(slot1)
	slot1:clearData()
	slot1:setParent(slot0.gridPoolTf)
	slot1:setEventActive(false)
	table.insert(slot0.gridsPool, slot1)
end

slot0_0.removeGrid = function(slot0, slot1)
	slot2, slot3 = slot1:getPosData()

	if not slot0.gridDic[slot2][slot3] then
		slot0.gridDic[slot2][slot3] = false
	end
end

slot0_0.getRandomType = function(slot0, slot1)
	local slot2
	if slot1 then
		slot2 = {}

		for slot6 = 1, RollingBallConst.grid_type_amount do
			if not table.contains(slot1, slot6) then
				table.insert(slot2, slot6)
			end
		end

		return slot2[math.random(1, #slot2)]
	end

	return math.random(1, RollingBallConst.grid_type_amount)
end

slot0_0.addGridScoreTip = function(slot0_1, slot1, slot2)
	local slot7, slot8, slot5_1
	slot5_1 = slot0_1:getScoreTip()
	slot7 = (slot1.y - 1) * RollingBallConst.grid_height
	slot5_1.localPosition = Vector3((slot1.x - 1) * RollingBallConst.grid_width, slot7, 0)

	setText(findTF(slot5_1, "text"), "+" .. slot2)

	slot8 = LeanTween.moveLocalY(go(slot5_1), slot7 + 30, 0.5)

	slot8:setOnComplete(System.Action(function ()
		slot0_1:returnScoreTip(slot5_1)
	end))
end

slot0_0.addRemoveEffect = function(slot0_1, slot1)
	local slot4_1
	slot4_1 = slot0_1:getRemoveEffect()
	slot4_1.localPosition = Vector3((slot1.x - 1) * RollingBallConst.grid_width + 50, (slot1.y - 1) * RollingBallConst.grid_height + 50, -350)

	LeanTween.delayedCall(go(slot4_1), 0.7, System.Action(function ()
		slot0_1:returnRemoveEffect(slot4_1)
	end))
end

slot0_0.getRemoveEffect = function(slot0)
	local slot1
	if not slot0.removeEffectPool then
		slot0.removeEffectPool = {}
		slot0.removeEffects = {}
	end

	slot1 = nil

	if #slot0.removeEffectPool > 1 then
		slot1 = table.remove(slot0.removeEffectPool, #slot0.removeEffectPool)
	else
		slot1 = tf(Instantiate(slot0.tplRemoveEffect))

		setParent(slot1, slot0.rollingEffectUI, false)
		table.insert(slot0.removeEffects, slot1)
	end

	setActive(slot1, true)

	return slot1
end

slot0_0.returnRemoveEffect = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.removeEffectPool, slot1)
end

slot0_0.getScoreTip = function(slot0)
	local slot1
	if not slot0.scoreTipPool then
		slot0.scoreTipPool = {}
		slot0.scoreTips = {}
	end

	slot1 = nil

	if #slot0.scoreTipPool > 1 then
		slot1 = table.remove(slot0.scoreTipPool, #slot0.scoreTipPool)
	else
		slot1 = tf(Instantiate(slot0.tplScoreTip))

		setParent(slot1, slot0.rollingEffectUI, false)
		table.insert(slot0.scoreTips, slot1)
	end

	setActive(slot1, true)

	return slot1
end

slot0_0.returnScoreTip = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.scoreTipPool, slot1)
end

slot0_0.addEffect = function(slot0, slot1)
	local slot2
	slot2 = slot0.effectUI:InverseTransformPoint(slot1)
	slot3 = slot0:getEffect()

	setParent(slot3, slot0.effectUI, false)
	setActive(slot3, true)

	slot3.localPosition = slot2

	table.insert(slot0.effectDatas, {
		vx = 2,
		ax = 0,
		ay = 0,
		vy = 2,
		tf = slot3
	})
end

slot0_0.clearUI = function(slot0)
	slot0.moveDatas = {}
	slot0.startFlag = false
	slot0.stopFlag = false

	setText(slot0.labelGameScore, "0000")
	setText(slot0.labelGameTime, "")
	setActive(slot0.endLess, true)

	slot0.downTimeSlider.value = 1

	setActive(slot0.closeUI, false)
	setActive(slot0.overLight, false)
	slot0:clearDragAlpha()

	for slot4 = #slot0.effectDatas, 1, -1 do
		slot0:returnEffect(slot0.effectDatas[slot4].tf)
		table.remove(slot0.effectDatas, slot4)
	end

	for slot4 = 1, RollingBallConst.horizontal do
		for slot8 = 1, RollingBallConst.vertical do
			if slot0.gridDic[slot4][slot8] then
				slot0:returnGrid(slot0.gridDic[slot4][slot8])

				slot0.gridDic[slot4][slot8] = false
			end
		end
	end
end

slot0_0.getEffect = function(slot0)
	if #slot0.effectPool > 0 then
		return table.remove(slot0.effectPool, #slot0.effectPool)
	end

	return tf(Instantiate(slot0.tplEffect))
end

slot0_0.returnEffect = function(slot0, slot1)
	SetParent(slot1, slot0.effectPoolTf, false)
	table.insert(slot0.effectPool, slot1)
end

slot0_0.getGridRemoveId = function(slot0)
	if not slot0.removeId then
		slot0.removeId = 0
	end

	slot0.removeId = slot0.removeId + 1

	return tostring(slot0.removeId)
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.startFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	if LeanTween.isTweening(go(slot0.caidaiTf)) then
		LeanTween.cancel(go(slot0.caidaiTf))
	end

	if LeanTween.isTweening(go(slot0.labelGameScore)) then
		LeanTween.cancel(go(slot0.labelGameScore))
	end

	if LeanTween.isTweening(go(slot0.rollingUI)) then
		LeanTween.cancel(go(slot0.rollingUI))
	end

	if slot0.scoreTips then
		for slot4 = 1, #slot0.scoreTips do
			if LeanTween.isTweening(go(slot0.scoreTips[slot4])) then
				LeanTween.cancel(go(slot0.scoreTips[slot4]))
			end
		end
	end

	if slot0.removeEffects then
		for slot4 = 1, #slot0.removeEffects do
			if LeanTween.isTweening(go(slot0.removeEffects[slot4])) then
				LeanTween.cancel(go(slot0.removeEffects[slot4]))
			end
		end
	end

	slot0.timer = nil
end

return slot0_0
