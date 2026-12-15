local slot0_0
pg = pg or {}
slot0_0 = singletonClass("IKMgr")
pg.IKMgr = slot0_0

slot0_0.Ctor = function(slot0)
	slot0.activeIKLayers = {}
	slot0.holdingStatus = {}
	slot0.cacheIKInfos = {}
	slot0.moveCallback = nil
end

slot0_0.RegisterEnv = function(slot0, slot1, slot2)
	slot0.ladyIKRoot = slot1
	slot0.ladyBoneMaps = slot2

	slot0:CreateUpdate()
end

slot0_0.RegisterOnIKLayerActive = function(slot0, slot1)
	slot0.onIKLayerActive = slot1
end

slot0_0.RegisterOnIKLayerDeactive = function(slot0, slot1)
	slot0.onIKLayerDeactive = slot1
end

slot0_0.RegisterOnIKLayerDrag = function(slot0, slot1)
	slot0.onIKLayerDrag = slot1
end

slot0_0.RegisterOnIKLayerAction = function(slot0, slot1)
	slot0.onIKLayerAction = slot1
end

slot0_0.UnregisterEnv = function(slot0)
	slot0.onIKLayerActive = nil
	slot0.onIKLayerDeactive = nil
	slot0.onIKLayerDrag = nil
	slot0.onIKLayerAction = nil

	slot0:ExitIKStatus()

	slot0.ladyIKRoot = nil
	slot0.ladyBoneMaps = nil

	slot0:DisposeUpdate()
end

slot0_0.CreateUpdate = function(slot0_1)
	if slot0_1.updateHandler then
		return
	end

	slot0_1.updateHandler = UpdateBeat:CreateListener(function ()
		xpcall(function ()
			slot0_1:Update()
		end, function (...)
			errorMsg(debug.traceback(...))
		end)
	end)

	UpdateBeat:AddListener(slot0_1.updateHandler)
end

slot0_0.DisposeUpdate = function(slot0)
	if not slot0.updateHandler then
		return
	end

	UpdateBeat:RemoveListener(slot0.updateHandler)

	slot0.updateHandler = nil
end

slot0_0.SetIKStatus = function(slot0_1, slot1)
	slot0_1.readyIKLayers = slot1

	table.Foreach(slot1, function (slot0, slot1)
		local slot3, slot4_2, slot6_2
		slot0_1.cacheIKInfos[slot1] = {}
		slot3 = slot0_1.ladyIKRoot:Find(slot1:GetControllerPath()):GetComponent(typeof(RootMotion.FinalIK.IKExecutionOrder))
		slot4_2 = {}

		table.IpairsCArray(slot3.IKComponents, function (slot0, slot1)
			slot4_2[slot0 + 1] = slot1:GetIKSolver()
		end)

		slot0_1.cacheIKInfos[slot1].solvers = slot4_2
		slot0_1.cacheIKInfos[slot1].weights = _.map(slot4_2, function (slot0)
			return slot0.IKPositionWeight
		end)
		slot6_2 = tf(slot3):Find("Container/SubTargets")

		table.Foreach(slot1:GetSubTargets(), function (slot0, slot1)
			local slot2
			slot2 = slot6_2:Find(slot1.name .. "/Plane")
			slot2.localRotation = slot1.planeRot
			slot2.localScale = slot1.planeScale
		end)
	end)
end

slot0_0.ExitIKStatus = function(slot0)
	slot0:ResetAllIKLayers()

	slot0.readyIKLayers = nil
	slot0.ikHandler = nil
	slot0.ikRevertHandler = nil

	table.clear(slot0.activeIKLayers)
	table.clear(slot0.cacheIKInfos)
	table.clear(slot0.holdingStatus)
end

slot0_0.Update = function(slot0_1)
	(function ()
		local slot0, slot2_2
		if not slot0_1.ikHandler then
			return
		end

		if not slot0_1.ikHandler.targetScreenOffset then
			return
		end

		slot0 = slot0_1.ikHandler.rect
		slot2_2 = slot0:PointToNormalized(slot0_1.ikHandler.targetScreenOffset) - slot0:PointToNormalized(Vector2.zero)

		_.each(slot0_1.ikHandler.subPlanes, function (slot0)
			slot0.target.position = slot0_0.GetPostionByRatio(slot0.planeData, slot2_2)
		end)
	end)()

	if slot0_1.ikRevertHandler then
		slot0_1.ikRevertHandler()
	end
end

