local slot0_0, slot1_0
slot0_0 = class("RoomTouchSystem", import("view.dorm3d.Core.BaseSystem"))
slot1_0 = import("view.dorm3d.System.RoomTouch.RoomTouchTriggerRunner")
slot0_0.ENTER_TOUCH_MODE = "RoomTouchSystem.ENTER_TOUCH_MODE"
slot0_0.EXIT_TOUCH_MODE = "RoomTouchSystem.EXIT_TOUCH_MODE"
slot0_0.EXIT_HEARTBEAT_MODE = "RoomTouchSystem.EXIT_HEARTBEAT_MODE"
slot0_0.ON_TOUCH_CHARACTER_DOWN = "RoomTouchSystem.ON_TOUCH_CHARACTER_DOWN"
slot0_0.ON_TOUCH_CHARACTER_UP = "RoomTouchSystem.ON_TOUCH_CHARACTER_UP"
slot0_0.ON_TOUCH_SCENE_ITEM_DOWN = "RoomTouchSystem.ON_TOUCH_SCENE_ITEM_DOWN"
slot0_0.ON_TOUCH_SCENE_ITEM_UP = "RoomTouchSystem.ON_TOUCH_SCENE_ITEM_UP"
slot0_0.CANCEL_TOUCH_PRESS = "RoomTouchSystem.CANCEL_TOUCH_PRESS"
slot0_0.SET_ACTIVE_IK_TOUCH_DATA = "RoomTouchSystem.SET_ACTIVE_IK_TOUCH_DATA"
slot0_0.UPDATE_TOUCH_PANEL = "RoomTouchSystem.UPDATE_TOUCH_PANEL"
slot0_0.UPDATE_TOUCH_COUNT = "RoomTouchSystem.UPDATE_TOUCH_COUNT"
slot0_0.UPDATE_TOUCH_LEVEL = "RoomTouchSystem.UPDATE_TOUCH_LEVEL"
slot0_0.UPDATE_TOUCH_DISPLAY = "RoomTouchSystem.UPDATE_TOUCH_DISPLAY"
slot0_0.SUSPEND_TOUCH_PANEL = "RoomTouchSystem.SUSPEND_TOUCH_PANEL"
slot0_0.RESUME_TOUCH_PANEL = "RoomTouchSystem.RESUME_TOUCH_PANEL"
slot0_0.SET_TOUCH_EXIT_CALL = "RoomTouchSystem.SET_TOUCH_EXIT_CALL"
slot0_0.TRIGGER_CLICK = slot1_0.TRIGGER_CLICK
slot0_0.TRIGGER_LONG_PRESS = slot1_0.TRIGGER_LONG_PRESS
slot0_0.MODE_STATE = {
	EXITING = "exiting",
	ENTERING = "entering",
	IDLE = "idle",
	ACTIVE = "active"
}

