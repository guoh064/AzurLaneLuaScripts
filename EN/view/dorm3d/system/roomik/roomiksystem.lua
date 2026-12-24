local slot0_0
slot0_0 = class("RoomIKSystem", import("view.dorm3d.Core.BaseSystem"))
slot0_0.ENTER_IK = "RoomIKSystem.ENTER_IK"
slot0_0.REPLACE_IK_STATUS = "RoomIKSystem.REPLACE_IK_STATUS"
slot0_0.PLAY_EFFECT = "RoomIKSystem.PLAY_EFFECT"
slot0_0.EXIT_IK_WITH_RETURN = "RoomIKSystem.EXIT_IK_WITH_RETURN"
slot0_0.ENTER_STOCKING_IK_MODE = "RoomIKSystem.ENTER_STOCKING_IK_MODE"
slot0_0.EXIT_STOCKING_IK_MODE = "RoomIKSystem.EXIT_STOCKING_IK_MODE"
slot0_0.ENTER_AIMIK_IK_MODE = "RoomIKSystem.ENTER_AIMIK_IK_MODE"
slot0_0.EXIT_AIMIK_IK_MODE = "RoomIKSystem.EXIT_AIMIK_IK_MODE"
slot0_0.ON_CONTROL_POINTER_DOWN = "RoomIKSystem.ON_CONTROL_POINTER_DOWN"
slot0_0.ON_CONTROL_POINTER_UP = "RoomIKSystem.ON_CONTROL_POINTER_UP"
slot0_0.ON_CONTROL_BEGIN_DRAG = "RoomIKSystem.ON_CONTROL_BEGIN_DRAG"
slot0_0.ON_CONTROL_DRAG = "RoomIKSystem.ON_CONTROL_DRAG"
slot0_0.ON_CONTROL_END_DRAG = "RoomIKSystem.ON_CONTROL_END_DRAG"
slot0_0.ON_IK_STATUS_CHANGED = "RoomIKSystem.ON_IK_STATUS_CHANGED"
slot0_0.ON_IK_LAYER_ACTION = "RoomIKSystem.ON_IK_LAYER_ACTION"
slot0_0.SET_IK_TIMELINE_STATUS = "RoomIKSystem.SET_IK_TIMELINE_STATUS"
slot0_0.EXIT_IK_TIMELINE_STATUS = "RoomIKSystem.EXIT_IK_TIMELINE_STATUS"
slot0_0.CYCLE_IK_CAMERA_GROUP = "RoomIKSystem.CYCLE_IK_CAMERA_GROUP"
slot0_0.SET_IK_SPECIAL_CALL = "RoomIKSystem.SET_IK_SPECIAL_CALL"
slot0_0.CONSUME_IK_SPECIAL_CALL = "RoomIKSystem.CONSUME_IK_SPECIAL_CALL"
slot0_0.GET_IK_BLOCK = "RoomIKSystem.GET_IK_BLOCK"
slot0_0.SET_IK_BLOCK = "RoomIKSystem.SET_IK_BLOCK"
slot0_0.RESET_IK_TIP_TIMER = "RoomIKSystem.RESET_IK_TIP_TIMER"
slot0_0.SET_IK_SWITCH_SKIN_ID = "RoomIKSystem.SET_IK_SWITCH_SKIN_ID"
slot0_0.SWITCH_IK_SKIN = "RoomIKSystem.SWITCH_IK_SKIN"
slot0_0.PLAY_TOUCH_IK_MOVE = "RoomIKSystem.PLAY_TOUCH_IK_MOVE"
slot0_0.IK_STATUS_DELTA = 0.5
slot0_0.IK_TIP_WAIT_TIME = 5
slot0_0.IK_STATUS = {
	RELEASE = 3,
	BEGIN = 1,
	TRIGGER = 4,
	DRAG = 2
}
slot0_0.MODE_STATE = {
	IDLE = "idle",
	REPLACING = "replacing",
	ENTERING = "entering",
	EXITING = "exiting",
	ACTIVE = "active"
}

