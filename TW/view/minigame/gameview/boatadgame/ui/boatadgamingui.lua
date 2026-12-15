local slot0, slot1_0
slot0 = class("BoatAdGamingUI")
slot1_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot1_0 = BoatAdGameVo
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "topRight/timeImg/time")
	slot0_1.gameScore = findTF(slot0_1._gameUI, "topRight/scoreImg/score")

	onButton(slot0_1._event, slot0_1.btnBack, function ()
		slot0_1._event:emit(SimpleMGEvent.PAUSE_GAME, true)
		slot0_1._event:emit(SimpleMGEvent.OPEN_LEVEL_UI)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		slot0_1._event:emit(SimpleMGEvent.PAUSE_GAME, true)
		slot0_1._event:emit(SimpleMGEvent.OPEN_PAUSE_UI)
	end, SFX_CONFIRM)

	slot0_1.direct = Vector2(0, 0)
	slot0_1.joyStickTf = findTF(slot0_1._gameUI, "joyStick")
	slot0_1.joyStick = MiniGameJoyStick.New(slot0_1.joyStickTf)
	slot3 = slot0_1.joyStick

	slot3:setActiveCallback(function (slot0)
	end)
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	slot0.direct = Vector2(0, 0)
	slot0.subGameStepTime = 0
	slot0._char = nil
end

slot0.step = function(slot0, slot1)
	local slot2
	if not slot0._char then
		slot0._char = slot1_0.GetGameChar()
	end

	slot0.joyStickTf.position = slot0._char:getWorld()
	slot2 = slot1_0.gameTime

	setText(slot0.gameScore, slot1_0.scoreNum)
	setText(slot0.gameTime, math.floor(slot1_0.gameStepTime))

	if slot0.leftFlag and slot0.rightFlag then
		slot0.direct.x = slot0.lastDirect
	elseif slot0.leftFlag then
		slot0.direct.x = -1
	elseif slot0.rightFlag then
		slot0.direct.x = 1
	elseif not slot0.leftFlag and not slot0.rightFlag then
		slot0.direct.x = 0
	end

	slot0.joyStick:step()
	slot0.joyStick:setDirectTarget(slot0.direct)

	slot1_0.joyStickData = slot0.joyStick:getValue()
end

slot0.press = function(slot0, slot1, slot2)
	if slot1 == KeyCode.W then
		-- Nothing
	elseif slot1 == KeyCode.S then
		-- Nothing
	elseif slot1 == KeyCode.A then
		slot0.leftFlag = slot2

		if slot2 then
			slot0.lastDirect = -1
		end
	elseif slot1 == KeyCode.D then
		slot0.rightFlag = slot2

		if slot2 then
			slot0.lastDirect = 1
		end
	end
end

return slot0
