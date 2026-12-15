slot0 = class("WSDragProxy", import("...BaseEntity"))
slot0.Fields = {
	map = "table",
	gid = "number",
	topExtend = "number",
	transform = "userdata",
	longPressTrigger = "userdata",
	leftExtend = "number",
	twFocusId = "number",
	dragTrigger = "userdata",
	wsTimer = "table",
	onDragFunction = "function",
	isDraging = "boolean",
	bottomExtend = "number",
	callInfo = "table",
	rightExtend = "number"
}

slot0.Setup = function(slot0_1, slot1)
	local slot2_1
	slot0_1.callInfo = slot1
	slot0_1.dragTrigger = GetOrAddComponent(slot0_1.transform, typeof(EventTriggerListener))

	slot0_1.dragTrigger:AddBeginDragFunc(function ()
		slot0_1.isDraging = true
	end)
	slot0_1.dragTrigger:AddDragEndFunc(function ()
		slot0_1.isDraging = false
	end)
	slot0_1.dragTrigger:AddPointClickFunc(function (slot0, slot1)
		if not slot0_1.isDraging then
			slot0_1.callInfo.clickCall(slot0, slot1)
		end
	end)

	slot0_1.dragTrigger.enabled = true
	slot0_1.longPressTrigger = GetOrAddComponent(slot0_1.transform, typeof(UILongPressTrigger))
	slot2_1 = slot0_1.callInfo.longPressCall

	slot0_1.callInfo.longPressCall = function(...)
		if slot0_1.isDraging then
			return
		end

		slot2_1(...)
	end

	slot0_1.longPressTrigger.onLongPressed:AddListener(slot0_1.callInfo.longPressCall)

	slot0_1.longPressTrigger.enabled = true
end

slot0.Dispose = function(slot0)
	slot0.transform.localPosition = Vector3.zero

	if slot0.map then
		slot0.dragTrigger:RemoveDragFunc()
	end

	slot0.dragTrigger:RemoveBeginDragFunc()
	slot0.dragTrigger:RemoveDragEndFunc()
	slot0.dragTrigger:RemovePointClickFunc()

	slot0.dragTrigger.enabled = true

	slot0.longPressTrigger.onLongPressed:RemoveListener(slot0.callInfo.longPressCall)

	slot0.longPressTrigger.enabled = true

	slot0:Clear()
end

slot0.Focus = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot6, slot8, slot7_1
	slot6 = slot0_1.transform:Find("plane")

	assert(slot6, "plane not exist.")

	slot7_1 = slot0_1.transform.parent:InverseTransformVector(slot1 - slot6.position)
	slot7_1.x = slot7_1.x + slot6.localPosition.x
	slot7_1.y = slot7_1.y + slot6.localPosition.y - slot6.localPosition.z * math.tan(math.pi / 180 * slot0_1.map.theme.angle)
	slot7_1.x = math.clamp(-slot7_1.x, -slot0_1.rightExtend, slot0_1.leftExtend)
	slot7_1.y = math.clamp(-slot7_1.y, -slot0_1.topExtend, slot0_1.bottomExtend)
	slot7_1.z = 0

	if slot0_1.twFocusId then
		slot0_1.wsTimer:RemoveInMapTween(slot0_1.twFocusId)
	end

	slot8 = {}

	if slot3_1 then
		table.insert(slot8, function (slot0)
			local slot1, slot2
			if slot0_1.isDraging then
				slot0_1.isDraging = false
			end

			slot0_1.dragTrigger.enabled = false
			slot0_1.longPressTrigger.enabled = false

			if not slot2_1 then
				slot1 = (slot0_1.transform.localPosition - slot7_1).magnitude
				slot2 = slot1 > 0 and slot1 / (40 * math.sqrt(slot1))
				slot2_1 = slot2 or 0
			end

			slot0_1.twFocusId = LeanTween.moveLocal(slot0_1.transform.gameObject, slot7_1, slot2_1):setEase(slot3_1):setOnComplete(System.Action(slot0)).uniqueId

			slot0_1.wsTimer:AddInMapTween(slot0_1.twFocusId)
		end)
	else
		slot0_1.transform.localPosition = slot7_1
	end

	seriesAsync(slot8, function ()
		slot0_1.dragTrigger.enabled = true
		slot0_1.longPressTrigger.enabled = true

		if slot4_1 then
			slot4_1()
		end
	end)
end

slot0.UpdateMap = function(slot0, slot1)
	if slot0.map ~= slot1 or slot0.gid ~= slot1.gid then
		slot0.map = slot1
		slot0.gid = slot1.gid

		slot0:UpdateDrag()
	end
