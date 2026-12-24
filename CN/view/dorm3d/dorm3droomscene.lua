local slot0_0
slot0_0 = class("Dorm3dRoomScene", import("view.dorm3d.Dorm3dRoomTemplateScene"))
slot0_0.NOTIFY_UI_STATE = "Dorm3dRoomScene.NOTIFY_UI_STATE"
slot0_0.EXTRA_SET_UI = "Dorm3dRoomScene.EXTRA_SET_UI"
slot0_0.EXTRA_DO_TALK = "Dorm3dRoomScene.EXTRA_DO_TALK"

slot0_0.getUIName = function(slot0)
	return "Dorm3dMainUI"
end

slot0_0.SetApartment = function(slot0, slot1)
	slot0.apartment = slot1

	slot0:UpdateFavorDisplay()
end

slot0_0.InitSubViews = function(slot0_1)
	local slot2
	slot0_1.videoPlayer = VoiceChatLoader.New(slot0_1._tf)
	slot0_1.stockingView = Dorm3dStockingView.New(slot0_1._tf, slot0_1.event, setmetatable({}, {
		__index = slot0_1.contextData
	}))
	slot2 = slot0_1.rtRole
	slot2 = slot2:Find("Touch")
	slot0_1.rtRoleTouchSubView = Dorm3dRTRoleTouchSubView.New(slot2, slot0_1.event, setmetatable({
		onClick = function (slot0)
			slot0_1:emit(RoomTouchSystem.ENTER_TOUCH_MODE, slot0)
		end
	}, {
		__index = slot0_1.contextData
	}))
	slot0_1.aimIKView = Dorm3dAimIKView.New(slot0_1._tf, slot0_1.event, setmetatable({}, {
		__index = slot0_1.contextData
	}))
	slot0_1.ikView = Dorm3dIKView.New(slot0_1._tf, slot0_1.event, {
		GetApartment = function ()
			return slot0_1.apartment
		end,
		GetCurrentLadyEnv = function ()
			return slot0_1:GetCurrentLadyEnv()
		end,
		GetSceneItem = function (slot0)
			return slot0_1:GetSceneItem(slot0)
		end,
		GetScreenPosition = function (slot0, slot1)
			return slot0_1:GetScreenPosition(slot0, slot1)
		end,
		GetLocalPosition = function (slot0, slot1)
			return slot0_1:GetLocalPosition(slot0, slot1)
		end
	})
	slot0_1.touchView = Dorm3dTouchView.New(slot0_1._tf, slot0_1.event, {})
end

