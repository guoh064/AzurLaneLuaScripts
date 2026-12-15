local slot0_0
slot0_0 = class("AimIKSystem", import("view.dorm3d.Core.BaseSystem"))
slot0_0.GET_TIP_SHOW_INFO = "AimIKSystem.GetTipShowInfo"
slot0_0.ON_BEGIN_DRAG = "AimIKSystem.OnBeginDrag"
slot0_0.ON_DRAG = "AimIKSystem.OnDrag"
slot0_0.ON_END_DRAG = "AimIKSystem.OnEndDrag"
slot0_0.ENTER_TIMELINE_AIMIK_STATUS = "AimIKSystem.EnterTimelineAimIKStatus"
slot0_0.EXIT_TIMELINE_AIMIK_STATUS = "AimIKSystem.ExitTimelineAimIKStatus"
slot0_0.ENTER_TOUCH_AIMIK_STATUS = "AimIKSystem.EnterTouchAimIKStatus"
slot0_0.EXIT_TOUCH_AIMIK_STATUS = "AimIKSystem.ExitTouchAimIKStatus"
slot0_0.ON_EXIT_TOUCH_MODE = "AimIKSystem.OnExitTouchMode"

slot0_0.OnInit = function(slot0)
	slot0.inStatus = false
	slot0.inExitProcessing = false
	slot0.exitProcessToken = 0
	slot0.touchProcessToken = 0
	slot0.inputEnabled = false
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.GET_TIP_SHOW_INFO, function (slot0, slot1)
		return slot0_1:GetTipShowInfo(slot1)
	end)
	slot0_1:Bind(slot0_0.ON_BEGIN_DRAG, function (slot0, slot1, slot2)
		slot0_1:OnBeginDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_DRAG, function (slot0, slot1, slot2)
		slot0_1:OnDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_END_DRAG, function (slot0, slot1, slot2)
		slot0_1:OnEndDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ENTER_TIMELINE_AIMIK_STATUS, function (slot0, slot1)
		slot0_1:EnterTimelineAimIKStatus(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_TIMELINE_AIMIK_STATUS, function ()
		slot0_1:ExitTimelineAimIKStatus()
	end)
	slot0_1:Bind(slot0_0.ENTER_TOUCH_AIMIK_STATUS, function (slot0, slot1)
		slot0_1:EnterTouchAimIKStatus(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_TOUCH_AIMIK_STATUS, function ()
		slot0_1:ExitTouchAimIKStatus()
	end)
	slot0_1:Bind(slot0_0.ON_EXIT_TOUCH_MODE, function (slot0, slot1)
		slot0_1:ExitTouchAimIKStatus(true, slot1)
	end)
end

slot0_0.OnHandleNotification = function(slot0, slot1, slot2)
	if slot1 == Dorm3dRoomTemplateScene.TIMELINE_END and slot0.statusMode == "timeline" then
		if not slot0.inStatus and not slot0.inExitProcessing then
			return
		end

		slot0:ForceExitTimelineAimIKStatus()
	end
end

slot0_0.GetInterests = function()
	return {
		Dorm3dRoomTemplateScene.TIMELINE_END
	}
end

slot0_0.OnDispose = function(slot0)
	slot0.touchProcessToken = slot0.touchProcessToken + 1

	slot0:InvalidateExitProcess()
	slot0:UnregisterTrigger()

	if slot0.statusMode == "touch" then
		slot0:ResetTouchItem()
	end

	slot0:FinishExitTimelineAimIKStatus()

	slot0.inputEnabled = false

	slot0:Emit(Dorm3dAimIKView.SHOW_OR_HIDE, false)

	slot0.statusMode = nil
	slot0.touchExitCallbacks = nil
end

slot0_0.EnterTimelineAimIKStatus = function(slot0_1, slot1)
	local slot2, slot3
	warning("enteraimikstatus")

	if slot0_1.statusMode or slot0_1.inExitProcessing then
		warning("重复进入TimelineAimIK状态")

		return
	end

	slot0_1.inStatus = true
	slot0_1.statusMode = "timeline"
	slot2 = pg.dorm3d_aim_ik[slot1]

	assert(slot2, "AimIK config is nil for id: " .. tostring(slot1))

	slot3 = GameObject.Find(slot2.item_path)

	assert(not IsNil(slot3), "Timeline AimIK item not found: " .. slot2.item_path)
	slot0_1:InitAimIKComponents(slot2, Dorm3dHxHelper.GetTimelineMainCharacter(), slot3.transform)

	slot0_1.mainCamera = Camera.main
	slot0_1.headAimIKComp.weight = 0
	slot0_1.stickAimComp.weight = 0

	setActive(slot0_1.configRoot, true)
	slot0_1:LerpAimWeight(0, 1, slot0_1.config.fade_in, function ()
		slot0_1:Emit(Dorm3dAimIKView.BIND_DRAG_AREA, slot0_1.dragComp)
		slot0_1:Emit(Dorm3dAimIKView.SHOW_OR_HIDE, true)

		slot0_1.inputEnabled = true
		slot0_1.triggerAction = System.Action(function ()
			slot0_1:Emit(Dorm3dRoomTemplateScene.TRIGGER_TIMELINE_PLAYER_EVENT, {
				intParameter = 1919810,
				floatParameter = 0,
				stringParameter = "TimelineSelect"
			})
			slot0_1:ExitTimelineAimIKStatus()
		end)

		slot0_1.dragComp:RegisterOnTargetReachBoundary(slot0_1.triggerAction)
	end)
end

slot0_0.ExitTimelineAimIKStatus = function(slot0_1, slot1)
	if slot0_1.statusMode ~= "timeline" then
		return
	end

	warning("exitaimikstatus")

	slot0_1.inStatus = false
	slot0_1.inputEnabled = false

	slot0_1:Emit(Dorm3dAimIKView.SHOW_OR_HIDE, false)
	slot0_1:UnregisterTrigger()
	slot0_1:FadeOutAimIK(function ()
		slot0_1:FinishExitTimelineAimIKStatus()

		slot0_1.statusMode = nil
	end, slot1)
end

slot0_0.FadeOutAimIK = function(slot0_1, slot1_1, slot2)
	if slot2 then
		slot0_1:InvalidateExitProcess()
		slot0_1:StopWeightLerp()

		slot0_1.headAimIKComp.weight = 0
		slot0_1.stickAimComp.weight = 0

		existCall(slot1_1)
	else
		local slot4_1
		if not slot0_1.cachedDampTime then
			slot0_1.cachedDampTime = {
				slot0_1.headAimIKComp.DampTime,
				slot0_1.stickAimComp.rotateDampTime,
				slot0_1.stickAimComp.followDampTime
			}
		end

		slot0_1:InvalidateExitProcess()

		slot0_1.inExitProcessing = true
		slot4_1 = slot0_1.exitProcessToken

		slot0_1:SetDampTime({
			0,
			0,
			0
		})
		slot0_1:LerpAimWeight(slot0_1.headAimIKComp.weight, 0, slot0_1.config.fade_out, function ()
			if not slot0_1:IsExitProcessValid(slot4_1) then
				return
			end

			slot0_1.inExitProcessing = false

			existCall(slot1_1)
		end)
	end
end

slot0_0.ForceExitTimelineAimIKStatus = function(slot0)
	if slot0.statusMode ~= "timeline" or not slot0.inStatus and not slot0.inExitProcessing then
		return
	end

	slot0:ExitTimelineAimIKStatus(true)
end

slot0_0.FinishExitTimelineAimIKStatus = function(slot0)
	slot0:StopWeightLerp()

	if slot0.cachedDampTime then
		slot0:SetDampTime(slot0.cachedDampTime)
	end

	if slot0.headAimIKComp then
		slot0.headAimIKComp.weight = 0
	end

	if slot0.stickAimComp then
		slot0.stickAimComp.weight = 0

		if slot0.hasAimIKBinding then
			slot0.stickAimComp.bindTransform = slot0.cachedBindTransform
		end
	end

	if not IsNil(slot0.configRoot) then
		setActive(slot0.configRoot, false)
	end

	slot0.cachedDampTime = nil
	slot0.cachedBindTransform = nil
	slot0.hasAimIKBinding = false
end

slot0_0.InitAimIKComponents = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10
	assert(not IsNil(slot2), "AimIK character not found")
	assert(not IsNil(slot3), "AimIK item not found: " .. tostring(slot1.item_path))
	assert(type(slot1.fade_in) == "number" and slot1.fade_in >= 0, "Invalid AimIK fade_in")
	assert(type(slot1.fade_out) == "number" and slot1.fade_out >= 0, "Invalid AimIK fade_out")

	slot4 = slot2:Find("AimIKLayers/" .. slot1.layer_config)

	assert(not IsNil(slot4), "AimIK config root not found: " .. slot1.layer_config)

	slot5 = slot4:Find("plane")
	slot6 = slot4:Find("headAim")
	slot7 = slot4:Find("stickAim")

	assert(not IsNil(slot5) and not IsNil(slot6) and not IsNil(slot7), "AimIK layer nodes missing")

	slot8 = slot5:GetComponent(typeof(CanvasRectDragTarget))
	slot9 = slot6:GetComponent(typeof(HeadAimIKHotfix))
	slot10 = slot7:GetComponent(typeof(StickAim))

	assert(not IsNil(slot8) and not IsNil(slot9) and not IsNil(slot10), "AimIK layer components missing")
	assert(not IsNil(slot8.target), "AimIK drag target missing")

	slot0.configRoot = slot4
	slot0.character = slot2
	slot0.config = slot1
	slot0.dragComp = slot8
	slot0.dragGo = slot5
	slot0.headAimIKComp = slot9
	slot0.headAimIKGo = slot6
	slot0.stickAimComp = slot10
	slot0.stickAimGo = slot7
	slot0.stickSceneGo = slot3.gameObject
	slot0.cachedBindTransform = slot10.bindTransform
	slot0.hasAimIKBinding = true
	slot10.bindTransform = slot3
end

slot0_0.UnregisterTrigger = function(slot0)
	if not slot0.triggerAction or not slot0.dragComp then
		return
	end

	if slot0.statusMode == "touch" then
		slot0.dragComp:UnregisterOnDragOutOfUI(slot0.triggerAction)
	else
		slot0.dragComp:UnregisterOnTargetReachBoundary(slot0.triggerAction)
	end

	slot0.triggerAction = nil
end

slot0_0.IsTouchProcessValid = function(slot0, slot1)
	return slot0.statusMode == "touch" and slot0.touchProcessToken == slot1
end

slot0_0.EnterTouchAimIKStatus = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1, slot4_1, slot6_1, slot7_1
	if slot0_1.statusMode or slot0_1.inExitProcessing then
		return
	end

	slot2_1 = pg.dorm3d_aim_ik_touch[slot1]

	assert(slot2_1, "Missing dorm3d_aim_ik_touch config: " .. tostring(slot1))

	slot3_1 = slot0_1:GetCurrentLadyEnv()

	assert(slot3_1, "Touch AimIK character not found")
	assert(slot0_1:GetApartment():GetConfigID() == slot2_1.character_id, "Touch AimIK character mismatch")
	assert(slot3_1.skinId == slot2_1.skin_id, "Touch AimIK skin mismatch")
	assert(type(slot2_1.item_path) == "string" and slot2_1.item_path ~= "", "Touch AimIK item_path is empty")
	assert(pg.dorm3d_dialogue_group[slot2_1.trigger_talk], "Touch AimIK feedback dialogue missing")

	slot4_1 = slot0_1:GetSceneItem(slot2_1.item_path)

	slot0_1:InitAimIKComponents(slot2_1, slot3_1.lady, slot4_1)

	slot5 = slot0_1:GetIKPointByName(slot2_1.character_position)

	assert(not IsNil(slot5) and not IsNil(slot5:Find("StayPoint")), "Touch AimIK StayPoint missing")

	slot6_1 = slot0_1:GetCameraRoot():Find(slot2_1.camera)

	assert(not IsNil(slot6_1), "Touch AimIK camera missing: " .. slot2_1.camera)

	slot0_1.inStatus = true
	slot0_1.touchState = "entering"
	slot0_1.statusMode = "touch"
	slot0_1.touchProcessToken = slot0_1.touchProcessToken + 1
	slot7_1 = slot0_1.touchProcessToken
	slot0_1.ladyEnv = slot3_1
	slot0_1.mainCamera = slot0_1:GetMainCameraTF():GetComponent(typeof(Camera))
	slot0_1.touchExitRequested = false
	slot0_1.touchExitCallbacks = {}

	slot0_1:Emit(RoomIKSystem.ENTER_AIMIK_IK_MODE, function ()
		if not slot0_1:IsTouchProcessValid(slot7_1) then
			return
		end

		slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, function ()
			local slot0
			if not slot0_1:IsTouchProcessValid(slot7_1) then
				return
			end

			slot0_1:ResetTouchLady()
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_ACTIVE_CAMERA_BY_NAME, slot2_1.camera)

			slot0 = slot6_1:GetComponent(typeof(Cinemachine.CinemachineFreeLook))

			if slot0 then
				slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_REGISTER_ORBITS, slot0)
			end

			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_SCENE_ANIM, slot2_1.enter_scene_anim)
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_EXTRA_ITEM, slot3_1, slot2_1.enter_extra_item)
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_HIDE_SCENE_ITEM, slot2_1.hide_scene_item)

			slot0_1.touchItemRotation = slot4_1.localRotation
			slot0_1.touchItemPosition = slot4_1.localPosition

			setActive(slot3_1.ladyCollider, false)
			_.each(slot3_1.ladyTouchColliders, function (slot0)
				setActive(slot0, false)
			end)

			slot0_1.touchState = "recovering"

			if slot0_1.touchExitRequested then
				slot0_1:ExitTouchAimIKStatus(true)
			else
				slot0_1:EnableTouchAimIK(slot7_1)
			end
		end, "aimik")
	end)
