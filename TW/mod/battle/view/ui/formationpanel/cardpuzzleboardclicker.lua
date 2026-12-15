local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConfig
slot2_0 = class("CardPuzzleBoardClicker")
slot0.Battle.CardPuzzleBoardClicker = slot2_0
slot2_0.__name = "CardPuzzleBoardClicker"
slot2_0.CLICK_STATE_CLICK = "CLICK_STATE_CLICK"
slot2_0.CLICK_STATE_DRAG = "CLICK_STATE_DRAG"
slot2_0.CLICK_STATE_RELEASE = "CLICK_STATE_RELEASE"
slot2_0.CLICK_STATE_NONE = "CLICK_STATE_NONE"

slot2_0.Ctor = function(slot0, slot1)
	slot0._go = slot1

	slot0:Init()
end

slot2_0.Init = function(slot0_1)
	local slot1, slot2
	SetActive(slot0_1._go, true)

	slot0_1._distY = 0
	slot0_1._distX = 0
	slot0_1._dirY = 0
	slot0_1._dirX = 0
	slot0_1._prePress = false
	slot0_1._isPress = false
	slot1 = pg.CameraFixMgr.GetInstance()
	slot2 = slot1:GetCurrentWidth()
	slot0_1._screenHeight = slot1:GetCurrentHeight()
	slot0_1._screenWidth = slot2

	slot0_1._go:GetComponent("StickController"):SetStickFunc(function (slot0, slot1)
		slot0_1:updateStick(slot0, slot1)
	end)
end

slot2_0.SetCardPuzzleComponent = function(slot0, slot1)
	slot0._cardPuzzleInfo = slot1
end

slot2_0.updateStick = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	if not slot0._cardPuzzleInfo:GetClickEnable() then
		return
	end

	slot0._initX = false
	slot0._initY = false

	if slot2 == -1 then
		slot0._startX = nil
		slot0._startY = nil
		slot0._isPress = false
	else
		slot0._isPress = true
		slot3 = slot1.x
		slot4 = slot1.y

		if slot0._startX == nil then
			slot0._startX = slot3
			slot0._startY = slot4
			slot0._initX = true
			slot0._initY = true
		else
			slot5 = slot3 - slot0._lastPosX

			if slot5 * slot0._dirX < 0 then
				slot0._startX = slot3
				slot0._initX = true
			end

			if slot5 ~= 0 then
				slot0._dirX = slot5
			end

			slot6 = slot4 - slot0._lastPosY

			if slot6 * slot0._dirY < 0 then
				slot0._startY = slot4
				slot0._initY = true
			end

			if slot6 ~= 0 then
				slot0._dirY = slot6
			end
		end

		slot0._distX = (slot3 - slot0._startX) / slot0._screenWidth
		slot0._distY = (slot4 - slot0._startY) / slot0._screenHeight
	end

	slot0._lastPosX = slot1.x
	slot0._lastPosY = slot1.y
	slot3 = nil

	slot0._cardPuzzleInfo:UpdateClickPos(slot0._lastPosX, slot0._lastPosY, (slot0._prePress or not slot0._isPress or slot2_0.CLICK_STATE_CLICK) and (not slot0._prePress or not slot0._isPress or slot2_0.CLICK_STATE_DRAG) and (not slot0._prePress or slot0._isPress or slot2_0.CLICK_STATE_RELEASE) and slot2_0.CLICK_STATE_NONE)

	slot0._prePress = slot0._isPress
end

slot2_0.GetDistance = function(slot0)
	return slot0._distX, slot0._distY
end

slot2_0.IsFirstPress = function(slot0)
	return slot0._initX, slot0._initY
end

slot2_0.IsPress = function(slot0)
	return slot0._isPress
end

slot2_0.Dispose = function(slot0)
end
