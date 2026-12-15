local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("RoomIKSessionBuilder")

slot1_0 = function(slot0, slot1)
	local slot2_1, slot3_1
	if slot1 then
		return slot1
	end

	slot2_1 = {}

	if not slot0 or IsNil(slot0) then
		return slot2_1
	end

	slot3_1 = {}

	table.Foreach(DormConst.boneMap, function (slot0, slot1)
		slot3_1[slot1] = slot0
	end)
	table.IpairsCArray(slot0:GetComponentsInChildren(typeof(Transform), true), function (slot0, slot1)
		local slot2
		slot2 = slot3_1[slot1.name]

		if slot2 then
			slot2_1[slot2] = slot1
		end
	end)

	return slot2_1
end

slot2_0 = function(slot0, slot1)
	assert(slot0 and not IsNil(slot0), slot1)

	return slot0
end

slot3_0 = function(slot0_1)
	_.each(slot0_1.controllers, function (slot0)
		local slot1_2, slot4_2
		slot1_2 = slot0:GetControllerPath()

		assert(type(slot1_2) == "string" and slot1_2 ~= "", "Invalid IK controller path")

		slot4_2 = slot2_0(tf(slot2_0(slot2_0(slot0_1.ikRoot:Find(slot1_2), "Missing IK layer: " .. slot1_2):GetComponent(typeof(RootMotion.FinalIK.IKExecutionOrder)), "Missing IKExecutionOrder: " .. slot1_2)):Find("Container/SubTargets"), "Missing IK SubTargets: " .. slot1_2)

		_.each(slot0:GetSubTargets(), function (slot0)
			local slot1, slot2
			slot1 = slot0.name

			slot2_0(slot0_1.boneMaps[slot1], string.format("Missing IK BoneMap: %s (%s)", tostring(slot1), slot1_2))

			slot2 = slot2_0(slot4_2:Find(slot1), string.format("Missing IK SubTarget: %s (%s)", tostring(slot1), slot1_2))

			slot2_0(slot2_0(slot2:Find("Plane"), string.format("Missing IK SubTarget Plane: %s (%s)", tostring(slot1), slot1_2)):GetComponent(typeof(UnityEngine.MeshCollider)), string.format("Missing IK SubTarget MeshCollider: %s (%s)", tostring(slot1), slot1_2))
			slot2_0(slot2:Find("Target"), string.format("Missing IK SubTarget Target: %s (%s)", tostring(slot1), slot1_2))
		end)
	end)
end

slot0.Ctor = function(slot0, slot1)
	slot0.system = slot1
end

slot0.BuildNormal = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	assert(slot1, "Missing LadyEnv when building IK session")
	assert(slot2, "Missing IK config when building session")

	slot4 = RoomIKConfigCompiler.Compile(slot2)
	slot5 = slot0.system:GetCameraRoot()
	slot6 = slot0.system:GetIKPointByName(slot2.character_position)
	slot7 = {
		mode = "normal",
		statusId = slot2.id,
		config = slot2,
		ladyEnv = slot1,
		compiled = slot4,
		layers = slot4.layers,
		controllers = slot4.controllers,
		actionDict = slot4.actionDict,
		touchDatas = slot4.touchDatas,
		sceneItems = slot4.sceneItems,
		ikRoot = slot1.ladyIKRoot,
		boneMaps = slot1_0(slot1.lady, slot1.ladyBoneMaps),
		colliders = slot1.ladyColliders,
		raycaster = slot0.system:GetSceneRaycaster()
	}
	slot8 = slot5 and slot5:Find(slot2.ik_camera)
	slot7.ikCameraTF = slot8
	slot7.stayPoint = slot6 and slot6:Find("StayPoint")
	slot7.onLayerAction = slot3

	return slot7
end

slot0.BuildTimeline = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot10, slot11, slot12, slot7_1, slot8_1, slot9_1
	assert(slot1, "Missing timeline lady GameObject")

	slot5 = pg.dorm3d_ik_timeline_status[slot2]

	assert(slot5, "Missing dorm3d_ik_timeline_status config: " .. tostring(slot2))

	slot6 = slot1.transform
	slot7_1 = {}
	slot8_1 = {}

	table.IpairsCArray(slot1:GetComponentsInChildren(typeof(UnityEngine.Collider), true), function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = tf(slot1)

		if slot1.name == "SafeCollider" then
			table.insert(slot8_1, {
				active = false,
				target = slot2
			})

			return
		end

		if slot1:GetType():Equals(typeof(UnityEngine.MeshCollider)) then
			return
		end

		slot3 = slot2.name
		slot4 = slot3 and string.find(slot3, "Collider")
		slot4 = slot4 or -1

		if slot4 <= 0 then
			errorMsg("Wrong Name to lady Collider : " .. slot3)

			return
		end

		slot5 = string.sub(slot3, 1, slot4 - 1)

		if slot5 == "Body" or slot5 == "Safe" then
			table.insert(slot8_1, {
				active = false,
				target = slot2
			})

			return
		end

		if DormConst.BONE_TO_TOUCH[slot5] == nil then
			return
		end

		slot7_1[slot5] = slot2

		table.insert(slot8_1, {
			active = true,
			target = slot2
		})
	end)

	slot9_1 = {}
	slot10 = _.map(slot5.ik_id, function (slot0)
		local slot1
		slot1 = Dorm3dIK.New({
			configId = slot0
		})

		table.insert(slot9_1, slot1)

		return RoomIKConfigCompiler.BuildController(slot1, {
			timelineActionEvent = slot1:GetTimelineAction()
		})
	end)
	slot11 = {
		mode = "timeline",
		statusId = slot2,
		config = slot5,
		ladyEnv = slot0.system:GetCurrentLadyEnv(),
		layers = slot9_1,
		controllers = slot10,
		actionDict = {},
		touchDatas = {}
	}
	slot12 = {}
	slot11.sceneItems = slot12
	slot11.ikRoot = slot6 and slot6:Find("IKLayers")
	slot11.boneMaps = slot1_0(slot6)
	slot11.colliders = slot7_1
	slot11.colliderChanges = slot8_1
	slot11.raycaster = slot3 and slot3:GetComponent(typeof(UnityEngine.EventSystems.PhysicsRaycaster))
	slot11.raycastCameraTF = slot3
	slot11.onLayerAction = slot4

	return slot11
