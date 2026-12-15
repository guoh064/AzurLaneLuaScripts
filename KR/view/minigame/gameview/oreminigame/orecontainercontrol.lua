local slot0_0
slot0_0 = class("OreContainerControl")
slot0_0.BREAK_MOVE_TIME = 0.5

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.binder = slot1
	slot0._tf = slot2

	slot0:Init()
end

slot0_0.Init = function(slot0)
	slot0:AddListener()

	slot0.deliverSpeed = 50
	slot0.mainTF = slot0._tf:Find("Container_1/break")
end

slot0_0.AddListener = function(slot0_1)
	local slot1
	slot1 = slot0_1.binder

	slot1:bind(OreGameConfig.EVENT_DELIVER, function (slot0, slot1)
		slot0_1:PlayDeliverAnim(slot1.status, slot1.pos, slot1.oreTF)
	end)

	slot1 = slot0_1.binder

	slot1:bind(OreGameConfig.EVENT_PLAY_CONTAINER_HIT, function (slot0, slot1)
		slot0_1:PlayHitAnim(slot1.status, slot1.pos, slot1.hitPos, slot1.oreTF)
	end)
end

slot0_0.DeliveOffsetY = {
	-7,
	-7,
	-16
}

slot0_0.PlayDeliverAnim = function(slot0, slot1, slot2, slot3)
	local slot4
	slot0.mainTF = slot0._tf:Find("Container_" .. slot1 .. "/deliver")

	setAnchoredPosition(slot0.mainTF, {
		x = slot2.x,
		y = slot2.y + slot0_0.DeliveOffsetY[slot1]
	})
	setActive(slot0.mainTF, true)

	slot4 = slot0.mainTF:Find("ore/pos")

	removeAllChildren(slot4)
	cloneTplTo(slot3, slot4)
	slot0.mainTF:Find("BK/Image"):GetComponent(typeof(Animator)):Play("Deliver_2_Lift_BK")
	slot0.mainTF:Find("FR/Image"):GetComponent(typeof(Animator)):Play("Deliver_2_Lift_FR")

	slot0.deliverTime = 0
end

slot0_0.moveRata = {
	1,
	1.2,
	1.5
}

slot0_0.PlayHitAnim = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6
	if slot1 == OreAkashiControl.STATUS_NULL then
		return
	end

	slot5 = slot0_1._tf
	slot0_1.mainTF = slot5:Find("Container_" .. slot1 .. "/break")

	setAnchoredPosition(slot0_1.mainTF, slot2)
	setActive(slot0_1.mainTF, true)

	slot5 = slot0_1.mainTF.parent
	slot5 = slot5:Find("ore/pos")

	removeAllChildren(slot5)

	slot0_1.orePosList = {}
	slot6 = cloneTplTo(slot4, slot5)
	slot0_1.oreTFs = slot6:Find("oreTF")
	slot0_1.hitPos = {
		x = -slot3.x * slot0_0.moveRata[slot1],
		y = -slot3.y * slot0_0.moveRata[slot1]
	}

	setAnchoredPosition(slot5, Vector2(slot2.x + slot0_1.hitPos.x, slot2.y + slot0_1.hitPos.y))

	slot6 = slot0_1.mainTF
	slot6 = slot6:Find("main/Image")
	slot6 = slot6:GetComponent(typeof(Animator))

	slot6:Play("Break")

	slot0_1.breakTime = 0

	eachChild(slot0_1.oreTFs, function (slot0)
		slot0_1.orePosList[slot0.name] = {
			x = math.random(50) - 25,
			y = math.random(50) - 25
		}
	end)
end

slot0_0.Reset = function(slot0)
	slot0.deliverTime = nil
	slot0.breakTime = nil
	slot0.oreTFs = nil

	setActive(slot0.mainTF, false)
	setActive(slot0.mainTF.parent:Find("ore/pos"), false)
	removeAllChildren(slot0.mainTF.parent:Find("ore/pos"))
	setAnchoredPosition(slot0.mainTF, Vector2(0, 0))
end

slot0_0.OnTimer = function(slot0_1, slot1_1)
	if slot0_1.deliverTime then
		setAnchoredPosition(slot0_1.mainTF, {
			x = slot0_1.mainTF.anchoredPosition.x,
			y = slot0_1.mainTF.anchoredPosition.y - slot1_1 * slot0_1.deliverSpeed
		})

		slot0_1.deliverTime = slot0_1.deliverTime + slot1_1

		if slot0_1.mainTF.anchoredPosition.y < -230 then
			removeAllChildren(slot0_1.mainTF:Find("ore/pos"))
			slot0_1:Reset()
		end
	end

	if slot0_1.breakTime then
		setAnchoredPosition(slot0_1.mainTF, {
			x = slot0_1.mainTF.anchoredPosition.x + slot0_1.hitPos.x * slot1_1 / slot0_0.BREAK_MOVE_TIME,
			y = slot0_1.mainTF.anchoredPosition.y + slot0_1.hitPos.y * slot1_1 / slot0_0.BREAK_MOVE_TIME
		})

		slot0_1.breakTime = slot0_1.breakTime + slot1_1

		if slot0_1.breakTime >= slot0_0.BREAK_MOVE_TIME / 3 then
			if not isActive(slot0_1.mainTF.parent:Find("ore/pos")) then
				setActive(slot0_1.mainTF.parent:Find("ore/pos"), true)
			end

			eachChild(slot0_1.oreTFs, function (slot0)
				local slot1
				slot1 = slot0_1.orePosList[slot0.name]

				setAnchoredPosition(slot0, {
					x = slot0.anchoredPosition.x + slot1.x * slot1_1 / (slot0_0.BREAK_MOVE_TIME * 2 / 3),
					y = slot0.anchoredPosition.y + slot1.y * slot1_1 / (slot0_0.BREAK_MOVE_TIME * 2 / 3)
				})
			end)
		end

		if slot0_0.BREAK_MOVE_TIME <= slot0_1.breakTime then
			slot0_1:Reset()
		end
	end
end

return slot0_0
