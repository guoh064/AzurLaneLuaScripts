slot0 = class("WatermelonGamingUI")

slot0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot4
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._gameVo = slot3
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "time")
	slot0_1.touchUI = findTF(slot0_1._gameUI, "touch")
	slot0_1.touchEvent = GetComponent(slot0_1.touchUI, typeof(EventTriggerListener))
	slot4 = GameObject.Find("UICamera")
	slot0_1.uiCam = slot4:GetComponent("Camera")
	slot4 = slot0_1.touchEvent

	slot4:AddPointDownFunc(function (slot0, slot1)
		slot0_1._event:emit(WatermelonGameEvent.CLICK_MOVE, {
			pos = slot0_1.uiCam:ScreenToWorldPoint(slot1.position),
			callback = function (slot0)
				slot0_1.startDrag = slot0
			end
		})
	end)

	slot4 = slot0_1.touchEvent

	slot4:AddPointUpFunc(function (slot0, slot1)
		local slot2
		slot2 = slot0_1.uiCam:ScreenToWorldPoint(slot1.position)

		if slot0_1.startDrag then
			slot0_1._event:emit(WatermelonGameEvent.CLICK_DOWN, slot2)
		end
	end)

	slot4 = slot0_1.touchEvent

	slot4:AddDragFunc(function (slot0, slot1)
		if slot0_1.startDrag then
			slot0_1._event:emit(WatermelonGameEvent.CLICK_MOVE, {
				pos = slot0_1.uiCam:ScreenToWorldPoint(slot1.position)
			})
		end
	end)
	onButton(slot0_1._event, slot0_1.btnBack, function ()
		if not slot0_1._gameVo.startSettlement then
			slot0_1._event:emit(WatermelonGameEvent.PAUSE_GAME, true)
			slot0_1._event:emit(WatermelonGameEvent.OPEN_LEVEL_UI)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		if not slot0_1._gameVo.startSettlement then
			slot0_1._event:emit(WatermelonGameEvent.PAUSE_GAME, true)
			slot0_1._event:emit(WatermelonGameEvent.OPEN_PAUSE_UI)
		end
	end, SFX_CONFIRM)

	slot0_1.direct = Vector2(0, 0)
	slot0_1.joyStick = MiniGameJoyStick.New(findTF(slot0_1._gameUI, "joyStick"))
	slot4 = slot0_1.joyStick

	slot4:setActiveCallback(function (slot0)
	end)

	slot0_1.btnDown = findTF(slot0_1._gameUI, "down")

	onButton(slot0_1._event, slot0_1.btnDown, function ()
		slot0_1._event:emit(WatermelonGameEvent.CLICK_DOWN)
	end, SFX_CONFIRM)

	slot0_1.scoreHigh = findTF(slot0_1._gameUI, "score/high")
	slot0_1.scoreCurrent = findTF(slot0_1._gameUI, "score/current")
	slot0_1.nextBall = findTF(slot0_1._gameUI, "next/ball")
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	local slot1
	slot0.subGameStepTime = 0

	slot0:show(true)

	slot1 = getProxy(MiniGameProxy):GetHighScore(slot0._gameVo.gameId)

	setText(slot0.scoreHigh, slot1 and #slot1 > 0 and slot1[1] or 0)
	setText(slot0.scoreCurrent, 0)
	slot0:setChildVisible(slot0.nextBall, false)
end

slot0.addScore = function(slot0, slot1)
	setText(slot0.scoreCurrent, slot0._gameVo.scoreNum)
end

slot0.step = function(slot0, slot1)
	setText(slot0.gameTime, math.floor(slot0._gameVo.gameTime))
	slot0.joyStick:step()
	slot0.joyStick:setDirectTarget(slot0.direct)
	slot0._gameVo:setJoyStickData(slot0.joyStick:getValue())
end

slot0.updateBallId = function(slot0, slot1)
	slot0:setChildVisible(slot0.nextBall, false)
	setActive(findTF(slot0.nextBall, slot1), true)
end

slot0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0.press = function(slot0, slot1, slot2)
	if slot1 == KeyCode.A then
		if slot2 then
			slot0.direct.x = -1
		elseif slot0.direct.x == -1 then
			slot0.direct.x = 0
		end
	elseif slot1 == KeyCode.D then
		if slot2 then
			slot0.direct.x = 1
		elseif slot0.direct.x == 1 then
			slot0.direct.x = 0
		end
	elseif slot1 == KeyCode.J then
		slot0._event:emit(WatermelonGameEvent.CLICK_DOWN)
	end
end

return slot0