end

slot0.UpdateDrag = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot10, slot1_1, slot6_1
	slot1_1, slot2, slot3 = getSizeRate()
	slot4 = slot0_1.map.theme
	slot5 = slot3 * 0.5 / math.tan(math.deg2Rad * slot4.fov * 0.5)
	slot6_1 = math.deg2Rad * slot4.angle
	slot1_1 = slot1_1 * math.clamp((slot5 - Vector3.Dot(Vector3(0, -math.sin(slot6_1), -math.cos(slot6_1)), Vector3(slot4.offsetx, slot4.offsety, slot4.offsetz) + WorldConst.DefaultMapOffset)) / slot5, 0, 1)
	slot0_1.leftExtend, slot0_1.rightExtend, slot0_1.topExtend, slot0_1.bottomExtend = slot0_1:GetDragExtend(slot2, slot3)
	slot0_1.transform.sizeDelta = Vector2(slot2 + math.max(slot0_1.leftExtend, slot0_1.rightExtend) * 2, slot3 + math.max(slot0_1.topExtend, slot0_1.bottomExtend) * 2)
	slot10 = slot0_1.dragTrigger

	slot10:RemoveDragFunc()

	slot10 = slot0_1.dragTrigger

	slot10:AddDragFunc(function (slot0, slot1)
		local slot2
		if slot0_1.onDragFunction then
			slot0_1.onDragFunction()
		end

		slot2 = slot0_1.transform.localPosition
		slot2.x = math.clamp(slot2.x + slot1.delta.x * slot1_1.x, -slot0_1.rightExtend, slot0_1.leftExtend)
		slot2.y = math.clamp(slot2.y + slot1.delta.y * slot1_1.y / math.cos(slot6_1), -slot0_1.topExtend, slot0_1.bottomExtend)
		slot0_1.transform.localPosition = slot2
	end)
end

slot0.GetDragExtend = function(slot0, slot1, slot2)
	local slot3, slot8, slot9, slot10
	slot3 = slot0.map
	slot5 = slot0.transform:Find("plane")

	assert(slot5, "plane not exist.")

	slot6 = slot5.localPosition.x
	slot7 = slot5.localPosition.y - slot5.localPosition.z * math.tan(math.pi / 180 * slot3.theme.angle)
	slot8 = 99999999
	slot9 = 0
	slot10 = 0

	for slot14, slot15 in pairs(slot3.cells) do
		if slot15.row < slot8 then
			slot8 = slot15.row
		end

		if slot9 < slot15.row then
			slot9 = slot15.row
		end

		if slot10 < slot15.column then
			slot10 = slot15.column
		end
	end

	slot11 = slot3.theme.cellSize + slot3.theme.cellSpace

	return 1000 - slot6, math.max(slot10 * slot11.x - slot1 * 0.5, 0) + slot6, math.max((WorldConst.MaxRow * 0.5 - slot8) * slot11.y, 0) + slot7, math.max((slot9 - WorldConst.MaxRow * 0.5) * slot11.y, 0) - slot7
end

slot0.ShakePlane = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1)
	local slot6, slot7, slot8, slot11, slot12, slot13, slot16, slot17
	slot3 = math.max(slot3, 1)
	slot4 = math.max(slot4, 1)
	slot6 = math.pi / 180 * math.clamp(slot2, 0, 90)
	slot7 = Vector3(math.cos(slot6), math.sin(slot6), 0) * slot1
	slot8 = slot0_1.transform.anchoredPosition3D
	slot11 = 0.0333
	slot12 = slot11 * slot3 * 0.5
	slot13 = slot11 * slot3
	slot0_1.dragTrigger.enabled = false
	slot0_1.longPressTrigger.enabled = false
	slot16 = LeanTween.moveLocal(slot0_1.transform.gameObject, slot8 - slot7, slot13):setDelay(slot12):setLoopPingPong(slot4)
	slot17 = LeanTween.moveLocal(slot0_1.transform.gameObject, slot8, slot11 * slot3 * 0.5):setDelay(slot12 + slot13 * slot4 * 2):setOnComplete(System.Action(function ()
		slot0_1.dragTrigger.enabled = true
		slot0_1.longPressTrigger.enabled = true

		slot5_1()
	end))

	slot0_1.wsTimer:AddInMapTween(LeanTween.moveLocal(slot0_1.transform.gameObject, slot8 + slot7, slot12).uniqueId)
	slot0_1.wsTimer:AddInMapTween(slot16.uniqueId)
	slot0_1.wsTimer:AddInMapTween(slot17.uniqueId)
end

return slot0