slot0_0.OnDragBegin = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot6, slot8, slot10, slot9_1
	slot4 = _.detect(slot0_1.readyIKLayers, function (slot0)
		return slot0:GetTriggerName() == slot1_1
	end)

	if not slot4 then
		return
	end

	if not slot3 and slot4:IsIgnoreDrag() then
		return
	end

	warning("ENABLEIK", slot4:GetControllerPath())

	slot6 = slot0_1.ladyIKRoot:Find(slot4:GetControllerPath()):GetComponent(typeof(RootMotion.FinalIK.IKExecutionOrder))
	slot8 = pg.UIMgr.GetInstance().uiCamera:Find("Canvas").rect
	slot2 = Vector2.New(slot2.x / Screen.width * slot8.width, slot2.y / Screen.height * slot8.height)
	slot9_1 = {
		ikData = slot4,
		list = slot6
	}

	if not slot0_1.holdingStatus[slot4] then
		local slot11_1, slot12_1
		slot9_1.rect = slot4:GetControlRect()
		slot10 = slot4:GetActionType()

		if slot10 == Dorm3dIK.ACTION_TRIGGER.RELEASE_ON_TARGET or slot10 == Dorm3dIK.ACTION_TRIGGER.TOUCH_TARGET then
			slot9_1.triggerRect = slot4:GetActionRect()
		end

		slot9_1.originScreenPosition = slot2
		slot11_1 = tf(slot6):Find("Container/SubTargets")
		slot12_1 = {}

		assert(slot11_1)
		_.each(slot4:GetSubTargets(), function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot6
			slot1 = slot11_1:Find(slot0.name)
			slot2 = slot1:Find("Plane")
			slot3 = slot1:Find("Target")
			slot4 = slot0_0.TransformMesh(slot2:GetComponent(typeof(UnityEngine.MeshCollider)))
			slot5 = slot0_1.ladyBoneMaps[slot0.name]
			slot4.origin = slot5.position
			slot6 = slot9_1.rect
			slot2.position = slot0_0.GetPostionByRatio(slot4, Vector2.New(slot6.center.x / slot6.width, slot6.center.y / slot6.height))
			slot3.position = slot5.position

			table.insert(slot12_1, {
				planeData = slot4,
				target = slot3
			})
		end)

		slot9_1.subPlanes = slot12_1

		setActive(slot6, true)
	else
		slot9_1 = slot0_1.holdingStatus[slot4].ikHandler
		slot9_1.originScreenPosition = slot9_1.originScreenPosition + slot2 - slot9_1.screenPosition
		slot0_1.holdingStatus[slot4] = nil
	end

	slot0_1.ikHandler = slot9_1

	existCall(slot0_1.onIKLayerActive, slot9_1)
end

slot0_0.HandleBodyDrag = function(slot0, slot1)
	local slot2, slot4, slot6, slot9, slot5_1, slot7_1, slot8_1
	if not slot0.ikHandler then
		return
	end

	slot2 = slot0.ikHandler
	slot4 = pg.UIMgr.GetInstance().uiCamera:Find("Canvas").rect
	slot1 = Vector2.New(slot1.x / Screen.width * slot4.width, slot1.y / Screen.height * slot4.height)
	slot2.screenPosition = slot1
	slot5_1 = slot1 - slot2.originScreenPosition
	slot6 = slot2.ikData
	slot7_1 = slot2.rect
	slot8_1 = slot7_1:Contains(slot5_1)
	slot9 = slot2.triggerRect and slot2.triggerRect:Contains(slot5_1)

	if not slot8_1 and slot6:GetActionType() == Dorm3dIK.ACTION_TRIGGER.TOUCH_TARGET and slot9 then
		slot0.ikHandler = nil

		existCall(slot0.onIKLayerDeactive, slot2, true)
		table.insert(slot0.activeIKLayers, slot6)
		slot0:PlayIKAction(slot2)

		return
	end

	slot0.ikHandler.targetScreenOffset = (function ()
		local slot0, slot1, slot2, slot6, slot7, slot8
		if slot8_1 then
			return slot5_1
		end

		slot0 = slot5_1
		slot1 = slot7_1.center
		slot2 = {
			{
				Vector2.New(slot7_1.xMin, slot7_1.yMin),
				Vector2.New(slot7_1.xMin, slot7_1.yMax)
			},
			{
				Vector2.New(slot7_1.xMin, slot7_1.yMax),
				Vector2.New(slot7_1.xMax, slot7_1.yMax)
			},
			{
				Vector2.New(slot7_1.xMax, slot7_1.yMax),
				Vector2.New(slot7_1.xMax, slot7_1.yMin)
			}
		}
		slot6 = slot7_1.yMin
		slot2[4] = {
			Vector2.New(slot7_1.xMax, slot7_1.yMin),
			Vector2.New(slot7_1.xMin, slot6)
		}

		for slot6 = 1, 4 do
			slot7, slot8 = SegmentUtil.GetCrossPoint(slot1, slot0, unpack(slot2[slot6]))

			if slot7 then
				return slot8
			end
		end

		assert(false)

		return slot0
	end)()

	existCall(slot0.onIKLayerDrag, slot0.ikHandler)