slot0_0.init = function(slot0_1)
	local slot2, slot3, slot4, slot6, slot7, slot1_1
	slot0_0.super.init(slot0_1)
	Shader.SetGlobalFloat("_ScreenClipOff", 1)

	slot0_1.pendingStateDic = {}
	slot0_1.uiContainer = slot0_1._tf:Find("UI")
	slot1_1 = slot0_1.uiContainer:Find("base")

	onButton(slot0_1, slot1_1:Find("btn_back"), function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end, SFX_DORM_BACK)
	onButton(slot0_1, slot1_1:Find("btn_back/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_dorm3d_info.tip
		})
	end, SFX_PANEL)

	slot0_1.rtFavorLevel = slot1_1:Find("top/favor_level")

	setActive(slot0_1.rtFavorLevel, slot0_1.room:isPersonalRoom())
	onButton(slot0_1, slot0_1.rtFavorLevel, function ()
		local slot0
		slot0 = {}

		slot0_1:emit(Dorm3dRoomMediator.OPEN_LEVEL_LAYER, {
			apartment = slot0_1.apartment,
			timeIndex = slot0_1.contextData.timeIndex,
			baseCamera = slot0_1.mainCameraTF,
			roomId = slot0_1.room:GetConfigID()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot1_1:Find("top/setting"), function ()
		slot0_1:emit(Dorm3dRoomMediator.OPEN_SETTING_LAYER)
	end)
	onButton(slot0_1, slot1_1:Find("left/btn_photograph"), function ()
		local slot0, slot1, slot2
		if #slot0_1.contextData.groupIds == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_photo_no_role"))

			return
		end

		slot0, slot1 = slot0_1:CheckSystemOpen("Photo")

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		if not slot0_1.apartment then
			slot2 = slot0_1.contextData.groupIds[1]

			for slot6 in pairs(slot0_1.ladyDict) do
				if slot0_1:GetLadyBaseZone(slot6) == slot0_1:GetCurrentZoneNodeName() then
					slot2 = slot6

					break
				end
			end

			slot0_1:SetApartment(getProxy(ApartmentProxy):getApartment(slot2))
		end

		slot2 = getProxy(Dorm3dChatProxy)

		slot2:TriggerEvent({
			{
				value = 1,
				event_type = slot0_1.contextData.timeIndex == 1 and 114 or 119,
				ship_id = slot0_1.apartment:GetConfigID()
			}
		})
		slot0_1:OutOfLazy(slot0_1.apartment:GetConfigID(), function ()
			slot0_1:emit(Dorm3dRoomMediator.OPEN_CAMERA_LAYER, slot0_1, slot0_1.apartment:GetConfigID())
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot1_1:Find("left/btn_collection"), function ()
		local slot0, slot1
		slot0, slot1 = slot0_1:CheckSystemOpen("Collection")

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		setActive(slot1_1:Find("left/btn_collection/tip"), false)
		PlayerPrefs.SetInt("apartment_collection_item", 0)
		PlayerPrefs.SetInt("apartment_collection_recall", 0)
		slot0_1:emit(Dorm3dRoomMediator.OPEN_COLLECTION_LAYER, slot0_1.room:GetConfigID())
	end, SFX_PANEL)
	onButton(slot0_1, slot1_1:Find("left/btn_furniture"), function ()
		local slot0, slot1
		slot0, slot1 = slot0_1:CheckSystemOpen("Furniture")

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		slot0_1:RemoveExtraSystem({
			SlideExtraSystem
		})
		slot0_1:emit(Dorm3dRoomMediator.OPEN_FURNITURE_SELECT, {
			apartment = slot0_1.apartment
		})

		slot0_1.isInFurnitureSelect = true
	end, SFX_PANEL)

	if not slot0_1.room:isPersonalRoom() then
		slot2 = slot0_1:CheckSystemOpen("Furniture")

		setActive(slot1_1:Find("left/line_furniture"), slot2)
		setActive(slot1_1:Find("left/btn_furniture"), slot2)
	end

	onButton(slot0_1, slot1_1:Find("left/btn_accompany"), function ()
		local slot0, slot1, slot2_2, slot3_2
		slot0, slot1 = slot0_1:CheckSystemOpen("Accompany")

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		slot2_2 = slot0_1.apartment:GetConfigID()
		slot3_2 = nil

		slot0_1:emit(Dorm3dRoomMediator.OPEN_ACCOMPANY_WINDOW, {
			groupId = slot2_2,
			confirmFunc = function (slot0)
				slot3_2 = slot0
			end
		}, function ()
			if slot3_2 then
				slot0_1:OutOfLazy(slot2_2, function ()
					slot0_1:EnterAccompanyMode(slot3_2)
				end)
			else
				slot0_1:CheckQueue()
			end
		end)
	end, SFX_PANEL)

	if not slot0_1.room:isPersonalRoom() then
		setActive(slot1_1:Find("left/line_accompany"), false)
		setActive(slot1_1:Find("left/btn_accompany"), false)
	end

	onButton(slot0_1, slot1_1:Find("left/btn_skin"), function ()
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.SKIN])
		slot0_1:emit(Dorm3dRoomMediator.OPEN_SKIN_SELECT_LAYER, slot0_1.apartment:GetConfigID(), slot0_1:GetCurrentLadyEnv(), nil, function ()
			slot0_1:ChangePlayerPosition()
			slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.POV])
		end, false)
	end)

	if not slot0_1.room:isPersonalRoom() then
		setActive(slot1_1:Find("left/line_skin"), false)
		setActive(slot1_1:Find("left/btn_skin"), false)
	end

	onButton(slot0_1, slot1_1:Find("left/btn_invite"), function ()
		slot0_1:emit(Dorm3dRoomMediator.OPEN_INVITE_WINDOW, slot0_1.room:GetConfigID(), underscore.to_array(slot0_1.contextData.groupIds))
	end, SFX_PANEL)

	if slot0_1.room:isPersonalRoom() then
		setActive(slot1_1:Find("left/line_invite"), false)
		setActive(slot1_1:Find("left/btn_invite"), false)
	end

	slot0_1.btnZone = slot1_1:Find("right/Zone")
	slot0_1.rtZoneList = slot1_1:Find("right/Zone/List")

	setActive(slot0_1.rtZoneList, false)
	onButton(slot0_1, slot0_1.btnZone, function ()
		setActive(slot0_1.rtZoneList, not isActive(slot0_1.rtZoneList))
	end, SFX_PANEL)
	UIItemList.StaticAlign(slot0_1.rtZoneList, slot0_1.rtZoneList:GetChild(0), #slot0_1.zoneDatas, function (slot0, slot1, slot2)
		local slot3, slot4_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1 = slot1 + 1
		slot3 = slot0_1.zoneDatas[slot1]
		slot4_2 = slot3:GetWatchCameraName()
		slot2.name = slot4_2

		setText(slot2:Find("Name"), slot3:GetName())
		setActive(slot2:Find("Line"), slot1 < #slot0_1.zoneDatas)
		onButton(slot0_1, slot2, function ()
			if slot0_1.uiState ~= "base" then
				return
			end

			setActive(slot0_1.rtZoneList, false)
			slot0_1:ShiftZoneSafe(slot4_2)
		end, SFX_PANEL)
	end)
	onButton(slot0_1, slot0_1.uiContainer:Find("accompany"):Find("btn_back"), function ()
		slot0_1:ExitAccompanyMode()
	end, SFX_DORM_BACK)

	slot0_1.unlockList = {}
	slot0_1.rtFavorUp = slot0_1._tf:Find("Toast/favor_up")

	slot0_1.rtFavorUp:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
		setActive(slot0_1.rtFavorUp, false)

		if #slot0_1.unlockList > 0 then
			setText(slot0_1.rtFavorUp:Find("Text"), table.remove(slot0_1.unlockList, 1))
			setActive(slot0_1.rtFavorUp, true)
		end
	end)
	setActive(slot0_1.rtFavorUp, false)

	slot0_1.rtFavorUpDaily = slot0_1._tf:Find("Toast/favor_up_daily")

	setActive(slot0_1.rtFavorUpDaily, false)

	slot0_1.rtStaminaPop = slot0_1._tf:Find("Toast/stamina")
	slot3 = slot0_1.rtStaminaPop:GetComponent("DftAniEvent")

	slot3:SetTriggerEvent(function (slot0)
		local slot1, slot2
		slot1, slot2 = getProxy(ApartmentProxy):getStamina()

		setText(slot0_1.rtStaminaPop:Find("Text"), string.format("%d/%d", slot1, slot2))
	end)
	slot3:SetEndEvent(function (slot0)
		setActive(slot0_1.rtStaminaPop, false)
	end)
	setActive(slot0_1.rtStaminaPop, false)

	slot0_1.rtLevelUpWindow = slot0_1._tf:Find("LevelUpWindow")

	setActive(slot0_1.rtLevelUpWindow, false)
	onButton(slot0_1, slot0_1.rtLevelUpWindow:Find("bg"), function ()
		if slot0_1.isLock then
			return
		end

		slot0_1.isLock = true

		quickPlayAnimation(slot0_1.rtLevelUpWindow, "anim_dorm3d_levelup_out")
		LeanTween.delayedCall(0.2, System.Action(function ()
			slot0_1.isLock = false

			setActive(slot0_1.rtLevelUpWindow, false)
			slot0_1:UnOverlayPanel(slot0_1.rtLevelUpWindow, slot0_1._tf)
			existCall(slot0_1.levelUpCallback)
		end))
	end, SFX_PANEL)

	slot4 = slot0_1.uiContainer:Find("watch")

	onButton(slot0_1, slot4:Find("btn_back"), function ()
		slot0_1:ExitWatchMode()
	end, SFX_DORM_BACK)
	onButton(slot0_1, slot4:Find("btn_back/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("roll_gametip")
		})
	end, SFX_PANEL)

	slot0_1.rtStaminaDisplay = slot4:Find("stamina")
	slot0_1.rtRole = slot0_1.uiContainer:Find("watch/Role")

	onButton(slot0_1, slot0_1.rtRole:Find("Talk"), function ()
		local slot1
		slot1 = slot0_1.apartment:getFurnitureTalking(slot0_1.room:GetConfigID(), slot0_1:GetLadyBaseZone(slot0_1.apartment:GetConfigID()))

		if #slot1 == 0 then
			pg.TipsMgr.GetInstance():ShowTips("without topic")

			return
		end

		slot0_1:DoTalk(slot1[math.random(#slot1)], function ()
			slot0_1:emit(Dorm3dRoomMediator.TRIGGER_FAVOR, slot0_1.apartment.configId, getDorm3dGameset("drom3d_favir_trigger_talk")[1])
		end)
	end, SFX_DORM_CLICK)
	setText(slot0_1.rtRole:Find("Talk/bg/Text"), i18n("dorm3d_talk"))
	onButton(slot0_1, slot0_1.rtRole:Find("Gift"), function ()
		slot0_1:emit(slot0_1.SHOW_BLOCK)
		slot0_1:ActiveStateCamera("gift", function ()
			slot0_1:emit(slot0_1.HIDE_BLOCK)
		end)
		slot0_1:emit(Dorm3dRoomMediator.OPEN_GIFT_LAYER, {
			groupId = slot0_1.apartment:GetConfigID(),
			baseCamera = slot0_1.mainCameraTF
		})
	end, SFX_DORM_CLICK)
	setText(slot0_1.rtRole:Find("Gift/bg/Text"), i18n("dorm3d_gift"))
	onButton(slot0_1, slot0_1.rtRole:Find("MiniGame"), function ()
		local slot2, slot0_2, slot1_2, slot3_2, slot4_2
		assert(not slot0_1.nowMiniGameId)

		slot0_1.nowMiniGameId = slot0_1.room:getMiniGames()[1]
		slot0_2 = pg.dorm3d_minigame[slot0_1.nowMiniGameId]
		slot1_2 = slot0_1:GetCurrentLadyEnv()
		slot2 = getProxy(Dorm3dChatProxy)

		slot2:TriggerEvent({
			{
				value = 1,
				event_type = slot0_1.contextData.timeIndex == 1 and 112 or 117,
				ship_id = slot0_1.apartment:GetConfigID()
			},
			{
				value = 1,
				event_type = 158,
				ship_id = slot0_1.apartment:GetConfigID()
			}
		})

		slot2 = {}

		table.insert(slot2, function (slot0)
			slot0_1:SetAllBlackbloardValue("inLockLayer", true)
			slot0_1:TempHideUI(true, slot0)
		end)

		if slot0_2.area ~= "" and slot0_1:GetLadyBaseZone(slot0_1.apartment:GetConfigID()) ~= slot0_2.area then
			table.insert(slot2, function (slot0)
				slot0_1:ShiftZone(slot0_2.area, slot0)
			end)
		end

		slot3_2, slot4_2 = nil

		if slot0_2.action ~= "" then
			slot3_2, slot4_2 = unpack(slot0_2.action)
		end

		table.insert(slot2, function (slot0)
			parallelAsync({
				function (slot0)
					if slot3_2 then
						slot0_1:PlaySingleAction(slot1_2, slot3_2, slot0)
					else
						slot0()
					end
				end,
				function (slot0)
					slot0_1:ActiveStateCamera("talk", slot0)
				end
			}, slot0)
		end)
		table.insert(slot2, function (slot0)
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataMiniGame(1))
			slot0_1:HandleGameNotification(Dorm3dMiniGameMediator.OPERATION, {
				operationCode = "BEFORE_OPEN_GAME",
				miniGameId = slot0_1.nowMiniGameId
			})
			slot0_1:EnableMiniGameCutIn()
			slot0_1:emit(Dorm3dRoomMediator.OPEN_MINIGAME_WINDOW, {
				isDorm3d = true,
				minigameId = slot0_1.nowMiniGameId
			}, slot0)
		end)
		table.insert(slot2, function (slot0)
			slot0_1:DisableMiniGameCutIn()

			if slot4_2 then
				slot0_1:PlaySingleAction(slot1_2, slot4_2, slot0)
			else
				slot0()
			end
		end)
		seriesAsync(slot2, function ()
			slot0_1:SetAllBlackbloardValue("inLockLayer", false)
			slot0_1:TempHideUI(false)

			slot0_1.nowMiniGameId = nil
		end)
	end, SFX_DORM_CLICK)
	setText(slot0_1.rtRole:Find("MiniGame/bg/Text"), i18n("dorm3d_minigame_button1"))

	if not slot0_1.room:isPersonalRoom() then
		slot7 = slot0_1.rtRole
		slot7 = slot7:Find("PublicGame")

		onButton(slot0_1, slot7, switch(slot0_1.room.id, {
			[4] = function ()
				return function ()
					slot0_1:emit(Dorm3dRoomMediator.ENTER_VOLLEYBALL, slot0_1.apartment:GetConfigID())
				end
			end,
			[16] = function ()
				return function ()
					slot0_1:emit(Dorm3dRoomMediator.ENTER_DANCE, slot0_1.apartment:GetConfigID())
				end
			end,
			[26] = function ()
				return function ()
					slot0_1:emit(Dorm3dRoomMediator.ENTER_CARWASH, slot0_1.apartment:GetConfigID())
				end
			end
		}), SFX_DORM_CLICK)

		slot6 = slot0_1.rtRole
		slot6 = slot6:Find("PublicGame/bg/Text")

		setText(slot6, switch(slot0_1.room.id, {
			[4] = function ()
				return i18n("dorm3d_volleyball_button")
			end,
			[16] = function ()
				return i18n("dorm3d_dance_button")
			end,
			[26] = function ()
				return i18n("dorm3d_carwash_button")
			end
		}))
	end

	onButton(slot0_1, slot0_1.rtRole:Find("Performance"), function ()
		slot0_1:DoTalk(20500, function ()
			pg.TipsMgr.GetInstance():ShowTips("Success!")
		end)
	end, SFX_DORM_CLICK)

	slot0_1.rtFloatPage = slot0_1._tf:Find("FloatPage")
	slot0_1.tplFloat = slot0_1.rtFloatPage:Find("tpl")

	setActive(slot0_1.tplFloat, false)
	eachChild(cloneTplTo(slot0_1.tplFloat, slot0_1.rtFloatPage, "lady"), function (slot0)
		setActive(slot0, slot0.name == "walk")
	end)

	slot0_1._joystick = slot0_1._tf:Find("Stick")

	setActive(slot0_1._joystick, false)
	slot0_1._joystick:GetComponent(typeof(SlideController)):SetStickFunc(function (slot0)
		slot0_1:emit(slot0_1.ON_STICK_MOVE, slot0)
	end)

	slot0_1.povLayer = slot0_1._tf:Find("POVControl")

	setActive(slot0_1.povLayer, false);
	(function ()
		local slot0
		slot0 = slot0_1.povLayer:Find("Move"):GetComponent(typeof(SlideController))

		slot0:AddBeginDragFunc(function (slot0, slot1)
			slot0_1:emit(slot0_1.ON_POV_STICK_MOVE_BEGIN, slot1)
		end)
		slot0:SetStickFunc(function (slot0)
			slot0_1:emit(slot0_1.ON_POV_STICK_MOVE, slot0)
		end)
		slot0:AddDragEndFunc(function (slot0, slot1)
			slot0_1:emit(slot0_1.ON_POV_STICK_MOVE_END, slot1)
		end)
		slot0_1.povLayer:Find("View"):GetComponent(typeof(SlideController)):SetStickFunc(function (slot0)
			slot0_1:emit(slot0_1.ON_POV_STICK_VIEW, slot0)
		end)
	end)()

	slot0_1.rtExtraScreen = slot0_1._tf:Find("ExtraScreen")
	slot0_1.rtTimelineScreen = slot0_1.rtExtraScreen:Find("TimelineScreen")

	onButton(slot0_1, slot0_1.rtTimelineScreen:Find("btn_skip"), function ()
		existCall(slot0_1.timelineFinishCall)
	end, SFX_CANCEL)
	slot0_1:InitSubViews()

	slot0_1.uiStack = {}
	slot0_1.uiStore = {}
end

slot0_0.BindEvent = function(slot0_1)
	slot0_0.super.BindEvent(slot0_1)
	slot0_1:bind(slot0_0.EXTRA_SET_UI, function (slot0, slot1, ...)
		slot0_1:SetUI(slot1, ...)
	end)
	slot0_1:bind(slot0_0.EXTRA_DO_TALK, function (slot0, slot1, slot2)
		slot0_1:DoTalk(slot1, slot2)
	end)
	slot0_1:bind(slot0_1.CLICK_CHARACTER, function (slot0, slot1_2)
		local slot2
		if slot0_1.uiState ~= "base" or not slot0_1.ladyDict[slot1_2].nowCanWatchState then
			return
		end

		slot2 = {}

		if slot0_1:GetBlackboardValue(slot0_1.ladyDict[slot1_2], "inPending") then
			table.insert(slot2, function (slot0)
				slot0_1:OutOfPending(slot1_2, slot0)
			end)
		else
			table.insert(slot2, function (slot0)
				slot0_1:OutOfLazy(slot1_2, slot0)
			end)
		end

		seriesAsync(slot2, function ()
			if not slot0_1.room:isPersonalRoom() then
				slot0_1:SetApartment(getProxy(ApartmentProxy):getApartment(slot1_2))
			end

			slot0_1:EnterWatchMode()
		end)
		pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_touch_v1")
	end)
	slot0_1:bind(slot0_1.DISTANCE_TRIGGER, function (slot0, slot1, slot2)
		if slot0_1.uiState == "base" then
			slot0_1:CheckDistanceTalk(slot1, slot2)
		end
	end)
	slot0_1:bind(slot0_1.WALK_DISTANCE_TRIGGER, function (slot0, slot1, slot2)
		if slot0_1.apartment and slot0_1.apartment:GetConfigID() == slot1 then
			existCall(slot0_1.walkNearCallback, slot2)
		end
	end)
	slot0_1:bind(slot0_1.CHANGE_WATCH, function (slot0, slot1)
		slot0_1:ChangeCanWatchState(slot0_1.ladyDict[slot1])
	end)
	slot0_1:bind(slot0_1.ON_ENTER_SECTOR, function (slot0, slot1)
		slot0_1:ChangeCanWatchState(slot0_1.ladyDict[slot1])
	end)
	slot0_1:bind(slot0_1.ON_CHANGE_DISTANCE, function (slot0, slot1, slot2)
		slot0_1:ChangeCanWatchState(slot0_1.ladyDict[slot1])
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.resumeCallback = slot0_1.contextData.resumeCallback
	slot0_1.contextData.resumeCallback = nil

	slot0_0.super.didEnter(slot0_1)
	slot0_1:UpdateZoneList()
	slot0_1:SetUI(function ()
		slot0_1:didEnterCheck()
	end, "base")
end

slot0_0.FinishEnterResume = function(slot0)
	local slot1
	if not slot0.resumeCallback then
		return
	end

	slot1 = slot0.resumeCallback
	slot0.resumeCallback = nil

	return slot1()
end

slot0_0.EnableJoystick = function(slot0, slot1)
	setActive(slot0._joystick, slot1)
end

slot0_0.EnablePOVLayer = function(slot0, slot1)
	setActive(slot0.povLayer, slot1)

	if not slot1 then
		slot0:emit(slot0.ON_POV_STICK_MOVE_END)
	end
end

slot0_0.SetUIStore = function(slot0, slot1, ...)
	table.insertto(slot0.uiStore, {
		...
	})
	existCall(slot1)
end

slot0_0.SetUI = function(slot0_1, slot1_1, ...)
	warning("SetUI", ...)

	while rawget(slot0_1, "class") ~= slot0_0 do
		slot0_1 = getmetatable(slot0_1).__index
	end

	table.insertto(slot0_1.uiStore, {
		...
	})

	for slot5, slot6 in ipairs(slot0_1.uiStore) do
		if slot6 == "back" then
			assert(#slot0_1.uiStack > 0)

			slot0_1.uiState = table.remove(slot0_1.uiStack)
		elseif slot6 ~= slot0_1.uiState or slot6 ~= "ik" then
			table.insert(slot0_1.uiStack, slot0_1.uiState)

			slot0_1.uiState = slot6
		end
	end

	pg.m02:sendNotification(slot0_0.NOTIFY_UI_STATE, slot0_1.uiState)

	slot0_1.uiStore = {}

	eachChild(slot0_1.uiContainer, function (slot0)
		setActive(slot0, slot0.name == slot0_1.uiState)
	end)
	slot0_1:EnablePOVLayer(slot0_1.uiState == "base" or slot0_1.uiState == "walk")
	slot0_1:SetFloatEnable(slot0_1.uiState == "walk")
	setActive(slot0_1.rtFloatPage, slot0_1.uiState == "walk")

	if slot0_1.uiState ~= "stocking" then
		slot0_1.stockingView:Hide()
	end

	warning("SetUI to ", slot0_1.uiState)
	switch(slot0_1.uiState, {
		base = function ()
			if not slot0_1.room:isPersonalRoom() then
				slot0_1:SetApartment(nil)
			end

			slot0_1:UpdateBtnState()
		end,
		watch = function ()
			local slot1, slot2
			eachChild(slot0_1.rtRole, function (slot0)
				setActive(slot0, false)
			end)

			slot1 = 0.05

			for slot5, slot6_2 in ipairs(underscore.filter({
				"Talk",
				"Touch",
				"Gift",
				"MiniGame",
				"PublicGame",
				"Performance"
			}, function (slot0)
				return slot0_1:CheckSystemOpen(slot0)
			end)) do
				LeanTween.delayedCall(slot1, System.Action(function ()
					local slot0
					setActive(slot0_1.rtRole:Find(slot6_2), true)

					if slot6_2 == "Touch" then
						slot0 = slot0_1.apartment:GetConfigID()

						slot0_1.rtRoleTouchSubView:Flush(slot0_1.room, slot0, slot0_1:GetLadyBaseZone(slot0))
					end
				end))

				slot1 = slot1 + 0.066
			end

			slot2 = slot0_1.apartment:GetConfigID()

			setActive(slot0_1.rtRole:Find("Gift/bg/Tip"), Dorm3dGift.NeedViewTip(slot2) or getProxy(ApartmentProxy):HasShipGroupGiftExpireSoon(slot2))
		end,
		ik = function ()
			slot0_1:emit(Dorm3dIKView.RESET_ENTRY_MENU, slot0_1.room:isPersonalRoom() and not slot0_1.performanceInfo)
		end,
		walk = function ()
			setText(slot0_1.uiContainer:Find("walk/dialogue/content"), i18n("dorm3d_removable", slot0_1.apartment:getConfig("name")))
		end,
		stocking = function ()
			slot0_1.stockingView:Show()
		end
	})
	slot0_1:ActiveStateCamera(slot0_1.uiState, function ()
		if slot1_1 then
			slot1_1()
		elseif slot0_1.uiState == "base" then
			slot0_1:CheckQueue()
		end
	end)
end

slot0_0.EnterWatchMode = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.apartment
	slot1_1 = slot1_1:GetConfigID()

	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_1.SHOW_BLOCK)
			slot0_1:SetBlackboardValue(slot0_1.ladyDict[slot1_1], "inWatchMode", true)
			slot0_1:SetUI(slot0, "watch")
		end,
		function (slot0)
			slot0_1:emit(slot0_1.HIDE_BLOCK)
		end
	})
