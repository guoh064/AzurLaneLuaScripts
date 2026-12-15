slot0 = class("Dorm3dTouchView", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))

slot0.Init = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.rtIKUI = slot1:Find("UI/ik")
	slot1 = slot0_1._tf
	slot0_1.rtTouchGamePanel = slot1:Find("ExtraScreen/TouchGame")
	slot2 = slot0_1.rtIKUI

	setActive(slot2:Find("btn_back_heartbeat"), false)
	setActive(slot0_1.rtTouchGamePanel, false)

	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("btn_back"), function ()
		local slot0
		slot0 = {}

		slot0_1:emit(RoomIKSystem.CONSUME_IK_SPECIAL_CALL, slot0)

		if not slot0.consumed then
			slot0_1:emit(RoomTouchSystem.EXIT_TOUCH_MODE)
		end
	end, SFX_DORM_BACK)

	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("btn_back_heartbeat"), function ()
		slot0_1:emit(RoomTouchSystem.EXIT_HEARTBEAT_MODE)
	end, SFX_DORM_BACK)
	slot0_1:bind(RoomTouchSystem.UPDATE_TOUCH_PANEL, function (slot0, slot1, slot2, slot3)
		slot0_1:UpdateTouchPanel(slot1, slot2, slot3)
	end)
	slot0_1:bind(RoomTouchSystem.UPDATE_TOUCH_COUNT, function (slot0, slot1)
		slot0_1:UpdateTouchCount(slot1)
	end)
	slot0_1:bind(RoomTouchSystem.UPDATE_TOUCH_LEVEL, function (slot0, slot1)
		slot0_1:UpdateTouchLevel(slot1)
	end)
	slot0_1:bind(RoomTouchSystem.UPDATE_TOUCH_DISPLAY, function (slot0, slot1, slot2)
		slot0_1:UpdateTouchLevel(slot1)
		slot0_1:UpdateTouchCount(slot2)
	end)
end

slot0.UpdateTouchPanel = function(slot0_1, slot1, slot2, slot3_1)
	if slot1 then
		setActive(slot0_1.rtTouchGamePanel, true)
		quickPlayAnimation(slot0_1.rtTouchGamePanel, "anim_dorm3d_touch_in")
		quickPlayAnimation(slot0_1.rtTouchGamePanel:Find("slider/icon"), "anim_dorm3d_touch_icon")
		existCall(slot3_1)
	elseif slot2 then
		quickPlayAnimation(slot0_1.rtTouchGamePanel, "anim_dorm3d_touch_out")
		onDelayTick(function ()
			setActive(slot0_1.rtTouchGamePanel, false)
			existCall(slot3_1)
		end, 0.5)
	else
		setActive(slot0_1.rtTouchGamePanel, false)
		existCall(slot3_1)
	end
end

slot0.UpdateTouchLevel = function(slot0, slot1)
	slot0.touchLevel = slot1

	setActive(slot0.rtTouchGamePanel:Find("effect_bg"), slot1 == 2)
	setActive(slot0.rtTouchGamePanel:Find("slider/icon/beating"), slot1 == 2)

	if slot1 == 1 then
		setActive(slot0.rtIKUI:Find("btn_back"), true)
		setActive(slot0.rtIKUI:Find("btn_back_heartbeat"), false)
		quickPlayAnimation(slot0.rtTouchGamePanel, "anim_dorm3d_touch_change_out")
		quickPlayAnimation(slot0.rtTouchGamePanel:Find("slider/icon"), "anim_dorm3d_touch_icon")
	elseif slot1 == 2 then
		setActive(slot0.rtIKUI:Find("btn_back"), false)
		setActive(slot0.rtIKUI:Find("btn_back_heartbeat"), true)
		quickPlayAnimation(slot0.rtTouchGamePanel, "anim_dorm3d_touch_change")
		quickPlayAnimation(slot0.rtTouchGamePanel:Find("slider/icon"), "anim_dorm3d_touch_icon_1")
		pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_heartbeat")
	end
end

slot0.UpdateTouchCount = function(slot0, slot1)
	slot2 = slot1

	if slot0.touchLevel and slot0.touchLevel > 1 then
		slot2 = slot1 >= 200 and 100 or slot1 % 100
	end

	setSlider(slot0.rtTouchGamePanel:Find("slider"), 0, 100, slot2)
end

return slot0
