slot0 = class("MainCardItem")

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.isLoaded = false

	slot0:Init(slot1, slot2, slot3)
end

slot0.Init = function(slot0_1, slot1, slot2, slot3)
	local slot5
	slot0_1.key = slot1.key
	slot0_1.id = slot1.id
	slot0_1.index = slot1.index
	slot0_1.hasSend = false
	slot0_1.cardPoolMgr = slot2

	if slot1.allCount then
		slot0_1:SetAllCount(slot1.allCount)
	end

	if slot3 then
		slot0_1:SetUIRoot(slot3)
	end

	slot0_1.mainPlayerSeat = slot1.mainPlayerSeat
	slot5 = slot0_1.cardPoolMgr

	slot5:GetCardGameObjectById(slot0_1.id, function (slot0)
		local slot1
		slot0_1.tf = tf(slot0)
		slot0_1.isLoaded = true
		slot0_1.selectedCardTf = slot0_1.tf:Find("vfx_bar_kapai01")
		slot0_1.unSelectedCardTf = slot0_1.tf:Find("vfx_bar_kapai02")

		slot0_1:SetSelected(false)

		slot1 = GetOrAddComponent(slot0, typeof(CheaterTavernCard))
		slot1.key = slot0_1.key
		slot1.parm = slot0_1.id

		slot0_1:InitCardView()
	end)
end

slot0.SetIndex = function(slot0, slot1)
	slot0.index = slot1
end

slot0.SetUIRoot = function(slot0, slot1)
	slot0.rootTransform = slot1
end

slot0.SetAllCount = function(slot0, slot1)
	slot0.allCount = slot1
end

slot0.SetCurveOffsetY = function(slot0, slot1, slot2, slot3)
	slot0.cureveX = slot1
	slot0.cureveY = slot2
	slot0.cureveZ = slot3
end

slot0.InitCardView = function(slot0)
	local slot2, slot4, slot6
	if slot0.hasSend then
		return
	end

	setActive(slot0.tf.gameObject, true)

	slot1 = 0.001
	slot2 = slot0.index

	setParent(slot0.tf, slot0.rootTransform, false)

	slot4 = slot2 - (slot0.allCount + 1) / 2
	slot6 = math.ceil(math.abs(slot4)) * IslandCheaterTavernConst.cardRoationOffset

	if slot4 < 0 then
		slot6 = -slot6
	end

	setLocalRotation(slot0.tf, Quaternion.Euler(0, 180, slot6))

	slot7 = slot0.allCount
	slot8 = IslandCheaterTavernConst.cardWidth
	slot9 = IslandCheaterTavernConst.cardSpace

	setLocalPosition(slot0.tf, Vector3(-(slot7 * slot8 + (slot7 - 1) * slot9) / 2 + slot8 / 2 + (slot2 - 1) * (slot8 + slot9), -(slot4 * slot4) * 0.01, -slot1 * (slot2 - 1)))
	setLocalScale(slot0.tf, Vector3(1, 1, 1))
end

slot0.SetSelected = function(slot0, slot1)
	slot0.isSelected = slot1

	if slot0.isSelected then
		setLocalPosition(slot0.tf, Vector3(slot0.tf.localPosition.x, slot0.tf.localPosition.y + 0.02, slot0.tf.localPosition.z))
		setActive(slot0.selectedCardTf, true)
		setActive(slot0.unSelectedCardTf, false)
	else
		setLocalPosition(slot0.tf, Vector3(slot0.tf.localPosition.x, slot0.tf.localPosition.y - 0.02, slot0.tf.localPosition.z))
		setActive(slot0.selectedCardTf, false)
		setActive(slot0.unSelectedCardTf, true)
	end
end

slot0.Update = function(slot0)
	if not slot0.isLoaded then
		return
	end

	slot0:UpdateMoveToTable()
	slot0:UpdateFlipTableCard()
end

slot0.UpdateMoveToTable = function(slot0_1)
	local slot1, slot2, slot3
	if not slot0_1.moveToTable then
		return
	end

	if not slot0_1.isLoaded then
		return
	end

	slot0_1.deltaTime = Time.deltaTime + slot0_1.deltaTime
	slot1 = slot0_1.deltaTime / IslandCheaterTavernConst.moveToTableTime
	slot2 = slot0_1.cureveZ:Evaluate(slot1)
	slot3 = Vector3.Lerp(slot0_1.startPos, slot0_1.endPos, slot2)

	if slot0_1.mainPlayerSeat == 1 then
		slot3.z = slot3.z + slot0_1.cureveX:Evaluate(slot1) * 0.3
	elseif slot0_1.mainPlayerSeat == 2 then
		slot3.x = slot3.x + slot0_1.cureveX:Evaluate(slot1) * 0.3
	elseif slot0_1.mainPlayerSeat == 3 then
		slot3.z = slot3.z - slot0_1.cureveX:Evaluate(slot1) * 0.3
	else
		slot3.x = slot3.x - slot0_1.cureveX:Evaluate(slot1) * 0.3
	end

	slot3.y = slot3.y + slot0_1.cureveY:Evaluate(slot1) * 0.3
	slot0_1.tf.position = slot3
	slot0_1.tf.rotation = Quaternion.Slerp(slot0_1.startRotation, slot0_1.endRotation, slot2)
	slot0_1.tf.localScale = Vector3.Lerp(slot0_1.startScale, slot0_1.endScale, slot2)

	if slot1 >= 1 then
		slot0_1.moveToTable = false

		if IslandCheaterTavernConst.putCardTest then
			onDelayTick(function ()
				slot0_1.tf.position = slot0_1.startPos

				slot0_1:SetSelected(false)

				slot0_1.tf.rotation = slot0_1.startRotation
				slot0_1.tf.localScale = slot0_1.startScale
			end, 1)
		end
	end
