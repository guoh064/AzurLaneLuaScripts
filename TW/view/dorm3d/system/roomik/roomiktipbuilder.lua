local slot0_0, slot1_0
slot0_0 = class("RoomIKTipBuilder")

slot0_0.GetWorldTipPosition = function(slot0)
	local slot2
	if not slot0 then
		return
	end

	slot1 = slot0.position
	slot2 = slot0:GetComponent(typeof(UnityEngine.Collider))

	if slot2 then
		slot1 = slot2.bounds.center
	end

	return slot1
end

slot1_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetWorldTipPosition(slot0)

	if not slot2 then
		return
	end

	return slot1(slot2)
end

slot0_0.BuildTextTips = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each(slot0 or {}, function (slot0)
		local slot1
		slot1 = slot0:getConfig("tip_text")

		if slot1 and #slot1 > 0 then
			table.insert(slot1_1, slot1)
		end
	end)

	return slot1_1
end

slot0_0.BuildTouchTips = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1
	slot5_1 = {}

	if not slot2_1 then
		return slot5_1
	end

	_.each(slot0 or {}, function (slot0)
		local slot1, slot2, slot3
		slot1 = slot1_1[slot0[1]]

		assert(slot1, "Missing dorm3d_ik_touch config: " .. tostring(slot0[1]))

		slot2 = nil
		slot3 = Vector2.zero

		if slot1.tip_offset and slot1.tip_offset ~= "" then
			slot3 = Vector2.New(unpack(slot1.tip_offset))
		end

		slot2 = (#slot1.scene_item <= 0 or slot3_1(slot1.scene_item)) and slot2_1.Colliders[slot1.body]

		table.insert(slot5_1, {
			active = tobool(slot2),
			screenPosition = slot1_0(slot2, slot4_1),
			offset = slot3,
			triggerType = slot1.trigger_type
		})
	end)

	return slot5_1
end

slot0_0.BuildIKTips = function(slot0, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = {}

	if not slot1_1 then
		return slot3_1
	end

	_.each(_.filter(slot0 or {}, function (slot0)
		return not slot0.ignoreDrag
	end), function (slot0)
		local slot1, slot2
		slot1 = slot0:GetTriggerBoneName()
		slot2 = slot1 and slot1_1.Colliders[slot1]
		slot2 = slot2 or nil

		table.insert(slot3_1, {
			active = tobool(slot2),
			screenPosition = slot1_0(slot2, slot2_1),
			offset = slot0:GetIKTipOffset(),
			triggerRect = slot0:GetTriggerRect()
		})
	end)

	return slot3_1
end

return slot0_0
