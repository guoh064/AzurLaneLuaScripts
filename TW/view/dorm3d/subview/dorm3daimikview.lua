local slot0_0
slot0_0 = class("Dorm3dAimIKView", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))
slot0_0.TIP_WAIT_TIME = 5
slot0_0.BIND_DRAG_AREA = "Dorm3dAimIKView.BindDragArea"
slot0_0.SHOW_OR_HIDE = "Dorm3dAimIKView.ShowOrHide"

slot0_0.Init = function(slot0_1)
	slot0_1.controlTF = slot0_1._tf:Find("AimIKControl")
	slot0_1.uiTF = slot0_1._tf:Find("UI/aimik")

	assert(not IsNil(slot0_1.controlTF) and not IsNil(slot0_1.uiTF), "AimIKControl or UI/aimik missing")

	slot0_1.tipTF = slot0_1.controlTF:Find("Tips")
	slot0_1.layer = slot0_1.controlTF:Find("ControlLayer")
	slot0_1.controller = slot0_1.layer:GetComponent(typeof(SlideController))
	slot0_1.backTF = slot0_1.uiTF:Find("btn_back")

	assert(not IsNil(slot0_1.backTF), "UI/aimik/btn_back missing")
	onButton(slot0_1, slot0_1.backTF, function ()
		slot0_1:emit(AimIKSystem.EXIT_TOUCH_AIMIK_STATUS)
	end, SFX_CANCEL)
	slot0_1:InitDragEvent()
	slot0_1:InitHint()
	slot0_1:Hide()
	slot0_1:bind(slot0_0.BIND_DRAG_AREA, function (slot0, slot1)
		slot1.dragArea = slot0_1.layer
	end)
	slot0_1:bind(slot0_0.SHOW_OR_HIDE, function (slot0, slot1, slot2)
		if slot1 then
			slot0_1:Show(slot2)
		else
			slot0_1:Hide()
		end
	end)
end

slot0_0.InitDragEvent = function(slot0_1)
	local slot1
	slot1 = slot0_1.controller

	slot1:AddBeginDragFunc(function (slot0, slot1)
		if not slot0_1.showing or not slot1 then
			return
		end

		setActive(slot0_1.tipTF, false)
		slot0_1.timer:Stop()
		slot0_1:emit(AimIKSystem.ON_BEGIN_DRAG, slot0, slot1)
	end)

	slot1 = slot0_1.controller

	slot1:AddDragFunc(function (slot0, slot1)
		if not slot0_1.showing or not slot1 then
			return
		end

		slot0_1:emit(AimIKSystem.ON_DRAG, slot0, slot1)
	end)

	slot1 = slot0_1.controller

	slot1:AddDragEndFunc(function (slot0, slot1)
		if slot0_1.showing then
			slot0_1.timer:Start()
		end

		slot0_1:emit(AimIKSystem.ON_END_DRAG, slot0, slot1)
	end)
end

slot0_0.InitHint = function(slot0_1)
	slot0_1.time = slot0_0.TIP_WAIT_TIME
	slot0_1.timer = Timer.New(function ()
		if slot0_1.time <= 0 then
			slot0_1.time = slot0_0.TIP_WAIT_TIME

			if isActive(slot0_1.tipTF) == false then
				setActive(slot0_1.tipTF, true)
				slot0_1:FlushHint()
			end
		else
			slot0_1.time = slot0_1.time - 0.1
		end
	end, 0.1, -1)
end

slot0_0.FlushHint = function(slot0_1)
	local slot1, slot2_1
	slot1 = {}

	slot0_1:emit(AimIKSystem.GET_TIP_SHOW_INFO, slot1)

	slot2_1 = slot1[1]
	slot2_1 = slot2_1 or {}

	UIItemList.StaticAlign(slot0_1.tipTF, slot0_1.tipTF:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		setLocalPosition(slot2, LuaHelper.ScreenToLocal(slot0_1.tipTF, slot2_1[slot1 + 1].pos, pg.UIMgr.GetInstance().uiCameraComp))
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0.showing = true

	setActive(slot0.backTF, tobool(slot1))
	setActive(slot0.controlTF, true)
	setActive(slot0.uiTF, tobool(slot1))
	slot0.timer:Start()
end

slot0_0.Hide = function(slot0)
	slot0.showing = false

	setActive(slot0.tipTF, false)
	setActive(slot0.controlTF, false)
	setActive(slot0.uiTF, false)
	slot0.timer:Stop()

	slot0.time = slot0_0.TIP_WAIT_TIME
end

slot0_0.Dispose = function(slot0)
	slot0:Hide()
	slot0_0.super.Dispose(slot0)
end

return slot0_0