end

slot0_0.ExitWatchMode = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.apartment
	slot1_1 = slot1_1:GetConfigID()

	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_1.SHOW_BLOCK)
			slot0_1:SetUI(slot0, "back")
		end,
		function (slot0)
			slot0_1:SetBlackboardValue(slot0_1.ladyDict[slot1_1], "inWatchMode", false)
			slot0_1:emit(slot0_1.HIDE_BLOCK)
			slot0_1:CheckQueue()
		end
	})
end

slot0_0.SetInPending = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot6, slot12, slot13, slot4_1
	slot3 = slot0_1:GetBlackboardValue(slot1_1, "groupId")
	slot4_1 = pg.dorm3d_welcome[slot2]

	slot0_1:SetBlackboardValue(slot1_1, "inPending", true)
	slot0_1:ChangeCanWatchState(slot1_1)
	slot0_1:EnableHeadIK(slot1_1, false)

	slot0_1.contextData.ladyZone[slot3] = slot4_1.area

	slot0_1:SetLadyActiveZone(slot3, slot4_1.welcome_staypoint)
	slot0_1:ChangeCharacterPosition(slot1_1)

	slot5 = slot0_1.pendingStateDic[slot3]

	if not slot5 then
		slot5 = {
			hideItems = {}
		}
		slot0_1.pendingStateDic[slot3] = slot5
	end

	slot6 = slot5.hideItems

	if slot4_1.item_shield ~= "" then
		for slot10, slot11 in ipairs(slot4_1.item_shield) do
			slot12 = slot0_1.modelRoot:Find(slot11)

			if not slot12 then
				warning(string.format("welcome:%d without hide item:%s", slot2, slot11))
			else
				if slot6[slot11] == nil then
					slot13 = isActive(slot12)

					for slot17, slot18 in pairs(slot0_1.pendingStateDic) do
						if slot17 ~= slot3 and slot18.hideItems[slot11] ~= nil then
							slot13 = slot18.hideItems[slot11]

							break
						end
					end

					slot6[slot11] = slot13
				end

				setActive(slot12, false)
			end
		end
	end

	onNextTick(function ()
		if slot1_1.tfPendintItem then
			setActive(slot1_1.tfPendintItem, true)
		end

		slot0_1:SwitchAnim(slot1_1, slot4_1.welcome_idle)
	end)

	slot5.talkId = slot4_1.welcome_talk
end

slot0_0.SetOutPending = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0:GetBlackboardValue(slot1, "groupId")

	slot0:SetBlackboardValue(slot1, "inPending", false)
	slot0:ChangeCanWatchState(slot1)

	slot4 = slot0

	slot0.EnableHeadIK(slot4, slot1, true)

	if slot1.tfPendintItem then
		slot4 = slot1.tfPendintItem

		setActive(slot4, false)
	end

	slot3 = slot0.pendingStateDic[slot2]
	slot4 = slot3 and slot3.hideItems

	if slot4 then
		for slot8, slot9 in pairs(slot4) do
			slot10 = false

			for slot14, slot15 in pairs(slot0.pendingStateDic) do
				if slot14 ~= slot2 and slot15.hideItems[slot8] ~= nil then
					slot10 = true

					break
				end
			end

			if not slot10 then
				setActive(slot0.modelRoot:Find(slot8), slot9)
			end
		end
	end

	slot0.pendingStateDic[slot2] = nil
end

slot0_0.IsModeInHidePending = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.pendingStateDic) do
		if slot6.hideItems[slot1] ~= nil then
			return true
		end
	end

	return false
end