end

slot0_0.ResetTouchLady = function(slot0)
	slot1 = slot0:GetIKPointByName(slot0.config.character_position):Find("StayPoint")

	slot0.ladyEnv:SetPosition(slot1.position)
	slot0.ladyEnv:SetRotation(slot1.rotation)
	slot0.ladyEnv:PlaySingleAction(slot0.config.character_action)
end

slot0_0.ResetTouchItem = function(slot0)
	if slot0.touchItemPosition and not IsNil(slot0.stickSceneGo) then
		slot0.stickSceneGo.transform.localPosition = slot0.touchItemPosition
		slot0.stickSceneGo.transform.localRotation = slot0.touchItemRotation
	end
end

slot0_0.EnableTouchAimIK = function(slot0_1, slot1_1)
	if not slot0_1:IsTouchProcessValid(slot1_1) then
		return
	end

	if slot0_1.cachedDampTime then
		slot0_1:SetDampTime(slot0_1.cachedDampTime)

		slot0_1.cachedDampTime = nil
	end

	slot0_1.stickAimComp.weight = 0
	slot0_1.headAimIKComp.weight = 0

	setActive(slot0_1.configRoot, false)
	setActive(slot0_1.configRoot, true)
	slot0_1:Emit(Dorm3dAimIKView.BIND_DRAG_AREA, slot0_1.dragComp)
	slot0_1:LerpAimWeight(0, 1, slot0_1.config.fade_in, function ()
		if not slot0_1:IsTouchProcessValid(slot1_1) then
			return
		end

		slot0_1.inputEnabled = true
		slot0_1.touchState = "active"
		slot0_1.triggerAction = System.Action(function ()
			slot0_1:TriggerTouchFeedback()
		end)

		slot0_1.dragComp:RegisterOnDragOutOfUI(slot0_1.triggerAction)
		slot0_1:Emit(Dorm3dAimIKView.SHOW_OR_HIDE, true, true)
	end)