slot0_0.OnInit = function(slot0)
	slot0.modeState = slot0_0.MODE_STATE.IDLE
	slot0.transitionSerial = 0
	slot0.touchTriggerRunner = slot1_0.New(slot0)
	slot0.activeIkTouchData = nil
	slot0.touchForceMove = nil
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.ENTER_TOUCH_MODE, function (slot0, slot1)
		slot0_1:EnterTouchMode(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_TOUCH_MODE, function ()
		slot0_1:ExitTouchMode()
	end)
	slot0_1:Bind(slot0_0.EXIT_HEARTBEAT_MODE, function ()
		slot0_1:ExitHeartbeatMode()
	end)
	slot0_1:Bind(slot0_0.ON_TOUCH_CHARACTER_DOWN, function (slot0, slot1, slot2)
		slot0_1.touchTriggerRunner:OnTouchPressDown("body", slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_TOUCH_CHARACTER_UP, function (slot0, slot1)
		slot0_1.touchTriggerRunner:OnTouchPressUp("body", slot1)
	end)
	slot0_1:Bind(slot0_0.ON_TOUCH_SCENE_ITEM_DOWN, function (slot0, slot1, slot2)
		slot0_1.touchTriggerRunner:OnTouchPressDown("scene_item", slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_TOUCH_SCENE_ITEM_UP, function (slot0, slot1)
		slot0_1.touchTriggerRunner:OnTouchPressUp("scene_item", slot1)
	end)
	slot0_1:Bind(slot0_0.CANCEL_TOUCH_PRESS, function ()
		slot0_1.touchTriggerRunner:CancelAllTouchPress()
	end)
	slot0_1:Bind(slot0_0.SET_ACTIVE_IK_TOUCH_DATA, function (slot0, slot1, slot2)
		slot0_1:SetActiveIKTouchData(slot1, slot2)
	end)
	slot0_1:Bind(RoomIKSystem.ON_IK_STATUS_CHANGED, function (slot0, slot1, slot2)
		if not slot0_1:IsTouchModeActive() then
			return
		end

		slot0_1:DoTouch(slot1, slot2)
	end)
	slot0_1:Bind(RoomIKSystem.ON_IK_LAYER_ACTION, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:TouchModeAction(slot1, slot2, unpack(slot3))(slot4)
	end)
	slot0_1:Bind(slot0_0.SUSPEND_TOUCH_PANEL, function (slot0, slot1)
		if slot0_1.inTouchGame then
			slot0_1:Emit(slot0_0.UPDATE_TOUCH_PANEL, false)
			existCall(slot1)
		end
	end)
	slot0_1:Bind(slot0_0.RESUME_TOUCH_PANEL, function ()
		slot0_1:Emit(slot0_0.UPDATE_TOUCH_PANEL, slot0_1.inTouchGame)
	end)
	slot0_1:Bind(slot0_0.SET_TOUCH_EXIT_CALL, function (slot0, slot1)
		slot0_1.touchExitCall = slot1
	end)
end

slot0_0.OnDispose = function(slot0)
	slot0.transitionSerial = slot0.transitionSerial + 1

	slot0.touchTriggerRunner:CancelAllTouchPress()

	slot0.modeState = slot0_0.MODE_STATE.IDLE
	slot0.activeIkTouchData = nil
	slot0.touchForceMove = nil

	if slot0.downTimer then
		slot0.downTimer:Stop()

		slot0.downTimer = nil
	end

	if slot0.sliderLT and LeanTween.isTweening(slot0.sliderLT) then
		LeanTween.cancel(slot0.sliderLT)

		slot0.sliderLT = nil
	end
end

slot0_0.SetActiveIKTouchData = function(slot0, slot1, slot2)
	local slot3
	if slot1 then
		slot0.touchTriggerRunner:ValidateTouchConfigs(slot1, slot2)
	end

	slot0.activeIkTouchData = slot1
	slot3 = slot1 and {}
	slot0.touchForceMove = slot3 or nil
end

slot0_0.GetActiveIKTouchData = function(slot0)
	return slot0.activeIkTouchData
end

slot0_0.IsTouchModeActive = function(slot0)
	return slot0.modeState == slot0_0.MODE_STATE.ACTIVE
end

slot0_0.BeginTouchTransition = function(slot0, slot1)
	slot0.transitionSerial = slot0.transitionSerial + 1
	slot0.modeState = slot1

	return slot0.transitionSerial
end

slot0_0.IsTouchTransitionActive = function(slot0, slot1, slot2)
	return slot0.transitionSerial == slot1 and slot0.modeState == slot2
end

slot0_0.OnUpdate = function(slot0)
	slot0.touchTriggerRunner:Update()
end

slot0_0.EnterTouchMode = function(slot0_1, slot1)
	local slot3, slot5, slot2_1, slot4_1
	slot2_1 = slot0_1:GetCurrentLadyEnv()

	if slot0_1.modeState ~= slot0_0.MODE_STATE.IDLE then
		return
	end

	slot3 = slot0_1:GetApartment():GetConfigID()
	slot1 = slot1 or slot0_1:GetRoom():getApartmentZoneConfig(slot0_1:GetLadyBaseZone(slot3), "touch_id", slot3)
	slot0_1.touchConfig = pg.dorm3d_touch_data[slot1]

	assert(slot0_1.touchConfig, "Missing dorm3d_touch_data config: " .. tostring(slot1))

	slot4_1 = slot0_1:BeginTouchTransition(slot0_0.MODE_STATE.ENTERING)
	slot0_1.inTouchGame = slot0_1.touchConfig.heartbeat_enable > 0

	slot0_1:Emit(slot0_0.UPDATE_TOUCH_PANEL, slot0_1.inTouchGame)

	if slot0_1.inTouchGame then
		slot0_1.touchCount = 0
		slot0_1.touchLevel = 1
		slot0_1.lastCount = 0
		slot0_1.topCount = 0

		slot0_1:Emit(slot0_0.UPDATE_TOUCH_DISPLAY, slot0_1.touchLevel, slot0_1.touchCount)

		slot0_1.downTimer = Timer.New(function ()
			local slot0
			if not slot0_1:IsTouchModeActive() then
				return
			end

			slot0 = pg.dorm3d_set.reduce_interaction.key_value_int

			if slot0_1.touchLevel > 1 then
				slot0 = pg.dorm3d_set.reduce_heartbeat.key_value_int
			end

			slot0_1:UpdateTouchCount(slot0)
		end, 1, -1)

		slot0_1.downTimer:Start()
	end

	slot5 = {}

	table.insert(slot5, function (slot0)
		if not slot0_1:IsTouchTransitionActive(slot4_1, slot0_0.MODE_STATE.ENTERING) then
			return
		end

		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE, slot2_1, "inTouching", true)
		slot0_1:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
		slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, slot0, "blank")
	end)
	table.insert(slot5, function (slot0)
		if not slot0_1:IsTouchTransitionActive(slot4_1, slot0_0.MODE_STATE.ENTERING) then
			return
		end

		slot0_1:Emit(RoomIKSystem.ENTER_IK, slot0_1.touchConfig.ik_status[1], slot0)
	end)
	table.insert(slot5, function (slot0)
		if not slot0_1:IsTouchTransitionActive(slot4_1, slot0_0.MODE_STATE.ENTERING) then
			return
		end

		existCall(slot0)
	end)
	seriesAsync(slot5, function ()
		if not slot0_1:IsTouchTransitionActive(slot4_1, slot0_0.MODE_STATE.ENTERING) then
			return
		end

		slot0_1.modeState = slot0_0.MODE_STATE.ACTIVE

		Shader.SetGlobalFloat("_ScreenClipOff", 0)
		slot0_1:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)
	end)
