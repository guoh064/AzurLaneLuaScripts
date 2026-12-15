slot0 = class("CastleGamingUI")

slot0.Ctor = function(slot0_1, slot1, slot2)
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "time")
	slot0_1.gameScore = findTF(slot0_1._gameUI, "score")
	slot0_1.joyStick = CastleGameJoyStick.New(findTF(slot0_1._gameUI, "joyStick"))

	onButton(slot0_1._event, slot0_1.btnBack, function ()
		slot0_1._event:emit(CastleGameView.PAUSE_GAME, true)
		slot0_1._event:emit(CastleGameView.OPEN_LEVEL_UI)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		slot0_1._event:emit(CastleGameView.PAUSE_GAME, true)
		slot0_1._event:emit(CastleGameView.OPEN_PAUSE_UI)
	end, SFX_CONFIRM)

	slot0_1.addScoreTf = findTF(slot0_1._gameUI, "addScore")
	slot0_1.addScoreAnim = GetComponent(findTF(slot0_1._gameUI, "addScore/ad"), typeof(Animator))
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	setActive(slot0.addScoreTf, false)

	slot0.direct = Vector2(0, 0)
end

slot0.addScore = function(slot0, slot1)
	local slot5
	slot2 = slot1.num
	slot3 = slot1.pos
	slot4 = slot1.id
	slot5 = findTF(slot0.addScoreTf, "ad")

	for slot10 = 0, slot5.childCount - 1 do
		setActive(slot5:GetChild(slot10), false)
	end

	setActive(findTF(slot5, slot4), true)
	setText(findTF(slot5, slot4 .. "/txt"), "+" .. tostring(slot2))

	slot0.addScoreTf.anchoredPosition = slot0._gameUI:InverseTransformPoint(slot3)

	setActive(slot0.addScoreTf, false)
	setActive(slot0.addScoreTf, true)
end

slot0.step = function(slot0)
	slot0.joyStick:step()
	setText(slot0.gameTime, math.floor(CastleGameVo.gameTime))
	setText(slot0.gameScore, CastleGameVo.scoreNum)

	CastleGameVo.joyStickData = slot0.joyStick:getValue()

	slot0.joyStick:setDirectTarget(slot0.direct)
end

slot0.press = function(slot0, slot1, slot2)
	if slot1 == KeyCode.W then
		if slot2 then
			slot0.direct.y = 1
		elseif slot0.direct.y == 1 then
			slot0.direct.y = 0
		end
	end

	if slot1 == KeyCode.S then
		if slot2 then
			slot0.direct.y = -1
		elseif slot0.direct.y == -1 then
			slot0.direct.y = 0
		end
	end

	if slot1 == KeyCode.A then
		if slot2 then
			slot0.direct.x = -1
		elseif slot0.direct.x == -1 then
			slot0.direct.x = 0
		end
	end

	if slot1 == KeyCode.D then
		if slot2 then
			slot0.direct.x = 1
		elseif slot0.direct.x == 1 then
			slot0.direct.x = 0
		end
	end
end

return slot0