end

slot0_0.ReleaseDrag = function(slot0)
	local slot1, slot2, slot4, slot5
	if not slot0.ikHandler then
		return
	end

	slot1 = slot0.ikHandler
	slot2 = slot1.ikData
	slot3 = nil
	slot4 = slot2:GetActionType()

	if slot4 == Dorm3dIK.ACTION_TRIGGER.RELEASE then
		slot3 = true
	elseif slot4 == Dorm3dIK.ACTION_TRIGGER.RELEASE_ON_TARGET then
		slot6 = slot1.screenPosition - slot1.originScreenPosition

		if slot1.triggerRect and slot1.triggerRect:Contains(slot6) then
			slot3 = true
		end
	end

	slot0.ikHandler = nil

	existCall(slot0.onIKLayerDeactive, slot1, slot3)

	if slot3 then
		table.insert(slot0.activeIKLayers, slot2)
		slot0:PlayIKAction(slot1)

		return
	end

	slot5 = slot2:GetBackTime()

	if slot5 < 999 then
		table.insert(slot0.activeIKLayers, slot2)
		slot0:PlayIKRevert(slot5)
	else
		slot0.holdingStatus[slot2] = {
			ikHandler = slot1
		}
	end
end

slot0_0.PlayIKRevert = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = Time.time

	slot0_1.ikRevertHandler = function()
		local slot0_2
		slot0_2 = Time.time - slot3_1

		_.each(slot0_1.activeIKLayers, function (slot0)
			local slot1_3, slot3_3
			slot1_3 = 1

			if slot1_1 > 0 then
				slot1_3 = slot0_2 / slot1_1
			end

			slot3_3 = slot0_1.cacheIKInfos[slot0].weights

			table.Foreach(slot0_1.cacheIKInfos[slot0].solvers, function (slot0, slot1)
				slot1.IKPositionWeight = math.lerp(slot3_3[slot0], 0, slot1_3)
			end)
		end)

		if slot1_1 <= slot0_2 then
			slot0_1:ResetActiveIKs()

			slot0_1.ikRevertHandler = nil

			existCall(slot2_1)
		end
	end

	slot0_1.ikRevertHandler()
end

slot0_0.ResetIK = function(slot0, slot1_1)
	local slot2, slot6_1
	slot2 = _.detect(slot0.readyIKLayers, function (slot0)
		return slot0:GetTriggerName() == slot1_1
	end)

	if not slot2 then
		return
	end

	setActive(slot0.ladyIKRoot:Find(slot2:GetControllerPath()):GetComponent(typeof(RootMotion.FinalIK.IKExecutionOrder)), false)

	slot6_1 = slot0.cacheIKInfos[slot2].weights

	table.Foreach(slot0.cacheIKInfos[slot2].solvers, function (slot0, slot1)
		slot1.IKPositionWeight = slot6_1[slot0]

		slot1:FixTransforms()
	end)

	slot0.holdingStatus[slot2] = nil

	slot0:CancelMove(true)
end

slot0_0.ResetIKLayers = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = {}

	_.each(slot1 or {}, function (slot0)
		local slot1, slot2, slot3
		if not slot0 or slot2_1[slot0] then
			return
		end

		slot2_1[slot0] = true
		slot1 = slot0:GetControllerPath()
		slot2 = slot0_1.ladyIKRoot
		slot2 = slot2 and slot0_1.ladyIKRoot:Find(slot1)

		if slot2 and not IsNil(slot2) then
			setActive(slot2, false)
		end

		slot3 = slot0_1.cacheIKInfos[slot0]

		if slot3 then
			local slot5_2
			slot5_2 = slot3.weights

			table.Foreach(slot3.solvers, function (slot0, slot1)
				slot1.IKPositionWeight = slot5_2[slot0]
			end)
		end
	end)
