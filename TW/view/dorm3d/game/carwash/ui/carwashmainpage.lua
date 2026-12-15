local slot0_0
slot0_0 = class("CarWashMainPage", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))
slot0_0.SHOW_BLACK_SCREEN = "CarWashMainPage.SHOW_BLACK_SCREEN"
slot0_0.SHOW_HELP_BOX = "CarWashMainPage.SHOW_HELP_BOX"
slot0_0.SHOW_EXPRESSION_HUD = "CarWashMainPage.SHOW_EXPRESSION_HUD"
slot0_0.ENABLE_BLOCK = "CarWashMainPage.ENABLE_BLOCK"
slot0_0.EXPRESSION_TYPE = {
	LIKE = "LIKE",
	HATE = "HATE"
}

slot0_0.Init = function(slot0)
	slot0:InitUI()
	slot0:BindEvent()
end

slot0_0.InitUI = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("btn_back"), function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._tf:Find("btn_help"), function ()
		slot0_1:ShowHelpBox()
	end)

	slot0_1.expressionRoot = slot0_1._tf:Find("expression_root")
	slot0_1.expressionLike = slot0_1.expressionRoot:Find("vfx_car_aixin01")
	slot0_1.expressionHate = slot0_1.expressionRoot:Find("vfx_car_xixian01")

	setActive(slot0_1.expressionLike, false)
	setActive(slot0_1.expressionHate, false)

	slot0_1.blockLayer = slot0_1._tf:Find("block")

	slot0_1:EnableBlock(false)

	slot0_1.blackLayer = slot0_1._tf:Find("BlackScreen")
	slot0_1.povLayer = slot0_1._tf:Find("POVControl")

	slot0_1:UpdatePOV()
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.SHOW_BLACK_SCREEN, slot0_1.ShowBlackScreen)
	slot0_1:bind(slot0_0.SHOW_HELP_BOX, function (slot0, slot1)
		slot0_1:ShowHelpBox(slot1)
	end)
	slot0_1:bind(CarWashLadySystem.UPDATE_EXPRESSION_HUD_POSITION, function (slot0, slot1)
		slot0_1:UpdateExpressionHUDPosition(slot1)
	end)
	slot0_1:bind(slot0_0.SHOW_EXPRESSION_HUD, function (slot0, slot1_2)
		local slot2
		slot2 = switch(slot1_2, {
			[slot0_0.EXPRESSION_TYPE.LIKE] = function ()
				return slot0_1.expressionLike
			end,
			[slot0_0.EXPRESSION_TYPE.HATE] = function ()
				return slot0_1.expressionHate
			end
		}, function ()
			assert(false, "CarWashMainPage: unknown expression type: " .. tostring(slot1_2))

			return nil
		end)

		setActive(slot2, false)
		setActive(slot2, true)
	end)
	slot0_1:bind(CarWashTimelineSystem.TIMELINE_SEQUENCE_BEGIN, function (slot0, slot1)
		if slot1 and slot1.data and slot1.data.hideUI == false then
			return
		end

		slot0_1:SetTimelineUIVisible(false)
	end)
	slot0_1:bind(CarWashTimelineSystem.TIMELINE_SEQUENCE_END, function (slot0, slot1)
		if slot1 and slot1.data and slot1.data.hideUI == false then
			return
		end

		slot0_1:SetTimelineUIVisible(true)
	end)
	slot0_1:bind(CarWashTimelineSystem.TRANSITION_BEGIN, function ()
		slot0_1:EnableBlock(true)
	end)
	slot0_1:bind(CarWashTimelineSystem.TRANSITION_END, function ()
		slot0_1:EnableBlock(false)
	end)
end

slot0_0.SetTimelineUIVisible = function(slot0_1, slot1)
	local slot2, slot3
	if slot1 then
		slot2 = ipairs
		slot3 = slot0_1.timelineUIGroups or {}

		for slot5, slot6 in slot2(slot3) do
			slot6.group.alpha = slot6.alpha
			slot6.group.interactable = slot6.interactable
			slot6.group.blocksRaycasts = slot6.blocksRaycasts
		end

		slot0_1.timelineUIGroups = nil

		return
	end

	if slot0_1.timelineUIGroups then
		return
	end

	slot0_1.timelineUIGroups = {}

	eachChild(slot0_1._tf, function (slot0)
		local slot1
		if slot0.name == "HolyLightRoot" or slot0.name == "block" then
			return
		end

		slot1 = GetOrAddComponent(slot0, typeof(CanvasGroup))

		table.insert(slot0_1.timelineUIGroups, {
			group = slot1,
			alpha = slot1.alpha,
			interactable = slot1.interactable,
			blocksRaycasts = slot1.blocksRaycasts
		})

		slot1.alpha = 0
		slot1.interactable = false
		slot1.blocksRaycasts = false
	end)
end

slot0_0.UpdatePOV = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.povLayer
	slot1 = slot1:Find("Move")
	slot1 = slot1:GetComponent(typeof(SlideController))

	slot1:AddBeginDragFunc(function (slot0, slot1)
		slot0_1:emit(CarWashPovControlSystem.ON_STICK_MOVE_BEGIN, slot1)
	end)
	slot1:SetStickFunc(function (slot0)
		slot0_1:emit(CarWashPovControlSystem.ON_STICK_MOVE, slot0)
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		slot0_1:emit(CarWashPovControlSystem.ON_STICK_MOVE_END, slot1)
	end)

	slot2 = slot0_1.povLayer
	slot2 = slot2:Find("View")
	slot2 = slot2:GetComponent(typeof(SlideController))

	slot2:SetStickFunc(function (slot0)
		slot0_1:emit(CarWashPovControlSystem.ON_STICK_VIEW, slot0)
	end)
end

slot0_0.Flush = function(slot0)
end

slot0_0.UpdateExpressionHUDPosition = function(slot0, slot1)
	if not slot1 then
		return
	end

	setActive(slot0.expressionRoot, slot1.visible)

	if slot1.visible then
		setLocalPosition(slot0.expressionRoot, LuaHelper.ScreenToLocal(slot0.expressionRoot.parent, slot1.screenPosition, pg.UIMgr.GetInstance().uiCameraComp))
	end
end

slot0_0.ShowHelpBox = function(slot0, slot1_1)
	local slot2
	slot2 = pg.NewStyleMsgboxMgr.GetInstance()

	slot2:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
		title = i18n("dorm3d_carwash_title"),
		contentText = i18n("dorm3d_carwash_tiiiiiip"),
		onConfirm = function ()
			existCall(slot1_1)
		end,
		onClose = function ()
			existCall(slot1_1)
		end
	})
end

slot0_0.EnableBlock = function(slot0, slot1)
	setActive(slot0.blockLayer, slot1)
end

slot0_0.ShowBlackScreen = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		color = "#000000",
		time = 0.3,
		delay = slot1_1 and 0 or 0.3
	}

	setImageColor(slot0_1.blackLayer, Color.NewHex(slot3.color))
	setActive(slot0_1.blackLayer, true)
	setCanvasGroupAlpha(slot0_1.blackLayer, slot1_1 and 0 or 1)
	slot0_1:managedTween(LeanTween.alphaCanvas, function ()
		if not slot1_1 then
			setActive(slot0_1.blackLayer, false)
		end

		existCall(slot2_1)
	end, GetComponent(slot0_1.blackLayer, typeof(CanvasGroup)), slot1_1 and 1 or 0, slot3.time):setDelay(slot3.delay)
end

return slot0_0
