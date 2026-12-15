local slot0_0
slot0_0 = class("WSMapPath", import("...BaseEntity"))
slot0_0.Fields = {
	path = "table",
	startPos = "table",
	upOffset = "number",
	theme = "table",
	moveAction = "string",
	wsObject = "table",
	twId = "number",
	paused = "boolean",
	dirType = "number",
	step = "number"
}
slot0_0.EventStartTrip = "WSMapPath.EventStartTrip"
slot0_0.EventArrivedStep = "WSMapPath.EventArrivedStep"
slot0_0.EventArrived = "WSMapPath.EventArrived"

slot0_0.Setup = function(slot0, slot1)
	slot0.theme = slot1
end

slot0_0.Dispose = function(slot0)
	if slot0.twId then
		LeanTween.cancel(slot0.twId)
	end

	slot0:Clear()
end

slot0_0.UpdateObject = function(slot0, slot1)
	assert(slot1.GetModelAngles and slot1.UpdateModelAngles and slot1.UpdateModelAction)

	slot0.wsObject = slot1
end

slot0_0.UpdateAction = function(slot0, slot1)
	slot0.moveAction = slot1
end

slot0_0.UpdateDirType = function(slot0, slot1)
	slot0.dirType = slot1
end

slot0_0.StartMove = function(slot0, slot1, slot2, slot3)
	slot0.startPos = slot1
	slot0.path = slot2
	slot0.upOffset = slot3 or 0
	slot0.step = 0
	slot0.wsObject.isMoving = true

	slot0.wsObject:UpdateModelAction(slot0.moveAction)
	slot0:DispatchEvent(slot0_0.EventStartTrip)
	slot0:MoveStep()
end

slot0_0.MoveStep = function(slot0_1)
	local slot3, slot5, slot6, slot1_1, slot2_1, slot4_1, slot7_1, slot8_1
	slot1_1 = slot0_1.wsObject
	slot2_1 = slot0_1.path
	slot3 = slot0_1.step > 0 and slot2_1[slot0_1.step]
	slot3 = slot3 or slot0_1.startPos
	slot4_1 = slot2_1[slot0_1.step + 1]
	slot5 = slot2_1[#slot2_1]
	slot6 = slot1_1:GetModelAngles()

	if slot0_1.dirType == WorldConst.DirType4 then
		if slot4_1.column < slot3.column then
			slot6.z = 180
		elseif slot3.column < slot4_1.column then
			slot6.z = 0
		elseif slot4_1.row < slot3.row then
			slot6.z = 90
		elseif slot3.row < slot4_1.row then
			slot6.z = 270
		end

		slot1_1:UpdateModelAngles(slot6)
	elseif slot0_1.dirType == WorldConst.DirType2 then
		if slot4_1.column < slot3.column or slot4_1.column == slot3.column and slot5.column < slot3.column then
			slot6.y = 180
		elseif slot4_1.column ~= slot3.column or slot5.column ~= slot3.column then
			slot6.y = 0
		end

		slot1_1:UpdateModelAngles(slot6)
	end

	slot7_1 = slot0_1.theme:GetLinePosition(slot3.row, slot3.column)
	slot8_1 = slot0_1.theme:GetLinePosition(slot4_1.row, slot4_1.column)

	assert(slot4_1.duration, "without move duration")

	slot0_1.twId = LeanTween.value(slot1_1.transform.gameObject, 0, 1, slot4_1.duration):setOnUpdate(System.Action_float(function (slot0)
		local slot2, slot3
		slot2, slot3 = slot0_1:CalcUpOffset(slot0_1.step, slot0)
		slot1_1.transform.localPosition = Vector3.Lerp(slot7_1, slot8_1, slot0) + slot2

		if slot1_1.rtShadow then
			slot1_1.rtShadow.localPosition = Vector3(0, -slot3, 0)
		end
	end)):setOnComplete(System.Action(function ()
		slot0_1.step = slot0_1.step + 1

		if slot0_1.step >= #slot2_1 then
			slot0_1.twId = nil

			slot1_1:UpdateModelAction(WorldConst.ActionIdle)

			slot1_1.isMoving = false

			slot0_1:DispatchEvent(slot0_0.EventArrived)
		else
			slot0_1:DispatchEvent(slot0_0.EventArrivedStep, slot4_1)
			onDelayTick(function ()
				slot0_1:MoveStep()
			end, 0.015)
		end
	end)).uniqueId

	slot0_1:FlushPaused()
end

slot0_0.UpdatePaused = function(slot0, slot1)
	if slot0.paused ~= slot1 then
		slot0.paused = slot1

		slot0:FlushPaused()
	end
end

slot0_0.FlushPaused = function(slot0)
	if slot0.paused then
		LeanTween.pause(slot0.twId)
		slot0.wsObject:UpdateModelAction(WorldConst.ActionIdle)
	else
		LeanTween.resume(slot0.twId)
		slot0.wsObject:UpdateModelAction(slot0.moveAction)
	end
end

slot0_0.CalcUpOffset = function(slot0, slot1, slot2)
	slot4 = math.clamp(math.sin((slot1 + slot2) / #slot0.path * math.pi), 0, 1) * slot0.upOffset

	return Vector3(0, slot0.theme.cosAngle * slot4, -slot0.theme.sinAngle * slot4), slot4
end

slot0_0.IsMoving = function(slot0)
	return slot0.twId ~= nil
end

return slot0_0