end

slot0_0.ExitTouchMode = function(slot0_1)
	local slot3, slot4, slot1_1, slot2_1
	slot1_1 = slot0_1:GetCurrentLadyEnv()

	if slot0_1.modeState ~= slot0_0.MODE_STATE.ACTIVE then
		return
	end

	slot2_1 = slot0_1:BeginTouchTransition(slot0_0.MODE_STATE.EXITING)
	slot3 = {}
	slot4 = slot0_1.touchTriggerRunner

	slot4:CancelAllTouchPress()
	table.insert(slot3, function (slot0)
		if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
			return
		end

		slot0_1:Emit(AimIKSystem.ON_EXIT_TOUCH_MODE, slot0)
	end)

	if slot0_1.inTouchGame then
		table.insert(slot3, function (slot0)
			if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot0_1:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
			slot0_1:Emit(slot0_0.UPDATE_TOUCH_PANEL, false, true, slot0)
		end)
		table.insert(slot3, function (slot0)
			local slot1
			if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot1 = 0

			for slot5, slot6 in ipairs(slot0_1.touchConfig.heartbeat_favor) do
				if slot0_1.topCount < slot6[1] then
					break
				else
					slot1 = slot6[2]
				end
			end

			if slot1 > 0 then
				slot0_1:Emit(Dorm3dRoomMediator.TRIGGER_FAVOR, slot0_1:GetApartment().configId, slot1)
			end

			slot0_1.touchCount = nil
			slot0_1.touchLevel = nil
			slot0_1.topCount = nil

			if slot0_1.downTimer then
				slot0_1.downTimer:Stop()

				slot0_1.downTimer = nil
			end

			slot0_1.inTouchGame = false

			Shader.SetGlobalFloat("_ScreenClipOff", 1)
			slot0()
		end)
	else
		table.insert(slot3, function (slot0)
			local slot1
			if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
				return
			end

			slot0_1:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)

			slot1 = slot0_1.touchConfig.default_favor

			if slot1 > 0 then
				slot0_1:Emit(Dorm3dRoomMediator.TRIGGER_FAVOR, slot0_1:GetApartment().configId, slot1)
			end

			Shader.SetGlobalFloat("_ScreenClipOff", 1)
			slot0()
		end)
	end

	table.insert(slot3, function (slot0)
		if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
			return
		end

		slot0_1:Emit(Dorm3dStockingMgr.ON_EXIT_TOUCH_MODE)
		slot0_1:Emit(RoomIKSystem.EXIT_IK_WITH_RETURN, {
			character_position = slot0_1:GetLadyBaseZone(slot0_1:GetApartment():GetConfigID()),
			character_action = slot0_1.touchConfig.finish_action
		}, slot0)
	end)
	table.insert(slot3, function (slot0)
		if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
			return
		end

		slot0_1:Emit(RoomIKSystem.SET_IK_SPECIAL_CALL, nil)
		slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, slot0, "back")
	end)
	seriesAsync(slot3, function ()
		if not slot0_1:IsTouchTransitionActive(slot2_1, slot0_0.MODE_STATE.EXITING) then
			return
		end

		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE, slot1_1, "inTouching", false)
		slot0_1:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)

		slot0_1.touchConfig = nil
		slot0_1.touchExitCall = nil
		slot0_1.modeState = slot0_0.MODE_STATE.IDLE

		existCall(slot0_1.touchExitCall)
	end)