end

slot0.ValidateSpec = function(slot0_1, slot1_1)
	assert(type(slot1_1) == "table", "Invalid RoomIK SessionSpec")
	assert(slot1_1.mode == "normal" or slot1_1.mode == "timeline", "Invalid RoomIK session mode: " .. tostring(slot1_1.mode))
	assert(slot1_1.statusId, "Missing RoomIK status id")
	assert(type(slot1_1.layers) == "table", "Missing RoomIK layers")
	assert(slot1_1.mode == "normal" or #slot1_1.layers > 0, "Missing RoomIK timeline layers")
	assert(type(slot1_1.controllers) == "table" and #slot1_1.controllers == #slot1_1.layers, "RoomIK layer/controller count mismatch")
	assert(type(slot1_1.actionDict) == "table", "Missing RoomIK action dictionary")
	assert(type(slot1_1.touchDatas) == "table", "Missing RoomIK touch data")
	assert(type(slot1_1.sceneItems) == "table", "Missing RoomIK scene items")

	if #slot1_1.controllers > 0 then
		slot2_0(slot1_1.ikRoot, "Missing RoomIK IK root")
	end

	assert(type(slot1_1.boneMaps) == "table", "Missing RoomIK BoneMap")
	assert(type(slot1_1.colliders) == "table", "Missing RoomIK colliders")
	assert(slot1_1.raycaster or slot1_1.raycastCameraTF, "Missing RoomIK raycaster source")

	if slot1_1.raycaster then
		slot2_0(slot1_1.raycaster, "Missing RoomIK raycaster")
	else
		slot2_0(slot1_1.raycastCameraTF, "Missing RoomIK raycast camera")
	end

	slot3_0(slot1_1)
	_.each(slot1_1.layers, function (slot0)
		local slot1
		if not slot0.ignoreDrag then
			slot1 = slot0:GetTriggerBoneName()

			slot2_0(slot1_1.colliders[slot1], "Missing IK collider: " .. tostring(slot1))
		end
	end)
	_.each(slot1_1.touchDatas, function (slot0)
		local slot1
		slot1 = pg.dorm3d_ik_touch[slot0[1]]

		assert(slot1, "Missing dorm3d_ik_touch config: " .. tostring(slot0[1]))

		if #slot1.scene_item > 0 then
			slot2_0(slot0_1.system:GetSceneItem(slot1.scene_item), "Missing IK scene item: " .. slot1.scene_item)
		else
			slot2_0(slot1_1.colliders[slot1.body], "Missing IK touch collider: " .. tostring(slot1.body))
		end
	end)

	if slot1_1.mode == "normal" then
		slot2_0(slot1_1.ladyEnv and slot1_1.ladyEnv.ladyCollider, "Missing IK lady collider")
		slot2_0(slot1_1.ikCameraTF, "Missing IK camera: " .. tostring(slot1_1.config.ik_camera))
		slot2_0(slot1_1.stayPoint, "Missing IK StayPoint: " .. tostring(slot1_1.config.character_position))
		_.each(slot1_1.sceneItems, function (slot0)
			slot0.target = slot2_0(slot0_1.system:GetSceneItem(slot0.path), string.format("dorm3d_ik_touch:%d without scene_item:%s", slot0.id, slot0.path))
		end)
		_.each(slot1_1.config.hide_scene_item or {}, function (slot0)
			slot2_0(slot0_1.system:GetSceneItem(slot0), "Missing IK hidden scene item: " .. tostring(slot0))
		end)
		_.each(slot1_1.config.enter_scene_anim or {}, function (slot0)
			local slot1
			slot1 = pg.dorm3d_scene_animator[slot0[1]]

			assert(slot1, "Missing dorm3d_scene_animator config: " .. tostring(slot0[1]))
			slot2_0(slot0_1.system:GetSceneItem(slot1.item_name), "Missing IK animated scene item: " .. tostring(slot1.item_name))
		end)
	else
		_.each(slot1_1.colliderChanges or {}, function (slot0)
			slot2_0(slot0.target, "Missing timeline IK collider")
		end)
	end

	assert(type(slot1_1.onLayerAction) == "function", "Missing RoomIK layer action callback")

	slot1_1.validated = true

	return slot1_1
end

return slot0
