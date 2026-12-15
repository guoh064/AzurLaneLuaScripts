local slot0_0
slot0_0 = class("Dorm3dIKView", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))
slot0_0.SET_CONTROL_ACTIVE = "Dorm3dIKView.SET_CONTROL_ACTIVE"
slot0_0.SET_CAMERA_BUTTON_ACTIVE = "Dorm3dIKView.SET_CAMERA_BUTTON_ACTIVE"
slot0_0.RESET_ENTRY_MENU = "Dorm3dIKView.RESET_ENTRY_MENU"
slot0_0.SET_BACK_BUTTON_ACTIVE = "Dorm3dIKView.SET_BACK_BUTTON_ACTIVE"
slot0_0.UPDATE_TEXT_TIPS = "Dorm3dIKView.UPDATE_TEXT_TIPS"
slot0_0.UPDATE_TIPS = "Dorm3dIKView.UPDATE_TIPS"
slot0_0.SET_TIPS_ACTIVE = "Dorm3dIKView.SET_TIPS_ACTIVE"
slot0_0.SET_HAND_POSITION = "Dorm3dIKView.SET_HAND_POSITION"
slot0_0.PLAY_HAND_BEGIN = "Dorm3dIKView.PLAY_HAND_BEGIN"
slot0_0.PLAY_HAND_END = "Dorm3dIKView.PLAY_HAND_END"
slot0_0.UPDATE_HOLD_PROGRESS = "Dorm3dIKView.UPDATE_HOLD_PROGRESS"

slot0_0.Init = function(slot0)
	slot0.uiContainer = slot0._tf:Find("UI")
	slot0.rtIKUI = slot0.uiContainer:Find("ik")
	slot0.ikControlUI = slot0._tf:Find("IKControl")
	slot0.controlLayer = slot0.ikControlUI:Find("ControlLayer")

	slot0:InitIKControlRoots()
	slot0:InitButtons()
	slot0:InitDragEvent()
	slot0:InitEvents()
end

slot0_0.InitIKControlRoots = function(slot0)
	slot0.ikTipsRoot = slot0.ikControlUI:Find("Tips")

	setActive(slot0.ikTipsRoot, false)

	slot0.ikTouchTipsRoot = slot0.ikControlUI:Find("TouchTips")

	assert(not IsNil(slot0.ikTouchTipsRoot), "Missing IKControl/TouchTips")
	setActive(slot0.ikTouchTipsRoot, false)

	slot0.ikTouchTipTpl = slot0.ikTouchTipsRoot:Find("tpl")

	assert(not IsNil(slot0.ikTouchTipTpl), "Missing IKControl/TouchTips/tpl")
	assert(not IsNil(slot0.ikTouchTipTpl:Find("Click")) and not IsNil(slot0.ikTouchTipTpl:Find("Hold")), "TouchTips/tpl missing Click or Hold")
	setActive(slot0.ikTouchTipTpl, false)

	slot0.holdProgressRoot = slot0.ikControlUI:Find("HoldProgress")

	assert(not IsNil(slot0.holdProgressRoot), "Missing IKControl/HoldProgress")

	slot0.holdProgressTpl = slot0.holdProgressRoot:Find("tpl")

	assert(not IsNil(slot0.holdProgressTpl), "Missing IKControl/HoldProgress/tpl")
	setActive(slot0.holdProgressRoot, false)
	setActive(slot0.holdProgressTpl, false)

	slot0.ikHand = slot0.ikControlUI:Find("Handler")

	setActive(slot0.ikHand, false)
	eachChild(slot0.ikHand, function (slot0)
		setActive(slot0, false)
	end)

	slot0.ikTextTipsRoot = slot0.ikControlUI:Find("TextTips")

	setActive(slot0.ikTextTipsRoot, false)
	eachChild(slot0.ikTextTipsRoot, function (slot0)
		setActive(slot0, false)
	end)
	setActive(slot0.ikControlUI, false)
end