slot0_0.EnterAccompanyMode = function(slot0_1, slot1)
	local slot4, slot8, slot11, slot12, slot2_1, slot3_1, slot5_1, slot6_1, slot7_1
	slot2_1 = pg.dorm3d_accompany[slot1]
	slot3_1, slot4 = nil

	if slot2_1.sceneInfo ~= "" then
		slot3_1, slot4 = unpack(string.split(slot2_1.sceneInfo, "|"))
	end

	slot5_1 = {
		type = "timeline",
		name = slot2_1.timeline,
		scene = slot3_1,
		sceneRoot = slot4,
		accompanys = {}
	}

	for slot9, slot10 in ipairs(slot2_1.jump_trigger) do
		slot11, slot12 = unpack(slot10)
		slot5_1.accompanys[slot11] = slot12
	end

	slot6_1, slot7_1 = unpack(slot2_1.favor)
	slot8 = getProxy(Dorm3dChatProxy)

	slot8:TriggerEvent({
		{
			value = 1,
			event_type = 161,
			ship_id = slot0_1.apartment:GetConfigID()
		}
	})
	getProxy(ApartmentProxy):RecordAccompanyTime()

	slot8 = pg.m02

	slot8:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataAccompany(1, slot2_1.ship_id, slot2_1.performance_time, 0, slot3_1 or slot0_1.dormSceneMgr.artSceneInfo))

	slot8 = {}

	table.insert(slot8, function (slot0)
		slot0_1:SetUI(slot0, "blank", "accompany")
	end)
	table.insert(slot8, function (slot0_2)
		slot0_1.accompanyFavorCount = 0
		slot0_1.accompanyFavorTimer = Timer.New(function ()
			slot0_1.accompanyFavorCount = slot0_1.accompanyFavorCount + 1
		end, slot6_1, -1)

		slot0_1.accompanyFavorTimer:Start()

		slot0_1.accompanyPerformanceTimer = Timer.New(function ()
			slot0_1.canTriggerAccompanyPerformance = true
		end, slot2_1.performance_time, -1)

		slot0_1.accompanyPerformanceTimer:Start()
		slot0_1:PlayTimeline(slot5_1, function (slot0, slot1)
			slot1()
			slot0_2()
		end)
	end)
	seriesAsync(slot8, function ()
		local slot0, slot1, slot2, slot11
		assert(slot0_1.accompanyFavorTimer)
		slot0_1.accompanyFavorTimer:Stop()

		slot0_1.accompanyFavorTimer = nil

		assert(slot0_1.accompanyPerformanceTimer)
		slot0_1.accompanyPerformanceTimer:Stop()

		slot0_1.accompanyPerformanceTimer = nil
		slot0_1.canTriggerAccompanyPerformance = nil
		slot0 = math.min(slot0_1.accompanyFavorCount, getProxy(ApartmentProxy):getStamina())

		if slot0 > 0 then
			slot1 = slot7_1[slot0]

			warning(slot1)
			slot0_1:emit(Dorm3dRoomMediator.TRIGGER_FAVOR, slot0_1.apartment.configId, slot1)
		end

		slot1 = 0
		slot2 = getProxy(ApartmentProxy):GetAccompanyTime()

		if slot2 then
			slot1 = pg.TimeMgr.GetInstance():GetServerTime() - slot2
		end

		slot11 = slot3_1

		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataAccompany(2, slot2_1.ship_id, slot2_1.performance_time, slot1, slot11 or slot0_1.dormSceneMgr.artSceneInfo))
		slot0_1:SetUI(nil, "back", "back")
	end)
end

slot0_0.ExitAccompanyMode = function(slot0)
	existCall(slot0.timelineFinishCall)
end

slot0_0.EnterTouchPerformance = function(slot0)
	local slot1
	slot1 = slot0.room:getApartmentZoneConfig(slot0:GetLadyBaseZone(slot0.apartment:GetConfigID()), "touch_performance", slot0.apartment:GetConfigID())

	if not slot1 or slot1 == 0 then
		slot0:emit(RoomTouchSystem.ENTER_TOUCH_MODE)
	else
		slot0:DoTalk(slot1)
	end
end

slot0_0.ChangeWalkScene = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = slot0_1:GetCurrentLadyEnv()

	seriesAsync({
		function (slot0)
			slot0_1:ChangeArtScene(slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:ChangeSubScene(slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:emit(slot0_1.SHOW_BLOCK)

			if slot1_1 == "back" then
				slot0_1:SetUI(slot0, "back")
			elseif slot1_1 == "change" and slot0_1.uiState ~= "walk" then
				slot0_1:SetUI(slot0, "walk")
			else
				slot0()
			end
		end
	}, function ()
		slot0_1:emit(slot0_1.HIDE_BLOCK)
		slot0_1:SetBlackboardValue(slot4_1, "inWalk", slot1_1 == "change")
		existCall(slot3_1)
	end)
end

slot0_0.EnterWalkMode = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.apartment
	slot1_1 = slot1_1:GetConfigID()
	slot2_1 = slot0_1.ladyDict[slot1_1]

	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_1.SHOW_BLOCK)
			slot0_1:HideCharacter(slot1_1)
			slot0_1:SetBlackboardValue(slot2_1, "inWalk", true)
			slot0_1:SetUI(slot0, "walk")
		end,
		function (slot0)
			slot0_1:emit(slot0_1.HIDE_BLOCK)
			slot0_1:ChangeArtScene(slot0_1.walkInfo.scene .. "|" .. slot0_1.walkInfo.sceneRoot, slot0)
		end,
		function (slot0)
			slot0_1:LoadSubScene(slot0_1.walkInfo, slot0)
		end
	}, function ()
	end)
end

slot0_0.ExitWalkMode = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.apartment
	slot1_1 = slot1_1:GetConfigID()
	slot2_1 = slot0_1.ladyDict[slot1_1]

	seriesAsync({
		function (slot0)
			slot0_1:RevertArtScene(slot0_1.walkLastSceneInfo, slot0)
		end,
		function (slot0)
			slot0_1:UnloadSubScene(slot0_1.walkInfo, slot0)
		end,
		function (slot0)
			slot0_1:emit(slot0_1.SHOW_BLOCK)
			slot0_1:SetUI(slot0, "back")
		end
	}, function ()
		slot0_1:emit(slot0_1.HIDE_BLOCK)
		slot0_1:RevertCharacter(slot1_1)
		slot0_1:SetBlackboardValue(slot2_1, "inWalk", false)

		slot0_1.walkExitCall = nil
		slot0_1.walkLastSceneInfo = nil
		slot0_1.walkInfo = nil

		existCall(slot0_1.walkExitCall)
	end)
end

slot0_0.EnableMiniGameCutIn = function(slot0)
	if not slot0.tfCutIn then
		return
	end

	slot1 = slot0.rtExtraScreen:Find("MiniGameCutIn")

	setActive(slot1, true)

	slot2 = GetOrAddComponent(slot1:Find("bg/mask/cut_in"), "CameraRTUI")

	setActive(slot2, true)
	pg.CameraRTMgr.GetInstance():Bind(slot2, slot0.tfCutIn:Find("TestCamera"):GetComponent(typeof(Camera)))
	quickPlayAnimator(slot0.modelCutIn.lady, "Idle")
	quickPlayAnimator(slot0.modelCutIn.player, "Idle")
	setActive(slot0.tfCutIn, true)
end

slot0_0.DisableMiniGameCutIn = function(slot0)
	if not slot0.tfCutIn then
		return
	end

	slot1 = slot0.rtExtraScreen:Find("MiniGameCutIn")

	pg.CameraRTMgr.GetInstance():Clean(GetOrAddComponent(slot1:Find("bg/mask/cut_in"), "CameraRTUI"))
	setActive(slot1, false)
	setActive(slot0.tfCutIn, false)
end

slot0_0.DoTalk = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1, slot5_1, slot6_1, slot7_1
	while rawget(slot0_1, "class") ~= slot0_0 do
		slot0_1 = getmetatable(slot0_1).__index
	end

	if slot0_1.apartment and slot0_1:GetBlackboardValue(slot0_1:GetCurrentLadyEnv(), "inTalking") then
		errorMsg("Talking block:" .. slot1_1)

		return
	end

	if not slot0_1.room:isPersonalRoom() then
		slot3_1 = pg.dorm3d_dialogue_group[slot1_1].char_id

		if slot0_1.apartment then
			assert(slot0_1.apartment:GetConfigID() == slot3_1)
		else
			slot0_1:SetApartment(getProxy(ApartmentProxy):getApartment(slot3_1))
		end
	end

	slot3_1 = slot0_1:GetCurrentLadyEnv()

	if slot1_1 == 10010 and not slot0_1.apartment.talkDic[slot1_1] then
		slot0_1.firstTimelineTouch = true
		slot0_1.firstMoveGuide = true
	end

	slot4 = getProxy(Dorm3dChatProxy)

	slot4:TriggerEvent({
		{
			value = 1,
			event_type = slot0_1.contextData.timeIndex == 1 and 110 or 115,
			ship_id = slot0_1.apartment:GetConfigID()
		},
		{
			value = 1,
			event_type = 155,
			ship_id = slot0_1.apartment:GetConfigID()
		}
	})

	slot4 = {}

	if slot0_1:GetBlackboardValue(slot3_1, "inPending") then
		table.insert(slot4, function (slot0)
			slot0_1:OutOfLazy(slot0_1.apartment:GetConfigID(), slot0)
		end)
	end

	slot5_1 = pg.dorm3d_dialogue_group[slot1_1]
	slot6_1 = slot5_1.performance_type == 1
	slot7_1 = nil

	table.insert(slot4, function (slot0_2)
		local slot1
		slot0_1:emit(slot0_1.SHOW_BLOCK)

		slot1 = slot0_1

		slot1:SetBlackboardValue(slot3_1, slot6_1 and "inPerformance" or "inTalking", true)
		slot0_1:emit(Dorm3dRoomMediator.DO_TALK, slot1_1, function (slot0)
			slot7_1 = slot0

			slot0_2()
		end)
	end)
	table.insert(slot4, function (slot0)
		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataDialog(slot0_1.apartment.configId, slot0_1.apartment.level, slot1_1, slot5_1.type, slot0_1.room:getZoneConfig(slot0_1:GetLadyBaseZone(slot0_1.apartment:GetConfigID()), "id"), slot5_1.action_type, table.CastToString(slot5_1.trigger_config), slot0_1.room:GetConfigID()))

		if pg.NewGuideMgr.GetInstance():IsBusy() then
			pg.NewGuideMgr.GetInstance():Pause()
		end

		slot0_1:SetUI(slot0, "blank")
	end)

	if slot5_1.trigger_area and slot5_1.trigger_area ~= "" then
		table.insert(slot4, function (slot0)
			slot0_1:ShiftZone(slot5_1.trigger_area, slot0)
		end)
	end

	if slot5_1.performance_type == 0 then
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:emit(slot0_1.HIDE_BLOCK)

			slot1 = function()
				slot0_1:emit(DormIkShortTimelineSystem.STOP)
				onDelayTick(slot0_2, 0.001)
			end

			if slot0_1.contextData.isVideoTalk then
				slot0_1.videoPlayer:ExecuteAction("Play", slot5_1.story, slot1)
			else
				pg.NewStoryMgr.GetInstance():ForceManualPlay(slot5_1.story, slot1, true)
			end
		end)
	elseif slot5_1.performance_type == 1 then
		table.insert(slot4, function (slot0)
			slot0_1:emit(slot0_1.HIDE_BLOCK)
			slot0_1:PerformanceQueue(slot5_1.story, slot0)
		end)
	else
		assert(false)
	end

	table.insert(slot4, function (slot0)
		slot0_1:emit(slot0_1.SHOW_BLOCK)
		slot0()
	end)
	table.insert(slot4, function (slot0)
		local slot1
		slot1 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot5_1.story)

		if slot1 then
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataStory(slot1, "1"))
		end

		if slot7_1 and #slot7_1 > 0 then
			slot0_1:emit(Dorm3dRoomMediator.OPEN_DROP_LAYER, slot7_1, slot0)
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		if pg.NewGuideMgr.GetInstance():IsPause() then
			pg.NewGuideMgr.GetInstance():Resume()
		end

		slot0_1:emit(slot0_1.HIDE_BLOCK)

		if slot0_1.contextData.isVideoTalk then
			existCall(slot0)
		else
			slot0_1:SetBlackboardValue(slot3_1, slot6_1 and "inPerformance" or "inTalking", false)
			slot0_1:SetUI(slot0, "back")
		end
	end)
	seriesAsync(slot4, function ()
		if slot2_1 then
			return slot2_1()
		else
			slot0_1:CheckQueue()
		end
	end)