end

slot0.MoveToTable = function(slot0, slot1, slot2)
	local slot7
	if not slot0.isLoaded then
		return
	end

	setActive(slot0.selectedCardTf, false)

	slot0.hasSend = true
	slot0.moveToTable = true
	slot0.deltaTime = 0
	slot0.startPos = slot0.tf.position
	slot0.startScale = slot0.tf.localScale
	slot0.startRotation = slot0.tf.rotation
	slot3 = IslandCheaterTavernConst.cardWidth * 2
	slot4 = 0
	slot7 = -(slot2 * slot3 + (slot2 - 1) * slot4) / 2 + slot3 / 2 + (slot1 - 1) * (slot3 + slot4)
	slot8 = 0
	slot9 = 0
	slot10 = 0.001 * slot1

	if slot0.mainPlayerSeat % 2 == 0 then
		slot8 = slot7
	else
		slot9 = slot7
	end

	slot0.endPos = Vector3(6.29 + slot8, 0.92 + slot10, 2.11 + slot9)
	slot0.endRotation = Quaternion.Euler(90, IslandCheaterTavernConst.seatRotatonY[slot0.mainPlayerSeat], 0)
	slot0.endScale = Vector3(2, 2, 2)
end

slot0.UpdateFlipTableCard = function(slot0)
	if not slot0.isFliping then
		return
	end

	slot0.flipDeltaTime = slot0.flipDeltaTime + Time.deltaTime
	slot1 = math.min(slot0.flipDeltaTime / IslandCheaterTavernConst.FlipCardTime, 1)
	slot0.tf.rotation = slot0.startFlipRotation * Quaternion.AngleAxis(Mathf.Lerp(0, 180, slot1), slot0.localUp)

	if slot1 >= 1 then
		slot0.isFliping = false
	end
end

slot0.FlipTableCard = function(slot0_1, slot1, slot2, slot3)
	local slot6, slot7, slot8, slot10, slot11, slot12, slot13
	if slot0_1.id ~= slot1 then
		local slot4_1, slot5_1, slot6_1
		slot4_1 = slot0_1.tf.position
		slot5_1 = slot0_1.tf.rotation
		slot6_1 = slot0_1.tf.localScale
		slot7 = slot0_1.cardPoolMgr

		slot7:ReturnGameObjectById(slot0_1.id, slot0_1.tf.gameObject)

		slot0_1.tf = nil
		slot8 = slot0_1.cardPoolMgr

		slot8:GetCardGameObjectById(slot1, function (slot0)
			slot0_1.tf = slot0.transform
			slot0_1.selectedCardTf = slot0_1.tf:Find("vfx_bar_kapai01")

			setActive(slot0_1.selectedCardTf, false)

			slot0_1.tf.position = slot4_1
			slot0_1.tf.rotation = slot5_1
			slot0_1.tf.localScale = slot6_1
		end, true)

		slot0_1.id = slot1
	end

	setParent(slot0_1.tf, nil)

	slot0_1.isFliping = true
	slot0_1.deltaTime = 0
	slot0_1.flipDeltaTime = 0
	slot0_1.startPos = slot0_1.tf.position
	slot0_1.startFlipRotation = Quaternion.Euler(90, IslandCheaterTavernConst.seatRotatonY[slot0_1.mainPlayerSeat], 0)
	slot0_1.localUp = slot0_1.startFlipRotation * Vector3.forward
	slot6 = IslandCheaterTavernConst.cardWidth * 2
	slot7 = 0
	slot10 = -(slot3 * slot6 + (slot3 - 1) * slot7) / 2 + slot6 / 2 + (slot2 - 1) * (slot6 + slot7)
	slot11 = 0
	slot12 = 0
	slot13 = 0.001 * slot2

	if slot0_1.mainPlayerSeat % 2 == 0 then
		slot11 = slot10
	else
		slot12 = slot10
	end

	slot0_1.tf.position = Vector3(6.29 + slot11, 0.92 + slot13, 2.11 + slot12)
end

slot0.SetActive = function(slot0, slot1)
	setActive(slot0.tf, slot1)
end

slot0.Destroy = function(slot0)
	if IsNil(slot0.tf) then
		return
	end

	slot0.selectedCardTf = nil
	slot0.unSelectedCardTf = nil

	slot0.cardPoolMgr:ReturnGameObjectById(slot0.id, slot0.tf.gameObject)

	slot0.tf = nil
end

return slot0