slot0_0.OnInit = function(slot0)
	slot0.modeState = slot0_0.MODE_STATE.IDLE
	slot0.transitionSerial = 0
	slot0.pendingExitCallbacks = {}
	slot0.session = RoomIKSession.New()
	slot0.sessionBuilder = RoomIKSessionBuilder.New(slot0)
	slot0.driver = RoomIKDriver.New()
	slot0.input = RoomIKInput.New(slot0)
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.ENTER_IK, function (slot0, slot1, slot2, slot3)
		slot0_1:EnterIK(slot1, slot2, slot3)
	end)
	slot0_1:Bind(slot0_0.REPLACE_IK_STATUS, function (slot0, slot1, slot2, slot3)
		slot0_1:ReplaceIKStatus(slot1, slot2, slot3)
	end)
	slot0_1:Bind(slot0_0.EXIT_IK_WITH_RETURN, function (slot0, slot1, slot2, slot3)
		slot0_1:ExitIKWithReturn(slot1, slot2, slot3)
	end)
	slot0_1:Bind(slot0_0.ENTER_STOCKING_IK_MODE, function (slot0, slot1)
		slot0_1:EnterStockingIKMode(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_STOCKING_IK_MODE, function (slot0, slot1)
		slot0_1:ExitStockingIKMode(slot1)
	end)
	slot0_1:Bind(slot0_0.ENTER_AIMIK_IK_MODE, function (slot0, slot1)
		slot0_1:EnterAimIKMode(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_AIMIK_IK_MODE, function (slot0, slot1)
		slot0_1:ExitAimIKMode(slot1)
	end)
	slot0_1:Bind(slot0_0.ON_CONTROL_POINTER_DOWN, function (slot0, slot1)
		slot0_1.input:OnControlPointerDown(slot1)
	end)
	slot0_1:Bind(slot0_0.ON_CONTROL_POINTER_UP, function (slot0, slot1)
		slot0_1.input:OnControlPointerUp(slot1)
	end)
	slot0_1:Bind(slot0_0.ON_CONTROL_BEGIN_DRAG, function (slot0, slot1)
		slot0_1.input:OnControlBeginDrag(slot1)
	end)
	slot0_1:Bind(slot0_0.ON_CONTROL_DRAG, function (slot0, slot1, slot2)
		slot0_1.input:OnControlDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_CONTROL_END_DRAG, function (slot0, slot1)
		slot0_1.input:OnControlEndDrag(slot1)
	end)
	slot0_1:Bind(slot0_0.SET_IK_TIMELINE_STATUS, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:SetIKTimelineStatus(slot1, slot2, slot3, slot4)
	end)
	slot0_1:Bind(slot0_0.EXIT_IK_TIMELINE_STATUS, function (slot0, slot1)
		slot0_1:ExitIKTimelineStatus(slot1)
	end)
	slot0_1:Bind(slot0_0.CYCLE_IK_CAMERA_GROUP, function ()
		slot0_1:CycleIKCameraGroup()
	end)
	slot0_1:Bind(slot0_0.SET_IK_SPECIAL_CALL, function (slot0, slot1)
		slot0_1.session.ikSpecialCall = slot1
	end)
	slot0_1:Bind(slot0_0.CONSUME_IK_SPECIAL_CALL, function (slot0, slot1)
		local slot2
		slot2 = slot0_1:ConsumeIKSpecialCall()

		if slot1 then
			slot1.consumed = slot2
		end
	end)
	slot0_1:Bind(slot0_0.GET_IK_BLOCK, function (slot0, slot1)
		if slot1 then
			slot1.blockIK = slot0_1.session:IsBlocked()
		end
	end)
	slot0_1:Bind(slot0_0.SET_IK_BLOCK, function (slot0, slot1)
		slot0_1.session:SetLegacyBlock(slot1)
	end)
	slot0_1:Bind(slot0_0.RESET_IK_TIP_TIMER, function ()
		slot0_1:ResetIKTipTimer()
	end)
	slot0_1:Bind(slot0_0.SET_IK_SWITCH_SKIN_ID, function (slot0, slot1)
		slot0_1:SetIKSwitchSkinId(slot1)
	end)
	slot0_1:Bind(slot0_0.SWITCH_IK_SKIN, function (slot0, slot1, slot2, slot3)
		slot0_1:SwitchIKSkin(slot1, slot2, slot3)
	end)
	slot0_1:Bind(slot0_0.PLAY_TOUCH_IK_MOVE, function (slot0, slot1, slot2, slot3, slot4, slot5)
		slot0_1:PlayTouchIKMove(slot1, slot2, slot3, slot4, slot5)
	end)
end

slot0_0.OnUpdate = function(slot0)
	slot0:UpdateIKTarget()
end

slot0_0.OnDispose = function(slot0)
	local slot1
	slot0.transitionSerial = slot0.transitionSerial + 1

	if slot0.modeState ~= slot0_0.MODE_STATE.IDLE then
		slot0:Emit(DormEffectSystem.CLEAR_EFFECT)
	end

	slot1 = slot0:GetCurrentLadyEnv()

	if slot0:IsInIKTimelineMode() then
		slot0:ClearIKTimelineRuntime()
	elseif slot0.session.active and slot1 then
		slot0:ClearIKStatusRuntime(slot1)
	else
		slot0:RestoreIKTimelineColliders()
		slot0:CancelControlInput()
		slot0.driver:Detach()
	end

	slot0:ReleaseIKBlock()

	slot0.modeState = slot0_0.MODE_STATE.IDLE

	if slot0.input then
		slot0.input:Dispose()

		slot0.input = nil
	end

	slot0.pendingExitCallbacks = {}

	slot0.session:Invalidate()
end

slot0_0.WrapCallbackOnce = function(slot0, slot1_1)
	local slot2_1
	if not slot1_1 then
		return nil
	end

	slot2_1 = false

	return function (...)
		if slot2_1 then
			return
		end

		slot2_1 = true

		existCall(slot1_1, ...)
	end
end

slot0_0.FlushExitCallbacks = function(slot0, slot1)
	local slot2
	existCall(slot1)

	slot2 = slot0.pendingExitCallbacks
	slot0.pendingExitCallbacks = {}

	for slot6, slot7 in ipairs(slot2) do
		existCall(slot7)
	end
end

slot0_0.ResolveIKConfig = function(slot0, slot1_1, slot2_1)
	local slot4, slot3_1
	warning("switchIkstatus", slot2_1)

	slot3_1 = pg.dorm3d_ik_status[slot2_1]

	assert(slot3_1, "Missing dorm3d_ik_status config: " .. tostring(slot2_1))

	slot4 = function()
		local slot1
		if slot3_1.skin_id ~= slot1_1.skinId then
			slot1 = _.detect(pg.dorm3d_ik_status.get_id_list_by_base[slot3_1.base], function (slot0)
				return pg.dorm3d_ik_status[slot0].skin_id == slot1_1.skinId
			end)

			assert(slot1, string.format("Missing Status Config By Skin: %s original Status: %s", slot1_1.skinId, slot2_1))

			slot3_1 = pg.dorm3d_ik_status[slot1]
		end
	end

	if type(slot3_1.skin_id) == "table" then
		if not table.contains(slot3_1.skin_id, slot1_1.skinId) then
			slot4()
		end
	else
		slot4()
	end

	return slot3_1
end

slot0_0.BeginIKTransition = function(slot0, slot1)
	slot0.transitionSerial = slot0.transitionSerial + 1
	slot0.modeState = slot1

	return slot0.transitionSerial
end

slot0_0.IsIKTransitionActive = function(slot0, slot1, slot2)
	return slot0.transitionSerial == slot1 and slot0.modeState == slot2
end

slot0_0.AcquireIKBlock = function(slot0)
	if slot0.session.uiBlockHeld then
		return
	end

	slot0.session.uiBlockHeld = true

	slot0:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
end

slot0_0.ReleaseIKBlock = function(slot0)
	if not slot0.session.uiBlockHeld then
		return
	end

	slot0.session.uiBlockHeld = false

	slot0:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)
end

slot0_0.RunIKStatusTransition = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
	local slot8
	slot6_1 = slot6_1 or {}
	slot5_1 = slot0_1:WrapCallbackOnce(slot5_1)
	slot8 = {}

	table.insert(slot8, function (slot0)
		if not slot0_1:IsIKTransitionActive(slot4_1, slot3_1) then
			return
		end

		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE, slot1_1, "inIK", true)
		slot0_1:AcquireIKBlock()
		slot0_1:Emit(Dorm3dIKView.SET_CAMERA_BUTTON_ACTIVE, #pg.dorm3d_ik_status.get_id_list_by_camera_group[slot2_1.camera_group] > 1)
		slot0_1:Emit(Dorm3dIKView.SET_CONTROL_ACTIVE, true)
		slot0()
	end)

	if slot0_1:GetUIState() ~= "ik" then
		table.insert(slot8, function (slot0)
			if not slot0_1:IsIKTransitionActive(slot4_1, slot3_1) then
				return
			end

			slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, slot0, "ik")
		end)
	end

	table.insert(slot8, function (slot0)
		if not slot0_1:IsIKTransitionActive(slot4_1, slot3_1) then
			return
		end

		if slot3_1 == slot0_0.MODE_STATE.REPLACING then
			slot0_1:ClearIKStatusRuntime(slot1_1, slot6_1)

			slot0_1.session.currentIkConfig = slot2_1
		end

		Shader.SetGlobalFloat("_ScreenClipOff", 0)
		slot0_1:SetIKStatus(slot1_1, slot2_1, slot0, slot6_1, slot4_1, slot3_1, slot7_1)
	end)
	table.insert(slot8, function (slot0)
		if not slot0_1:IsIKTransitionActive(slot4_1, slot3_1) then
			return
		end

		slot0_1:ReleaseIKBlock()
		slot0()
	end)
	seriesAsync(slot8, function ()
		if not slot0_1:IsIKTransitionActive(slot4_1, slot3_1) then
			return
		end

		slot0_1.modeState = slot0_0.MODE_STATE.ACTIVE

		existCall(slot5_1)
	end)