end

slot0_0.DoTalkTouchOption = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot6, slot4_1, slot5_1
	slot4_1 = slot0_1.rtExtraScreen
	slot4_1 = slot4_1:Find("TalkTouchOption")
	slot5_1 = nil
	slot6 = slot4_1:Find("content")

	UIItemList.StaticAlign(slot6, slot6:Find("clickTpl"), #slot1_1.options, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1.options[slot1]

			setAnchoredPosition(slot2, NewPos(unpack(slot3_2.pos)))
			onButton(slot0_1, slot2, function ()
				slot5_1(slot3_2.flag)
			end, SFX_CONFIRM)
			setActive(slot2, not table.contains(slot2_1, slot3_2.flag))
		end
	end)
	setActive(slot4_1, true)

	slot5_1 = function(slot0)
		setActive(slot4_1, false)
		slot3_1(slot0)
	end
end

slot0_0.DoTimelineOption = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot0_1.rtTimelineScreen
	slot3_1 = slot3_1:Find("TimelineOption")
	slot4_1 = nil
	slot5 = slot3_1:Find("content")

	UIItemList.StaticAlign(slot5, slot5:Find("clickTpl"), #slot1_1, function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), HXSet.hxLan(slot1_1[slot1_2].content))
			onButton(slot0_1, slot2, function ()
				slot4_1(slot1_2)
			end, SFX_CONFIRM)
		end
	end)
	setActive(slot3_1, true)

	slot4_1 = function(slot0)
		setActive(slot3_1, false)
		slot2_1(slot0)
	end
end

slot0_0.DoTimelineTouch = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot0_1.rtTimelineScreen
	slot3_1 = slot3_1:Find("TimelineTouch")
	slot4_1 = nil
	slot5 = slot3_1:Find("content")

	UIItemList.StaticAlign(slot5, slot5:Find("clickTpl"), #slot1_1, function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			setAnchoredPosition(slot2, NewPos(unpack(slot1_1[slot1_2].pos)))
			onButton(slot0_1, slot2, function ()
				slot4_1(slot1_2)
			end, SFX_CONFIRM)

			if slot0_1.firstTimelineTouch then
				slot0_1.firstTimelineTouch = nil

				setActive(slot2:Find("finger"), true)
			end
		end
	end)
	setActive(slot3_1, true)

	slot4_1 = function(slot0)
		setActive(slot3_1, false)
		slot2_1(slot0)
	end
end

slot0_0.DoShortWait = function(slot0, slot1)
	local slot4, slot5
	slot2 = slot0.ladyDict[slot1]
	slot3 = getProxy(ApartmentProxy):getApartment(slot1)
	slot4 = slot0.room:getApartmentZoneConfig(slot0:GetLadyBaseZone(slot1), "special_action", slot1)
	slot5 = slot4 and slot4[math.random(#slot4)]
	slot5 = slot5 or nil

	if not slot5 then
		return
	end

	slot0:PlaySingleAction(slot2, slot5)
end

slot0_0.OutOfLazy = function(slot0_1, slot1_1, slot2)
	local slot4
	slot4 = {}

	if slot0_1:GetBlackboardValue(slot0_1.ladyDict[slot1_1], "inPending") then
		table.insert(slot4, function (slot0)
			slot0_1.shiftLady = slot1_1

			slot0_1:ShiftZone(slot0_1:GetLadyBaseZone(slot1_1), slot0)
		end)
	end

	seriesAsync(slot4, slot2)
end

slot0_0.OutOfPending = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = slot0_1.pendingStateDic[slot1_1]

	assert(slot3 and slot3.talkId)

	slot4_1 = slot3.talkId

	seriesAsync({
		function (slot0)
			slot0_1:SetUI(slot0, "blank")
		end,
		function (slot0)
			local slot1
			slot0_1.shiftLady = slot1_1
			slot1 = slot0_1.ladyDict[slot1_1]

			slot0_1:ShiftZone(slot0_1:GetLadyBaseZone(slot1_1), slot0)
		end,
		function (slot0)
			slot0_1:DoTalk(slot4_1, slot0)
		end
	}, function ()
		slot0_1:SetUIStore(slot2_1, "back")
	end)
end

slot0_0.ChangeCanWatchState = function(slot0, slot1)
	local slot2
	slot2 = nil
	slot2 = (not slot0:GetBlackboardValue(slot1, "inPending") or tobool(slot0:GetBlackboardValue(slot1, "inDistance"))) and tobool(slot0.activeLady[slot0:GetBlackboardValue(slot1, "groupId")] and pg.NodeCanvasMgr.GetInstance():GetBlackboradValue("canWatch", slot1.ladyBlackboard))

	if slot1.blockCanWatch then
		slot2 = false
	end

	if (not slot1.nowCanWatchState or slot1.nowCanWatchState ~= slot2) and slot1.ladyWatchFloat then
		slot1.nowCanWatchState = slot2

		slot0:ShowOrHideCanWatchMark(slot1, slot1.nowCanWatchState)
	end
end

slot0_0.HandleGameNotification = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1:GetCurrentLadyEnv()

	switch(slot1, {
		[Dorm3dMiniGameMediator.OPERATION] = function ()
			local slot0, slot1, slot2, slot4
			slot0 = slot2_1.miniGameId

			switch(slot2_1.miniGameId, {
				[67] = function ()
					local slot1, slot2
					if slot2_1.operationCode == "GAME_HIT_AREA" then
						slot1, slot2 = unpack(({
							{
								"Face_XYX_1",
								"zhongji"
							},
							{
								"Face_XYX_2",
								"qingji"
							},
							{
								"Face_XYX_3",
								"miss"
							}
						})[slot2_1.index])

						slot0_1:PlayFaceAnim(slot3_1, slot1)

						if slot0_1.tfCutIn then
							quickPlayAnimator(slot0_1.modelCutIn.lady, slot2)
							quickPlayAnimator(slot0_1.modelCutIn.player, slot2)
						end
					elseif slot2_1.operationCode == "GAME_RESULT" then
						if slot2_1.win then
							slot0_1:PlayFaceAnim(slot3_1, "Face_XYX_victory")
							slot0_1:PlaySingleAction(slot3_1, "minigame_win")
						else
							slot0_1:PlayFaceAnim(slot3_1, "Face_XYX_lose")
							slot0_1:PlaySingleAction(slot3_1, "minigame_lose")
						end

						setActive(slot0_1.rtExtraScreen:Find("MiniGameCutIn"), false)
					end
				end,
				[70] = function ()
					local slot0
					if slot2_1.operationCode == "GAME_READY" then
						slot0_1.cameras[slot0_0.CAMERA.TALK].Follow = nil
						slot0_1.cameras[slot0_0.CAMERA.TALK].LookAt = nil

						slot0_1:PlaySingleAction(slot3_1, "shuohua_sikao")
					elseif slot2_1.operationCode == "ROUND_RESULT" then
						slot0 = nil

						seriesAsync(underscore.map((not slot2_1.success or {
							"shuohua_wenhou",
							"shuohua_sikao"
						}) and {
							"shuohua_yaotou",
							"shuohua_sikao"
						}, function (slot0_4)
							return function (slot0)
								slot0_1:PlaySingleAction(slot3_1, slot0_4, slot0)
							end
						end), function ()
						end)
					elseif slot2_1.operationCode == "GAME_RESULT" then
						slot0 = slot0_1.cameras[slot0_0.CAMERA.TALK].transform
						slot0.position = slot0.position + slot0.right * 0.11

						seriesAsync(underscore.map({
							"shuohua_gandong"
						}, function (slot0_4)
							return function (slot0)
								slot0_1:PlaySingleAction(slot3_1, slot0_4, slot0)
							end
						end), function ()
						end)
					end
				end,
				[75] = function ()
					if slot2_1.operationCode == "BEFORE_OPEN_GAME" then
						slot0_1.cameras[slot0_0.CAMERA.TALK].Follow = nil
						slot0_1.cameras[slot0_0.CAMERA.TALK].LookAt = nil
					elseif slot2_1.operationCode == "GAME_RPS_RESULT" then
						if slot2_1.index == 1 then
							slot0_1:PlaySingleAction(slot3_1, "ab_shuohua_lianxuyaotou_01")
							slot0_1:PlayFaceAnim(slot3_1, "Face_weixiao")
						elseif slot2_1.index == 2 then
							slot0_1:PlaySingleAction(slot3_1, "ab_shuohua_lianxudiantou_01")
							slot0_1:PlayFaceAnim(slot3_1, "Face_kaixin")
						end
					elseif slot2_1.operationCode == "GAME_RESULT" then
						if not slot2_1.win then
							slot0_1:PlaySingleAction(slot3_1, "ab_shuohua_taibangle_01")
						end

						slot0_1:PlayFaceAnim(slot3_1, "Face_kaixin")
					end
				end
			}, function ()
				warning("without miniGameId:" .. slot2_1.miniGameId)
			end)

			if slot2_1.operationCode == "BEFORE_OPEN_GAME" then
				slot1 = getProxy(PlayerProxy):getPlayerId()
				slot2 = 0
				slot0_1.highScore = (slot0 ~= 67 and slot0 ~= 70 or PlayerPrefs.GetInt("mg_new_score_" .. tostring(slot1) .. "_" .. slot2_1.miniGameId, 0)) and PlayerPrefs.GetInt("mg_score_" .. tostring(slot1) .. "_" .. slot2_1.miniGameId, 0)
			elseif slot2_1.operationCode == "GAME_RESULT" then
				slot1 = slot2_1.score
				slot2 = getProxy(PlayerProxy):getPlayerId()

				if slot0_1.highScore < slot1 then
					if slot0 == 67 or slot0 == 70 then
						PlayerPrefs.SetInt("mg_new_score_" .. tostring(slot2) .. "_" .. slot2_1.miniGameId, slot1)
					end

					slot4 = getProxy(Dorm3dChatProxy)

					slot4:TriggerEvent({
						{
							event_type = 159,
							value = slot1,
							ship_id = slot0_1.apartment:GetConfigID()
						}
					})
				end

				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataMiniGame(2, slot2_1.score))
			elseif slot2_1.operationCode == "GAME_CLOSE" and slot2_1.doTrack == false then
				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataMiniGame(3))
			end
		end
	})
end