end

slot0_0.TouchModeAction = function(slot0_1, slot1_1, slot2_1, slot3, ...)
	return switch(slot3, {
		function (slot0_2, slot1_2)
			return function (slot0)
				seriesAsync({
					function (slot0)
						if not slot1_2 or slot1_2 == "" then
							return slot0()
						end

						slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION, slot1_1, slot1_2, slot0)
					end,
					function (slot0)
						slot0_1:Emit(RoomIKSystem.REPLACE_IK_STATUS, slot0_2, slot0)
					end,
					slot0
				})
			end
		end,
		function ()
			return function ()
				local slot0
				slot0 = {}

				slot0_1:Emit(RoomIKSystem.CONSUME_IK_SPECIAL_CALL, slot0)

				if slot0.consumed then
					return
				end

				slot0_1:ExitTouchMode()
			end
		end,
		function (slot0, slot1_2)
			return function (slot0)
				slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION, slot1_1, slot1_2, slot0)
			end
		end,
		function (slot0, slot1_2, slot2_2)
			return function (slot0)
				seriesAsync({
					function (slot0)
						slot0_1:Emit(Dorm3dRoomScene.EXTRA_DO_TALK, slot1_2, slot0)
					end,
					function (slot0)
						if not slot2_2 or slot2_2 == 0 then
							return slot0()
						end

						slot0_1:Emit(RoomIKSystem.REPLACE_IK_STATUS, slot2_2, slot0)
					end,
					slot0
				})
			end
		end,
		function (slot0, slot1_2, slot2_2, slot3_2)
			return function (slot0)
				slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SCENE_ITEM_ANIM, slot2_2, slot3_2)
				slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION, slot1_1, slot1_2, slot0)
			end
		end,
		function (slot0_2)
			return function (slot0)
				local slot1, slot2, slot3
				slot1 = pg.dorm3d_ik_touch[slot2_1]

				if #slot1.scene_item == 0 then
					return
				end

				slot2 = slot0_1:GetSceneItem(slot1.scene_item)

				if not slot2 then
					warning(string.format("dorm3d_ik_touch:%d without scene_item:%s", slot2_1, slot1.scene_item))

					return
				end

				slot3 = slot2:Find(slot0_2)

				if not IsNil(slot3) then
					setActive(slot3, false)
					setActive(slot3, true)
				end

				slot0()
			end
		end,
		function (slot0)
			local slot1, slot2_2, slot3_2, slot4_2, slot5_2, slot6_2
			slot1 = pg.dorm3d_ik_touch_move[slot0]

			assert(slot1, "Missing dorm3d_ik_touch_move config: " .. tostring(slot0))

			slot2_2 = slot1.target_ik
			slot3_2 = slot1.move_time
			slot4_2 = slot1.ik_point
			slot5_2 = slot1.touch_step
			slot6_2 = slot0_1.touchForceMove

			assert(slot6_2, "Missing touch force move runtime")

			slot6_2[slot2_2] = slot6_2[slot2_2] or {}
			slot6_2[slot2_2].count = slot6_2[slot2_2].count or 0

			return function (slot0)
				seriesAsync({
					function (slot0_4)
						local slot1
						if slot6_2[slot2_2].count >= #slot5_2 then
							return slot0_4()
						end

						slot1 = slot6_2[slot2_2].count
						slot6_2[slot2_2].count = slot1 + 1

						slot0_1:Emit(RoomIKSystem.PLAY_TOUCH_IK_MOVE, slot2_2, slot4_2, slot5_2[slot1 + 1], slot3_2, function ()
							slot6_2[slot2_2].count = 0

							slot0_4()
						end)
					end,
					slot0
				})
			end
		end,
		function (slot0_2)
			return function (slot0)
				slot0_1:Emit(Dorm3dStockingMgr.SET_STOCKING_STATUS, slot0_2)
			end
		end,
		function (slot0_2, slot1_2)
			return function ()
				local slot0
				slot0 = slot0_1:GetApartment():GetConfigID()

				slot0_1:Emit(RoomIKSystem.SET_IK_SWITCH_SKIN_ID, slot0_1:GetApartment():GetCurSkinId())
				slot1_1:SwitchCharacterSkin(slot0, slot0_2)
				slot0_1:Emit(RoomIKSystem.REPLACE_IK_STATUS, slot1_2)
			end
		end,
		function (slot0_2)
			return function ()
				slot0_1:Emit(AimIKSystem.ENTER_TOUCH_AIMIK_STATUS, slot0_2)
			end
		end
	}, function ()
		return function ()
		end
	end, ...)