end

slot0_0.EnterIK = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot2 = slot0_1:WrapCallbackOnce(slot2)

	assert(slot0_1.modeState == slot0_0.MODE_STATE.IDLE, string.format("Cannot enter IK from state: %s", tostring(slot0_1.modeState)))
	assert(not slot0_1:IsInIKTimelineMode(), "Cannot enter IK during timeline IK")

	slot4 = slot0_1:GetCurrentLadyEnv()

	assert(slot4, "Missing LadyEnv when enter IK")

	slot5 = slot0_1:ResolveIKConfig(slot4, slot1)
	slot6 = slot0_1.sessionBuilder:BuildNormal(slot4, slot5, function (slot0)
		slot0_1:OnNormalIKLayerAction(slot0)
	end)

	slot0_1:ValidateIKSpec(slot6)

	slot7 = slot0_1:BeginIKTransition(slot0_0.MODE_STATE.ENTERING)
	slot0_1.session.currentIkConfig = slot5

	slot0_1:RunIKStatusTransition(slot4, slot5, slot0_0.MODE_STATE.ENTERING, slot7, slot2, slot3, slot6)
end

slot0_0.ReplaceIKStatus = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot2 = slot0_1:WrapCallbackOnce(slot2)

	assert(slot0_1.modeState == slot0_0.MODE_STATE.ACTIVE, string.format("Cannot replace IK status from state: %s", tostring(slot0_1.modeState)))

	slot4 = slot0_1:GetCurrentLadyEnv()

	assert(slot4, "Missing LadyEnv when replace IK status")

	slot5 = slot0_1:ResolveIKConfig(slot4, slot1)
	slot6 = slot0_1.sessionBuilder:BuildNormal(slot4, slot5, function (slot0)
		slot0_1:OnNormalIKLayerAction(slot0)
	end)

	slot0_1:ValidateIKSpec(slot6)

	slot7 = slot0_1:BeginIKTransition(slot0_0.MODE_STATE.REPLACING)
	slot0_1.session.currentIkConfig = slot5

	slot0_1:RunIKStatusTransition(slot4, slot5, slot0_0.MODE_STATE.REPLACING, slot7, slot2, slot3, slot6)
end

slot0_0.ExitIK = function(slot0, slot1, slot2)
	slot3 = slot0.session.currentIkConfig

	assert(slot3, "Missing current IK config")
	slot0:ExitIKWithReturn({
		character_position = slot3.character_position,
		character_action = slot3.character_action
	}, slot1, slot2)
end