slot0_0.PerformanceQueue = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5
	slot3, slot4 = pcall(function ()
		return require("GameCfg.dorm." .. slot1_1)
	end)

	if not slot3 then
		errorMsg("不存在表演ID对应的Lua:" .. slot1_1)
		existCall(slot2)

		return
	end

	warning(slot1_1)

	slot0_1.performanceInfo = {
		name = slot1_1
	}
	slot5 = {}

	table.insert(slot5, function (slot0)
		slot0_1:SetUI(slot0, "blank")
	end)
	table.insertto(slot5, underscore.map(slot4, function (slot0_2)
		return switch(slot0_2.type, {
			function ()
				return function (slot0)
					slot0_1:DoTalk(unpack(slot0_2.params), slot0, true)
				end
			end,
			function ()
				return function (slot0)
					slot0_1:emit(RoomTouchSystem.SET_TOUCH_EXIT_CALL, slot0)
					slot0_1:emit(RoomTouchSystem.ENTER_TOUCH_MODE)
				end
			end,
			function ()
				return function (slot0)
					slot0_1:PlaySingleAction(slot0_1:GetCurrentLadyEnv(), slot0_2.name, slot0)
				end
			end,
			function ()
				return function (slot0)
					slot0_1:emit(slot0_1.PLAY_EXPRESSION, slot0_2)
					slot0()
				end
			end,
			function ()
				return function (slot0)
					slot0_1:ShiftZone(slot0_2.name, slot0)
				end
			end,
			function ()
				return function (slot0)
					local slot1
					slot0_1.contextData.timeIndex = slot0_2.params[1]
					slot1 = slot0_2.params[2] or false

					if Dorm3dSceneMgr.IsSameSceneInfo(slot0_1.dormSceneMgr.artSceneInfo, slot0_1.dormSceneMgr.sceneInfo) then
						slot0_1:SwitchDayNight(slot0_1.contextData.timeIndex)

						if slot1 then
							onNextTick(function ()
								slot0_1:RefreshSlots()
							end)
						end
					end

					slot0_1:emit(CollectionSystem.UPDATE_CONTACT_STATE, slot0_1.contextData.timeIndex)
					onNextTick(slot0)
				end
			end,
			function ()
				return function (slot0)
					if slot0_2.name then
						slot0_1:ActiveCameraByName(slot0_2.name)
						existCall(slot0)
					else
						slot0_1:ActiveStateCamera(slot0_2.params[1], slot0)
					end
				end
			end,
			function ()
				return function (slot0)
					if slot0_2.name == "base" then
						slot0_1:RevertArtScene(slot0_1.dormSceneMgr.sceneInfo, slot0)
					else
						slot0_1:ChangeArtScene(slot0_2.params.scene .. "|" .. slot0_2.params.sceneRoot, slot0)
					end
				end
			end,
			function ()
				return function (slot0)
					local slot1
					slot1 = slot0_2.params.name

					if slot0_2.name == "load" then
						slot0_1:LoadTimelineScene(slot1, true, tobool(slot0_2.params.wait_timeline) and function (slot0)
							slot0_1.waitForTimeline = slot0
						end, slot0)
					elseif slot0_2.name == "unload" then
						slot0_1:UnloadTimelineScene(slot1, true, slot0)
					else
						assert(false)
					end
				end
			end,
			function ()
				return function (slot0_4)
					local slot1
					setActive(slot0_1.uiContainer:Find("walk/btn_back"), false)

					slot1 = slot0_1:GetCurrentLadyEnv()

					if slot0_2.name == "change" then
						slot1.walkBornPoint = slot0_2.params.point or "Default"

						slot0_1:ChangeWalkScene(slot0_2.name, slot0_2.params.scene .. "|" .. slot0_2.params.sceneRoot, slot0_4)
					elseif slot0_2.name == "back" then
						slot1.walkBornPoint = nil

						slot0_1:ChangeWalkScene(slot0_2.name, slot0_1.dormSceneMgr.sceneInfo, slot0_4)
					else
						if slot0_2.name == "set" then
							local slot2_4
							slot2_4 = function()
								slot0_4 = nil

								return existCall(slot0_4)
							end

							for slot6, slot7 in pairs(slot0_2.params) do
								switch(slot6, {
									back_button_trigger = function (slot0)
										onButton(slot0_1, slot0_1.uiContainer:Find("walk/btn_back"), slot2_4, SFX_DORM_BACK)
										setActive(slot0_1.uiContainer:Find("walk/btn_back"), IsUnityEditor and slot0)
									end,
									near_trigger = function (slot0_5)
										if slot0_5 == true then
											slot0_5 = 1.5
										end

										if slot0_5 then
											slot0_1.walkNearCallback = function(slot0)
												if slot0 < slot0_5 then
													slot0_1.walkNearCallback = nil

													slot2_4()
												end
											end
										else
											slot0_1.walkNearCallback = nil
										end
									end
								}, nil, slot7)
							end

							if slot0_1.firstMoveGuide then
								setActive(slot0_1.povLayer:Find("Guide"), slot0_1.firstMoveGuide)

								slot0_1.firstMoveGuide = nil
							end

							return
						end

						assert(false)
					end
				end
			end,
			function ()
				return function (slot0_4)
					local slot1
					if slot0_2.name == "set" then
						slot0_1:emit(Dorm3dIKView.SET_BACK_BUTTON_ACTIVE, not slot0_2.params.hide_back)
						slot0_1:emit(RoomIKSystem.SET_IK_SPECIAL_CALL, slot0_4)
						slot0_1:emit(RoomIKSystem.ENTER_IK, slot0_2.params.state)
					elseif slot0_2.name == "back" then
						slot1 = slot0_1

						slot1:emit(RoomIKSystem.EXIT_IK_WITH_RETURN, slot0_2.params, function ()
							existCall(slot0_4)
						end)
					else
						assert(false)
					end
				end
			end,
			function ()
				return function (slot0)
					slot0_1.blackSceneInfo = setmetatable(slot0_2.params or {}, {
						__index = {
							color = "#000000",
							time = 0.3,
							delay = slot0_2.name == "show" and 0 or 0.5
						}
					})

					if slot0_2.name == "show" then
						slot0_1:ShowBlackScreen(true, slot0)
					elseif slot0_2.name == "hide" then
						slot0_1:ShowBlackScreen(false, slot0)
					else
						assert(false)
					end

					slot0_1.blackSceneInfo = nil
				end
			end,
			function ()
				return function (slot0)
					local slot1
					slot1 = slot0_1:GetCurrentLadyEnv()

					if slot0_2.name == "set" then
						slot0_1:emit(Dorm3dStockingMgr.SET_STOCKING_STATUS, slot0_2.params)
					elseif slot0_2.name == "exit" then
						slot0_1:emit(Dorm3dStockingMgr.EXIT_STOCKING_STATUS)
					end
				end
			end
		})
	end))
	table.insert(slot5, function (slot0)
		slot0_1:SetUI(slot0, "back")

		slot0_1.performanceInfo = nil
	end)
	seriesAsync(slot5, slot2)
end

slot0_0.UpdateFavorDisplay = function(slot0)
	slot1, slot2 = getProxy(ApartmentProxy):getStamina()

	setText(slot0.rtStaminaDisplay:Find("Text"), string.format("%d/%d", slot1, slot2))
	setActive(slot0.rtStaminaDisplay, false)

	if slot0.apartment then
		setText(slot0.rtFavorLevel:Find("rank/Text"), slot0.apartment.level)

		slot3, slot4 = slot0.apartment:getFavor()
		slot5 = slot0.apartment:isMaxFavor()

		setActive(slot0.rtFavorLevel:Find("Max"), slot5)
		setActive(slot0.rtFavorLevel:Find("Text"), not slot5)
		setText(slot0.rtFavorLevel:Find("Text"), string.format("<color=#ff6698>%d</color>/%d", slot3, slot4))
	end

	setActive(slot0.rtFavorLevel:Find("red"), Dorm3dLevelLayer.IsShowRed())
end

slot0_0.UpdateBtnState = function(slot0)
	local slot1, slot2, slot3, slot5, slot6
	slot1 = not slot0.room:isPersonalRoom() or slot0:CheckSystemOpen("Furniture")
	slot2 = Dorm3dFurniture.IsTimelimitShopTip(slot0.room:GetConfigID())
	slot4 = slot0.uiContainer
	slot5 = slot4

	setActive(slot4.Find(slot5, "base/left/btn_furniture/tipTimelimit"), slot1 and slot2)

	slot3 = Dorm3dFurniture.NeedViewTip(slot0.room:GetConfigID())
	slot5 = slot0.uiContainer
	slot6 = slot5

	setActive(slot5.Find(slot6, "base/left/btn_furniture/tip"), slot1 and not slot2 and slot3)
	setActive(slot0.uiContainer:Find("base/btn_back/main"), underscore(getProxy(ApartmentProxy):getRawData()):chain():values():filter(function (slot0)
		return tobool(slot0)
	end):any(function (slot0)
		return #slot0:getSpecialTalking() > 0 or slot0:getIconTip() == "main"
	end):value())
	setActive(slot0.uiContainer:Find("base/left/btn_collection/tip"), PlayerPrefs.GetInt("apartment_collection_item", 0) > 0 or PlayerPrefs.GetInt("apartment_collection_recall", 0) > 0)
end

slot0_0.AddUnlockDisplay = function(slot0, slot1)
	table.insert(slot0.unlockList, slot1)

	if not isActive(slot0.rtFavorUp) then
		setText(slot0.rtFavorUp:Find("Text"), table.remove(slot0.unlockList, 1))
		setActive(slot0.rtFavorUp, true)
	end
end

