local slot0, slot1_0
slot0 = class("PipeGamingUI")
slot1_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2)
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot1_0 = PipeGameVo
	slot0_1._gameUI = findTF(slot0_1._tf, "ui/gamingUI")
	slot0_1.btnBack = findTF(slot0_1._gameUI, "back")
	slot0_1.btnPause = findTF(slot0_1._gameUI, "pause")
	slot0_1.gameTime = findTF(slot0_1._gameUI, "time")

	onButton(slot0_1._event, slot0_1.btnBack, function ()
		if not slot1_0.startSettlement then
			slot0_1._event:emit(PipeGameEvent.PAUSE_GAME, true)
			slot0_1._event:emit(PipeGameEvent.OPEN_LEVEL_UI)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnPause, function ()
		if not slot1_0.startSettlement then
			slot0_1._event:emit(PipeGameEvent.PAUSE_GAME, true)
			slot0_1._event:emit(PipeGameEvent.OPEN_PAUSE_UI)
		end
	end, SFX_CONFIRM)
end

slot0.show = function(slot0, slot1)
	setActive(slot0._gameUI, slot1)
end

slot0.update = function(slot0)
end

slot0.start = function(slot0)
	slot0.subGameStepTime = 0

	slot0:show(true)
end

slot0.addScore = function(slot0, slot1)
end

slot0.step = function(slot0, slot1)
	local slot2
	slot2 = slot1_0.gameDragTime

	setText(slot0.gameTime, math.floor(slot2))

	if slot2 <= 0 then
		slot0:show(false)
	elseif slot1_0.startSettlement and isActive(slot0._gameUI) then
		slot0:show(false)
	end
end

slot0.press = function(slot0, slot1, slot2)
end

return slot0