end

slot0_0.TriggerTouchFeedback = function(slot0_1)
	local slot2, slot1_1
	if slot0_1.touchState ~= "active" or not slot0_1.inputEnabled then
		return
	end

	slot1_1 = slot0_1.touchProcessToken
	slot0_1.inputEnabled = false
	slot0_1.touchState = "feedback"
	slot2 = slot0_1.dragComp

	slot2:OnPointerUp(nil)
	slot0_1:UnregisterTrigger()
	slot0_1:Emit(Dorm3dAimIKView.SHOW_OR_HIDE, false)
	slot0_1:FadeOutAimIK(function ()
		local slot0
		if not slot0_1:IsTouchProcessValid(slot1_1) then
			return
		end

		setActive(slot0_1.configRoot, false)

		slot0 = slot0_1

		slot0:ResetTouchItem()

		slot0 = slot0_1

		slot0:ResetTouchLady()

		slot0_1.touchState = "story"
		slot0 = slot0_1

		slot0:Emit(Dorm3dRoomScene.EXTRA_DO_TALK, slot0_1.config.trigger_talk, function ()
			if not slot0_1:IsTouchProcessValid(slot1_1) then
				return
			end

			slot0_1.touchState = "recovering"

			if slot0_1.touchExitRequested then
				slot0_1:ExitTouchAimIKStatus(true)
			else
				slot0_1:ResetTouchLady()
				slot0_1:ResetTouchItem()
				slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_ACTIVE_CAMERA_BY_NAME, slot0_1.config.camera)
				slot0_1:EnableTouchAimIK(slot1_1)
			end
		end)
	end)