end

slot0_0.TriggerTouchInfo = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8
	slot2 = slot0_1:GetCurrentLadyEnv()
	slot3, slot4, slot5 = unpack(slot1)
	slot6 = slot0_1.touchTriggerRunner:AssertTouchConfig(slot3)
	slot7 = slot6.action_emote

	if #slot7 > 0 then
		slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_FACE_ANIM, slot2, slot7)
	end

	slot8 = slot6.vibrate

	if type(slot8) == "table" and VibrateMgr.Instance:IsSupport() then
		local slot9_1, slot10_1, slot11_1
		slot9_1 = {}
		slot10_1 = {}
		slot11_1 = {}

		underscore.each(slot8, function (slot0)
			local slot1
			slot1 = slot0[1]

			if PLATFORM == PLATFORM_IPHONEPLAYER then
				slot1 = slot1 / 1000
			end

			table.insert(slot9_1, slot1)
			table.insert(slot10_1, slot0[2])
			table.insert(slot11_1, 1)
		end)

		if PLATFORM == PLATFORM_ANDROID then
			VibrateMgr.Instance:VibrateWaveform(slot9_1, slot10_1)
		elseif PLATFORM == PLATFORM_IPHONEPLAYER then
			VibrateMgr.Instance:VibrateWaveform(slot9_1, slot10_1, slot11_1)
		end
	end

	slot0_1:Emit(RoomIKSystem.SET_IK_BLOCK, true)
	slot0_1:TouchModeAction(slot2, slot3, unpack(slot5))(function ()
		slot0_1:Emit(RoomIKSystem.RESET_IK_TIP_TIMER)
		slot0_1:Emit(RoomIKSystem.SET_IK_BLOCK, nil)
	end)