slot0_0.ExitIKWithReturn = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot2_1 = slot0_1:WrapCallbackOnce(slot2_1)

	if slot0_1.modeState == slot0_0.MODE_STATE.EXITING then
		if slot2_1 then
			table.insert(slot0_1.pendingExitCallbacks, slot2_1)
		end

		return
	end

	assert(slot0_1.modeState == slot0_0.MODE_STATE.ACTIVE, string.format("Cannot exit IK from state: %s", tostring(slot0_1.modeState)))

	slot3_1 = slot3_1 or {}
	slot4_1 = slot0_1:GetCurrentLadyEnv()

	assert(slot4_1, "Missing LadyEnv when exit IK")
	assert(slot0_1.session.currentIkConfig, "Missing current IK config when exit IK")
	assert(slot0_1:GetUIState() == "ik")

	slot1_1 = slot0_1:BuildIKReturnInfo(slot1_1)
	slot5_1 = slot0_1:BeginIKTransition(slot0_0.MODE_STATE.EXITING)

	seriesAsync({
		function (slot0)
			if not slot0_1:IsIKTransitionActive(slot5_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot0_1:Emit(Dorm3dIKView.SET_CONTROL_ACTIVE, false)
			slot0_1:AcquireIKBlock()
			Shader.SetGlobalFloat("_ScreenClipOff", 1)
			slot0()
		end,
		function (slot0)
			if not slot0_1:IsIKTransitionActive(slot5_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot0_1:ClearIKRuntime(slot4_1, slot3_1)
			slot0_1:ApplyIKReturn(slot4_1, slot1_1, slot0, slot5_1)
		end,
		function (slot0)
			if not slot0_1:IsIKTransitionActive(slot5_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, slot0, "back")
		end,
		function (slot0)
			if not slot0_1:IsIKTransitionActive(slot5_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE, slot4_1, "inIK", false)
			slot0_1:ReleaseIKBlock()
			slot0()
		end
	}, function ()
		if not slot0_1:IsIKTransitionActive(slot5_1, slot0_0.MODE_STATE.EXITING) then
			return
		end

		slot0_1.modeState = slot0_0.MODE_STATE.IDLE

		slot0_1:FlushExitCallbacks(slot2_1)
	end)
end

slot0_0.EnterStockingIKMode = function(slot0, slot1)
	assert(slot0:GetCurrentLadyEnv(), "Missing LadyEnv when enter stocking IK mode")
	assert(slot0.modeState == slot0_0.MODE_STATE.ACTIVE, "Stocking mode requires active IK")
	assert(slot0.session.currentIkStatus, "Missing current IK status when enter stocking IK mode")

	slot0.session.stockingCachedIkStatus = slot0.session.currentIkStatus

	slot0:ExitIK(slot1, {
		ignoreResetExtraItem = true
	})
end

slot0_0.ExitStockingIKMode = function(slot0, slot1)
	local slot3
	assert(slot0:GetCurrentLadyEnv(), "Missing LadyEnv when exit stocking IK mode")
	assert(slot0.modeState == slot0_0.MODE_STATE.IDLE, "Exit stocking mode requires idle IK")

	slot3 = slot0.session.stockingCachedIkStatus

	assert(slot3, "Missing cached IK status when exit stocking IK mode")

	slot0.session.stockingCachedIkStatus = nil

	slot0:EnterIK(slot3, slot1)
end

slot0_0.EnterAimIKMode = function(slot0, slot1)
	assert(slot0.modeState == slot0_0.MODE_STATE.ACTIVE, "Touch AimIK mode requires active IK")
	assert(slot0.session.currentIkStatus, "Missing current IK status when enter touch AimIK mode")
	assert(not slot0.session.aimIKCachedIkStatus, "Touch AimIK mode is already active")

	slot0.session.aimIKCachedIkStatus = slot0.session.currentIkStatus

	slot0:ExitIK(slot1, {
		ignoreResetExtraItem = true
	})
end

slot0_0.ExitAimIKMode = function(slot0, slot1)
	local slot2
	assert(slot0.modeState == slot0_0.MODE_STATE.IDLE, "Exit touch AimIK mode requires idle IK")

	slot2 = slot0.session.aimIKCachedIkStatus

	assert(slot2, "Missing cached IK status when exit touch AimIK mode")

	slot0.session.aimIKCachedIkStatus = nil

	slot0:EnterIK(slot2, slot1)
end

slot0_0.GetSession = function(slot0)
	return slot0.session
end

slot0_0.CancelControlInput = function(slot0)
	if slot0.input then
		slot0.input:Cancel()
	end
end

slot0_0.BeginIKBodyDrag = function(slot0, slot1, slot2)
	if not slot0:CanHandleIKInput() then
		return
	end

	if slot0.session:IsBlocked() or slot0.session.ikHandler then
		return
	end

	slot0.driver:BeginDrag(slot1, slot2)
end

slot0_0.DragIKBody = function(slot0, slot1)
	if not slot0:CanHandleIKInput() then
		return
	end

	if not slot0.session.ikHandler then
		return
	end

	slot0.driver:Drag(slot1)
end

slot0_0.ReleaseIKBody = function(slot0)
	slot0.driver:Release()
end

slot0_0.OnControlPointerDown = function(slot0, slot1)
	slot0.input:OnControlPointerDown(slot1)
end

slot0_0.OnControlPointerUp = function(slot0, slot1)
	slot0.input:OnControlPointerUp(slot1)
end

slot0_0.OnControlBeginDrag = function(slot0, slot1)
	slot0.input:OnControlBeginDrag(slot1)
end

slot0_0.OnControlDrag = function(slot0, slot1, slot2)
	slot0.input:OnControlDrag(slot1, slot2)
end

slot0_0.OnControlEndDrag = function(slot0, slot1)
	slot0.input:OnControlEndDrag(slot1)
end

slot0_0.GetIKRaycastTargets = function(slot0, slot1)
	return slot0.input:GetIKRaycastTargets(slot1)
end

slot0_0.ResolveBodyTarget = function(slot0, slot1)
	return slot0.input:ResolveBodyTarget(slot1)
end

slot0_0.ResolveTouchTarget = function(slot0, slot1)
	return slot0.input:ResolveTouchTarget(slot1)
end

slot0_0.ResolveTouchSceneItem = function(slot0, slot1)
	return slot0.input:ResolveTouchSceneItem(slot1)
end

slot0_0.IsTransformInHierarchy = function(slot0, slot1)
	return RoomIKInput.IsTransformInHierarchy(slot0, slot1)
end

slot0_0.EmitTouchPress = function(slot0, slot1, slot2, slot3)
	slot0.input:EmitTouchPress(slot1, slot2, slot3)
end

slot0_0.OnIKLayerActive = function(slot0, slot1_1)
	local slot2
	slot0.session.ikHandler = slot1_1
	slot2 = _.detect(slot0.session.readyIKLayers or {}, function (slot0)
		return slot0:GetControllerPath() == slot1_1.ikData:GetControllerPath()
	end)

	if not slot2 then
		return
	end

	slot0.session:AcquireBlock("drag")
	slot0:EnableIKLayer(slot2)

	slot0.session.ikNextCheckStamp = Time.time + slot0_0.IK_STATUS_DELTA

	slot0:Emit(slot0_0.ON_IK_STATUS_CHANGED, slot2:GetConfigID(), slot0_0.IK_STATUS.BEGIN)
end

slot0_0.OnIKLayerDrag = function(slot0, slot1)
	slot0.session.ikHandler = slot1

	slot0:ResetIKTipTimer()
end

slot0_0.OnIKLayerDeactive = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = _.detect(slot0.session.readyIKLayers or {}, function (slot0)
		return slot0:GetControllerPath() == slot1_1.ikData:GetControllerPath()
	end)

	if not slot3 then
		return
	end

	slot0:DeactiveIKLayer(slot3)

	slot0.session.ikHandler = nil

	slot0.session:ReleaseBlock("drag")

	if slot2 then
		slot0.session:AcquireBlock("trigger")
	end

	slot0:Emit(slot0_0.ON_IK_STATUS_CHANGED, slot3:GetConfigID(), slot0_0.IK_STATUS.RELEASE)
end

slot0_0.OnIKLayerAction = function(slot0, slot1_1)
	local slot2
	slot0.session:ReleaseBlock("trigger")

	slot2 = _.detect(slot0.session.readyIKLayers or {}, function (slot0)
		return slot0:GetControllerPath() == slot1_1.ikData:GetControllerPath()
	end)

	if not slot2 then
		return
	end

	slot0:OnTriggerIK(slot2)
	slot0:Emit(slot0_0.ON_IK_STATUS_CHANGED, slot2:GetConfigID(), slot0_0.IK_STATUS.TRIGGER)
end

slot0_0.GetDriverCallbacks = function(slot0_1)
	return {
		active = function (slot0)
			slot0_1:OnIKLayerActive(slot0)
		end,
		drag = function (slot0)
			slot0_1:OnIKLayerDrag(slot0)
		end,
		deactive = function (slot0, slot1)
			slot0_1:OnIKLayerDeactive(slot0, slot1)
		end,
		action = function (slot0)
			slot0_1:OnIKLayerAction(slot0)
		end
	}
end

slot0_0.ValidateIKSpec = function(slot0, slot1)
	return slot0.sessionBuilder:ValidateSpec(slot1)
end

slot0_0.ActivateIKSession = function(slot0, slot1, slot2)
	assert(slot1 and slot1.validated, "RoomIK session spec must be validated before activation")

	if not slot1.raycaster then
		slot1.raycaster = GetOrAddComponent(slot1.raycastCameraTF, typeof(UnityEngine.EventSystems.PhysicsRaycaster))

		assert(slot1.raycaster, "Missing RoomIK raycaster")
	end

	slot3 = slot0.session:Start(slot1.mode)

	slot0.session:ApplySpec(slot1)

	slot0.session.enableIKTip = true

	slot0:ResetIKTipTimer()
	slot0:CancelControlInput()
	existCall(slot2, slot1)
	slot0:Emit(RoomTouchSystem.CANCEL_TOUCH_PRESS)

	if slot1.mode == "normal" then
		slot0:Emit(RoomTouchSystem.SET_ACTIVE_IK_TOUCH_DATA, slot0.session.ikTouchDatas, slot1.statusId)
	else
		slot0:Emit(RoomTouchSystem.SET_ACTIVE_IK_TOUCH_DATA, nil)
	end

	slot0.driver:Attach(slot0.session, slot0:GetDriverCallbacks())
	slot0:Emit(Dorm3dIKView.UPDATE_TEXT_TIPS, RoomIKTipBuilder.BuildTextTips(slot0.session.readyIKLayers))

	return slot3
end

slot0_0.SetIKStatus = function(slot0_1, slot1_1, slot2, slot3_1, slot4, slot5_1, slot6_1, slot7_1)
	local slot8, slot9, slot11, slot10_1
	warning("Set IKStatus " .. (slot2.id or "NIL"))

	if not slot7_1 then
		slot7_1 = slot0_1.sessionBuilder:BuildNormal(slot1_1, slot2, function (slot0)
			slot0_1:OnNormalIKLayerAction(slot0)
		end)

		slot0_1:ValidateIKSpec(slot7_1)
	end

	slot8 = slot0_1:GetCameras()
	slot9 = Dorm3dRoomTemplateScene.CAMERA.IK_WATCH
	slot10_1 = slot0_1:ActivateIKSession(slot7_1, function ()
		setActive(slot1_1.ladyCollider, false)
		_.each(slot1_1.ladyTouchColliders, function (slot0)
			setActive(slot0, true)
		end)
		_.each(slot7_1.sceneItems, function (slot0)
			if IsNil(GetComponent(slot0.target, typeof(UnityEngine.Collider))) then
				go(slot0.target):AddComponent(typeof(UnityEngine.BoxCollider))
			end
		end)
	end)

	if slot8[slot9] then
		setActive(slot8[slot9], false)

		slot8[slot9] = nil
	end

	slot8[slot9] = slot7_1.ikCameraTF

	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_ACTIVE_CAMERA, slot8[slot9])

	slot11 = slot7_1.ikCameraTF:GetComponent(typeof(Cinemachine.CinemachineFreeLook))

	if slot11 then
		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_REGISTER_ORBITS, slot11)
	else
		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_REVERT_CAMERA_ORBIT)
	end

	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SWITCH_ANIM, slot1_1, slot2.character_action, nil, true)
	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_HEAD_AIM_IK, slot1_1, slot2.head_track)
	slot1_1:EnableCloth(false)
	slot1_1:EnableCloth(slot2.use_cloth, slot2.cloth_colliders)
	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_SCENE_ANIM, slot2.enter_scene_anim, true)
	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_EXTRA_ITEM, slot1_1, slot2.enter_extra_item, true)
	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_HIDE_SCENE_ITEM, slot2.hide_scene_item)
	slot0_1:Emit(DormEffectSystem.PLAY_EFFECT, slot2.effect)
	onNextTick(function ()
		if not slot0_1.session:IsCurrent(slot10_1) then
			return
		end

		if slot5_1 and not slot0_1:IsIKTransitionActive(slot5_1, slot6_1) then
			return
		end

		slot1_1.lady.position = slot7_1.stayPoint.position
		slot1_1.lady.rotation = slot7_1.stayPoint.rotation

		existCall(slot3_1)
	end)
