local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("TouchCakeGamingUI")
slot1_0, slot2_0, slot3_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot1_0 = TouchCakeGameVo
	slot2_0 = TouchCakeGameEvent
	slot3_0 = TouchCakeGameConst
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "time")
	slot0_1.leftTf = findTF(slot0_1._gameUI, "left")
	slot0_1.rightTf = findTF(slot0_1._gameUI, "right")
	slot0_1.leftListener = GetComponent(slot0_1.leftTf, typeof(EventTriggerListener))
	slot0_1.rightListener = GetComponent(slot0_1.rightTf, typeof(EventTriggerListener))
	slot0_1.effectTf = findTF(slot0_1._gameUI, "effect")
	slot0_1.comboEffectData = slot3_0.combo_effect
	slot3 = slot0_1.leftListener

	slot3:AddPointDownFunc(function ()
		slot0_1._event:emit(slot2_0.PRESS_DIRECT, -1)
	end)

	slot3 = slot0_1.rightListener

	slot3:AddPointDownFunc(function ()
		slot0_1._event:emit(slot2_0.PRESS_DIRECT, 1)
	end)
	onButton(slot0_1._event, slot0_1.btnBack, function ()
		if not slot1_0.startSettlement then
			slot0_1._event:emit(TouchCakeGameEvent.PAUSE_GAME, true)
			slot0_1._event:emit(TouchCakeGameEvent.OPEN_LEVEL_UI)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		if not slot1_0.startSettlement then
			slot0_1._event:emit(TouchCakeGameEvent.PAUSE_GAME, true)
			slot0_1._event:emit(TouchCakeGameEvent.OPEN_PAUSE_UI)
		end
	end, SFX_CONFIRM)

	slot0_1.scoreTf = findTF(slot0_1._gameUI, "score")
	slot0_1.comboTf = findTF(slot0_1._gameUI, "bgCombo/combo")
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	slot0.subGameStepTime = 0

	slot0:updateScore()
	slot0:updateCombo()
	slot0:show(true)
end

slot0.updateScore = function(slot0)
	setText(slot0.scoreTf, slot1_0.scoreNum)
end

slot0.updateCombo = function(slot0)
	local slot1
	setText(slot0.comboTf, slot1_0.comboNum)
	GetComponent(slot0.comboTf, typeof(Animator)):SetTrigger("combo")

	slot1 = nil

	for slot5 = #slot0.comboEffectData, 1, -1 do
		if slot0.comboEffectData[slot5][1] <= slot1_0.comboNum then
			slot1 = slot0.comboEffectData[slot5][2]

			break
		end
	end

	slot0:setChildVisible(slot0.effectTf, false)

	if slot1 then
		setActive(findTF(slot0.effectTf, slot1), true)
	end
end

slot0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0.step = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = math.ceil(slot1_0.gameTime)

	if slot2 <= 0 then
		slot2 = 0
	end

	slot3 = math.floor(slot2 / 60)
	slot4 = math.floor(slot2 % 60)

	setText(slot0.gameTime, (slot3 < 10 and "0" .. tostring(slot3) or tostring(slot3)) .. " : " .. (slot4 < 10 and "0" .. tostring(slot4) or tostring(slot4)))

	if slot2 <= 0 then
		slot0:show(false)
	elseif slot1_0.startSettlement and isActive(slot0._gameUI) then
		slot0:show(false)
	end
end

slot0.dispose = function(slot0)
	ClearEventTrigger(slot0.leftListener)
	ClearEventTrigger(slot0.rightListener)
end

slot0.press = function(slot0, slot1, slot2)
end

return slot0
