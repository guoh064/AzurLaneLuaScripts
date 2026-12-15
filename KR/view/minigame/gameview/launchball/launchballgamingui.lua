slot0 = class("LaunchBallGamingUI")

slot0.Ctor = function(slot0_1, slot1, slot2)
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "time")
	slot0_1.gameScore = findTF(slot0_1._gameUI, "score")

	onButton(slot0_1._event, slot0_1.btnBack, function ()
		slot0_1._event:emit(LaunchBallGameView.PAUSE_GAME, true)
		slot0_1._event:emit(LaunchBallGameView.OPEN_LEVEL_UI)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		slot0_1._event:emit(LaunchBallGameView.PAUSE_GAME, true)
		slot0_1._event:emit(LaunchBallGameView.OPEN_PAUSE_UI)
	end, SFX_CONFIRM)

	slot0_1.direct = Vector2(0, 0)
	slot0_1.skill = findTF(slot0_1._gameUI, "Skill")
	slot0_1.skillAnim = GetComponent(findTF(slot0_1.skill, "ad/anim"), typeof(Animator))

	onButton(slot0_1._event, slot0_1.skill, function ()
		slot0_1._event:emit(LaunchBallGameView.PRESS_SKILL)
	end)

	slot0_1.skillCd = findTF(slot0_1.skill, "ad/black")
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	slot0.direct = Vector2(0, 0)
	slot0.subGameStepTime = 0
end

slot0.addScore = function(slot0, slot1)
	slot2 = slot1.num
	slot3 = slot1.pos
	slot4 = slot1.id
end

slot0.step = function(slot0)
	local slot1
	if LaunchBallGameVo.enemyStopTime and LaunchBallGameVo.enemyStopTime > 0 then
		slot0.subGameStepTime = slot0.subGameStepTime + LaunchBallGameVo.deltaTime
	end

	setText(slot0.gameTime, math.floor(LaunchBallGameVo.gameStepTime - slot0.subGameStepTime))
	setText(slot0.gameScore, LaunchBallGameVo.scoreNum)

	slot1 = LaunchBallGameVo.pressSkill

	if slot1 and slot1.time > 0 then
		setFillAmount(slot0.skillCd, slot1.time / slot1.data.cd_time)

		if not isActive(slot0.skillCd) then
			slot0.skillAnim:Play("empty")
			setActive(slot0.skillCd, true)
		end
	elseif isActive(slot0.skillCd) then
		setActive(slot0.skillCd, false)
		slot0.skillAnim:Play("Skill")
	end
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
