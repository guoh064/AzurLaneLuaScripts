local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("RoomIKConfigCompiler")

slot1_0 = function(slot0)
	return switch(slot0[1], {
		function (slot0, slot1)
			return 0
		end,
		function ()
			return 0
		end,
		function (slot0, slot1)
			return slot0
		end,
		function (slot0, slot1)
			return slot0
		end,
		function (slot0, slot1, slot2, slot3)
			return slot0
		end,
		function (slot0)
			return 0
		end
	}, function (slot0)
		local slot1
		slot1 = type(slot0)

		return slot1 == "number" and slot0 or 0
	end, unpack(slot0, 2))
end

slot0_0.BuildSubTargets = function(slot0)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = slot0:GetSubTargets()
	slot2_1 = slot0:GetPlaneRotations()
	slot3_1 = slot0:GetPlaneScales()

	return _.map(_.range(#slot1_1), function (slot0)
		return {
			name = slot1_1[slot0][1],
			planeRot = slot2_1[slot0],
			planeScale = slot3_1[slot0]
		}
	end)
end

slot0_0.BuildController = function(slot0, slot1)
	local slot3
	slot1 = slot1 or {}
	slot3 = {
		triggerName = slot0:getConfig("trigger_param")[2],
		controllerName = slot0:GetControllerPath(),
		subTargets = slot0_0.BuildSubTargets(slot0),
		actionType = slot0:GetActionTriggerParams()[1],
		controlRect = slot0:GetRect(),
		actionRect = slot0:GetTriggerRect(),
		backTime = slot1.backTime or slot0:GetRevertTime(),
		actionRevertTime = slot1.actionRevertTime or slot0:GetActionRevertTime(),
		timelineActionEvent = slot1.timelineActionEvent,
		ignoreDrag = slot1.ignoreDrag or false
	}

	return Dorm3dIKController.New(slot3)
end

slot2_0 = function(slot0, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot2.target_ik

	if _.detect(slot0, function (slot0)
		return slot0[1] == slot3_1
	end) then
		return
	end

	slot1[slot3_1] = {
		back_time = slot2.back_time
	}
	slot4 = {
		slot3_1,
		0,
		{}
	}

	if slot2.trigger_dialogue > 0 then
		slot4[3] = {
			4,
			0,
			slot2.trigger_dialogue
		}
	end

	table.insert(slot0, slot4)
end

slot3_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = Dorm3dIK.New({
		configId = slot0[1]
	})
	slot3 = slot0[3]
	slot4 = slot1_0(slot3)
	slot5 = slot2:GetRevertTime()
	slot6 = slot1[slot2:GetConfigID()]
	slot7 = tobool(slot6)

	if slot7 then
		slot4 = slot6.back_time
		slot5 = slot6.back_time
		slot2.ignoreDrag = true
	end

	return {
		ikData = slot2,
		link = slot3,
		controller = slot0_0.BuildController(slot2, {
			backTime = slot5,
			actionRevertTime = slot4,
			ignoreDrag = slot7
		})
	}
end

slot0_0.Compile = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	assert(type(slot0_1) == "table", "Invalid IK status config")
	assert(type(slot0_1.ik_id) == "table", "Invalid IK status ik_id: " .. tostring(slot0_1.id))
	assert(type(slot0_1.touch_data) == "table", "Invalid IK status touch_data: " .. tostring(slot0_1.id))

	slot1_1 = table.shallowCopy(slot0_1.ik_id)
	slot2_1 = {}

	_.each(slot0_1.touch_data, function (slot0)
		local slot1, slot2, slot3
		assert(type(slot0) == "table" and type(slot0[3]) == "table", "Invalid IK touch link in status: " .. tostring(slot0_1.id))

		slot1 = slot0[3]

		if slot1[1] == 7 then
			slot2 = slot1[2]

			assert(slot2, "Missing IK touch move id in status: " .. tostring(slot0_1.id))

			slot3 = pg.dorm3d_ik_touch_move[slot2]

			assert(slot3, "Missing dorm3d_ik_touch_move config: " .. tostring(slot2))
			slot2_0(slot1_1, slot2_1, slot3)
		end
	end)

	slot3_1 = {}
	slot4_1 = {}
	slot5_1 = {}

	_.each(slot1_1, function (slot0)
		local slot1
		slot1 = slot3_0(slot0, slot2_1)

		table.insert(slot3_1, slot1.ikData)
		table.insert(slot4_1, slot1.controller)

		slot5_1[slot1.ikData:GetControllerPath()] = slot1.link
	end)

	slot6_1 = {}
	slot7_1 = {}

	_.each(slot0_1.touch_data, function (slot0)
		local slot1
		slot1 = pg.dorm3d_ik_touch[slot0[1]]

		assert(slot1, "Missing dorm3d_ik_touch config: " .. tostring(slot0[1]))

		if #slot1.scene_item > 0 and not slot7_1[slot1.scene_item] then
			slot7_1[slot1.scene_item] = true

			table.insert(slot6_1, {
				id = slot0[1],
				path = slot1.scene_item
			})
		end
	end)

	return {
		touchDatas = slot0_1.touch_data,
		layers = slot3_1,
		controllers = slot4_1,
		actionDict = slot5_1,
		sceneItems = slot6_1
	}
end

return slot0_0