end

slot0_0.ExitTouchAimIKStatus = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	if slot0_1.statusMode ~= "touch" then
		existCall(slot2)

		return
	end

	if slot2 then
		table.insert(slot0_1.touchExitCallbacks, slot2)
	end

	slot0_1.touchExitRequested = true

	if slot0_1.touchState == "entering" or slot0_1.touchState == "story" or slot0_1.touchState == "exiting" then
		return
	end

	slot0_1.inStatus = false
	slot0_1.inputEnabled = false
	slot0_1.touchState = "exiting"
	slot3_1 = slot0_1.touchProcessToken
	slot4 = slot0_1.dragComp

	slot4:OnPointerUp(nil)
	slot0_1:UnregisterTrigger()
	slot0_1:Emit(Dorm3dAimIKView.SHOW_OR_HIDE, false)
	slot0_1:FadeOutAimIK(function ()
		local slot0
		if not slot0_1:IsTouchProcessValid(slot3_1) then
			return
		end

		slot0 = slot0_1

		slot0:ResetTouchItem()

		slot0 = slot0_1

		slot0:FinishExitTimelineAimIKStatus()

		slot0 = slot0_1

		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_SCENE_ITEM_ANIMATORS)

		slot0 = slot0_1

		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_CHARACTER_EXTRA_ITEM)

		slot0 = slot0_1

		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_TEMP_HIDE_SCENE_ITEMS)

		slot0 = slot0_1

		slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_REVERT_CAMERA_ORBIT)

		slot0 = slot0_1

		slot0:Emit(Dorm3dRoomScene.EXTRA_SET_UI, function ()
			local slot0
			if not slot0_1:IsTouchProcessValid(slot3_1) then
				return
			end

			slot0 = slot0_1

			slot0:Emit(RoomIKSystem.EXIT_AIMIK_IK_MODE, function ()
				local slot4
				if not slot0_1:IsTouchProcessValid(slot3_1) then
					return
				end

				slot0_1.touchState = nil
				slot0_1.statusMode = nil
				slot0_1.touchItemRotation = nil
				slot0_1.touchItemPosition = nil
				slot4 = nil
				slot0_1.touchExitRequested = slot4
				slot0_1.touchExitCallbacks = nil

				for slot4, slot5 in ipairs(slot0_1.touchExitCallbacks) do
					slot5()
				end
			end)
		end, "back")
	end, slot1)