end

slot0_0.ClearIKStatusRuntime = function(slot0, slot1, slot2)
	local slot3
	slot2 = slot2 or {}

	slot0:Emit(DormEffectSystem.STOP_EFFECT)

	slot0.session.enableIKTip = false

	slot0:CancelControlInput()
	setActive(slot1.ladyCollider, true)
	_.each(slot1.ladyTouchColliders, function (slot0)
		setActive(slot0, false)
	end)
	slot0.session:ClearBlocks()
	slot0.driver:Detach()

	slot0.session.ikHandler = nil

	slot0:Emit(Dorm3dIKView.SET_TIPS_ACTIVE, false)
	slot0:Emit(RoomTouchSystem.CANCEL_TOUCH_PRESS)
	slot0:Emit(RoomTouchSystem.SET_ACTIVE_IK_TOUCH_DATA, nil)
	slot0.session:ClearRuntime()
	slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_REVERT_CAMERA_ORBIT)

	slot3 = slot0:GetCameras()[Dorm3dRoomTemplateScene.CAMERA.IK_WATCH]

	if slot3 then
		setActive(slot3, false)

		slot0:GetCameras()[Dorm3dRoomTemplateScene.CAMERA.IK_WATCH] = nil
	end

	slot1:EnableCloth(false)
	slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_HEAD_AIM_IK, slot1)
	slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_SCENE_ITEM_ANIMATORS)

	if not slot2.ignoreResetExtraItem then
		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_CHARACTER_EXTRA_ITEM)
		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_TEMP_HIDE_SCENE_ITEMS)
	end