end

slot0_0.UpdateTouchCount = function(slot0_1, slot1)
	local slot5, slot4_1
	if not slot0_1:IsTouchModeActive() then
		return
	end

	if slot0_1.touchLevel > 1 then
		slot1 = math.min(0, slot1)
	end

	slot0_1.touchCount = math.clamp(slot0_1.touchCount + slot1, slot0_1.touchLevel > 1 and 100 or 0, slot0_1.touchLevel > 1 and 200 or 100)
	slot4_1 = nil

	if slot0_1.touchLevel == 1 and slot0_1.touchCount >= 100 then
		slot4_1 = 2
	elseif slot0_1.touchLevel > 1 and slot0_1.touchCount <= 100 then
		slot4_1 = 1
	end

	if slot4_1 and slot4_1 ~= slot0_1.touchLevel then
		local slot6_1
		slot5 = {}

		slot0_1:Emit(RoomIKSystem.GET_IK_BLOCK, slot5)

		if slot5.blockIK then
			slot0_1:Emit(slot0_0.UPDATE_TOUCH_COUNT, slot0_1.touchCount)

			slot0_1.topCount = math.max(slot0_1.topCount, slot0_1.touchCount)

			return
		end

		slot0_1.touchLevel = slot4_1
		slot6_1 = slot0_1.touchConfig.ik_status[slot4_1]

		if slot6_1 then
			local slot7_1
			if slot4_1 > 1 then
				slot0_1.touchCount = 200
			elseif slot4_1 == 1 then
				slot0_1.touchCount = 0
			end

			slot7_1 = slot0_1:GetCurrentLadyEnv()

			seriesAsync({
				function (slot0)
					slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SHOW_BLACK_SCREEN, true, slot0)
				end,
				function (slot0)
					slot0_1:Emit(RoomIKSystem.REPLACE_IK_STATUS, slot6_1, slot0)

					if slot4_1 > 1 and slot0_1.touchConfig.heartbeat_enter_anim ~= "" then
						slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SWITCH_ANIM, slot7_1, slot0_1.touchConfig.heartbeat_enter_anim)
					end
				end,
				function (slot0)
					slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_SHOW_BLACK_SCREEN, false, slot0)
				end
			})
		end

		slot0_1:Emit(slot0_0.UPDATE_TOUCH_DISPLAY, slot0_1.touchLevel, slot0_1.touchCount)
	else
		slot0_1:Emit(slot0_0.UPDATE_TOUCH_COUNT, slot0_1.touchCount)
	end

	slot0_1.topCount = math.max(slot0_1.topCount, slot0_1.touchCount)
end

slot0_0.ExitHeartbeatMode = function(slot0)
	if not slot0.touchLevel or slot0.touchLevel == 1 then
		return
	end

	slot0.touchCount = 0

	slot0:UpdateTouchCount(0)
end

slot0_0.DoTouch = function(slot0_1, slot1, slot2)
	if slot0_1.inTouchGame then
		switch(slot2, {
			function ()
				slot0_1:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat.key_value_int)
			end,
			function ()
				slot0_1:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat.key_value_int)
			end,
			function ()
				slot0_1:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat.key_value_int)
			end,
			function ()
				slot0_1:UpdateTouchCount(pg.dorm3d_set.rapport_heartbeat_trriger.key_value_int)
			end
		})
	end
end

return slot0_0