end

slot0_0.InvalidateExitProcess = function(slot0)
	slot0.exitProcessToken = (slot0.exitProcessToken or 0) + 1
	slot0.inExitProcessing = false
end

slot0_0.IsExitProcessValid = function(slot0, slot1)
	return slot0.inExitProcessing and slot0.exitProcessToken == slot1
end

slot0_0.OnBeginDrag = function(slot0, slot1, slot2)
	if not slot0.inputEnabled or not slot2 then
		return
	end

	slot0.dragComp:OnPointerDown(slot2)
end

slot0_0.OnDrag = function(slot0, slot1, slot2)
	if not slot0.inputEnabled or not slot2 then
		return
	end

	slot0.dragComp:OnDrag(slot2)
end

slot0_0.OnEndDrag = function(slot0, slot1, slot2)
	if not slot0.inputEnabled then
		return
	end

	slot0.dragComp:OnPointerUp(slot2)
end

slot0_0.GetTipShowInfo = function(slot0, slot1)
	local slot2
	slot2 = {}

	if not slot0.inputEnabled or IsNil(slot0.stickSceneGo) then
		if slot1 then
			table.insert(slot1, slot2)
		end

		return slot2
	end

	slot3 = {}

	slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION, slot3, slot0.stickSceneGo.transform.position, slot0.mainCamera)
	table.insert(slot2, {
		pos = slot3.value
	})

	if slot1 then
		table.insert(slot1, slot2)
	end

	return slot2
end

slot0_0.StopWeightLerp = function(slot0)
	if not slot0.weightLerpTweenId then
		return
	end

	if LeanTween.isTweening(slot0.weightLerpTweenId) then
		LeanTween.cancel(slot0.weightLerpTweenId)
	end

	slot0.weightLerpTweenId = nil
end

slot0_0.LerpAimWeight = function(slot0_1, slot1, slot2_1, slot3, slot4_1)
	local slot6, slot5_1
	slot0_1:StopWeightLerp()

	slot5_1 = function(slot0)
		slot0_1.headAimIKComp.weight = slot0
		slot0_1.stickAimComp.weight = slot0
	end

	slot5_1(slot1)

	if slot3 <= 0 then
		slot5_1(slot2_1)
		existCall(slot4_1)

		return
	end

	slot6 = LeanTween.value(go(slot0_1.configRoot), slot1, slot2_1, slot3)
	slot6 = slot6:setEase(LeanTweenType.easeInOutSine)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot5_1(slot0)
	end))
	slot0_1.weightLerpTweenId = slot6:setOnComplete(System.Action(function ()
		slot0_1.weightLerpTweenId = nil

		slot5_1(slot2_1)

		if slot4_1 then
			slot4_1()
		end
	end)).uniqueId
end

slot0_0.SetDampTime = function(slot0, slot1)
	slot0.headAimIKComp.DampTime = slot1[1]
	slot0.stickAimComp.rotateDampTime = slot1[2]
	slot0.stickAimComp.followDampTime = slot1[3]
end

return slot0_0