end

slot0_0.ClearIKRuntime = function(slot0, slot1, slot2)
	slot2 = slot2 or {}

	slot0:Emit(DormEffectSystem.CLEAR_EFFECT)

	if slot0.session.ikSwitchSkinId then
		slot1:SwitchCharacterSkin(slot0:GetApartment():GetConfigID(), slot0.session.ikSwitchSkinId)

		slot0.session.ikSwitchSkinId = nil
	end

	slot0:ClearIKStatusRuntime(slot1, slot2)
end

slot0_0.BuildIKReturnInfo = function(slot0, slot1)
	local slot2, slot3, slot5
	assert(type(slot1) == "table", "Invalid IK return info")
	assert(type(slot1.character_action) == "string", "Invalid IK return character_action")
	assert(slot1.character_position == nil or type(slot1.character_position) == "string" and slot1.character_position ~= "", "Invalid IK return character_position")

	slot2 = slot1.character_position
	slot2 = slot2 or slot0:GetLadyBaseZone(slot0:GetApartment():GetConfigID())

	assert(type(slot2) == "string" and slot2 ~= "", "Invalid IK return character_position")

	slot5 = slot2
	slot3 = slot0:GetIKPointByName(slot5)

	if not slot3 then
		slot5 = slot2
		slot3 = slot0:GetZoneByName(slot5)
	end

	assert(slot3 and slot3:Find("StayPoint"), "Missing IK return character position: " .. slot2)

	return {
		character_position = slot2,
		character_action = slot1.character_action
	}
end

slot0_0.ApplyIKReturn = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	slot3_1 = slot0_1:WrapCallbackOnce(slot3_1)

	slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SWITCH_ANIM, slot1_1, slot2_1.character_action)
	onNextTick(function ()
		if slot4_1 and not slot0_1:IsIKTransitionActive(slot4_1, slot0_0.MODE_STATE.EXITING) then
			return
		end

		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_CHANGE_CHARACTER_POSITION, slot1_1, slot2_1.character_position)
		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_TRIGGER_LADY_DISTANCE)
		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_CHECK_IN_SECTOR)
		existCall(slot3_1)
	end)
end

slot0_0.SaveIKTimelineColliderState = function(slot0, slot1)
	slot0.session.ikTimelineColliderStates = slot0.session.ikTimelineColliderStates or {}

	if slot0.session.ikTimelineColliderStates[slot1] == nil then
		slot0.session.ikTimelineColliderStates[slot1] = isActive(slot1)
	end
end

slot0_0.SetIKTimelineColliderActive = function(slot0, slot1, slot2)
	slot0:SaveIKTimelineColliderState(slot1)
	setActive(slot1, slot2)
end

slot0_0.RestoreIKTimelineColliders = function(slot0)
	if not slot0.session.ikTimelineColliderStates then
		return
	end

	for slot4, slot5 in pairs(slot0.session.ikTimelineColliderStates) do
		if slot4 and not IsNil(slot4) then
			setActive(slot4, slot5)
		end
	end

	slot0.session.ikTimelineColliderStates = nil