slot0_0.InitButtons = function(slot0_1)
	local slot3
	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("btn_back/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("roll_gametip")
		})
	end, SFX_PANEL)

	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("Right/btn_camera"), function ()
		slot0_1:emit(RoomIKSystem.CYCLE_IK_CAMERA_GROUP)
	end, SFX_PANEL)

	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("Right/MenuSmall"), function ()
		setActive(slot0_1.rtIKUI:Find("Right/MenuSmall"), false)
		setActive(slot0_1.rtIKUI:Find("Right/Menu"), true)
	end, SFX_PANEL)

	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("Right/Menu/Collapse"), function ()
		setActive(slot0_1.rtIKUI:Find("Right/Menu"), false)
		setActive(slot0_1.rtIKUI:Find("Right/MenuSmall"), true)
	end, SFX_PANEL)

	slot3 = slot0_1.rtIKUI

	onButton(slot0_1, slot3:Find("Right/Menu"), function ()
		local slot0, slot1, slot3
		slot1 = slot0_1.rtIKUI

		setActive(slot1:Find("Right"), false)

		slot0 = slot0_1
		slot3 = slot0_1.contextData.GetApartment()

		slot0:emit(Dorm3dRoomMediator.OPEN_SKIN_SELECT_LAYER, slot3:GetConfigID(), slot0_1.contextData.GetCurrentLadyEnv(), function (slot0, slot1, slot2)
			slot0_1:emit(RoomIKSystem.SWITCH_IK_SKIN, slot0, slot1, slot2)
		end, function ()
			setActive(slot0_1.rtIKUI:Find("Right"), true)
		end, true)
	end, SFX_PANEL)
end

slot0_0.InitDragEvent = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.controlLayer:GetComponent(typeof(SlideController))

	if slot1 and not IsNil(slot1) then
		slot1:ClearEvents()

		slot1.enabled = false
	end

	slot2 = GetOrAddComponent(slot0_1.controlLayer, typeof(SlideControllerHotfix))

	slot2:ClearEvents()

	slot0_1.ikSlideController = slot2

	slot2:AddPointDownFunc(function (slot0, slot1)
		slot0_1:emit(RoomIKSystem.ON_CONTROL_POINTER_DOWN, slot1.position)
	end)
	slot2:AddPointUpFunc(function (slot0, slot1)
		slot0_1:emit(RoomIKSystem.ON_CONTROL_POINTER_UP, slot1.position)
	end)
	slot2:AddBeginDragFunc(function (slot0, slot1)
		slot0_1:emit(RoomIKSystem.ON_CONTROL_BEGIN_DRAG, slot1.position)
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		slot0_1:emit(RoomIKSystem.ON_CONTROL_DRAG, slot1.position, slot1.delta)
	end)
	slot2:AddDragEndFunc(function (slot0, slot1)
		slot0_1:emit(RoomIKSystem.ON_CONTROL_END_DRAG, slot1.position)
	end)
end

