local slot0_0
slot0_0 = class("SummerFeastNavigationAgent", require("view.main.NavalAcademyStudent"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.onTransEdge = nil
	slot0.needOneScale = slot2

	slot0_0.super.Ctor(slot0, slot1)
end

slot0_0.init = function(slot0)
end

slot0_0.normalSpeed = 15
slot0_0.normalScale = 0.5
slot0_0.oneScale = 1

slot0_0.SetOnTransEdge = function(slot0, slot1)
	slot0.onTransEdge = slot1
end

slot0_0.setCurrentIndex = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0.currentPoint = slot0.pathFinder:getPoint(slot1)
end

slot0_0.SetPositionTable = function(slot0, slot1)
	slot0.posTable = slot1
end

slot0_0.updateStudent = function(slot0_1, slot1)
	local slot2, slot4
	if slot1 == nil or slot1 == "" then
		setActive(slot0_1._go, false)

		return
	end

	setActive(slot0_1._go, true)

	if slot0_1.prefabName ~= slot1 then
		local slot3_1
		if slot0_1.model then
			slot0_1.model:Dispose()
		end

		slot0_1.prefab = slot1
		slot0_1.currentPoint = slot0_1.currentPoint or slot0_1.pathFinder:getRandomPoint()
		slot0_1.targetPoint = slot0_1.currentPoint
		slot2 = slot0_1.currentPoint.id
		slot0_1._tf.anchoredPosition = slot0_1.currentPoint

		if slot0_1.onTransEdge then
			slot0_1:onTransEdge(slot2, slot2)
		end

		slot3_1 = slot0_1.prefab
		slot0_1.model = SpineAnimChar.New()
		slot4 = slot0_1.model

		slot4:SetPaint(slot3_1)

		slot4 = slot0_1.model

		slot4:Load(true, function (slot0)
			if slot3_1 ~= slot0_1.prefab then
				slot0:Dispose()

				return
			end

			slot0_1.model:SetLocalScale(Vector3(0.5, 0.5, 1))
			slot0_1.model:SetLocalPosition(Vector3.zero)
			slot0_1.model:SetParent(slot0_1._tf)
			slot0_1:updateState(slot0_0.ShipState.Idle)
		end)
	end

	slot0_1.prefabName = slot1
end

slot0_0.updateLogic = function(slot0_1)
	local slot4, slot5, slot7
	slot0_1:clearLogic()

	if slot0_1.state == slot0_0.ShipState.Walk then
		local slot1_1, slot2_1, slot6_1
		slot1_1 = slot0_1.currentPoint
		slot2_1 = slot0_1.targetPoint
		slot4 = Vector2.Distance(slot1_1, slot2_1) / slot0_1.normalSpeed

		if slot0_1.posTable[slot0_1.currentPoint.id] == slot0_1 then
			slot0_1.posTable[slot0_1.currentPoint.id] = nil
		end

		slot5 = slot1_1.scale or slot0_0.normalScale

		if slot0_1.needOneScale then
			slot5 = slot0_1.oneScale
		end

		slot0_1._tf.localScale = slot5 * Vector2.one
		slot6_1 = slot0_1.pathFinder
		slot6_1 = slot6_1:getEdge(slot1_1, slot2_1)
		slot7 = LeanTween.value(slot0_1._go, 0, 1, slot4)
		slot7 = slot7:setOnUpdate(System.Action_float(function (slot0)
			local slot1, slot2, slot3
			slot1 = nil
			slot0_1._tf.anchoredPosition = (not slot6_1 or not slot6_1.bezier_control_point or slot0_0.GetBeziersPoints(slot1_1, slot2_1, slot0_1.pathFinder:getPoint(slot6_1.bezier_control_point), slot0)) and Vector2.Lerp(slot1_1, slot2_1, slot0)
			slot2 = math.lerp(slot1_1.scale or slot0_0.normalScale, slot2_1.scale or slot0_0.normalScale, slot0) * Vector2.one
			slot3 = slot1_1.x < slot2_1.x and 1 or -1

			if slot1_1.id == slot2_1.id then
				slot3 = math.random(0, 1) == 1 and 1 or -1
			end

			if slot1_1.fixedDirection then
				slot3 = math.sign(slot1_1.fixedDirection)
			end

			if slot0_1.needOneScale then
				slot2 = slot0_1.oneScale * Vector2.one
			end

			slot2.x = math.abs(slot2.x) * slot3
			slot0_1._tf.localScale = slot2
		end))

		slot7:setOnComplete(System.Action(function ()
			local slot0, slot1, slot2
			slot0_1.currentPoint = slot0_1.targetPoint
			slot0 = slot0_1.currentPoint.id
			slot1 = slot0_1.currentPoint.nexts
			slot2 = slot1[math.random(1, #slot1)]

			if slot0_1.onTransEdge and slot2 then
				slot0_1.targetPoint = slot0_1.pathFinder:getPoint(slot2)

				slot0_1:onTransEdge(slot0, slot2)
			end

			slot0_1:updateState(slot0_0.ShipState.Idle)
		end))

		return
	end

	if slot0_1.state == slot0_0.ShipState.Idle then
		if slot0_1.posTable[slot0_1.currentPoint.id] == nil then
			slot0_1.posTable[slot0_1.currentPoint.id] = slot0_1
		else
			slot0_1:updateState(slot0_0.ShipState.Walk)

			return
		end

		if slot0_1.currentPoint.isBan then
			slot0_1:updateState(slot0_0.ShipState.Walk)

			return
		end

		slot0_1.idleTimer = Timer.New(function ()
			slot0_1:updateState(slot0_0.ShipState.Walk)
		end, math.random(10, 20), 1)

		slot0_1.idleTimer:Start()
	elseif slot0_1.state == slot0_0.ShipState.Touch then
		slot0_1:onClickShip()
	end
end

slot0_0.GetBeziersPoints = function(slot0, slot1, slot2, slot3)
	return slot0:Clone():Mul((1 - slot3) * (1 - slot3)):Add(slot2:Clone():Mul(2 * slot3 * (1 - slot3))):Add(slot1:Clone():Mul(slot3 * slot3))
end

return slot0_0