end

slot0_0.ClearIKTimelineRuntime = function(slot0)
	if not slot0:IsInIKTimelineMode() and not slot0.session.ikTimelineColliderStates then
		return
	end

	slot0:SetCurrentIkTimelineStatus(nil)

	slot0.session.enableIKTip = false

	slot0:CancelControlInput()
	slot0:Emit(Dorm3dIKView.SET_CONTROL_ACTIVE, false)
	slot0.session:ClearBlocks()
	slot0.driver:Detach()
	slot0.session:ClearRuntime()
	slot0:RestoreIKTimelineColliders()
	slot0:Emit(RoomTouchSystem.SET_ACTIVE_IK_TOUCH_DATA, nil)
	slot0:Emit(Dorm3dIKView.SET_TIPS_ACTIVE, false)
end

slot0_0.SetIKTimelineStatus = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5_1
	slot4 = slot0_1:WrapCallbackOnce(slot4)

	if not slot0_1:CheckIkTimelineStatus(slot2) then
		existCall(slot4)

		return
	end

	slot5_1 = slot0_1.sessionBuilder:BuildTimeline(slot1, slot2, slot3, function (slot0)
		slot0_1:OnTimelineIKLayerAction(slot0)
	end)

	slot0_1:ValidateIKSpec(slot5_1)

	if slot0_1:IsInIKTimelineMode() then
		slot0_1:ClearIKTimelineRuntime()
	else
		assert(slot0_1.modeState == slot0_0.MODE_STATE.IDLE, string.format("Cannot enter timeline IK from state: %s", tostring(slot0_1.modeState)))
	end

	warning("Set IKStatus " .. (slot2 or "NIL"))
	slot0_1:ActivateIKSession(slot5_1, function ()
		_.each(slot5_1.colliderChanges, function (slot0)
			slot0_1:SetIKTimelineColliderActive(slot0.target, slot0.active)
		end)
	end)
	slot0_1:Emit(Dorm3dIKView.SET_CONTROL_ACTIVE, true)
	existCall(slot4)
end

slot0_0.ExitIKTimelineStatus = function(slot0, slot1)
	slot1 = slot0:WrapCallbackOnce(slot1)

	if not slot0:IsInIKTimelineMode() then
		existCall(slot1)

		return
	end

	slot0:ClearIKTimelineRuntime()
	existCall(slot1)
end

slot0_0.SetCurrentIkTimelineStatus = function(slot0, slot1)
	slot0.session.currentIkTimelineStatus = slot1
end

slot0_0.CheckIkTimelineStatus = function(slot0, slot1)
	if not slot0.session.currentIkTimelineStatus then
		return true
	end

	return slot0.session.currentIkTimelineStatus ~= slot1
end

slot0_0.IsInIKTimelineMode = function(slot0)
	return slot0.session.mode == "timeline"
end

slot0_0.IsIKModeActive = function(slot0)
	return slot0.modeState == slot0_0.MODE_STATE.ACTIVE
end

slot0_0.CanHandleIKInput = function(slot0)
	return slot0:IsIKModeActive() or slot0:IsInIKTimelineMode()
end

slot0_0.EnableIKLayer = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetCurrentLadyEnv()

	if #slot1:GetHeadTrackPath() > 0 then
		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_HEAD_AIM_IK, slot2, {
			2,
			slot1:GetHeadTrackPath()
		}, true)
	end

	slot3 = slot1:GetTriggerFaceAnim()

	if #slot3 > 0 then
		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_FACE_ANIM, slot2, slot3)
	end

	if not slot1.ignoreDrag then
		slot0:Emit(Dorm3dIKView.PLAY_HAND_BEGIN)
	end

	if not slot0:IsInIKTimelineMode() then
		slot4 = slot0.session.currentIkConfig

		assert(slot4, "Missing current IK config")
		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataTouch(slot0:GetApartment().configId, slot0:GetApartment().level, slot4.character_action, slot1:GetTriggerParams()[2], slot0:GetRoom():GetConfigID()))
	end
end

slot0_0.DeactiveIKLayer = function(slot0, slot1)
	slot2 = slot0:GetCurrentLadyEnv()

	if not slot0:IsInIKTimelineMode() and #slot1:GetHeadTrackPath() > 0 then
		slot3 = slot0.session.currentIkConfig

		assert(slot3, "Missing current IK config")
		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_HEAD_AIM_IK, slot2, slot3.head_track)
	end

	if not slot1.ignoreDrag then
		slot0:Emit(Dorm3dIKView.PLAY_HAND_END)
	end
end

slot0_0.ResetIKTipTimer = function(slot0)
	if not slot0.session.enableIKTip then
		return
	end

	slot0.session.nextTipIKTime = Time.time + slot0_0.IK_TIP_WAIT_TIME
end