slot0_0.InitEvents = function(slot0_1)
	slot0_1:bind(slot0_0.SET_CONTROL_ACTIVE, function (slot0, slot1)
		setActive(slot0_1.ikControlUI, slot1)

		if not slot1 then
			slot0_1:ResetHand()
			slot0_1:ResetHoldProgress()
		end
	end)
	slot0_1:bind(slot0_0.SET_CAMERA_BUTTON_ACTIVE, function (slot0, slot1)
		setActive(slot0_1.rtIKUI:Find("Right/btn_camera"), slot1)
	end)
	slot0_1:bind(slot0_0.RESET_ENTRY_MENU, function (slot0, slot1)
		setActive(slot0_1.rtIKUI:Find("Right/MenuSmall"), slot1)
		setActive(slot0_1.rtIKUI:Find("Right/Menu"), false)
	end)
	slot0_1:bind(slot0_0.SET_BACK_BUTTON_ACTIVE, function (slot0, slot1)
		setActive(slot0_1.rtIKUI:Find("btn_back"), slot1)
	end)
	slot0_1:bind(slot0_0.UPDATE_TEXT_TIPS, function (slot0, slot1)
		slot0_1:UpdateTextTips(slot1)
	end)
	slot0_1:bind(slot0_0.UPDATE_TIPS, function (slot0, slot1, slot2, slot3)
		slot0_1:UpdateTips(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.SET_TIPS_ACTIVE, function (slot0, slot1)
		slot0_1:SetTipsActive(slot1)
	end)
	slot0_1:bind(slot0_0.SET_HAND_POSITION, function (slot0, slot1)
		setAnchoredPosition(slot0_1.ikHand, slot1)
	end)
	slot0_1:bind(slot0_0.PLAY_HAND_BEGIN, function ()
		slot0_1:PlayHandBegin()
	end)
	slot0_1:bind(slot0_0.PLAY_HAND_END, function ()
		slot0_1:PlayHandEnd()
	end)
	slot0_1:bind(slot0_0.UPDATE_HOLD_PROGRESS, function (slot0, slot1, slot2, slot3)
		slot0_1:UpdateHoldProgress(slot1, slot2, slot3)
	end)
end

slot0_0.UpdateTextTips = function(slot0_1, slot1)
	eachChild(slot0_1.ikTextTipsRoot, function (slot0)
		setActive(slot0, false)
	end)
	_.each(slot1 or {}, function (slot0)
		local slot1
		slot1 = slot0_1.ikTextTipsRoot:Find(slot0)

		if not IsNil(slot1) then
			setActive(slot1, true)
		end
	end)
end

slot0_0.SetTipsActive = function(slot0, slot1)
	if slot1 and slot0.holdProgressActive then
		slot1 = false
	end

	setActive(slot0.ikTipsRoot, slot1)
	setActive(slot0.ikTouchTipsRoot, slot1)
	setActive(slot0.ikTextTipsRoot, slot1)
end

slot0_0.UpdateHoldProgress = function(slot0, slot1, slot2, slot3)
	local slot5, slot7
	if not slot1 then
		slot0:ResetHoldProgress()

		return
	end

	slot0.holdProgressActive = true

	slot0:SetTipsActive(false)
	setActive(slot0.holdProgressRoot, true)
	setActive(slot0.holdProgressTpl, true)
	setLocalPosition(slot0.holdProgressTpl, LuaHelper.ScreenToLocal(slot0.holdProgressRoot, slot2, pg.UIMgr.GetInstance().uiCameraComp))

	if IsNil(slot0.holdProgressTpl:Find("Progress")) then
		slot4 = slot0.holdProgressTpl
	end

	slot5 = GetComponent(slot4, typeof(Image))
	slot7 = slot5

	if not IsNil(slot7) then
		slot5.fillAmount = math.clamp(slot3 or 0, 0, 1)
	end
end

slot0_0.ResetHoldProgress = function(slot0)
	slot0.holdProgressActive = nil

	setActive(slot0.holdProgressTpl, false)
	setActive(slot0.holdProgressRoot, false)
end

slot0_0.SetTouchTipType = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:Find("Click")
	slot4 = slot1:Find("Hold")

	assert(not IsNil(slot3) and not IsNil(slot4), "TouchTips/tpl item missing Click or Hold")
	setActive(slot3, slot2 == RoomTouchSystem.TRIGGER_CLICK)
	setActive(slot4, slot2 == RoomTouchSystem.TRIGGER_LONG_PRESS)
end

slot0_0.GetTipLocalPosition = function(slot0, slot1, slot2)
	if not slot2.active then
		return Vector2.zero
	end

	assert(slot2.screenPosition, "Missing active IK tip screen position")

	return LuaHelper.ScreenToLocal(slot1, slot2.screenPosition, pg.UIMgr.GetInstance().uiCameraComp) + (slot2.offset or Vector2.zero)
end

slot0_0.GetIKTipRotation = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:PointToNormalized(Vector2.zero)
	slot4 = Vector2.zero

	if slot3.x < 0.5 and slot3.y < 0.5 then
		slot4 = slot1.max
	elseif slot3.x >= 0.5 and slot3.y < 0.5 then
		slot4 = Vector2.New(slot1.xMin, slot1.yMax)
	elseif slot3.x < 0.5 and slot3.y >= 0.5 then
		slot4 = Vector2.New(slot1.xMax, slot1.yMin)
	elseif slot3.x >= 0.5 and slot3.y >= 0.5 then
		slot4 = slot1.min
	end

	if slot3.x == 0.5 then
		if slot2.x < 0 then
			slot4.x = slot1.xMax
		else
			slot4.x = slot1.xMin
		end
	end

	if slot3.y == 0.5 then
		if slot2.y < 0 then
			slot4.y = slot1.yMax
		else
			slot4.y = slot1.yMin
		end
	end

	slot5 = slot4 - slot1.center

	return Quaternion.LookRotation(Vector3.forward, Vector3.New(slot5.x, slot5.y, 0))
end

slot0_0.UpdateTouchTips = function(slot0_1, slot1_1)
	UIItemList.StaticAlign(slot0_1.ikTouchTipsRoot, slot0_1.ikTouchTipTpl, #(slot1_1 or {}), function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot1_1[slot1 + 1]

		slot0_1:SetTouchTipType(slot2, slot3.triggerType)
		setLocalPosition(slot2, slot0_1:GetTipLocalPosition(slot0_1.ikTouchTipsRoot, slot3))
		setActive(slot2, slot3.active)
	end)
end

slot0_0.UpdateIKTips = function(slot0_1, slot1_1)
	UIItemList.StaticAlign(slot0_1.ikTipsRoot, slot0_1.ikTipsRoot:GetChild(0), #(slot1_1 or {}), function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot1_1[slot1 + 1]
		slot4 = slot0_1:GetTipLocalPosition(slot0_1.ikTipsRoot, slot3)

		setLocalPosition(slot2, slot4)
		setLocalRotation(slot2, slot3.active and slot0_1:GetIKTipRotation(slot3.triggerRect, slot4) or Quaternion.identity)
		setActive(slot2, slot3.active)
	end)
end

slot0_0.PlayHandBegin = function(slot0_1)
	setActive(slot0_1.ikHand, true)
	eachChild(slot0_1.ikHand, function (slot0)
		setActive(slot0, false)
	end)
	slot0_1:StopHandTimer()
	setActive(slot0_1.ikHand:Find("Begin"), true)

	slot0_1.handTimer = Timer.New(function ()
		setActive(slot0_1.ikHand:Find("Begin"), false)
		setActive(slot0_1.ikHand:Find("Normal"), true)
	end, 0.5, 1)

	slot0_1.handTimer:Start()
end

slot0_0.ResetHand = function(slot0)
	slot0:StopHandTimer()
	eachChild(slot0.ikHand, function (slot0)
		setActive(slot0, false)
	end)
	setActive(slot0.ikHand, false)
end

slot0_0.PlayHandEnd = function(slot0_1)
	slot0_1:StopHandTimer()
	setActive(slot0_1.ikHand:Find("Begin"), false)
	setActive(slot0_1.ikHand:Find("Normal"), false)
	setActive(slot0_1.ikHand:Find("End"), true)

	slot0_1.handTimer = Timer.New(function ()
		setActive(slot0_1.ikHand:Find("End"), false)
		setActive(slot0_1.ikHand, false)
	end, 0.5, 1)

	slot0_1.handTimer:Start()
end

slot0_0.StopHandTimer = function(slot0)
	if not slot0.handTimer then
		return
	end

	slot0.handTimer:Stop()

	slot0.handTimer = nil
end

slot0_0.UpdateTips = function(slot0, slot1, slot2, slot3)
	local slot6
	if slot1 then
		slot6 = slot2 or {}

		slot0:UpdateIKTips(slot6)
		slot0:UpdateTouchTips(slot3 or {})
	end

	slot0:SetTipsActive(slot1)
end

slot0_0.Dispose = function(slot0)
	if slot0.ikSlideController then
		slot0.ikSlideController:ClearEvents()

		slot0.ikSlideController = nil
	end

	slot0:ResetHand()
	slot0:ResetHoldProgress()
	slot0_0.super.Dispose(slot0)
end

return slot0_0
