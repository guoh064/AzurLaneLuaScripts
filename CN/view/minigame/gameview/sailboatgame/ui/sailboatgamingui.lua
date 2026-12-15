local slot0, slot1_0
slot0 = class("SailBoatGamingUI")
slot1_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot1_0 = SailBoatGameVo
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "time")
	slot0_1.gameScore = findTF(slot0_1._gameUI, "score")
	slot0_1.btnSkill = findTF(slot0_1._gameUI, "skill")
	slot0_1.skillCount = findTF(slot0_1._gameUI, "skill/amount")
	slot0_1.progress = GetComponent(findTF(slot0_1._gameUI, "progress"), typeof(Slider))
	slot0_1.powerTf = findTF(slot0_1._gameUI, "power")

	onButton(slot0_1._event, slot0_1.btnSkill, function ()
		if slot0_1.skillTime > 0 then
			return
		end

		if slot1_0.UseSkill() then
			slot0_1._event:emit(SailBoatGameView.USE_SKILL)

			slot0_1.skillTime = slot1_0.skillTime

			setActive(slot0_1.powerTf, false)
			setActive(slot0_1.powerTf, true)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnBack, function ()
		slot0_1._event:emit(SailBoatGameView.PAUSE_GAME, true)
		slot0_1._event:emit(SailBoatGameView.OPEN_LEVEL_UI)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		slot0_1._event:emit(SailBoatGameView.PAUSE_GAME, true)
		slot0_1._event:emit(SailBoatGameView.OPEN_PAUSE_UI)
	end, SFX_CONFIRM)

	slot0_1.direct = Vector2(0, 0)
	slot0_1.joyStick = MiniGameJoyStick.New(findTF(slot0_1._gameUI, "joyStick"))
	slot3 = slot0_1.joyStick

	slot3:setActiveCallback(function (slot0)
	end)

	slot0_1._hpTf = findTF(slot0_1._gameUI, "hp")
	slot0_1._hpSlider = GetComponent(slot0_1._hpTf, typeof(Slider))
	slot0_1._powerEnemy = findTF(slot0_1._gameUI, "powerEnemy")
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	slot0.direct = Vector2(0, 0)
	slot0.subGameStepTime = 0
	slot0.maxProgress = slot1_0.GetRoundData().progress
	slot0.powers = Clone(slot1_0.GetRoundData().powers)

	setText(slot0.skillCount, slot1_0.GetSkill())

	slot0.skillTime = 0
	slot0._char = nil

	setActive(slot0._powerEnemy, false)
	setActive(slot0.powerTf, false)
end

slot0.addScore = function(slot0, slot1)
	slot2 = slot1.num
	slot3 = slot1.pos
	slot4 = slot1.id
end

slot0.step = function(slot0, slot1)
	local slot4
	if not slot0._char then
		slot0._char = slot1_0.GetGameChar()
		slot0._hpSlider.minValue = 0
		slot0._hpSlider.maxValue = slot0._char:getMaxHp()
	end

	setText(slot0.gameScore, slot1_0.scoreNum)
	setText(slot0.gameTime, math.floor(slot1_0.gameTime))

	slot0.progress.value = slot1_0.gameStepTime / slot0.maxProgress

	slot0.joyStick:step()
	slot0.joyStick:setDirectTarget(slot0.direct)

	if slot0.skillTime > 0 then
		slot0.skillTime = slot0.skillTime - slot1
	end

	SailBoatGameVo.joyStickData = slot0.joyStick:getValue()

	setText(slot0.skillCount, slot1_0.GetSkill())

	slot4 = slot0._char:getHpPos()
	slot0._hpTf.position = slot4
	slot0.powerTf.position = slot4
	slot0._hpSlider.value = slot0._char:getHp()

	for slot8 = #slot0.powers, 1, -1 do
		if slot0.powers[slot8] < slot1_0.gameStepTime then
			table.remove(slot0.powers, slot8)
			setActive(slot0._powerEnemy, false)
			setActive(slot0._powerEnemy, true)
		end
	end
end

slot0.press = function(slot0, slot1, slot2)
	if slot1 == KeyCode.W then
		if slot2 then
			slot0.direct.y = 1
		elseif slot0.direct.y == 1 then
			slot0.direct.y = 0
		end
	elseif slot1 == KeyCode.S then
		if slot2 then
			slot0.direct.y = -1
		elseif slot0.direct.y == -1 then
			slot0.direct.y = 0
		end
	elseif slot1 == KeyCode.A then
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
	end
end

return slot0