end

slot0_0.ResetAllIKLayers = function(slot0)
	local slot2, slot1_1
	slot1_1 = {}

	slot2 = function(slot0)
		if not slot0 then
			return
		end

		table.insert(slot1_1, slot0)
	end

	_.each(slot0.readyIKLayers or {}, slot2)
	_.each(slot0.activeIKLayers or {}, slot2)
	_.each(_.keys(slot0.holdingStatus), slot2)

	if slot0.ikHandler then
		slot2(slot0.ikHandler.ikData)
	end

	slot0:ResetIKLayers(slot1_1)
	table.clear(slot0.activeIKLayers)
	table.clear(slot0.holdingStatus)

	slot0.ikHandler = nil
	slot0.ikRevertHandler = nil

	slot0:CancelMove(true)
end

slot0_0.ResetActiveIKs = function(slot0)
	table.insertto(slot0.activeIKLayers, _.keys(slot0.holdingStatus))
	table.clear(slot0.holdingStatus)
	slot0:ResetIKLayers(slot0.activeIKLayers)
	table.clear(slot0.activeIKLayers)
	slot0:CancelMove(true)
end

slot0_0.PlayIKAction = function(slot0_1, slot1_1)
	warning("Trigger IK", slot1_1.ikData:GetControllerPath())
	seriesAsync({
		function (slot0)
			table.insertto(slot0_1.activeIKLayers, _.keys(slot0_1.holdingStatus))
			table.clear(slot0_1.holdingStatus)
			slot0_1:PlayIKRevert(slot1_1.ikData:GetActionRevertTime(), slot0)
		end,
		function (slot0)
			existCall(slot0_1.onIKLayerAction, slot1_1)
		end
	})
end

slot0_0.PlayIKMove = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5_1, slot6)
	local slot7, slot11, slot8_1, slot9_1, slot10_1
	slot0_1:CancelMove(true)

	slot0_1.ikRevertHandler = nil
	slot7 = _.detect(slot0_1.readyIKLayers, function (slot0)
		return slot0:GetTriggerName() == slot2_1
	end)

	if not slot7 then
		existCall(slot6)

		return
	end

	warning("PLAY IKMOVE", slot7:GetControllerPath())
	slot0_1:OnDragBegin(slot2_1, slot1, true)

	if not slot0_1.ikHandler then
		existCall(slot6)

		return
	end

	slot8_1 = Time.time + slot5_1
	slot9_1 = slot1
	slot10_1 = slot0_1.ikHandler.originScreenPosition + slot0_1.ikHandler.rect:NormalizedToPoint(slot3) * slot4
	slot0_1.moveCallback = slot6

	slot11 = function()
		local slot0, slot1, slot3
		if not slot0_1.ikHandler or slot8_1 < Time.time then
			slot0 = slot0_1.moveTimer
			slot0_1.moveTimer = nil
			slot1 = slot0_1.moveCallback
			slot0_1.moveCallback = nil

			slot0_1:ReleaseDrag()

			if slot0 then
				slot0:Stop()
			end

			existCall(slot1, false)

			return
		end

		slot1 = Vector2.Lerp(slot10_1, slot9_1, math.max(0, slot8_1 - Time.time) / slot5_1)
		slot3 = pg.UIMgr.GetInstance().uiCamera:Find("Canvas").rect

		slot0_1:HandleBodyDrag(Vector2.New(slot1.x / slot3.width * Screen.width, slot1.y / slot3.height * Screen.height))
	end

	slot0_1.moveTimer = FrameTimer.New(slot11, 1, -1)

	slot0_1.moveTimer:Start()
	slot11()
end

slot0_0.CancelMove = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.moveTimer
	slot0.moveTimer = nil

	if slot2 then
		slot2:Stop()
	end

	slot3 = slot0.moveCallback
	slot0.moveCallback = nil

	existCall(slot3, slot1)
end

slot0_0.TransformMesh = function(slot0)
	local slot5
	slot1 = slot0.sharedMesh
	slot3 = slot0.transform:TransformPoint(slot1.vertices[0])
	slot5 = slot0.transform:TransformPoint(slot1.vertices[2])

	return {
		horizontal = slot0.transform:TransformPoint(slot1.vertices[1]) - slot3,
		verticle = slot5 - slot3,
		origin = slot3
	}
end

slot0_0.GetPostionByRatio = function(slot0, slot1)
	return slot0.horizontal * slot1.x + slot0.verticle * slot1.y + slot0.origin
end