slot0_0.PopFavorTrigger = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot10, slot12, slot13, slot4_1, slot5_1, slot6_1
	slot2 = slot1.triggerId
	slot3 = slot1.delta
	slot4_1 = slot1.cost
	slot5_1 = slot1.apartment
	slot6_1 = pg.dorm3d_favor_trigger[slot2]

	if slot6_1.is_repeat == 0 then
		if slot2 == getDorm3dGameset("drom3d_favir_trigger_onwer")[1] then
			slot0_1:AddUnlockDisplay(i18n("dorm3d_own_favor"))
		elseif slot2 == getDorm3dGameset("drom3d_favir_trigger_propose")[1] then
			slot0_1:AddUnlockDisplay(i18n("dorm3d_pledge_favor"))
		else
			slot0_1:AddUnlockDisplay(string.format("unknow favor trigger:%d unlock", slot2))
		end
	elseif slot1.delta > 0 then
		local slot7_1, slot9_1, slot11_1
		slot7_1, slot8 = slot5_1:getFavor()
		slot9_1 = slot7_1 + slot3

		setText(slot0_1.rtFavorUpDaily:Find("bg/Text"), string.format("<size=48>+%d</size>", math.min(9999, slot3)))
		setSlider(slot0_1.rtFavorUpDaily:Find("bg/slider"), 0, slot8, slot7_1)
		setAnchoredPosition(slot0_1.rtFavorUpDaily:Find("bg"), slot1.isGift and NewPos(-354, 223) or NewPos(-208, 105))

		slot10 = {}
		slot11_1 = slot0_1.rtFavorUpDaily:Find("bg/effect")

		eachChild(slot11_1, function (slot0)
			setActive(slot0, false)
		end)

		slot12 = nil

		if slot6_1.effect and slot6_1.effect ~= "" then
			slot12 = slot11_1:Find(slot6_1.effect .. "(Clone)")

			if not slot12 then
				table.insert(slot10, function (slot0_2)
					local slot1
					slot1 = slot0_1.dormLoader

					slot1:GetPrefab("Dorm3D/Effect/Prefab/ExpressionUI/" .. slot6_1.effect, "", true, function (slot0)
						setParent(slot0, slot11_1)
						slot0_2()
					end)
				end)
			else
				setActive(slot12, true)
			end
		end

		slot13 = slot0_1.rtFavorUpDaily
		slot13 = slot13:GetComponent("DftAniEvent")

		slot13:SetTriggerEvent(function (slot0)
			local slot1_2
			slot1_2 = GetComponent(slot0_1.rtFavorUpDaily:Find("bg/slider"), typeof(Slider))

			LeanTween.value(slot7_1, slot9_1, 0.5):setOnUpdate(System.Action_float(function (slot0)
				slot1_2.value = slot0
			end)):setEase(LeanTweenType.easeInOutQuad):setDelay(0.165):setOnComplete(System.Action(function ()
				LeanTween.delayedCall(0.165, System.Action(function ()
					if slot0_1.exited then
						return
					end

					quickPlayAnimator(slot0_1.rtFavorUpDaily, "favor_out")
				end))
			end))
			pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_progaress_bar")
		end)
		slot13:SetEndEvent(function (slot0)
			setActive(slot0_1.rtFavorUpDaily, false)
		end)
		seriesAsync(slot10, function ()
			local slot1, slot2
			setLocalPosition(slot0_1.rtFavorUpDaily, slot0_1:GetLocalPosition(slot0_1:GetScreenPosition(slot0_1.ladyDict[slot5_1:GetConfigID()].ladyHeadCenter.position), slot0_1.rtFavorUpDaily.parent))
			setActive(slot0_1.rtFavorUpDaily, true)
			SetCompomentEnabled(slot0_1.rtFavorUpDaily, typeof(Animator), true)
			quickPlayAnimator(slot0_1.rtFavorUpDaily, "favor_open")

			if slot4_1 > 0 then
				slot1, slot2 = getProxy(ApartmentProxy):getStamina()

				setText(slot0_1.rtStaminaPop:Find("Text/Text (1)"), "-" .. slot4_1)
				setText(slot0_1.rtStaminaPop:Find("Text"), string.format("%d/%d", slot1 + slot4_1, slot2))
				setActive(slot0_1.rtStaminaPop, true)
			end
		end)
	end
end

slot0_0.PopFavorLevelUp = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot7, slot8, slot6_1
	slot0_1.isLock = true

	LeanTween.delayedCall(0.33, System.Action(function ()
		slot0_1.isLock = false
	end))

	slot4 = math.floor(slot1.level / 10)

	GetImageSpriteFromAtlasAsync("ui/favor_atlas", math.fmod(slot1.level, 10), slot0_1.rtLevelUpWindow:Find("panel/bg/item1/mark/level/digit2"))
	GetImageSpriteFromAtlasAsync("ui/favor_atlas", slot4, slot0_1.rtLevelUpWindow:Find("panel/bg/item1/mark/level/digit1"))
	setActive(slot0_1.rtLevelUpWindow:Find("panel/bg/item1/mark/level/digit1"), slot4 > 0)

	slot6_1 = nil
	slot0_1.clientAward, slot6_1 = Dorm3dIconHelper.SplitStory(slot1:getFavorConfig("levelup_client_item", slot1.level))
	slot0_1.serverAward = slot2
	slot7 = slot0_1.rtLevelUpWindow:Find("panel/info/content/itemContent")

	if not slot0_1.levelItemList then
		slot0_1.levelItemList = UIItemList.New(slot7, slot7:Find("tpl"))
		slot8 = slot0_1.levelItemList

		slot8:make(function (slot0, slot1, slot2)
			local slot3_2
			slot3_2 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				if slot1 < #slot0_1.serverAward then
					updateDorm3dIcon(slot2, slot0_1.serverAward[slot3_2])
					onButton(slot0_1, slot2, function ()
						slot0_1:emit(BaseUI.ON_NEW_DROP, {
							style = "dorm",
							drop = slot0_1.serverAward[slot3_2]
						})
					end, SFX_PANEL)
				else
					Dorm3dIconHelper.UpdateDorm3dIcon(slot2, slot0_1.clientAward[slot3_2 - #slot0_1.serverAward])
					onButton(slot0_1, slot2, function ()
						slot0_1:emit(Dorm3dRoomMediator.ON_DROP_CLIENT, {
							data = slot0_1.clientAward[slot3_2 - #slot0_1.serverAward]
						})
					end, SFX_PANEL)
				end
			end
		end)
	end

	slot8 = slot0_1.levelItemList

	slot8:align(#slot0_1.serverAward + #slot0_1.clientAward)
	setActive(slot0_1.rtLevelUpWindow, true)

	slot8 = pg.CriMgr.GetInstance()

	slot8:PlaySE_V3("ui-dorm_upgrade")
	slot0_1:OverlayPanel(slot0_1.rtLevelUpWindow)

	slot0_1.levelUpCallback = function()
		slot0_1.levelUpCallback = nil

		if slot6_1 then
			slot0_1:PopNewStoryTip(slot6_1)
		end

		existCall(slot3_1)
	end
end

slot0_0.PopNewStoryTip = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = slot0.uiContainer:Find("base/top/story_tip")

	setActive(slot3_1, true)
	LeanTween.delayedCall(1, System.Action(function ()
		setActive(slot3_1, false)
	end))
	setText(slot3_1:Find("Text"), i18n("dorm3d_story_unlock_tip", pg.dorm3d_recall[slot1[2]].name))
	existCall(slot2)
end

slot0_0.UpdateZoneList = function(slot0)
	slot1 = nil
	slot1 = (not slot0.room:isPersonalRoom() or slot0:GetLadyBaseZone(slot0.apartment:GetConfigID())) and slot0:GetCurrentZoneNodeName()

	for slot5, slot6 in ipairs(slot0.zoneDatas) do
		if slot6:GetWatchCameraName() == slot1 then
			setText(slot0.btnZone:Find("Text"), slot6:GetName())
			setTextColor(slot0.rtZoneList:GetChild(slot5 - 1):Find("Name"), Color.NewHex("5CCAFF"))
		else
			setTextColor(slot0.rtZoneList:GetChild(slot5 - 1):Find("Name"), Color.NewHex("FFFFFF99"))
		end
	end
end

slot0_0.TalkingEventHandle = function(slot0_1, slot1_1)
	local slot2, slot4, slot3_1
	slot2 = {}
	slot3_1 = {}
	slot4 = slot1_1.data

	if slot4.op_list then
		for slot8, slot9_1 in ipairs(slot4.op_list) do
			table.insert(slot2, function (slot0_2)
				local slot1_2
				slot1_2 = function()
					slot0_2 = nil

					return existCall(slot0_2)
				end

				switch(slot9_1.type, {
					timeline_prefab = function ()
						slot0_1:emit(DormIkShortTimelineSystem.PLAY, slot9_1.name, slot1_2)
					end,
					effect = function ()
						slot0_1:emit(DormEffectSystem.PLAY_EFFECT, slot9_1.data)
						slot1_2()
					end,
					action = function ()
						slot0_1:PlaySingleAction(slot0_1:GetCurrentLadyEnv(), slot9_1.name, slot1_2)
					end,
					item_action = function ()
						slot0_1:PlaySceneItemAnim(slot9_1.id, slot9_1.name)
						slot1_2()
					end,
					extra_item_action = function ()
						local slot0
						slot0 = slot0_1.extraItems
						slot0 = slot0 and slot0_1.extraItems[slot9_1.name]

						warning(slot9_1.name)

						if slot0 then
							warning(slot0.trans)
							slot0.trans:GetComponent(typeof(Animator)):PlayInFixedTime(slot9_1.param)
						end

						slot1_2()
					end,
					timeline = function ()
						local slot0
						slot0 = slot0_1

						slot0:emit(RoomTouchSystem.SUSPEND_TOUCH_PANEL)

						slot0 = slot0_1

						slot0:PlayTimeline(slot9_1, function (slot0, slot1)
							slot0_1:emit(RoomTouchSystem.RESUME_TOUCH_PANEL)

							slot3_1.notifiCallback = slot1

							slot1_2()
						end)
					end,
					clickOption = function ()
						local slot0
						slot0 = slot0_1

						slot0:DoTalkTouchOption(slot9_1, slot1_1.flags, function (slot0)
							slot3_1.optionIndex = slot0

							slot1_2()
						end)
					end,
					wait = function ()
						slot0_1.LTs = slot0_1.LTs or {}

						table.insert(slot0_1.LTs, LeanTween.delayedCall(slot9_1.time, System.Action(slot1_2)).uniqueId)
					end,
					expression = function ()
						slot0_1:emit(slot0_1.PLAY_EXPRESSION, slot9_1)
						slot1_2()
					end,
					blackscreen = function ()
						slot0_1.LTs = slot0_1.LTs or {}

						slot0_1:ShowBlackScreen(true, function ()
							table.insert(slot0_1.LTs, LeanTween.delayedCall(slot9_1.time, System.Action(function ()
								slot0_1:ShowBlackScreen(false)
								slot1_2()
							end)).uniqueId)
						end)
					end
				}, function ()
					assert(false, "op type error:", slot9_1.type)
				end)

				if slot9_1.skip then
					slot1_2()
				end
			end)
		end
	end

	seriesAsync(slot2, function ()
		if slot1_1.callbackData then
			slot0_1:emit(Dorm3dRoomMediator.TALKING_EVENT_FINISH, slot1_1.callbackData.name, slot3_1)
		end
	end)
end

slot0_0.CheckQueue = function(slot0)
	if slot0.inGuide or slot0.uiState ~= "base" then
		return
	end

	if slot0.room:GetConfigID() == 1 and slot0:CheckGuide() then
		-- Nothing
	elseif slot0.room:isPersonalRoom() and slot0:CheckLevelUp() then
		-- Nothing
	elseif slot0.apartment and slot0:CheckEnterDeal() then
		-- Nothing
	elseif slot0.apartment and slot0:CheckGiftExpireSoon() then
		-- Nothing
	elseif slot0.apartment and slot0:CheckActiveTalk() then
		-- Nothing
	elseif slot0.apartment then
		slot0:CheckFavorTrigger()
	end

	slot0.contextData.hasEnterCheck = true
end

slot0_0.didEnterCheck = function(slot0_1)
	local slot1, slot2, slot5, slot6
	slot1 = nil

	if slot0_1.contextData.specialId then
		slot1 = slot0_1.contextData.specialId
		slot0_1.contextData.specialId = nil

		slot0_1:DoTalk(slot1, function ()
			slot0_1:closeView()
		end)

		if slot0_1.contextData.isVideoTalk then
			slot0_1.contextData.hasEnterCheck = true
		end
	elseif not slot0_1.contextData.hasEnterCheck and slot0_1.apartment then
		slot5 = slot0_1.room
		slot6 = slot5
		slot5 = slot5.GetConfigID

		for slot5, slot6 in ipairs(slot0_1.apartment:getForceEnterTalking(slot5(slot6))) do
			slot1 = slot6

			slot0_1:DoTalk(slot6)

			break
		end
	end

	if slot1 and pg.dorm3d_dialogue_group[slot1].extend_loading > 0 then
		slot0_1.contextData.hasEnterCheck = true
		slot2 = pg.SceneAnimMgr.GetInstance()

		slot2:RegisterDormNextCall(function ()
			slot0_1:FinishEnterResume()
		end)
	else
		if slot0_1.apartment and slot0_1.contextData.pendingDic[slot0_1.apartment:GetConfigID()] then
			slot0_1.contextData.hasEnterCheck = true
		end

		for slot5, slot6 in pairs(slot0_1.contextData.pendingDic) do
			slot0_1:SetInPending(slot0_1.ladyDict[slot5], slot6)
		end

		slot0_1.contextData.pendingDic = {}

		slot0_1:FinishEnterResume()
		slot0_1:CheckQueue()
	end
end

slot0_0.CheckGuide = function(slot0_1)
	local slot4, slot6
	if slot0_1:GetBlackboardValue(slot0_1:GetCurrentLadyEnv(), "inPending") then
		return
	end

	if DORM_LOCK_GUIDE then
		return false
	end

	slot4 = function()
		return slot0_1:CheckSystemOpen("DayNight")
	end

	for slot4, slot5_1 in ipairs({
		{
			name = "DORM3D_GUIDE_03",
			active = function ()
				return true
			end
		},
		{
			name = "DORM3D_GUIDE_04",
			active = function ()
				return true
			end
		},
		{
			name = "DORM3D_GUIDE_05",
			active = function ()
				return slot0_1:CheckSystemOpen("Furniture")
			end
		},
		{
			name = "DORM3D_GUIDE_07",
			active = slot4
		}
	}) do
		if not pg.NewStoryMgr.GetInstance():IsPlayed(slot5_1.name) and slot5_1.active() then
			slot0_1:SetAllBlackbloardValue("inGuide", true)

			slot6 = function()
				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(2, pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot5_1.name)))
				slot0_1:SetAllBlackbloardValue("inGuide", false)
			end

			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot5_1.name
			})
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(1, pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot5_1.name)))
			pg.NewGuideMgr.GetInstance():Play(slot5_1.name, nil, slot6, slot6)

			return true
		end
	end

	return false