slot0_0.PlayTouchIKMove = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot11
	slot5 = slot0:WrapCallbackOnce(slot5)

	assert(slot0:IsIKModeActive(), "Touch IK move requires active IK")
	assert(type(slot2) == "table" and #slot2 == 2, "Invalid touch IK move point: " .. tostring(slot1))
	assert(type(slot3) == "number", "Invalid touch IK move step: " .. tostring(slot1))
	assert(type(slot4) == "number", "Invalid touch IK move time: " .. tostring(slot1))

	slot6 = slot0.session.ikSettings

	assert(slot6, "Missing IK settings when play touch IK move")

	slot7 = slot6.Colliders

	assert(slot7, "Missing IK colliders when play touch IK move")

	slot9 = Dorm3dIK.New({
		configId = slot1
	}):GetTriggerBoneName()
	slot10 = slot7[slot9]

	assert(slot10, "Missing IK collider: " .. tostring(slot9))

	slot11 = slot0:GetRaycastCamera():WorldToScreenPoint(slot10.position)

	slot0.driver:Reset(slot9)
	slot0.driver:PlayMove(slot11, slot9, Vector2.New(unpack(slot2)), slot3, slot4, slot5)
end

slot0_0.OnNormalIKLayerAction = function(slot0_1, slot1)
	local slot2, slot4, slot5
	if not slot0_1:IsIKModeActive() then
		return
	end

	if not slot0_1.session.currentIkConfig then
		return
	end

	slot2 = slot0_1:GetCurrentLadyEnv()
	slot4 = slot0_1.session.ikActionDict[slot1:GetControllerPath()]

	if not slot4 then
		return
	end

	slot5 = slot0_1.session

	slot5:AcquireBlock("layer_action")
	slot0_1:Emit(slot0_0.ON_IK_LAYER_ACTION, slot2, slot1:GetConfigID(), slot4, slot0_1:WrapCallbackOnce(function ()
		slot0_1:ResetIKTipTimer()
		slot0_1.session:ReleaseBlock("layer_action")
	end))
end

slot0_0.OnTimelineIKLayerAction = function(slot0, slot1)
	local slot2
	if not slot0:IsInIKTimelineMode() then
		return
	end

	slot0:ExitIKTimelineStatus()

	slot2 = slot1:GetTimelineAction()

	if slot2 then
		slot0:GetNowTimelinePlayer():TriggerEvent(slot2)
	end
end

slot0_0.OnTriggerIK = function(slot0, slot1)
	local slot2
	if not slot0:CanHandleIKInput() then
		return
	end

	slot2 = slot0.session.spec

	if not slot2 or not slot2.onLayerAction then
		return
	end

	slot2.onLayerAction(slot1)
end

slot0_0.UpdateIKTarget = function(slot0_1)
	local slot5
	if not slot0_1:CanHandleIKInput() then
		return
	end

	if not slot0_1:GetApartment() then
		return
	end

	if not slot0_1:GetCurrentLadyEnv() then
		return
	end

	if slot0_1.session.ikHandler then
		if not slot0_1.session.readyIKLayers then
			return
		end

		slot5 = pg.UIMgr.GetInstance().uiCamera:Find("Canvas").rect

		slot0_1:Emit(Dorm3dIKView.SET_HAND_POSITION, slot0_1.session.ikHandler.screenPosition - Vector2.New(slot5.width, slot5.height) * 0.5)

		if slot0_1.session.ikNextCheckStamp < Time.time then
			slot0_1.session.ikNextCheckStamp = slot0_1.session.ikNextCheckStamp + slot0_0.IK_STATUS_DELTA

			slot0_1:Emit(slot0_0.ON_IK_STATUS_CHANGED, _.detect(slot0_1.session.readyIKLayers, function (slot0)
				return slot0:GetControllerPath() == slot0_1.session.ikHandler.ikData:GetControllerPath()
			end):GetConfigID(), slot0_0.IK_STATUS.DRAG)
		end
	end

	if slot0_1.session.enableIKTip then
		if not slot0_1.session.readyIKLayers or not slot0_1.session.ikSettings then
			return
		end

		slot0_1:UpdateIKTips()
	end
end

slot0_0.UpdateIKTips = function(slot0_1)
	local slot2
	if not slot0_1.session.nextTipIKTime then
		return
	end

	slot2 = function(slot0)
		local slot1
		slot1 = {}

		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION, slot1, slot0, slot0_1.session.ikSettings.CameraRaycaster.eventCamera)

		return slot1.value
	end

	slot0_1:Emit(Dorm3dIKView.UPDATE_TIPS, not slot0_1.session:IsBlocked() and slot0_1.session.nextTipIKTime < Time.time, RoomIKTipBuilder.BuildIKTips(slot0_1.session.readyIKLayers, slot0_1.session.ikSettings, slot2), RoomIKTipBuilder.BuildTouchTips(slot0_1.session.ikTouchDatas, pg.dorm3d_ik_touch, slot0_1.session.ikSettings, function (slot0)
		return slot0_1:GetSceneItem(slot0)
	end, slot2))
end

slot0_0.CycleIKCameraGroup = function(slot0)
	assert(slot0:GetCurrentLadyEnv(), "Missing LadyEnv when cycle IK camera group")
	assert(slot0:IsIKModeActive(), "Cycle IK camera group requires active IK")
	slot0.driver:ResetActiveLayers()

	slot2 = slot0.session.currentIkConfig

	assert(slot2, "Missing current IK config")

	slot4 = pg.dorm3d_ik_status.get_id_list_by_camera_group[slot2.camera_group]

	slot0:ReplaceIKStatus(slot4[table.indexof(slot4, slot2.id) % #slot4 + 1])
end

slot0_0.SetIKSwitchSkinId = function(slot0, slot1)
	slot0.session.ikSwitchSkinId = slot1
end

slot0_0.SwitchIKSkin = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5_1
	assert(slot0_1:IsIKModeActive(), "Switch IK skin requires active IK")

	slot4 = slot0_1.session.currentIkConfig

	assert(slot4, "Missing current IK config")

	slot5_1 = slot4.id

	seriesAsync({
		function (slot0)
			slot0_1:ExitIK(slot0)
		end,
		function (slot0)
			slot1_1:SwitchCharacterSkin(slot2_1, slot3_1)
			slot0_1:EnterIK(slot5_1, slot0)
		end
	})
end

slot0_0.ConsumeIKSpecialCall = function(slot0)
	if not slot0.session.ikSpecialCall then
		return false
	end

	slot0.session.ikSpecialCall = nil

	existCall(slot0.session.ikSpecialCall)

	return true
end

return slot0_0
