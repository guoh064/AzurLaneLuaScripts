local slot0_0
slot0_0 = class("Dorm3dIK", import("model.vo.BaseVO"))
slot0_0.TRIGGER = {
	TOUCH_BODY = 2
}
slot0_0.ACTION_TRIGGER = {
	RELEASE = 1,
	TOUCH_TARGET = 3,
	RELEASE_ON_TARGET = 2
}
slot0_0.ACTION = {
	ANIM = 1,
	TIMELINE = 2
}

slot0_0.bindConfigTable = function(slot0)
	return pg.dorm3d_ik
end

slot0_0.GetShipGroupId = function(slot0)
	return slot0:getConfig("char_id")
end

slot0_0.GetControllerPath = function(slot0)
	return slot0:getConfig("controller")
end

slot0_0.GetTriggerParams = function(slot0)
	return slot0:getConfig("trigger_param")
end

slot0_0.IsTrigger = function(slot0, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot0:GetTriggerParams()

	if slot3_1[1] ~= slot1 then
		return false
	end

	return switch(slot1, {
		[slot0_0.TRIGGER.TOUCH_BODY] = function ()
			return slot2_1 == slot3_1[2]
		end
	})
end

slot0_0.GetTriggerBoneName = function(slot0)
	local slot1
	slot1 = slot0:GetTriggerParams()

	if slot1[1] ~= slot0_0.TRIGGER.TOUCH_BODY then
		return
	end

	return slot1[2]
end

slot0_0.GetActionTriggerParams = function(slot0)
	return slot0:getConfig("action_trigger")
end

slot0_0.GetSubTargets = function(slot0)
	local slot1
	slot1 = slot0:getConfig("sub_targets")

	if type(slot1) ~= "table" then
		return {}
	end

	return slot1
end

slot0_0.GetRect = function(slot0)
	return UnityEngine.Rect.New(unpack(slot0:getConfig("rect")))
end

slot0_0.GetTriggerRect = function(slot0)
	return UnityEngine.Rect.New(unpack(slot0:getConfig("trigger_rect")))
end

slot0_0.GetPlaneRotations = function(slot0)
	return _.map(slot0:getConfig("plane_rotation"), function (slot0)
		return Quaternion.New(unpack(slot0))
	end)
end

slot0_0.GetPlaneScales = function(slot0)
	return _.map(slot0:getConfig("plane_scale"), function (slot0)
		return Vector3.New(unpack(slot0))
	end)
end

slot0_0.GetRevertTime = function(slot0)
	return slot0:getConfig("back_time")
end

slot0_0.GetActionRevertTime = function(slot0)
	return slot0:getConfig("action_back_time")
end

slot0_0.GetHeadTrackPath = function(slot0)
	return slot0:getConfig("head_track")
end

slot0_0.GetTriggerFaceAnim = function(slot0)
	return slot0:getConfig("action_emote")
end

slot0_0.GetIKTipOffset = function(slot0)
	local slot1
	slot1 = slot0:getConfig("tip_offset")

	if type(slot1) ~= "table" then
		return Vector2.zero
	end

	return Vector2.New(unpack(slot1))
end

slot0_0.GetTimelineAction = function(slot0)
	local slot1, slot2_1
	slot1 = slot0:getConfig("timeline_action")

	if type(slot1) ~= "table" then
		return
	end

	slot2_1 = {
		intParameter = 0,
		floatParameter = 0,
		stringParameter = slot1[1]
	}

	switch(slot1[1], {
		TimelineIKStart = function (slot0)
			slot2_1.intParameter = slot0
		end,
		TimelineSelect = function (slot0)
			slot2_1.intParameter = slot0
		end,
		TimelinePlayOnTime = function (slot0)
			slot2_1.floatParameter = slot0
		end
	}, nil, unpack(slot1, 2))

	return slot2_1
end

return slot0_0