end

slot0_0.CheckGiftExpireSoon = function(slot0_1)
	local slot1, slot2, slot3
	if not slot0_1.room:isPersonalRoom() then
		return false
	end

	slot1 = getProxy(ApartmentProxy):GetShipGroupGiftExpireSoonTipIds(slot0_1.apartment:GetConfigID())

	if #slot1 <= 0 then
		return false
	end

	_.each(slot1, function (slot0)
		Dorm3dGift.SetExpireSoonTipFlag(slot0)
	end)

	slot2 = function()
		slot0_1:CheckQueue()
	end

	slot3 = pg.NewStyleMsgboxMgr.GetInstance()

	slot3:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
		title = i18n("dorm3d_gift_overtime_title"),
		contentText = i18n("dorm3d_gift_overtime"),
		btnList = {
			{
				type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
				name = i18n("msgbox_text_confirm"),
				func = slot2,
				sound = SFX_CONFIRM
			}
		},
		onClose = slot2
	})

	return true
end

slot0_0.CheckFavorTrigger = function(slot0_1)
	local slot4, slot5
	slot5 = "drom3d_favir_trigger_propose"

	slot4 = function()
		local slot0, slot1
		slot0 = getProxy(CollectionProxy)
		slot1 = slot0
		slot0 = slot0.getShipGroup(slot1, slot0_1.apartment.configId)

		return slot0 and slot0.married > 0
	end

	for slot4, slot5 in ipairs({
		{
			triggerId = getDorm3dGameset("drom3d_favir_trigger_onwer")[1],
			active = function ()
				return tobool(getProxy(CollectionProxy):getShipGroup(slot0_1.apartment.configId))
			end
		},
		{
			triggerId = getDorm3dGameset(slot5)[1],
			active = slot4
		}
	}) do
		if slot0_1.apartment.triggerCountDic[slot5.triggerId] == 0 and slot5.active() then
			slot0_1:emit(Dorm3dRoomMediator.TRIGGER_FAVOR, slot0_1.apartment.configId, slot5.triggerId)
		end
	end
end

slot0_0.CheckEnterDeal = function(slot0)
	local slot2, slot3, slot4
	if slot0.contextData.hasEnterCheck then
		return false
	end

	slot2 = "dorm3d_enter_count_" .. slot0.apartment:GetConfigID()
	slot3 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")

	if PlayerPrefs.GetString("dorm3d_enter_count_day") ~= slot3 then
		PlayerPrefs.SetString("dorm3d_enter_count_day", slot3)
		PlayerPrefs.SetInt(slot2, 1)
	else
		PlayerPrefs.SetInt(slot2, PlayerPrefs.GetInt(slot2, 0) + 1)
	end

	slot4 = slot0.apartment:getEnterTalking(slot0.room:GetConfigID())

	PlayerPrefs.SetString("DORM3D_DAILY_ENTER", pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d"))

	if #slot4 > 0 then
		slot0:DoTalk(slot4[math.random(#slot4)])

		return true
	end
end

slot0_0.CheckActiveTalk = function(slot0)
	local slot2
	if slot0:GetBlackboardValue(slot0:GetCurrentLadyEnv(), "inPending") then
		return false
	end

	slot2 = slot0.apartment:getZoneTalking(slot0.room:GetConfigID(), slot0:GetLadyBaseZone(slot0.apartment:GetConfigID()))

	if #slot2 > 0 then
		slot0:DoTalk(slot2[1])

		return true
	else
		return false
	end
end

slot0_0.CheckDistanceTalk = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetLadyBaseZone(slot1)
	slot8 = slot0.room:GetConfigID()
	slot9 = slot3

	for slot8, slot9 in ipairs(getProxy(ApartmentProxy):getApartment(slot1):getDistanceTalking(slot8, slot9)) do
		slot0:DoTalk(slot9)

		return
	end
end

slot0_0.CheckSystemOpen = function(slot0_1, slot1)
	if slot0_1.room:isPersonalRoom() then
		return switch(slot1, {
			Talk = function ()
				local slot0
				slot0 = 1

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			Touch = function ()
				local slot0
				slot0 = getDorm3dGameset("drom3d_touch_dialogue")[1]

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			Gift = function ()
				local slot0
				slot0 = getDorm3dGameset("drom3d_gift_dialogue")[1]

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			PublicGame = function ()
				return false
			end,
			Photo = function ()
				local slot0
				slot0 = getDorm3dGameset("drom3d_photograph_unlock")[1]

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			Collection = function ()
				local slot0
				slot0 = getDorm3dGameset("drom3d_recall_unlock")[1]

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			Furniture = function ()
				local slot0
				slot0 = getDorm3dGameset("drom3d_furniture_unlock")[1]

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			DayNight = function ()
				local slot0
				slot0 = getDorm3dGameset("drom3d_time_unlock")[1]

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			Accompany = function ()
				local slot0
				slot0 = 1

				return slot0 <= slot0_1.apartment.level, i18n("apartment_level_unenough", slot0)
			end,
			MiniGame = function ()
				local slot0
				slot0 = 1

				if slot0_1.apartment.level < slot0 then
					return false, i18n("apartment_level_unenough", slot0)
				elseif #slot0_1.room:getMiniGames() <= 0 then
					return false, "without minigame config in room:" .. slot0_1.room.configId
				else
					return true
				end
			end,
			Invite = function ()
				return false
			end,
			Performance = function ()
				return IsUnityEditor
			end
		}, function ()
			return true
		end)
	else
		return switch(slot1, {
			Gift = function ()
				return false
			end,
			PublicGame = function ()
				return true
			end,
			Furniture = function ()
				local slot1, slot2
				slot2 = slot0_1.room:GetFurnitureIDList() or {}
				slot2 = 0
				slot1 = #_.filter(slot2, function (slot0)
					return Dorm3dFurniture.New({
						configId = slot0
					}):InShopTime()
				end) > slot2

				return #slot0_1.room:GetFurnitures() > 0 or slot1
			end,
			DayNight = function ()
				return false
			end,
			Accompany = function ()
				return false
			end,
			MiniGame = function ()
				return false
			end,
			Performance = function ()
				return IsUnityEditor
			end
		}, function ()
			return true
		end)
	end
end

slot0_0.CheckLevelUp = function(slot0)
	if slot0.apartment:canLevelUp() then
		slot0:emit(Dorm3dRoomMediator.FAVOR_LEVEL_UP, slot0.apartment.configId)

		return true
	end

	return false
end

slot0_0.TempHideUI = function(slot0, slot1, slot2)
	local slot3
	slot3 = defaultValue(slot0.hideCount, 0)
	slot0.hideCount = slot3 + (slot1 and 1 or -1)

	assert(slot0.hideCount >= 0)

	if slot0.hideCount * slot3 > 0 then
		return existCall(slot2)
	elseif slot0.hideCount > 0 then
		slot0:SetUI(slot2, "blank")
	else
		slot0:SetUI(slot2, "back")
	end
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.exited then
		if slot0.retainCount > 0 then
			-- Nothing
		elseif isActive(slot0.rtLevelUpWindow) then
			triggerButton(slot0.rtLevelUpWindow:Find("bg"))
		elseif slot0.uiState == "base" then
			slot0:closeView()
		end
	end
end

slot0_0.willExit = function(slot0)
	if slot0.LTs then
		underscore.map(slot0.LTs, function (slot0)
			LeanTween.cancel(slot0)
		end)

		slot0.LTs = nil
	end

	if slot0.accompanyFavorTimer then
		slot0.accompanyFavorTimer:Stop()

		slot0.accompanyFavorTimer = nil
	end

	if slot0.accompanyPerformanceTimer then
		slot0.accompanyPerformanceTimer:Stop()

		slot0.accompanyPerformanceTimer = nil
	end

	slot0.canTriggerAccompanyPerformance = nil

	slot0.videoPlayer:Destroy()

	if slot0.aimIKView then
		slot0.aimIKView:Dispose()

		slot0.aimIKView = nil
	end

	if slot0.ikView then
		slot0.ikView:Dispose()

		slot0.ikView = nil
	end

	if slot0.touchView then
		slot0.touchView:Dispose()

		slot0.touchView = nil
	end

	slot0_0.super.willExit(slot0)
end

return slot0_0
