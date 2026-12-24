local slot0_0
slot0_0 = class("Dorm3dRoomTemplateScene", import("view.dorm3d.Core.Dorm3dBaseScene"))
slot0_0.CAMERA = {
	GIFT = 8,
	PHOTO_FREE = 11,
	FURNITURE_WATCH = 7,
	PHOTO = 10,
	AIM2 = 2,
	TALK = 4,
	POV = 12,
	IK_WATCH = 13,
	CUSTOM = 15,
	ROLE2 = 9,
	ROLE = 3,
	SKIN = 14,
	AIM = 1
}
slot0_0.CAMERA_MAX_OPERATION = {
	RIGHT = "right",
	DOWN = "donw",
	ZOOMIN = "zoom_in",
	ZOOMOUT = "zoom_out",
	UP = "up",
	LEFT = "left"
}
slot0_0.ANIM = {
	IDLE = "Idle"
}
slot0_0.PLAY_EXPRESSION = "Dorm3dRoomTemplateScene.PLAY_EXPRESSION"
slot0_0.SHOW_BLOCK = "Dorm3dRoomTemplateScene.SHOW_BLOCK"
slot0_0.HIDE_BLOCK = "Dorm3dRoomTemplateScene.HIDE_BLOCK"
slot0_0.ON_ROLEWATCH_CAMERA_MAX = "Dorm3dRoomTemplateScene.ON_ROLEWATCH_CAMERA_MAX"
slot0_0.ON_STICK_MOVE = "Dorm3dRoomTemplateScene.ON_STICK_MOVE"
slot0_0.ENABLE_SCENEBLOCK = "Dorm3dRoomTemplateScene.ENABLE_SCENEBLOCK"
slot0_0.ON_POV_STICK_MOVE_BEGIN = "Dorm3dRoomTemplateScene.ON_POV_STICK_MOVE_BEGIN"
slot0_0.ON_POV_STICK_MOVE = "Dorm3dRoomTemplateScene.ON_POV_STICK_MOVE"
slot0_0.ON_POV_STICK_MOVE_END = "Dorm3dRoomTemplateScene.ON_POV_STICK_MOVE_END"
slot0_0.ON_POV_STICK_VIEW = "Dorm3dRoomTemplateScene.ON_POV_STICK_VIEW"
slot0_0.ON_ENTER_SECTOR = "Dorm3dRoomTemplateScene.ON_ENTER_SECTOR"
slot0_0.ON_CHANGE_DISTANCE = "Dorm3dRoomTemplateScene.ON_CHANGE_DISTANCE"
slot0_0.CLICK_CHARACTER = "Dorm3dRoomTemplateScene.CLICK_CHARACTER"
slot0_0.DISTANCE_TRIGGER = "Dorm3dRoomTemplateScene.DISTANCE_TRIGGER"
slot0_0.WALK_DISTANCE_TRIGGER = "Dorm3dRoomTemplateScene.WALK_DISTANCE_TRIGGER"
slot0_0.CHANGE_WATCH = "Dorm3dRoomTemplateScene.CHANGE_WATCH"
slot0_0.PHOTO_CALL = "Dorm3dRoomTemplateScene.PHOTO_CALL"
slot0_0.SHIFT_ZONE_SAFE = "Dorm3dRoomTemplateScene.SHIFT_ZONE_SAFE"
slot0_0.TIMELINE_END = "Dorm3dRoomTemplateScene.TIMELINE_END"
slot0_0.TRIGGER_TIMELINE_PLAYER_EVENT = "Dorm3dRoomTemplateScene.TRIGGER_TIMELINE_PLAYER_EVENT"
slot0_0.EXTRA_GET_SCREEN_POSITION = "Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION"
slot0_0.EXTRA_CHANGE_PLAYER_POSITION = "Dorm3dRoomTemplateScene.EXTRA_CHANGE_PLAYER_POSITION"
slot0_0.EXTRA_CHANGE_CHARACTER_POSITION = "Dorm3dRoomTemplateScene.EXTRA_CHANGE_CHARACTER_POSITION"
slot0_0.EXTRA_ACTIVE_CAMERA = "Dorm3dRoomTemplateScene.EXTRA_ACTIVE_CAMERA"
slot0_0.EXTRA_ACTIVE_CAMERA_BY_NAME = "Dorm3dRoomTemplateScene.EXTRA_ACTIVE_CAMERA_BY_NAME"
slot0_0.EXTRA_REGISTER_ORBITS = "Dorm3dRoomTemplateScene.EXTRA_REGISTER_ORBITS"
slot0_0.EXTRA_REVERT_CAMERA_ORBIT = "Dorm3dRoomTemplateScene.EXTRA_REVERT_CAMERA_ORBIT"
slot0_0.EXTRA_PLAY_ENTER_SCENE_ANIM = "Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_SCENE_ANIM"
slot0_0.EXTRA_PLAY_ENTER_EXTRA_ITEM = "Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_EXTRA_ITEM"
slot0_0.EXTRA_HIDE_SCENE_ITEM = "Dorm3dRoomTemplateScene.EXTRA_HIDE_SCENE_ITEM"
slot0_0.EXTRA_RESET_SCENE_ITEM_ANIMATORS = "Dorm3dRoomTemplateScene.EXTRA_RESET_SCENE_ITEM_ANIMATORS"
slot0_0.EXTRA_RESET_CHARACTER_EXTRA_ITEM = "Dorm3dRoomTemplateScene.EXTRA_RESET_CHARACTER_EXTRA_ITEM"
slot0_0.EXTRA_RESET_TEMP_HIDE_SCENE_ITEMS = "Dorm3dRoomTemplateScene.EXTRA_RESET_TEMP_HIDE_SCENE_ITEMS"
slot0_0.EXTRA_SET_BLACKBOARD_VALUE = "Dorm3dRoomTemplateScene.EXTRA_SET_BLACKBOARD_VALUE"
slot0_0.EXTRA_SWITCH_ANIM = "Dorm3dRoomTemplateScene.EXTRA_SWITCH_ANIM"
slot0_0.EXTRA_SET_HEAD_AIM_IK = "Dorm3dRoomTemplateScene.EXTRA_SET_HEAD_AIM_IK"
slot0_0.EXTRA_RESET_HEAD_AIM_IK = "Dorm3dRoomTemplateScene.EXTRA_RESET_HEAD_AIM_IK"
slot0_0.EXTRA_PLAY_SINGLE_ACTION = "Dorm3dRoomTemplateScene.EXTRA_PLAY_SINGLE_ACTION"
slot0_0.EXTRA_PLAY_FACE_ANIM = "Dorm3dRoomTemplateScene.EXTRA_PLAY_FACE_ANIM"
slot0_0.EXTRA_PLAY_SCENE_ITEM_ANIM = "Dorm3dRoomTemplateScene.EXTRA_PLAY_SCENE_ITEM_ANIM"
slot0_0.EXTRA_SHOW_BLACK_SCREEN = "Dorm3dRoomTemplateScene.EXTRA_SHOW_BLACK_SCREEN"
slot0_0.EXTRA_TRIGGER_LADY_DISTANCE = "Dorm3dRoomTemplateScene.EXTRA_TRIGGER_LADY_DISTANCE"
slot0_0.EXTRA_CHECK_IN_SECTOR = "Dorm3dRoomTemplateScene.EXTRA_CHECK_IN_SECTOR"
slot0_0.ART_SCENE_WILL_CHANGE = "Dorm3dRoomTemplateScene.ART_SCENE_WILL_CHANGE"
slot0_0.ART_SCENE_CHANGED = "Dorm3dRoomTemplateScene.ART_SCENE_CHANGED"
slot0_0.GLOBAL_BLACKBOARD_NAME = "Dorm3dGlobal"
slot0_0.POV_CLOSE_DISTANCE = 1.5
slot0_0.POV_PENDING_CLOSE_DISTANCE = 2

slot0_0.getUIName = function(slot0)
	return nil
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4, slot8, slot9, slot10, slot11, slot12, slot14, slot15, slot16, slot21
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = getProxy(ApartmentProxy):getRoom(slot0.contextData.roomId)
	slot3, slot4 = Dorm3dSceneMgr.ParseInfo(slot2:getConfig("scene_info"))

	table.insert(slot1, string.lower("dorm3d/scenesres/scenes/" .. slot4 .. "/" .. slot3 .. "_scene"))

	slot9 = slot4
	slot8 = "dorm3d/scenesres/scenes/" .. slot9 .. "/" .. slot3 .. "_base_scene"

	table.insert(slot1, string.lower(slot8))

	for slot8, slot9 in ipairs(slot0.contextData.groupIds) do
		slot10 = getProxy(ApartmentProxy):getApartment(slot9)
		slot11 = slot10:getConfig("asset_name")
		slot12 = slot10:GetSkinModelID(slot2:getConfig("tag"))
		slot14 = Dorm3dSkin.New({
			configId = slot12
		}):GetModelName()

		assert(slot14)

		for slot18, slot19 in ipairs(Dorm3dHxHelper.GetMaterialResources(slot9)) do
			table.insert(slot1, slot19)
		end

		table.insert(slot1, string.lower(string.format("dorm3d/character/%s/prefabs/%s", slot11, slot14)))

		if slot2:isPersonalRoom() then
			for slot18, slot19 in ipairs(slot10:GetAllModelIds()) do
				if slot19 ~= slot12 then
					slot21 = string.format("dorm3d/character/%s/prefabs/%s", slot11, Dorm3dSkin.New({
						configId = slot19
					}):GetModelName())

					if checkABExist(slot21) then
						table.insert(slot1, string.lower(slot21))
					end
				end
			end
		end

		slot15 = slot0.contextData.pendingDic
		slot15 = slot15 and slot0.contextData.pendingDic[slot9]

		if slot15 then
			slot16 = pg.dorm3d_welcome[slot15]

			if slot16.item_prefab ~= "" then
				table.insert(slot1, string.lower("dorm3d/furniture/item/" .. slot16.item_prefab))
			end
		end
	end

	return slot1
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.loadingQueue = function(slot0)
	return function (slot0_2)
		local slot1
		slot1 = pg.SceneAnimMgr.GetInstance()

		slot1:Dorm3DSceneChange(function (slot0)
			return slot0_2(slot0)
		end)
	end
end

slot0_0.getBGM = function(slot0)
	local slot1
	slot1 = pg.dorm3d_rooms[slot0.contextData.roomId].room_bgm

	if slot1 and slot1 ~= "" then
		return slot1
	else
		return slot0_0.super.getBGM(slot0)
	end
end

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.hxHelper = Dorm3dHxHelper.New()
	slot0.scene = slot0
	slot0.requestDic = {}
end

slot0_0.SetRoom = function(slot0, slot1)
	slot0.room = slot1
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2
	slot0_1.dormLoader = Dorm3dLoader.New(slot0_1)

	tolua.loadassembly("MagicaClothV2")
	tolua.loadassembly("ParadoxNotion")
	tolua.loadassembly("Yongshi.BLRP.Runtime")

	for slot5, slot6 in pairs({
		_MonoManager = "ParadoxNotion.Services.MonoManager"
	}) do
		if not GameObject.Find(slot5) then
			GetOrAddComponent(GameObject.New(slot5), typeof(slot6))
		end
	end

	slot2 = getProxy(ApartmentProxy)
	slot0_1.room = slot2:getRoom(slot0_1.contextData.roomId)
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot0_1.dormSceneMgr = Dorm3dSceneMgr.New(slot0_1.room:getConfig("scene_info"), slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1:LoadCharacter(slot0_1.contextData.groupIds, slot0)
	end)
	seriesAsync(slot2, slot1)
end

slot0_0.init = function(slot0_1)
	local slot1, slot3, slot4
	slot0_1:BindEvent()
	slot0_1:InitData()
	slot0_1:initScene()
	slot0_1:initNodeCanvas()

	if slot0_1.room:isPersonalRoom() then
		slot1 = slot0_1.contextData.groupIds[1]
		slot3 = getProxy(ApartmentProxy):getApartment(slot1):GetCurSkinId()
		slot4 = slot0_1.ladyDict[slot1]

		setActive(slot4.ladyGameObject, false)

		slot4.skinId = slot3
		slot4.ladyGameObject = slot0_1.skinDict[slot3].ladyGameObject

		setActive(slot4.ladyGameObject, true)
	end

	for slot4, slot5 in pairs(slot0_1.ladyDict) do
		slot0_1:InitCharacter(slot5, slot4)
	end

	if not slot0_1.room:isPersonalRoom() then
		slot1 = underscore.detect(slot0_1.contextData.groupIds, function (slot0)
			return slot0_1.contextData.ladyZone[slot0] == slot0_1.contextData.currentZoneNodeName
		end)
		slot1 = slot1 or slot0_1.contextData.groupIds[1]

		if slot1 then
			slot0_1:SyncInterestTransform(slot0_1.ladyDict[slot1])
		end

		if SlideExtraSystem.IsOpen(slot0_1.room) and slot0_1.contextData.currentZoneNodeName == SlideConst.SLIDE_ZONE then
			slot0_1:SyncInterestTransformByTf(slot0_1:GetZoneByName(slot0_1.contextData.currentZoneNodeName):Find("StayPoint"))
		end
	end

	slot0_1.retainCount = 0
	slot0_1.sceneBlockLayer = slot0_1._tf:Find("SceneBlock")

	setActive(slot0_1.sceneBlockLayer, false)

	slot0_1.blockLayer = slot0_1._tf:Find("Block")

	setActive(slot0_1.blockLayer, false)

	slot0_1.blackLayer = slot0_1._tf:Find("BlackScreen")

	setActive(slot0_1.blackLayer, false)

	slot0_1.holyLightRoot = slot0_1._tf:Find("HolyLightRoot")

	slot0_1:InitHolyLight()
	slot0_1:ChangePlayerPosition()

	slot0_1.cacheSceneDic = {}
	slot0_1.sceneGroupDic = {}
	slot0_1.lastSceneRootDict = {}

	pg.ClickEffectMgr.GetInstance():SetClickEffect("DORM3D")
end

slot0_0.BindEvent = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot0_1:bind(slot0_0.PLAY_EXPRESSION, function (slot0, slot1)
		slot0_1:PlayExpression(slot1)
	end)
	slot0_1:bind(slot0_0.SHOW_BLOCK, function ()
		slot0_1.retainCount = slot0_1.retainCount + 1

		setActive(slot0_1.blockLayer, true)
	end)
	slot0_1:bind(slot0_0.HIDE_BLOCK, function ()
		slot0_1.retainCount = math.max(slot0_1.retainCount - 1, 0)

		if slot0_1.retainCount > 0 then
			return
		end

		setActive(slot0_1.blockLayer, false)
	end)
	slot0_1:bind(slot0_0.ENABLE_SCENEBLOCK, function (slot0, slot1)
		setActive(slot0_1.sceneBlockLayer, slot1)
	end)
	slot0_1:bind(slot0_0.ON_STICK_MOVE, function (slot0, slot1)
		slot0_1:OnStickMove(slot1)
	end)
	slot0_1:bind(slot0_0.ON_POV_STICK_MOVE_BEGIN, function (slot0, slot1)
		if slot0_1.pinchMode then
			return
		end

		slot0_1.moveStickOrigin = slot1.position
		slot0_1.moveStickPosition = slot0_1.moveStickOrigin
		slot0_1.moveStickDraging = true
	end)

	slot1_1 = function()
		slot0_1.moveStickOrigin = nil
		slot0_1.moveStickPosition = nil
		slot0_1.moveStickDraging = nil

		if isActive(slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE]) then
			slot0_1:emit(Dorm3dPhotoMediator.CAMERA_STICK_MOVE, Vector2.zero)
		end
	end

	slot0_1:bind(slot0_0.ON_POV_STICK_MOVE_END, function (slot0, slot1)
		slot1_1()
	end)
	slot0_1:bind(slot0_0.ON_POV_STICK_MOVE, function (slot0, slot1)
		if slot0_1.pinchMode then
			slot1_1()

			return
		end

		if not slot0_1.moveStickDraging then
			return
		end

		slot0_1.moveStickPosition = slot0_1.moveStickPosition + slot1

		if isActive(slot0_1.povLayer:Find("Guide")) then
			setActive(slot0_1.povLayer:Find("Guide"), false)
		end
	end)

	slot2_1 = 32.4 / Screen.height

	slot0_1:bind(slot0_0.ON_POV_STICK_VIEW, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		if slot0_1.pinchMode then
			return
		end

		slot1 = slot1 * slot2_1
		slot2 = slot1.x
		slot3 = slot1.y

		slot4 = function(slot0, slot1, slot2)
			slot3 = slot0[slot1]
			slot3.m_InputAxisValue = slot2
			slot0[slot1] = slot3
		end

		if isActive(slot0_1.cameras[slot0_0.CAMERA.POV]) then
			slot4(slot0_1.compPovAim, "m_HorizontalAxis", slot2)
			slot4(slot0_1.compPovAim, "m_VerticalAxis", slot3)
		elseif isActive(slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE]) then
			slot5 = slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE]:Find("PhotoFree Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera)):GetCinemachineComponent(Cinemachine.CinemachineCore.Stage.Aim)

			slot4(slot5, "m_HorizontalAxis", slot2)
			slot4(slot5, "m_VerticalAxis", slot3)
		end
	end)

	slot3_1 = {
		PlayEnterExtraItem = true,
		EnableHeadIK = true,
		HideCharacterBylayer = true,
		RevertCharacterBylayer = true
	}

	slot0_1:bind(slot0_0.PHOTO_CALL, function (slot0, slot1, ...)
		if slot3_1[slot1] then
			slot0_1[slot1](slot0_1, slot0_1:GetCurrentLadyEnv(), ...)
		else
			slot0_1[slot1](slot0_1, ...)
		end
	end)
	slot0_1:bind(slot0_0.SHIFT_ZONE_SAFE, function (slot0, slot1)
		slot0_1:ShiftZoneSafe(slot1)
	end)
	slot0_1:bind(slot0_0.TRIGGER_TIMELINE_PLAYER_EVENT, function (slot0, slot1)
		if not slot0_1.nowTimelinePlayer then
			warning("nowTimelinePlayer is nil, can't trigger event", slot1)

			return
		end

		slot0_1.nowTimelinePlayer:TriggerEvent(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_GET_SCREEN_POSITION, function (slot0, slot1, slot2, slot3)
		slot1.value = slot0_1:GetScreenPosition(slot2, slot3)
	end)
	slot0_1:bind(slot0_0.EXTRA_CHANGE_PLAYER_POSITION, function (slot0, slot1)
		slot0_1:ChangePlayerPosition(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_CHANGE_CHARACTER_POSITION, function (slot0, slot1, slot2)
		if slot2 then
			slot0_1:SetLadyActiveZone(slot0_1:GetBlackboardValue(slot1, "groupId"), slot2)
		end

		slot0_1:ChangeCharacterPosition(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_ACTIVE_CAMERA, function (slot0, slot1)
		slot0_1:ActiveCamera(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_ACTIVE_CAMERA_BY_NAME, function (slot0, slot1)
		slot0_1:ActiveCameraByName(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_REGISTER_ORBITS, function (slot0, slot1)
		slot0_1:RegisterOrbits(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_REVERT_CAMERA_ORBIT, function ()
		slot0_1:RevertCameraOrbit()
	end)
	slot0_1:bind(slot0_0.EXTRA_PLAY_ENTER_SCENE_ANIM, function (slot0, slot1, slot2)
		slot0_1:PlayEnterSceneAnim(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.EXTRA_PLAY_ENTER_EXTRA_ITEM, function (slot0, slot1, slot2, slot3)
		slot0_1:PlayEnterExtraItem(slot1, slot2, nil, slot3)
	end)
	slot0_1:bind(slot0_0.EXTRA_HIDE_SCENE_ITEM, function (slot0, slot1)
		slot0_1:HideSceneItem(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_RESET_SCENE_ITEM_ANIMATORS, function (slot0, slot1)
		slot0_1:ResetSceneItemAnimators(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_RESET_CHARACTER_EXTRA_ITEM, function (slot0, slot1)
		slot0_1:ResetCharacterExtraItem(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_RESET_TEMP_HIDE_SCENE_ITEMS, function (slot0, slot1)
		slot0_1:ResetTempHideSceneItems(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_SET_BLACKBOARD_VALUE, function (slot0, slot1, slot2, slot3)
		slot0_1:SetBlackboardValue(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.EXTRA_SET_HEAD_AIM_IK, function (slot0, slot1, slot2, slot3)
		slot0_1:SettingHeadAimIK(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.EXTRA_RESET_HEAD_AIM_IK, function (slot0, slot1)
		slot0_1:ResetHeadAimIK(slot1)
	end)
	slot0_1:bind(slot0_0.EXTRA_SWITCH_ANIM, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:SwitchAnim(slot1, slot2, slot3, slot4)
	end)
	slot0_1:bind(slot0_0.EXTRA_PLAY_SINGLE_ACTION, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:PlaySingleAction(slot1, slot2, slot3, slot4)
	end)
	slot0_1:bind(slot0_0.EXTRA_PLAY_FACE_ANIM, function (slot0, slot1, slot2, slot3)
		slot0_1:PlayFaceAnim(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.EXTRA_PLAY_SCENE_ITEM_ANIM, function (slot0, slot1, slot2, slot3)
		slot0_1:PlaySceneItemAnim(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.EXTRA_SHOW_BLACK_SCREEN, function (slot0, slot1, slot2)
		slot0_1:ShowBlackScreen(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.EXTRA_TRIGGER_LADY_DISTANCE, function ()
		slot0_1:TriggerLadyDistance()
	end)
	slot0_1:bind(slot0_0.EXTRA_CHECK_IN_SECTOR, function ()
		slot0_1:CheckInSector()
	end)
end

slot0_0.initScene = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot7, slot8
	slot1, slot2 = unpack(string.split(slot0.dormSceneMgr.sceneInfo, "|"))

	slot0:ResetSceneStructure(SceneManager.GetSceneByName(slot1 .. "_base"))

	slot0.mainCameraTF = GameObject.Find("BackYardMainCamera").transform
	slot0.camBrain = slot0.mainCameraTF:GetComponent(typeof(Cinemachine.CinemachineBrain))
	slot0.camBrainEvenetHandler = slot0.mainCameraTF:GetComponent(typeof(CameraBrainEventsHandler))
	slot0.raycastCamera = slot0.mainCameraTF:Find("CameraForRaycast"):GetComponent(typeof(Camera))
	slot0.sceneRaycaster = slot0.raycastCamera:GetComponent(typeof(UnityEngine.EventSystems.PhysicsRaycaster))
	slot0.player = GameObject.Find("Player").transform
	slot0.playerEye = slot0.player:Find("Eye")
	slot0.playerFoot = slot0.player:Find("Foot")

	setActive(slot0.playerFoot, false)

	slot0.playerController = slot0.player:GetComponent(typeof(UnityEngine.CharacterController))
	slot0.modelRoot = GameObject.Find("scene_root").transform
	slot0.slotRoot = GameObject.Find("FurnitureSlots").transform

	setActive(slot0.slotRoot, true)
	tolua.loadassembly("Cinemachine")

	slot4 = GameObject.Find("CM Cameras").transform

	eachChild(slot4, function (slot0)
		setActive(slot0, false)
	end)

	slot0.camBrain.enabled = false
	slot0.camBrain.enabled = true
	slot0.cameraAim = slot4:Find("Aim Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
	slot0.cameraAim2 = slot4:Find("Aim2 Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
	slot0.cameraFree = nil
	slot0.cameraFurnitureWatch = nil
	slot0.cameraRole = slot4:Find("Role Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
	slot0.cameraRole2 = slot4:Find("Role2 Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
	slot5 = slot4:Find("Talk Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
	slot0.cameraGift = slot4:Find("Gift Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
	slot0.cameras = {
		slot0.cameraAim,
		slot0.cameraAim2,
		slot0.cameraRole,
		[slot0_0.CAMERA.TALK] = slot5,
		[slot0_0.CAMERA.GIFT] = slot0.cameraGift,
		[slot0_0.CAMERA.ROLE2] = slot0.cameraRole2,
		[slot0_0.CAMERA.PHOTO] = slot4:Find("Photo Camera"):GetComponent(typeof(Cinemachine.CinemachineFreeLook)),
		[slot0_0.CAMERA.PHOTO_FREE] = slot4:Find("PhotoFree Controller"),
		[slot0_0.CAMERA.POV] = slot4:Find("FP Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera)),
		[slot0_0.CAMERA.SKIN] = slot0.room:isPersonalRoom() and slot4:Find("Skin Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera)) or nil
	}

	setActive(slot0.cameras[slot0_0.CAMERA.PHOTO_FREE]:Find("PhotoFree Camera"), true)

	slot0.compPovAim = slot0.cameras[slot0_0.CAMERA.POV]:GetCinemachineComponent(Cinemachine.CinemachineCore.Stage.Aim)
	slot0.cameraRoot = slot4
	slot0.POVOriginalFOV = slot0:GetPOVFOV()
	slot0.restrictedBox = GameObject.Find("RestrictedArea").transform

	setActive(slot0.restrictedBox, false)

	slot6 = slot0.cameras[slot0_0.CAMERA.PHOTO_FREE]:GetComponent(typeof(CharacterController)).radius
	slot0.isMultiFloor = slot0.restrictedBox.childCount > 2
	slot7 = "Floor"
	slot8 = "Celling"

	if slot0.isMultiFloor then
		slot0.restrictedHeightRange = {}

		for slot12 = 0, math.floor(slot0.restrictedBox.childCount / 2) - 1 do
			table.insert(slot0.restrictedHeightRange, {
				slot0.restrictedBox:Find(slot12 == 0 and slot7 or slot7 .. "_" .. slot12).position.y + slot6,
				slot0.restrictedBox:Find(slot12 == 0 and slot8 or slot8 .. "_" .. slot12).position.y - slot6
			})
		end
	else
		slot0.restrictedHeightRange = {
			slot0.restrictedBox:Find(slot7).position.y + slot6,
			slot0.restrictedBox:Find(slot8).position.y - slot6
		}
	end

	slot0.ladyInterest = GameObject.Find("InterestProxy").transform

	slot0:InitExtraSystem({
		Dorm3dLightingSystem
	})
	slot0:SwitchDayNight(slot0.contextData.timeIndex)

	slot0.tfCutIn = getSceneRootTFDic(SceneManager.GetSceneByName(slot1 .. "_base")).CutIn

	if slot0.tfCutIn then
		slot0.modelCutIn = {
			lady = slot0.tfCutIn:Find("lady"):GetChild(0),
			player = slot0.tfCutIn:Find("player"):GetChild(0)
		}

		setActive(slot0.tfCutIn, false)
	end
end

slot0_0.SwitchDayNight = function(slot0, slot1)
	slot0:emit(Dorm3dLightingSystem.APPLY_DAY_NIGHT, slot1)
end

slot0_0.ResetSceneStructure = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = nil

	table.IpairsCArray(slot1:GetRootGameObjects(), function (slot0, slot1)
		if slot1.name == "Furnitures" then
			slot2_1 = tf(slot1)

			eachChild(slot2_1, function (slot0)
				local slot1, slot2, slot3, slot4
				slot1 = slot0:Find("FreeLook Camera")

				if slot1 then
					setActive(slot1, false)
				end

				slot2 = slot0:Find("RoleWatch Camera")

				if slot2 then
					setActive(slot2, false)
				end

				slot3 = slot0:Find("IKCamera")

				if slot3 then
					setActive(slot3, false)
				end

				slot4 = slot0:GetComponent(typeof(UnityEngine.Collider))

				if not slot4 then
					return
				end

				slot4.enabled = false
			end)
		end
	end)
	assert(slot2_1, "Missing Furnitures root in Dorm3D base scene")

	slot0_1.posConfigRoot = slot2_1
	slot0_1.zoneByName = {}
	slot0_1.ikPointByName = {}

	eachChild(slot0_1.posConfigRoot, function (slot0)
		local slot1
		slot1 = slot0.name;
		(string.match(slot1, "^Pos%d+$") and slot0_1.ikPointByName or slot0_1.zoneByName)[slot1] = slot0
	end)
end

slot0_0.SetFloatEnable = function(slot0, slot1)
	slot0.enableFloatUpdate = slot1

	if slot1 then
		slot0:UpdateFloatPosition()
	end
end

slot0_0.UpdateFloatPosition = function(slot0)
	setLocalPosition(slot0.rtFloatPage:Find("lady"), slot0:GetLocalPosition(slot0:GetScreenPosition(slot0:GetCurrentLadyEnv().ladyHeadCenter.position + Vector3(0, 0.2, 0)), slot0.rtFloatPage))
end

slot0_0.LoadCharacter = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1.ladyDict = {}
	slot0_1.skinDict = {}
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1) do
		table.insert(slot3, function (slot0)
			slot0_1:LoadSingleCharacter(slot8_1, slot0)
		end)
	end

	parallelAsync(slot3, slot2)
end

slot0_0.LoadCharacterAdditionally = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1) do
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadSingleCharacter(slot8_1, function ()
				slot0_1:InitCharacter(slot0_1.ladyDict[slot8_1], slot8_1)
				slot0_2()
			end)
		end)
	end

	parallelAsync(slot3, slot2)
end

slot0_0.LoadSingleCharacter = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot8, slot4_1, slot6_1, slot9_1, slot7_1
	slot3 = {}
	slot4_1 = LadyEnv.New(slot0_1)
	slot0_1.ladyDict[slot1_1] = slot4_1
	slot5 = getProxy(ApartmentProxy):getApartment(slot1_1)
	slot6_1 = slot5:getConfig("asset_name")
	slot9_1 = slot0_1.room
	slot7_1 = slot5:GetSkinModelID(slot9_1:getConfig("tag"))
	slot9_1 = Dorm3dSkin.New({
		configId = slot7_1
	}):GetModelName()

	assert(slot9_1)
	table.insert(slot3, function (slot0)
		slot0_1.hxHelper:LoadMaterials(slot0_1.dormLoader, slot1_1, slot0)
	end)

	slot4_1.skinId = slot7_1
	slot4_1.skinIdList = {
		slot7_1
	}

	table.insert(slot3, function (slot0_2)
		slot0_1.dormLoader:GetPrefab(string.format("dorm3d/character/%s/prefabs/%s", slot6_1, slot9_1), "", true, function (slot0)
			slot0_1:MoveObjectToBaseScene(slot0)

			slot4_1.ladyGameObject = slot0
			slot0_1.skinDict[slot7_1] = {
				ladyGameObject = slot0
			}

			slot0_2()
		end)
	end)

	if slot0_1.room:isPersonalRoom() then
		for slot13, slot14_1 in ipairs(slot5:GetAllModelIds()) do
			if not table.contains(slot4_1.skinIdList, slot14_1) then
				slot8 = Dorm3dSkin.New({
					configId = slot14_1
				})

				if slot8:IsShow() or slot14_1 == 199033 then
					local slot16_1
					slot16_1 = string.format("dorm3d/character/%s/prefabs/%s", slot6_1, slot8:GetModelName())

					if checkABExist(slot16_1) then
						table.insert(slot4_1.skinIdList, slot14_1)
						table.insert(slot3, function (slot0_2)
							local slot1
							slot1 = slot0_1.dormLoader

							slot1:GetPrefab(slot16_1, "", true, function (slot0)
								slot0_1:MoveObjectToBaseScene(slot0)

								slot0_1.skinDict[slot14_1] = {
									ladyGameObject = slot0
								}
								GetComponent(slot0, "GraphOwner").enabled = false

								setActive(slot0, false)
								slot0_2()
							end)
						end)
					end
				end
			end
		end
	end

	if slot0_1.contextData.pendingDic[slot1_1] then
		local slot10_1
		slot10_1 = pg.dorm3d_welcome[slot0_1.contextData.pendingDic[slot1_1]]

		if slot10_1.item_prefab ~= "" then
			table.insert(slot3, function (slot0_2)
				local slot2
				slot2 = slot0_1.dormLoader

				slot2:GetPrefab(string.lower("dorm3d/furniture/item/" .. slot10_1.item_prefab), "", true, function (slot0)
					slot0_1:MoveObjectToBaseScene(slot0)

					slot4_1.tfPendintItem = slot0.transform

					setActive(slot0, false)
					slot0_2()
				end)
			end)
		end
	end

	parallelAsync(slot3, slot2)
end

slot0_0.HXCharacter = function(slot0, slot1, slot2)
	slot0.hxHelper:Apply(slot1, slot2)
end

slot0_0.InitHolyLight = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.ladyDict) do
		table.insert(slot1, slot6.lady)
	end

	Dorm3dHxHelper.ShowHolyLight(slot1, slot0.holyLightRoot, true)
end

slot0_0.InitCharacter = function(slot0, slot1, slot2)
	slot1:InitCharacter(slot2)
	Dorm3dHxHelper.HideCharacterPart(slot1.lady)
	slot0:HXCharacter(slot1.lady, slot1.skinId)
	slot0:SetLadyActiveZone(slot2, slot0:GetLadyBaseZone(slot2))
	slot0:ChangeCharacterPosition(slot1)
end

slot0_0.SetCameraLady = function(slot0, slot1)
	slot0.cameraAim2.LookAt = slot1.ladyInterestRoot
	slot0.cameras[slot0_0.CAMERA.TALK].Follow = slot1.ladyInterestRoot
	slot0.cameras[slot0_0.CAMERA.TALK].LookAt = slot1.ladyInterestRoot
	slot0.cameraGift.Follow = slot0.ladyInterest
	slot0.cameraGift.LookAt = slot0.ladyInterest
	slot0.cameraRole2.LookAt = slot1.ladyInterestRoot
	slot0.cameras[slot0_0.CAMERA.PHOTO].Follow = slot0.ladyInterest
	slot0.cameras[slot0_0.CAMERA.PHOTO].LookAt = slot0.ladyInterest
end

slot0_0.initNodeCanvas = function(slot0_1)
	local slot1, slot2
	slot1 = pg.NodeCanvasMgr.GetInstance()

	slot1:Active()
	slot1:RegisterFunc("DistanceTrigger", function (slot0)
		slot0_1:emit(slot0_0.DISTANCE_TRIGGER, slot0, slot0_1.ladyDict[slot0].dis)
	end)
	slot1:RegisterFunc("ShortWaitAction", function (slot0)
		slot0_1:DoShortWait(slot0)
	end)
	slot1:RegisterFunc("WatchShortWaitAction", function (slot0)
		slot0_1:DoShortWait(slot0)
	end)
	slot1:RegisterFunc("WalkDistanceTrigger", function (slot0)
		slot0_1:emit(slot0_0.WALK_DISTANCE_TRIGGER, slot0, slot0_1.ladyDict[slot0].dis)
	end)
	slot1:RegisterFunc("ChangeWatch", function (slot0)
		slot0_1:emit(slot0_0.CHANGE_WATCH, slot0)
	end)

	if IsNil(NodeCanvas.Framework.GlobalBlackboard.Find(slot0_0.GLOBAL_BLACKBOARD_NAME)) then
		slot2 = GameObject.New(slot0_0.GLOBAL_BLACKBOARD_NAME):AddComponent(typeof(NodeCanvas.Framework.GlobalBlackboard))
	end

	slot0_1.globalBlackboard = slot2

	slot0_1:SetGlobalBlackboardValue("currentZone", slot0_1.contextData.currentZoneNodeName)
	slot0_1:SetGlobalBlackboardValue("inTimeline", false)
end

slot0_0.SetGlobalBlackboardValue = function(slot0, slot1, slot2)
	if IsNil(slot0.globalBlackboard) then
		return
	end

	pg.NodeCanvasMgr.GetInstance():SetBlackboradValue(slot1, slot2, slot0.globalBlackboard)
end

slot0_0.SetAllBlackbloardValue = function(slot0, slot1, slot2)
	slot0[slot1] = slot2

	for slot6, slot7 in pairs(slot0.ladyDict) do
		slot0:SetBlackboardValue(slot7, slot1, slot2)
	end
end

slot0_0.SetBlackboardValue = function(slot0, slot1, slot2, slot3)
	slot1:SetBlackboardValue(slot2, slot3)
end

slot0_0.GetBlackboardValue = function(slot0, slot1, slot2)
	return slot1:GetBlackboardValue(slot2)
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot1_1 = -21.6 / Screen.height
	slot0_1.joystickDelta = Vector2.zero
	slot0_1.joystickTimer = FrameTimer.New(function ()
		local slot0, slot1, slot2, slot3
		slot0 = slot0_1.joystickDelta * slot1_1
		slot1 = slot0.x
		slot2 = slot0.y

		slot3 = function(slot0, slot1, slot2)
			slot3 = slot0[slot1]
			slot3.m_InputAxisValue = slot2
			slot0[slot1] = slot3
		end

		if slot0_1.surroudCamera and not slot0_1.pinchMode then
			slot3(slot0_1.surroudCamera, "m_XAxis", slot1)
			slot3(slot0_1.surroudCamera, "m_YAxis", slot2)
		elseif slot0_1.furniturePOV and slot0_1.cameras[slot0_0.CAMERA.FURNITURE_WATCH] and isActive(slot0_1.cameras[slot0_0.CAMERA.FURNITURE_WATCH]) then
			slot3(slot0_1.furniturePOV, "m_HorizontalAxis", slot1)
			slot3(slot0_1.furniturePOV, "m_VerticalAxis", slot2)
		end

		slot0_1.joystickDelta = Vector2.zero
	end, 1, -1)
	slot2_1 = slot0_1.joystickTimer

	slot2_1:Start()

	slot2_1 = 1.75
	slot0_1.moveStickTimer = FrameTimer.New(function ()
		local slot1, slot2, slot3, slot5, slot6, slot7
		if not slot0_1.moveStickDraging then
			return
		end

		slot1 = 200
		slot2 = (slot0_1.moveStickPosition - slot0_1.moveStickOrigin):ClampMagnitude(slot1)
		slot3 = slot2 / slot1
		slot0_1.moveStickPosition = slot0_1.moveStickOrigin + slot2
		slot5 = slot0_1.mainCameraTF:TransformDirection(Vector3.New(slot3.x, 0, slot3.y))
		slot5.y = 0
		slot5 = slot5:Normalize()

		slot5:Mul(slot2_1)

		if isActive(slot0_1.cameras[slot0_0.CAMERA.POV]) then
			slot0_1.playerController:SimpleMove(slot5)

			slot0_1.tweenFOV = true
		elseif isActive(slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE]) then
			slot6 = slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE]
			slot6 = slot6:GetComponent(typeof(UnityEngine.CharacterController))

			slot6:Move(slot5 * Time.deltaTime)

			slot7 = slot0_1

			slot7:emit(Dorm3dPhotoMediator.CAMERA_STICK_MOVE, slot3:Normalize())
			onNextTick(function ()
				local slot1
				slot1 = slot0_1:GetRestritedHeightRange()

				slot0_1:emit(Dorm3dPhotoMediator.CAMERA_LIFT_CHANGED, math.InverseLerp(slot1[1], slot1[2], slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE].position.y))
			end)
		end
	end, 1, -1)
	slot3_1 = slot0_1.moveStickTimer

	slot3_1:Start()

	slot0_1.pinchMode = false
	slot0_1.pinchSize = 0
	slot0_1.pinchValue = 1
	slot0_1.pinchNodeOrder = 1
	slot3_1 = GlobalClickEventMgr.Inst

	slot3_1:AddBeginPinchFunc(function (slot0, slot1)
		if slot0_1.surroudCamera and isActive(slot0_1.surroudCamera) then
			slot0_1.pinchMode = true
			slot0_1.pinchSize = (slot0 - slot1):Magnitude()
			slot0_1.pinchNodeOrder = slot1.x < slot0.x and -1 or 1

			return
		end

		if isActive(slot0_1.cameras[slot0_0.CAMERA.POV]) then
			if (slot0 - slot1):Magnitude() < Screen.height * 0.5 then
				slot0_1.pinchMode = true
				slot0_1.pinchSize = (slot0 - slot1):Magnitude()
				slot0_1.pinchNodeOrder = slot1.x < slot0.x and -1 or 1
			end

			return
		end
	end)

	slot3_1 = 0.01

	if IsUnityEditor then
		slot3_1 = 0.1
	end

	slot3_1 = slot3_1 * 1080 / Screen.height

	GlobalClickEventMgr.Inst:AddPinchFunc(function (slot0, slot1)
		local slot2, slot3
		if not slot0_1.pinchMode then
			return
		end

		slot2 = (slot0 - slot1):Magnitude()
		slot3 = (slot0_1.pinchSize - slot2) * slot3_1 * slot0_1.pinchNodeOrder * (slot1.x < slot0.x and -1 or 1)

		if isActive(slot0_1.cameras[slot0_0.CAMERA.POV]) then
			slot0_1.pinchValue = math.clamp(slot0_1.pinchValue + slot3, 0.5, 1)
			slot0_1.pinchSize = slot2

			slot0_1:SetPOVFOV(slot0_1.POVOriginalFOV * slot0_1.pinchValue)

			slot0_1.tweenFOV = nil

			return
		end

		if isActive(slot0_1.surroudCamera) and slot0_1.surroudCamera == slot0_1.cameras[slot0_0.CAMERA.PHOTO] then
			slot0_1:SetPinchValue(math.clamp(slot0_1.pinchValue + slot3, 0.5, 1))

			slot0_1.pinchSize = slot2

			return
		end
	end)
	GlobalClickEventMgr.Inst:AddEndPinchFunc(function ()
		slot0_1.pinchMode = false
		slot0_1.pinchSize = 0
	end)

	slot0_1.cameraBlendCallbacks = {}
	slot0_1.activeCMCamera = nil

	slot0_1.camBrainEvenetHandler.OnBlendStarted = function(slot0)
		if slot0_1.activeCMCamera then
			slot0_1:OnCameraBlendFinished(slot0_1.activeCMCamera)
		end

		slot0_1.activeCMCamera = slot0_1.camBrain.ActiveVirtualCamera
	end

	slot0_1.camBrainEvenetHandler.OnBlendFinished = function(slot0)
		slot0_1.activeCMCamera = nil

		slot0_1:OnCameraBlendFinished(slot0)
	end

	slot0_1.expressionDict = {}

	slot0_1:OverlayPanel(slot0_1.blockLayer)
	slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.POV])
	slot0_1:InitExtraSystem()

	slot4_1, slot5_1 = nil
	slot6_1 = slot0_1.resumeCallback

	slot0_1.resumeCallback = function()
		slot5_1 = true

		if slot4_1 then
			existCall(slot6_1)
		end
	end

	slot0_1:RefreshSlots(nil, function ()
		slot4_1 = true

		if slot5_1 then
			existCall(slot6_1)
		end
	end)

	slot0_1.updateHandler = UpdateBeat:CreateListener(function ()
		xpcall(function ()
			slot0_1:Update()
		end, function (...)
			errorMsg(debug.traceback(...))
		end)
	end)

	UpdateBeat:AddListener(slot0_1.updateHandler)
end

slot0_0.InitData = function(slot0)
	local slot1, slot2
	if not slot0.contextData.ladyZone then
		slot0.contextData.ladyZone = {}
		slot1 = nil
		slot2 = slot0.room:getConfig("default_zone")

		for slot6, slot7 in ipairs(slot2) do
			slot0.contextData.ladyZone[slot7[1]] = slot7[2]

			if table.contains(slot0.contextData.groupIds, slot7[1]) then
				slot1 = slot1 or slot0.contextData.ladyZone[slot7[1]]
			end
		end

		slot0.contextData.currentZoneNodeName = slot1 or slot2[1][2]
	end

	slot2 = slot0.room
	slot0.zoneDatas = _.select(slot2:GetZones(), function (slot0)
		return not slot0:IsGlobal()
	end)
	slot0.ladyActiveZone = {}
	slot0.activeLady = {}
end

slot0_0.Update = function(slot0)
	slot0.raycastCamera.fieldOfView = slot0.mainCameraTF:GetComponent(typeof(Camera)).fieldOfView

	if slot0.tweenFOV then
		slot0.pinchValue = Mathf.Lerp(slot0.pinchValue, 1, Damp(1, 1, Time.deltaTime))

		slot0:SetPOVFOV(slot0.POVOriginalFOV * slot0.pinchValue)

		if slot0.pinchValue > 0.99 then
			slot0.tweenFOV = nil
		end
	end

	if isActive(slot0.cameras[slot0_0.CAMERA.POV]) then
		slot0:TriggerLadyDistance()
	end

	if slot0.enableFloatUpdate then
		slot0:UpdateFloatPosition()
	end

	slot0:CheckInSector()

	if slot0.systemManager then
		slot0.systemManager:Update(Time.deltaTime)
	end
end

slot0_0.CheckInSector = function(slot0)
	local slot1, slot7
	if not isActive(slot0.cameras[slot0_0.CAMERA.POV]) then
		return
	end

	slot1 = slot0.mainCameraTF.position

	for slot5, slot6 in pairs(slot0.ladyDict) do
		if slot6.lady then
			slot7 = tobool(slot0.activeLady[slot5])

			if slot7 ~= tobool(slot0_0.IsPointInSector({
				Radius = 2,
				Angle = 120,
				Position = slot6.lady.position,
				Rotation = slot6.lady.rotation
			}, slot1)) then
				slot0.activeLady[slot5] = not slot7

				slot0:emit(slot0_0.ON_ENTER_SECTOR, slot5)
			end
		end
	end
end

slot0_0.TriggerLadyDistance = function(slot0)
	for slot4, slot5 in pairs(slot0.ladyDict) do
		if slot5.lady then
			slot5.dis = (slot5.lady.position - slot0.player.position).magnitude

			if slot5.dis < (slot0:GetBlackboardValue(slot5, "inPending") and slot0_0.POV_PENDING_CLOSE_DISTANCE or slot0_0.POV_CLOSE_DISTANCE) ~= slot0:GetBlackboardValue(slot5, "inDistance") then
				slot0:SetBlackboardValue(slot5, "inDistance", slot5.dis < slot0_0.POV_CLOSE_DISTANCE)
				slot0:emit(slot0_0.ON_CHANGE_DISTANCE, slot4, slot5.dis < slot0_0.POV_CLOSE_DISTANCE)
			end
		end
	end
end

slot0_0.OnStickMove = function(slot0, slot1)
	slot0.joystickDelta = slot1
end

slot0_0.SetPinchValue = function(slot0, slot1)
	slot0.pinchValue = slot1

	slot0:SetCameraObrits()
end

slot0_0.GetPOVFOV = function(slot0)
	return ReflectionHelp.RefGetField(typeof("Cinemachine.LensSettings"), "FieldOfView", slot0.cameras[slot0_0.CAMERA.POV].m_Lens)
end

slot0_0.SetPOVFOV = function(slot0, slot1)
	local slot2
	slot2 = slot0.cameras[slot0_0.CAMERA.POV].m_Lens

	ReflectionHelp.RefSetField(typeof("Cinemachine.LensSettings"), "FieldOfView", slot2, slot1)

	slot0.cameras[slot0_0.CAMERA.POV].m_Lens = slot2
end

slot0_0.RefreshSlots = function(slot0, slot1, slot2)
	slot0:emit(FurnitureSystem.REFRESH_SLOTS, slot1, slot2)
end

slot0_0.RefreshSlotsEmpty = function(slot0, slot1)
	slot0:emit(FurnitureSystem.REFRESH_SLOTS_EMPTY, slot1)
end

slot0_0.CheckSceneItemActiveByPath = function(slot0, slot1)
	return slot0:CheckSceneItemActive(slot0:GetSceneItem(slot1))
end

slot0_0.CheckSceneItemActive = function(slot0, slot1)
	slot2 = slot0:GetExtraSystem(FurnitureSystem)

	assert(slot2, "FurnitureSystem is not initialized")

	return slot2:CheckSceneItemActive(slot1)
end

slot0_0.ChangeCharacterPosition = function(slot0, slot1)
	slot0:ResetCharPoint(slot1, slot0:GetLadyActiveZone(slot0:GetBlackboardValue(slot1, "groupId")))
	slot0:SyncInterestTransform(slot1)
end

slot0_0.SyncCurrentInterestTransform = function(slot0)
	slot0:SyncInterestTransform(slot0:GetCurrentLadyEnv())
end

slot0_0.SyncInterestTransform = function(slot0, slot1)
	slot0.ladyInterest.position = slot1.ladyInterestRoot.position
	slot0.ladyInterest.rotation = slot1.ladyInterestRoot.rotation
end

slot0_0.SyncInterestTransformByTf = function(slot0, slot1)
	slot0.ladyInterest.position = slot1.position
	slot0.ladyInterest.rotation = slot1.rotation
end

slot0_0.ChangePlayerPosition = function(slot0, slot1)
	local slot2, slot5, slot8
	slot1 = slot1 or slot0.contextData.currentZoneNodeName
	slot2 = slot0.zoneByName[slot1]
	slot2 = slot2 or slot0.ikPointByName[slot1]
	slot0.player.position = slot2:Find("PlayerPoint").position
	slot0.cameras[slot0_0.CAMERA.POV].transform.position = slot0.playerEye.position
	slot5 = Quaternion.LookRotation(slot0.ladyInterest.position - slot0.playerEye.position).eulerAngles
	slot8 = slot0.compPovAim.m_HorizontalAxis
	slot8.Value = slot0:GetNearestAngle(slot5.y, slot8.m_MinValue, slot8.m_MaxValue)
	slot0.compPovAim.m_HorizontalAxis = slot8
	slot8 = slot0.compPovAim.m_VerticalAxis
	slot8.Value = slot5.x
	slot0.compPovAim.m_VerticalAxis = slot8
end

slot0_0.GetCurrentZoneNodeName = function(slot0)
	return slot0.contextData.currentZoneNodeName
end

slot0_0.GetLadyBaseZone = function(slot0, slot1)
	return slot0.contextData.ladyZone[slot1]
end

slot0_0.GetLadyActiveZone = function(slot0, slot1)
	return slot0.ladyActiveZone[slot1] or slot0:GetLadyBaseZone(slot1)
end

slot0_0.SetLadyActiveZone = function(slot0, slot1, slot2)
	slot0.ladyActiveZone[slot1] = slot2 or slot0:GetLadyBaseZone(slot1)
end

slot0_0.GetZoneByName = function(slot0, slot1)
	return slot0.zoneByName[slot1]
end

slot0_0.GetIKPointByName = function(slot0, slot1)
	return slot0.ikPointByName[slot1]
end

slot0_0.GetSlotByID = function(slot0, slot1)
	slot2 = slot0:GetExtraSystem(FurnitureSystem)

	assert(slot2, "FurnitureSystem is not initialized")

	return slot2:GetSlotByID(slot1)
end

slot0_0.GetScreenPosition = function(slot0, slot1, slot2)
	local slot3
	slot3 = (slot2 or slot0.raycastCamera):WorldToScreenPoint(slot1)

	if slot3.z < 0 then
		slot3.x = slot3.x + (slot3.x < 0 and -1 or 1) * Screen.width
		slot3.y = slot3.y + (slot3.y < 0 and -1 or 1) * Screen.height
		slot3.z = -slot3.z
	end

	return slot3
end

slot0_0.GetLocalPosition = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot2, slot1, pg.UIMgr.GetInstance().uiCameraComp)
end

slot0_0.GetModelRoot = function(slot0)
	return slot0.modelRoot
end

slot0_0.ShiftZoneSafe = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if slot0_1.room:isPersonalRoom() and not slot0_1:GetBlackboardValue(slot0_1:GetCurrentLadyEnv(), "inPending") then
		table.insert(slot2, function (slot0)
			slot0_1:OutOfLazy(slot0_1.apartment:GetConfigID(), slot0)
		end)
	end

	table.insert(slot2, function (slot0)
		slot0_1:ShiftZone(slot1_1, slot0)
	end)
	seriesAsync(slot2, function ()
		slot0_1:CheckQueue()
	end)
end

slot0_0.ShiftZone = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1:GetZoneByName(slot1)

	if not slot3_1 then
		errorMsg(slot1 .. " Not Find")
		existCall(slot2)

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_0.SHOW_BLOCK)
			slot0_1:ShowBlackScreen(true, slot0)
		end,
		function (slot0_2)
			local slot1, slot3
			if slot0_1.shiftLady or slot0_1.room:isPersonalRoom() then
				local slot2_2
				slot1 = slot0_1.shiftLady
				slot1 = slot1 or slot0_1.apartment:GetConfigID()
				slot0_1.shiftLady = nil
				slot0_1.contextData.ladyZone[slot1] = slot3_1.name
				slot2_2 = slot0_1.ladyDict[slot1]

				slot0_1:SetLadyActiveZone(slot1, slot0_1:GetLadyBaseZone(slot1))

				if slot0_1:GetBlackboardValue(slot2_2, "inPending") then
					slot3 = slot0_1

					slot3:SetOutPending(slot2_2)

					slot3 = slot0_1

					slot3:SwitchAnim(slot2_2, slot0_0.ANIM.IDLE)
					onNextTick(function ()
						slot0_1:ChangeCharacterPosition(slot2_2)
						slot0_2()
					end)
				else
					slot0_1:ChangeCharacterPosition(slot2_2)
					slot0_2()
				end

				return
			end

			slot0_2()
		end,
		function (slot0)
			slot0_1.contextData.currentZoneNodeName = slot3_1.name

			slot0_1:SetGlobalBlackboardValue("currentZone", slot3_1.name)

			if SlideExtraSystem.IsOpen(slot0_1.room) and slot0_1.contextData.currentZoneNodeName == SlideConst.SLIDE_ZONE then
				slot0_1:SyncInterestTransformByTf(slot3_1.transform:Find("StayPoint"))
			elseif not slot0_1.apartment then
				for slot4, slot5 in pairs(slot0_1.ladyDict) do
					if slot0_1:GetLadyBaseZone(slot4) == slot0_1.contextData.currentZoneNodeName then
						slot0_1:SyncInterestTransform(slot5)

						break
					end
				end
			end

			slot0_1:ChangePlayerPosition()
			slot0_1:TriggerLadyDistance()
			slot0_1:CheckInSector()
			slot0()
		end,
		function (slot0)
			slot0_1:UpdateZoneList()
			slot0_1:ShowBlackScreen(false, slot0)
		end,
		function (slot0)
			slot0_1:emit(slot0_0.HIDE_BLOCK)
			slot0()
		end
	}, slot2)
end

slot0_0.ActiveCamera = function(slot0, slot1_1)
	table.Foreach(slot0.cameras, function (slot0, slot1)
		setActive(slot1, slot1 == slot1_1)
	end)

	if isActive(slot1_1) then
		slot0:OnCameraBlendFinished(slot1_1)
	end
end

slot0_0.ActiveCameraByName = function(slot0, slot1)
	local slot2
	slot2 = slot0.cameraRoot:Find(slot1)

	assert(slot2, "ActiveCameraByName: " .. slot1 .. " not found")
	table.Foreach(slot0.cameras, function (slot0, slot1)
		setActive(slot1, false)
	end)
	setActive(slot2, true)

	slot0.cameras[slot0_0.CAMERA.CUSTOM] = slot2:GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))
end

slot0_0.ShowBlackScreen = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1.blackSceneInfo
	slot3 = slot3 or {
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

slot0_0.RegisterOrbits = function(slot0_1, slot1)
	local slot3
	slot0_1 = slot0_1.scene
	slot0_1.orbits = {
		original = slot1.m_Orbits
	}
	slot3 = _.range(3)
	slot0_1.orbits.current = slot3:map(function (slot0)
		local slot1
		slot1 = slot0_1.orbits.original[slot0 - 1]

		return Cinemachine.CinemachineFreeLook.Orbit.New(slot1.m_Height, slot1.m_Radius)
	end)
	slot0_1.surroudCamera = slot1
end

slot0_0.SetCameraObrits = function(slot0)
	local slot1
	slot0 = slot0.scene
	slot1 = slot0.surroudCamera

	if not slot1 then
		return
	end

	slot2 = slot0.orbits.original[1]

	for slot6 = 0, #slot0.orbits.current - 1 do
		slot7 = slot0.orbits.current[slot6 + 1]
		slot8 = slot0.orbits.original[slot6]
		slot7.m_Height = math.lerp(slot2.m_Height, slot8.m_Height, slot0.pinchValue)
		slot7.m_Radius = slot8.m_Radius * slot0.pinchValue
	end

	slot1.m_Orbits = slot0.orbits.current
end

slot0_0.RevertCameraOrbit = function(slot0)
	local slot1
	slot0 = slot0.scene
	slot1 = slot0.surroudCamera

	if not slot1 then
		return
	end

	for slot5 = 0, #slot0.orbits.current - 1 do
		slot6 = slot0.orbits.current[slot5 + 1]
		slot7 = slot0.orbits.original[slot5]
		slot6.m_Height = slot7.m_Height
		slot6.m_Radius = slot7.m_Radius
	end

	slot1.m_Orbits = slot0.orbits.current
	slot0.surroudCamera = nil
end

slot0_0.ActiveStateCamera = function(slot0_1, slot1_1, slot2)
	local slot4, slot3_1
	slot3_1 = {}

	slot3_1.base = function(slot0)
		slot0_1:RegisterCameraBlendFinished(slot0_1.cameras[slot0_0.CAMERA.POV], slot0)
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.POV])
	end

	slot3_1.watch = function(slot0)
		assert(slot0_1.apartment)
		slot0_1:SyncInterestTransform(slot0_1:GetCurrentLadyEnv())
		slot0_1:SetCameraLady(slot0_1:GetCurrentLadyEnv())
		slot0_1:RegisterCameraBlendFinished(slot0_1.cameras[slot0_0.CAMERA.ROLE], slot0)
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.ROLE])
	end

	slot3_1.walk = function(slot0)
		slot0_1:RegisterCameraBlendFinished(slot0_1.cameras[slot0_0.CAMERA.POV], slot0)
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.POV])
	end

	slot3_1.ik = function(slot0)
		slot0()
	end

	slot3_1.gift = function(slot0)
		assert(slot0_1.apartment)
		slot0_1:SetCameraLady(slot0_1:GetCurrentLadyEnv())
		slot0_1:RegisterCameraBlendFinished(slot0_1.cameras[slot0_0.CAMERA.GIFT], slot0)
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.GIFT])
	end

	slot3_1.standby = function(slot0)
		assert(slot0_1.apartment)
		slot0_1:SetCameraLady(slot0_1:GetCurrentLadyEnv())

		slot0_1.cameras[slot0_0.CAMERA.ROLE2].transform.position = slot0_1.cameraRole.transform.position

		slot0_1:RegisterCameraBlendFinished(slot0_1.cameras[slot0_0.CAMERA.ROLE2], slot0)
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.ROLE2])
	end

	slot3_1.talk = function(slot0)
		assert(slot0_1.apartment)
		slot0_1:SetCameraLady(slot0_1:GetCurrentLadyEnv())
		slot0_1:SyncInterestTransform(slot0_1:GetCurrentLadyEnv())
		slot0_1:RegisterCameraBlendFinished(slot0_1.cameras[slot0_0.CAMERA.TALK], slot0)
		slot0_1:ActiveCamera(slot0_1.cameras[slot0_0.CAMERA.TALK])
	end

	slot4 = {}

	table.insert(slot4, function (slot0)
		switch(slot1_1, slot3_1, slot0, slot0)
	end)
	seriesAsync(slot4, slot2)
end

slot0_0.GetSceneItem = function(slot0, slot1)
	local slot2
	slot2 = nil

	if string.find(slot1, "FurnitureSlots/") == 1 then
		slot1 = string.gsub(slot1, "^FurnitureSlots/", "", 1)
		slot2 = slot0.slotRoot:Find(slot1)
	else
		slot2 = slot0.modelRoot:Find(slot1)
	end

	if not slot2 then
		warning(string.format("Missing scene item path: %s", slot1))
	end

	return slot2
end

slot0_0.SetSceneAnimSpeed = function(slot0_1, slot1, slot2_1)
	table.Ipairs(slot1 or {}, function (slot0, slot1)
		if slot0_1.sceneAnimatorDict[slot1] then
			slot0_1.sceneAnimatorDict[slot1].animator.speed = slot2_1
		end
	end)
end

slot0_0.SetExtraAnimSpeed = function(slot0_1, slot1, slot2_1)
	table.Ipairs(slot1 or {}, function (slot0, slot1)
		local slot2
		slot2 = slot1[1]

		if slot0_1.extraItems and slot0_1.extraItems[slot2] then
			slot0_1.extraItems[slot2].trans:GetComponent(typeof(Animator)).speed = slot2_1
		end
	end)
end

slot0_0.PlayEnterSceneAnim = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	slot3_1 = slot3_1 or 1
	slot4_1 = {}

	if slot1 and #slot1 > 0 then
		table.Ipairs(slot1, function (slot0, slot1)
			slot0_1:PlaySceneItemAnim(slot1[1], slot1[2], slot2_1)
			slot0_1:SetSceneAnimSpeed({
				slot1[1]
			}, slot3_1)
			table.insert(slot4_1, slot1[1])
		end)
	end

	slot0_1:ResetSceneItemAnimators(slot4_1)
end

slot0_0.PlayEnterExtraItem = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5_1
	slot3_1 = slot3_1 or 1
	slot5_1 = {}

	if slot2 and #slot2 > 0 then
		table.Ipairs(slot2, function (slot0, slot1)
			slot0_1:LoadCharacterExtraItem(slot1_1, slot1[1], slot1[2], slot1[3] and Vector3.New(unpack(slot1[3])), slot1[4] and Quaternion.Euler(unpack(slot1[4])), #slot1 > 4 and slot1[5] or nil, slot3_1, slot4_1)
			table.insert(slot5_1, slot1[1])
		end)
	end

	slot0_1:ResetCharacterExtraItem(slot5_1)
end

slot0_0.HideSceneItem = function(slot0_1, slot1)
	if slot1 and #slot1 > 0 then
		if slot0_1.tempHideSceneItems and #slot0_1.tempHideSceneItems > 0 then
			slot0_1:ResetTempHideSceneItems(slot1)
		end

		slot0_1.tempHideSceneItems = {}

		table.Ipairs(slot1, function (slot0, slot1)
			setActive(slot0_1:GetSceneItem(slot1), false)
			table.insert(slot0_1.tempHideSceneItems, slot1)
		end)
	end
end

slot0_0.ResetTempHideSceneItems = function(slot0_1, slot1_1)
	slot1_1 = slot1_1 or {}

	if slot0_1.tempHideSceneItems and #slot0_1.tempHideSceneItems > 0 then
		table.Ipairs(slot0_1.tempHideSceneItems, function (slot0, slot1)
			if table.contains(slot1_1, slot1) then
				return
			end

			setActive(slot0_1:GetSceneItem(slot1), true)
		end)

		slot0_1.tempHideSceneItems = nil
	end
end

slot0_0.EnableCurrentHeadIK = function(slot0, slot1)
	slot0:EnableHeadIK(slot0:GetCurrentLadyEnv(), slot1)
end

slot0_0.EnableHeadIK = function(slot0, slot1, slot2)
	slot1.ladyHeadIKComp.enableIk = slot2
end

slot0_0.SettingHeadAimIK = function(slot0, slot1, slot2_1, slot3)
	local slot6, slot4_1
	slot4_1 = nil

	if slot2_1[1] == 0 then
		slot0:EnableHeadIK(slot1, false)

		return
	elseif slot2_1[1] == 1 then
		slot0:EnableHeadIK(slot1, true)

		slot4_1 = slot0.mainCameraTF:Find("AimTarget")
	elseif slot2_1[1] == 2 then
		slot0:EnableHeadIK(slot1, true)

		slot6 = slot1.lady

		table.IpairsCArray(slot6:GetComponentsInChildren(typeof(Transform), true), function (slot0, slot1)
			if slot1.name ~= slot2_1[2] then
				return
			end

			slot4_1 = slot1
		end)
	end

	slot1.ladyHeadIKComp.AimTarget = slot4_1

	if not slot3 and slot2_1[3] then
		slot1.ladyHeadIKComp.BodyWeight = slot2_1[3]
	end

	if not slot3 and slot2_1[4] then
		slot1.ladyHeadIKComp.HeadWeight = slot2_1[4]
	end
end

slot0_0.ResetHeadAimIK = function(slot0, slot1)
	slot0:EnableHeadIK(slot1, true)

	slot1.ladyHeadIKComp.AimTarget = slot0.mainCameraTF:Find("AimTarget")
	slot1.ladyHeadIKComp.HeadWeight = slot1.ladyHeadIKData.HeadWeight
	slot1.ladyHeadIKComp.BodyWeight = slot1.ladyHeadIKData.BodyWeight
end

slot0_0.HideCharacter = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.ladyDict) do
		if slot5 ~= slot1 then
			slot0:HideCharacterBylayer(slot6)
		end
	end
end

slot0_0.RevertCharacter = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.ladyDict) do
		if slot5 ~= slot1 then
			slot0:RevertCharacterBylayer(slot6)
		end
	end
end

slot0_0.HideCharacterBylayer = function(slot0, slot1)
	local slot3, slot8
	slot2 = "Bip001"
	slot3 = slot1.lady:Find("all")

	for slot7 = 0, slot3.childCount - 1 do
		slot8 = slot3:GetChild(slot7)

		if slot8.name ~= slot2 then
			pg.ViewUtils.SetLayer(slot8, Layer.UIHidden)
		end
	end

	if slot1.tfPendintItem then
		pg.ViewUtils.SetLayer(slot1.tfPendintItem, Layer.UIHidden)
	end

	if slot1.ladyWatchFloat then
		pg.ViewUtils.SetLayer(slot1.ladyWatchFloat, Layer.UIHidden)
	end

	Dorm3dHxHelper.SetModelHolyLightActive(slot1.lady, slot0.holyLightRoot, false)
end

slot0_0.RevertCharacterBylayer = function(slot0, slot1)
	local slot3, slot8
	slot2 = "Bip001"
	slot3 = slot1.lady:Find("all")

	for slot7 = 0, slot3.childCount - 1 do
		slot8 = slot3:GetChild(slot7)

		if slot8.name ~= slot2 then
			pg.ViewUtils.SetLayer(slot8, Layer.Character3D)
		end
	end

	if slot1.tfPendintItem then
		pg.ViewUtils.SetLayer(slot1.tfPendintItem, Layer.Default)
	end

	if slot1.ladyWatchFloat then
		pg.ViewUtils.SetLayer(slot1.ladyWatchFloat, Layer.Default)
	end

	Dorm3dHxHelper.SetModelHolyLightActive(slot1.lady, slot0.holyLightRoot, true)
end

slot0_0.EnterFurnitureWatchMode = function(slot0)
	slot0:SetAllBlackbloardValue("inLockLayer", true)
	slot0:EnableJoystick(true)
	slot0:HideCharacter()
end

slot0_0.ExitFurnitureWatchMode = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1:HideFurnitureSlots()

	slot2_1 = slot0_1.cameras[slot0_0.CAMERA.POV]

	seriesAsync({
		function (slot0)
			slot0_1.furniturePOV = nil

			slot0_1:EnableJoystick(false)
			slot0_1:emit(slot0_0.SHOW_BLOCK)
			slot0_1:ShowBlackScreen(true, slot0)
		end,
		function (slot0)
			existCall(slot1_1)
			slot0_1:RevertCharacter()
			slot0_1:SetAllBlackbloardValue("inLockLayer", false)
			slot0_1:RegisterCameraBlendFinished(slot2_1, slot0)
			slot0_1:ActiveCamera(slot2_1)
		end,
		function (slot0)
			slot0_1:ShowBlackScreen(false, slot0)
		end
	}, function ()
		slot0_1:emit(slot0_0.HIDE_BLOCK)
	end)
	slot0_1:RefreshSlots()
end

slot0_0.SwitchFurnitureZone = function(slot0, slot1)
	slot0:SwitchFurnitureCamera("FurnitureWatch" .. slot1:GetWatchCameraName())
end

slot0_0.SwitchFurnitureCamera = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1.cameraRoot:Find(slot1)

	if not slot2 then
		errorMsg(slot1 .. " Not Find Under CM Cameras")

		return
	end

	slot3 = slot2:GetComponent(typeof(Cinemachine.CinemachineVirtualCamera))

	if slot0_1.cameraFurnitureWatch and slot0_1.cameraFurnitureWatch ~= slot3 then
		slot0_1:UnRegisterCameraBlendFinished(slot0_1.cameraFurnitureWatch)
		setActive(slot0_1.cameraFurnitureWatch, false)
	end

	slot0_1.cameraFurnitureWatch = slot3
	slot0_1.cameras[slot0_0.CAMERA.FURNITURE_WATCH] = slot0_1.cameraFurnitureWatch
	slot0_1.furniturePOV = slot0_1.cameraFurnitureWatch:GetCinemachineComponent(Cinemachine.CinemachineCore.Stage.Aim)

	slot0_1:RegisterCameraBlendFinished(slot0_1.cameraFurnitureWatch, function ()
		slot0_1:emit(slot0_0.HIDE_BLOCK)
	end)
	slot0_1:emit(slot0_0.SHOW_BLOCK)
	slot0_1:ActiveCamera(slot0_1.cameraFurnitureWatch)
end

slot0_0.HideFurnitureSlots = function(slot0)
	slot0:emit(FurnitureSystem.HIDE_SLOTS)
end

slot0_0.DisplayFurnitureSlots = function(slot0, slot1)
	slot0:emit(FurnitureSystem.DISPLAY_SLOTS, slot1)
end

slot0_0.UpdateDisplaySlots = function(slot0, slot1)
	slot0:emit(FurnitureSystem.UPDATE_DISPLAY_SLOTS, slot1)
end

slot0_0.EnterPhotoMode = function(slot0_1, slot1_1, slot2_1)
	slot0_1:SetAllBlackbloardValue("inLockLayer", true)
	slot0_1:emit(slot0_0.ENABLE_SCENEBLOCK, true)
	seriesAsync({
		function (slot0)
			slot0_1:TempHideUI(true, slot0)
		end,
		function (slot0)
			slot0_1:ShowBlackScreen(true, slot0)
		end,
		function (slot0)
			local slot1, slot2, slot3, slot4
			slot1 = slot0_1.apartment:GetConfigID()
			slot2 = slot0_1.ladyDict[slot1]

			slot0_1:SwitchAnim(slot2, slot2_1)
			slot2.ladyAnimator:Update(0)
			slot0_1:ResetCharPoint(slot2, slot1_1:GetWatchCameraName())
			slot0_1:SyncInterestTransform(slot2)
			setActive(slot2.ladySafeCollider, true)
			slot0_1:HideCharacter(slot1)

			slot3 = slot0_1.cameras[slot0_0.CAMERA.PHOTO]
			slot4 = slot3.m_XAxis
			slot4.Value = 180
			slot3.m_XAxis = slot4
			slot4 = slot3.m_YAxis
			slot4.Value = 0.7
			slot3.m_YAxis = slot4
			slot0_1.pinchValue = 1

			slot0_1:RegisterOrbits(slot0_1.cameras[slot0_0.CAMERA.PHOTO])
			slot0_1:SetCameraObrits()
			setActive(slot0_1.restrictedBox, true)
			slot0_1:RegisterCameraBlendFinished(slot3, slot0)
			slot0_1:ActiveCamera(slot3)
		end,
		function (slot0)
			slot0_1:ShowBlackScreen(false, slot0)
		end
	}, function ()
		slot0_1:EnableJoystick(true)
	end)
end

slot0_0.ExitPhotoMode = function(slot0_1)
	slot0_1:emit(slot0_0.SHOW_BLOCK)
	slot0_1:EnableJoystick(false)
	seriesAsync({
		function (slot0)
			slot0_1:ShowBlackScreen(true, slot0)
		end,
		function (slot0)
			local slot2, slot1_2
			slot1_2 = slot0_1

			slot1_2:RevertCameraOrbit()

			slot1_2 = slot0_1
			slot1_2 = slot1_2:GetCurrentLadyEnv()
			slot2 = slot0_1

			slot2:SwitchAnim(slot1_2, slot0_0.ANIM.IDLE)
			setActive(slot1_2.ladySafeCollider, false)
			onNextTick(function ()
				slot0_1:ChangeCharacterPosition(slot1_2)
			end)

			if slot0_1.contextData.photoFreeMode then
				slot0_1:EnablePOVLayer(false)

				slot0_1.contextData.photoFreeMode = nil
			end

			setActive(slot0_1.restrictedBox, false)

			slot2 = slot0_1.cameras[slot0_0.CAMERA.POV]

			slot0_1:RegisterCameraBlendFinished(slot2, slot0)
			slot0_1:ActiveCamera(slot2)
		end,
		function (slot0)
			slot0_1:RevertCharacter(slot0_1.apartment:GetConfigID())
			slot0_1:ShowBlackScreen(false, slot0)
		end
	}, function ()
		slot0_1:RefreshSlots()
		slot0_1:SetAllBlackbloardValue("inLockLayer", false)
		slot0_1:emit(slot0_0.HIDE_BLOCK)
		slot0_1:emit(slot0_0.ENABLE_SCENEBLOCK, false)
		slot0_1:TempHideUI(false)
	end)
end

slot0_0.SwitchCameraZone = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1:emit(slot0_0.SHOW_BLOCK)
	seriesAsync({
		function (slot0)
			slot0_1:ShowBlackScreen(true, slot0)
		end,
		function (slot0_2)
			local slot2, slot1_2
			slot1_2 = slot0_1
			slot1_2 = slot1_2:GetCurrentLadyEnv()
			slot2 = slot0_1

			slot2:SwitchAnim(slot1_2, slot2_1)
			onNextTick(function ()
				local slot0
				slot0_1:ResetCharPoint(slot1_2, slot1_1:GetWatchCameraName())
				slot0_1:SyncInterestTransform(slot1_2)

				if slot0_1.contextData.photoFreeMode then
					slot0_1.camBrain.enabled = false
					slot0 = slot0_1

					slot0:SwitchPhotoCamera()

					slot0_1.camBrain.enabled = true

					onDelayTick(function ()
						slot0_1.camBrain.enabled = false

						slot0_1:SwitchPhotoCamera()

						slot0_1.camBrain.enabled = true
					end, 0.1)
				end

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:ShowBlackScreen(false, slot0)
		end
	}, function ()
		slot0_1:emit(slot0_0.HIDE_BLOCK)
		existCall(slot3_1)
	end)
end

slot0_0.SwitchPhotoCamera = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8
	if not slot0.contextData.photoFreeMode then
		slot0:EnableJoystick(false)
		slot0:EnablePOVLayer(true)

		slot2 = slot0.cameras[slot0_0.CAMERA.PHOTO_FREE]:Find("PhotoFree Camera"):GetComponent(typeof(Cinemachine.CinemachineVirtualCamera)):GetCinemachineComponent(Cinemachine.CinemachineCore.Stage.Aim)
		slot3 = slot0.mainCameraTF.rotation:ToEulerAngles()
		slot4 = slot2.m_HorizontalAxis
		slot4.Value = slot3.y
		slot2.m_HorizontalAxis = slot4
		slot5 = slot2.m_VerticalAxis
		slot5.Value = slot0:GetNearestAngle(slot3.x, slot5.m_MinValue, slot5.m_MaxValue)
		slot2.m_VerticalAxis = slot5
		slot6 = slot0.mainCameraTF.position
		slot7 = slot0:GetRestritedHeightRange()
		slot8 = math.InverseLerp(slot7[1], slot7[2], slot6.y)
		slot6.y = math.clamp(slot6.y, slot7[1], slot7[2])
		slot0.cameras[slot0_0.CAMERA.PHOTO_FREE].transform.position = slot6

		slot0:emit(Dorm3dPhotoMediator.CAMERA_LIFT_CHANGED, slot8)
		slot0:ActiveCamera(slot0.cameras[slot0_0.CAMERA.PHOTO_FREE])
	else
		slot0:EnableJoystick(true)
		slot0:EnablePOVLayer(false)
		slot0:ActiveCamera(slot0.cameras[slot0_0.CAMERA.PHOTO])
	end

	slot0.contextData.photoFreeMode = not slot0.contextData.photoFreeMode
end

slot0_0.SetPhotoCameraHeight = function(slot0_1, slot1)
	local slot3, slot5, slot2_1
	slot2_1 = slot0_1.cameras[slot0_0.CAMERA.PHOTO_FREE]
	slot3 = slot0_1:GetRestritedHeightRange()
	slot5 = slot2_1:GetComponent(typeof(UnityEngine.CharacterController))

	slot5:Move(Vector3.New(0, math.lerp(slot3[1], slot3[2], slot1) - slot2_1.position.y, 0))
	onNextTick(function ()
		local slot0
		slot0 = slot0_1:GetRestritedHeightRange()

		slot0_1:emit(Dorm3dPhotoMediator.CAMERA_LIFT_CHANGED, math.InverseLerp(slot0[1], slot0[2], slot2_1.position.y))
	end)
end

slot0_0.ResetPhotoCameraPosition = function(slot0)
	local slot1, slot2
	slot1 = slot0.cameras[slot0_0.CAMERA.PHOTO]
	slot2 = slot1.m_XAxis
	slot2.Value = 180
	slot1.m_XAxis = slot2
	slot2 = slot1.m_YAxis
	slot2.Value = 0.7
	slot1.m_YAxis = slot2
end

slot0_0.ResetCurrentCharPoint = function(slot0, slot1)
	slot0:ResetCharPoint(slot0:GetCurrentLadyEnv(), slot1)
end

slot0_0.ResetCharPoint = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.zoneByName[slot2]
	slot3 = slot3 or slot0.ikPointByName[slot2]
	slot4 = slot3:Find("StayPoint")
	slot1.lady.position = slot4.position
	slot1.lady.rotation = slot4.rotation
end

slot0_0.GetNearestAngle = function(slot0, slot1, slot2, slot3)
	if slot3 < slot2 then
		slot3 = slot3 + 360
	end

	if slot2 <= slot1 and slot1 <= slot3 then
		return slot1
	end

	slot4 = (slot2 + slot3) / 2

	return math.clamp(slot4 - Mathf.DeltaAngle(slot1, slot4), slot2, slot3)
end

slot0_0.PlayTimeline = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1, slot5_1, slot6_1
	slot3 = {}
	slot4_1 = slot0_1.dormSceneMgr.artSceneInfo

	if slot1_1.scene and slot1_1.sceneRoot then
		slot5_1 = slot1_1.scene .. "|" .. slot1_1.sceneRoot

		if not slot5_1 then
			slot5_1 = slot4_1
		end
	end

	slot6_1 = Dorm3dSceneMgr.IsSameSceneInfo(slot5_1, slot0_1.dormSceneMgr.sceneInfo)

	if slot0_1.waitForTimeline then
		table.insert(slot3, function (slot0)
			slot0_1.waitForTimeline = nil

			slot0_1.waitForTimeline()
			slot0()
		end)
	end

	table.insert(slot3, function (slot0)
		slot0_1:LoadTimelineScene(slot1_1.name, false, nil, slot0)
	end)
	table.insert(slot3, function (slot0)
		slot0_1:ChangeArtScene(slot5_1, slot0)
	end)
	table.insert(slot3, function (slot0)
		slot0_1:SetGlobalBlackboardValue("inTimeline", true)
		slot0()
	end)

	if slot6_1 then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:emit(FurnitureSystem.REFRESH_SLOTS_DEFAULT, function ()
				setActive(slot0_1.slotRoot, true)
				slot0_2()
			end)
		end)
	end

	table.insert(slot3, function (slot0_2)
		local slot2, slot1_2, slot4_2
		slot1_2 = Dorm3dHxHelper.GetTimelineMainCharacter()

		Dorm3dHxHelper.ShowHolyLight({
			slot1_2
		}, slot0_1.holyLightRoot)

		slot2 = GameObject.Find("[actor]").transform

		table.IpairsCArray(slot2:GetComponentsInChildren(typeof(Animator), true), function (slot0, slot1)
			GetOrAddComponent(slot1.transform, typeof(DftAniEvent))
		end)

		slot1_2 = slot1_2 or slot2:GetComponentInChildren(typeof("BLHXCharacterPropertiesController")).transform
		slot4_2 = nil

		eachChild(GameObject.Find("[camera]").transform, function (slot0)
			if slot0.tag == "MainCamera" then
				slot4_2 = slot0
			end
		end)
		assert(slot4_2, "Missing MainCamera")

		slot0_1.nowTimelinePlayer = TimelinePlayer.New(GameObject.Find("[sequence]").transform)

		TimelineSupport.InitSubtitle(slot0_1.nowTimelinePlayer.comDirector, slot0_1.apartment:GetCallName())
		slot0_1.nowTimelinePlayer:Register(slot1_1.time, function (slot0_3, slot1_3, slot2_3)
			switch(slot1_3.stringParameter, {
				TimelinePause = function ()
					slot0_3:SetSpeed(0)
				end,
				TimelineResume = function ()
					slot0_3:SetSpeed(1)
				end,
				TimelinePlayOnTime = function ()
					if slot1_3.intParameter == 0 or slot1_3.intParameter == slot2_3.selectIndex then
						slot0_3:SetTime(slot1_3.floatParameter)
					end
				end,
				TimelineSelectStart = function ()
					slot2_3.selectIndex = nil

					if slot1_1.options then
						local slot0_4
						slot0_4 = slot1_1.options[slot1_3.intParameter]

						slot0_1:DoTimelineOption(slot0_4, function (slot0)
							slot2_3.selectIndex = slot0
							slot2_3.optionIndex = slot0_4[slot0].flag

							slot0_3:Play()
						end)
					end
				end,
				TimelineTouchStart = function ()
					slot2_3.selectIndex = nil

					if slot1_1.touchs then
						local slot0_4
						slot0_4 = slot1_1.touchs[slot1_3.intParameter]

						slot0_1:DoTimelineTouch(slot1_1.touchs[slot1_3.intParameter], function (slot0)
							slot2_3.selectIndex = slot0
							slot2_3.optionIndex = slot0_4[slot0].flag
						end)
					end
				end,
				TimelineSelectLoop = function ()
					if not slot2_3.selectIndex then
						slot0_3:RawSetTime(slot1_3.floatParameter)
					end
				end,
				TimelineSelect = function ()
					slot2_3.selectIndex = slot1_3.intParameter
				end,
				TimelineAccompanyJump = function ()
					local slot0
					if slot0_1.canTriggerAccompanyPerformance then
						slot0_1.canTriggerAccompanyPerformance = false
						slot0 = slot1_1.accompanys[slot1_3.intParameter]

						slot0_3:SetTime(slot0[math.random(#slot0)])
					end
				end,
				TimelineIKStart = function ()
					slot2_3.selectIndex = nil

					slot0_1:emit(RoomIKSystem.SET_IK_TIMELINE_STATUS, slot1_2.gameObject, slot1_3.intParameter, slot4_2)
				end,
				TimelineEnd = function ()
					slot2_3.finish = true

					slot0_3:SetSpeed(0)
				end,
				TimelineAimIKStart = function ()
					slot2_3.selectIndex = nil

					slot0_1:emit(AimIKSystem.ENTER_TIMELINE_AIMIK_STATUS, slot1_3.intParameter)
				end
			}, function ()
				warning("other event trigger:" .. slot1_3.stringParameter)
			end)

			if slot2_3.finish then
				slot0_1.timelineMark = slot2_3
				slot0_1.timelineFinishCall = nil

				pg.m02:sendNotification(slot0_0.TIMELINE_END)
				slot0_1:emit(RoomIKSystem.EXIT_IK_TIMELINE_STATUS)
				slot0_2()
			end
		end)

		slot0_1.timelineFinishCall = function()
			slot0_1.nowTimelinePlayer:TriggerEvent({
				stringParameter = "TimelineEnd"
			})
		end

		slot0_1:HideCharacter()
		setActive(slot0_1.mainCameraTF, false)
		setActive(slot4_2, true)
		eachChild(slot0_1.rtTimelineScreen, function (slot0)
			setActive(slot0, false)
		end)
		setActive(slot0_1.rtTimelineScreen, true)
		setActive(slot0_1.rtTimelineScreen:Find("btn_skip"), slot0_1.inReplayTalk)
		slot0_1.nowTimelinePlayer:Start()
	end)
	table.insert(slot3, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:ShowBlackScreen(true, function ()
			slot0_1.nowTimelinePlayer:Stop()
			slot0_1.nowTimelinePlayer:Dispose()

			slot0_1.nowTimelinePlayer = nil

			slot0_1:UnloadTimelineScene(slot1_1.name, false, slot0_2)
		end)
	end)
	table.insert(slot3, function (slot0)
		slot0_1:SetGlobalBlackboardValue("inTimeline", false)
		slot0_1:RevertArtScene(slot4_1, slot0, slot6_1)
	end)
	seriesAsync(slot3, function ()
		local slot0
		setActive(slot0_1.rtTimelineScreen, false)

		slot0 = slot0_1

		slot0:RevertCharacter()
		setActive(slot0_1.mainCameraTF, true)

		slot0 = slot0_1

		slot0:InitHolyLight()

		slot0_1.timelineMark = nil

		existCall(slot2_1, slot0_1.timelineMark, function (slot0)
			slot0_1:ShowBlackScreen(false, slot0)
		end)
	end)
end

slot0_0.GetCurrentLadyEnv = function(slot0)
	if not slot0.apartment then
		return nil
	end

	return slot0.ladyDict[slot0.apartment:GetConfigID()]
end

slot0_0.PlayCurrentSingleAction = function(slot0, ...)
	return slot0:PlaySingleAction(slot0:GetCurrentLadyEnv(), ...)
end

slot0_0.PlaySingleAction = function(slot0, slot1, slot2, slot3, slot4)
	slot1:PlaySingleAction(slot2, slot3, slot4)
end

slot0_0.SwitchCurrentAnim = function(slot0, ...)
	return slot0:SwitchAnim(slot0:GetCurrentLadyEnv(), ...)
end

slot0_0.SwitchAnim = function(slot0, slot1, slot2, slot3, slot4)
	slot1:SwitchAnim(slot2, slot3, slot4)
end

slot0_0.PlayFaceAnim = function(slot0, slot1, slot2, slot3)
	slot1:PlayFaceAnim(slot2, slot3)
end

slot0_0.RegisterAnimCallback = function(slot0, slot1, slot2)
	slot0:GetCurrentLadyEnv().animCallbacks[slot1] = slot2
end

slot0_0.SetCharacterAnimSpeed = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetCurrentLadyEnv()
	slot2.ladyAnimator.speed = slot1
	slot2.ladyHeadIKComp.blinkSpeed = slot2.ladyHeadIKData.blinkSpeed * slot1

	if slot1 > 0 then
		slot2.ladyHeadIKComp.DampTime = slot2.ladyHeadIKData.DampTime / slot1
	else
		slot2.ladyHeadIKComp.DampTime = slot2.ladyHeadIKData.DampTime * math.huge
	end
end

slot0_0.OnAnimationEvent = function(slot0, slot1)
	if slot1.animatorClipInfo.weight < 0.5 then
		return
	end

	existCall(table.removebykey(slot0.animEventCallbacks, slot1.stringParameter))
end

slot0_0.RegisterAnimEventCallback = function(slot0, slot1, slot2)
	slot0.animEventCallbacks[slot1] = slot2
end

slot0_0.PlaySceneItemAnim = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot0.sceneAnimatorDict = slot0.sceneAnimatorDict or {}

	if not slot0.sceneAnimatorDict[slot1] then
		slot4 = pg.dorm3d_scene_animator[slot1]
		slot5 = slot0:GetSceneItem(slot4.item_name)

		assert(slot5, "Missing Scene Animator in pg.dorm3d_scene_animator: " .. slot1 .. " " .. slot4.item_name)

		if not slot5 then
			return
		end

		slot6 = slot5:GetComponent(typeof(Animator))

		if not slot6 then
			return
		end

		slot0.sceneAnimatorDict[slot1] = {
			trans = slot5,
			animator = slot6
		}
	end

	if not slot3 and slot0.sceneAnimatorDict[slot1].animator:GetCurrentAnimatorStateInfo(0):IsName(slot2) then
		return
	end

	slot0.sceneAnimatorDict[slot1].animator:PlayInFixedTime(slot2, -1, slot3 and 0 or -math.huge)
end

slot0_0.ResetSceneItemAnimators = function(slot0_1, slot1_1)
	if not slot0_1.sceneAnimatorDict then
		return
	end

	table.Foreach(slot0_1.sceneAnimatorDict, function (slot0, slot1)
		if slot1_1 and table.contains(slot1_1, slot0) then
			return
		end

		setActive(slot1.trans, false)
		setActive(slot1.trans, true)

		slot0_1.sceneAnimatorDict[slot0] = nil
	end)
end

slot0_0.LoadCharacterExtraItem = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1)
	local slot12, slot13, slot9_1, slot10_1, slot11_1
	slot9_1 = function(slot0)
		local slot1
		if slot6_1 then
			slot1 = slot0:GetComponent(typeof(Animator))

			if slot1 then
				slot1:Play(slot6_1, -1, slot8_1 and 0 or -math.huge)

				slot1.speed = slot7_1
			end
		end
	end

	slot0_1.extraItems = slot0_1.extraItems or {}
	slot10_1 = nil

	if slot3_1 == "" then
		slot10_1 = slot1.lady
	elseif slot3_1 == "scene_root" then
		slot10_1 = slot0_1.modelRoot
	else
		slot12 = slot1.lady

		table.IpairsCArray(slot12:GetComponentsInChildren(typeof(Transform), true), function (slot0, slot1)
			if slot1.name == slot3_1 then
				slot10_1 = slot1
			end
		end)
	end

	if not slot10_1 then
		return
	end

	slot11_1 = slot0_1.requestDic[slot2_1]

	if slot11_1 and slot11_1.handler == slot10_1 and slot11_1.trans then
		slot9_1(slot11_1.trans)

		return
	end

	slot12 = function(slot0)
		setParent(slot0, slot10_1)

		if slot4_1 then
			setLocalPosition(slot0, slot4_1)
		end

		if slot5_1 then
			setLocalRotation(slot0, slot5_1)
		end

		slot9_1(slot0)
	end

	if slot11_1 then
		if slot11_1.handler == slot10_1 then
			slot11_1.attach = slot12

			return
		end

		slot0_1.dormLoader:CancelRequest(slot11_1.request)

		slot0_1.extraItems[slot2_1] = nil
	end

	slot11_1 = {
		handler = slot10_1,
		attach = slot12
	}
	slot0_1.requestDic[slot2_1] = slot11_1
	slot13 = slot0_1.dormLoader
	slot11_1.request = slot13:GetPrefab(string.lower("dorm3d/" .. slot2_1), "", true, function (slot0, slot1)
		slot11_1.request = slot1
		slot11_1.trans = slot0.transform
		slot0_1.extraItems[slot2_1] = slot11_1

		slot11_1.attach(slot0)

		slot11_1.attach = nil
	end)
end

slot0_0.ResetCharacterExtraItem = function(slot0_1, slot1_1)
	if not slot0_1.extraItems then
		return
	end

	table.Foreach(slot0_1.requestDic, function (slot0, slot1)
		if slot1_1 and table.contains(slot1_1, slot0) then
			return
		end

		slot0_1.dormLoader:CancelRequest(slot1.request)

		slot0_1.extraItems[slot0] = nil
		slot0_1.requestDic[slot0] = nil
	end)
end

slot0_0.RegisterCameraBlendFinished = function(slot0, slot1, slot2)
	slot0.cameraBlendCallbacks[slot1] = slot2
end

slot0_0.UnRegisterCameraBlendFinished = function(slot0, slot1)
	slot0.cameraBlendCallbacks[slot1] = nil
end

slot0_0.OnCameraBlendFinished = function(slot0, slot1)
	if not slot1 then
		return
	end

	existCall(table.removebykey(slot0.cameraBlendCallbacks, slot1))
end

slot0_0.PlayHeartFX = function(slot0, slot1)
	slot2 = slot0.ladyDict[slot1]

	setActive(slot2.effectHeart, false)
	setActive(slot2.effectHeart, true)
	pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_joyful")
end

slot0_0.PlayExpression = function(slot0_1, slot1)
	local slot3, slot4, slot6, slot2_1, slot5_1
	slot2_1 = slot1.name
	slot3 = slot0_1.expressionDict[slot2_1]
	slot4 = 5

	if slot3 then
		if slot3.instance then
			slot3.timer:Stop()
			slot3.timer:Reset(nil, slot4)
			slot3.timer:Start()
			setActive(slot3.instance, false)
			setActive(slot3.instance, true)
		end

		return
	end

	slot5_1 = {
		name = slot2_1
	}
	slot5_1.timer = Timer.New(function ()
		slot0_1:RemoveExpression(slot2_1)
	end, slot4, 1, true)
	slot0_1.expressionDict[slot2_1] = slot5_1
	slot6 = slot0_1.dormLoader
	slot5_1.request = slot6:GetPrefab("dorm3D/effect/prefab/expression/" .. slot2_1, "", true, function (slot0_2, slot1)
		slot5_1.request = slot1
		slot5_1.instance = slot0_2

		onNextTick(function ()
			if slot0_1.expressionDict[slot2_1] ~= slot5_1 then
				return
			end

			setParent(slot0_2, slot0_1:GetCurrentLadyEnv().ladyHeadCenter)
		end)
		setLocalPosition(slot0_2, Vector3(0, 0, -0.2))
		setActive(slot0_2, false)
		setActive(slot0_2, true)
		slot5_1.timer:Start()
	end)
end

slot0_0.RemoveExpression = function(slot0, slot1)
	local slot2
	slot2 = slot0.expressionDict[slot1]

	if not slot2 then
		return
	end

	slot0.expressionDict[slot1] = nil

	slot2.timer:Stop()
	slot0.dormLoader:CancelRequest(slot2.request)
end

slot0_0.ShowOrHideCanWatchMark = function(slot0, slot1, slot2)
	setActive(slot1.ladyWatchFloat, slot2)
end

slot0_0.GetCameraSettings = function(slot0)
	slot1 = slot0:GetExtraSystem(Dorm3dLightingSystem)

	assert(slot1, "Dorm3dLightingSystem is not initialized")

	return slot1:GetCameraSettings()
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.exited then
		if slot0.retainCount <= 0 then
			slot0:closeView()
		end
	end
end

slot0_0.LoadTimelineScene = function(slot0_1, slot1, slot2, slot3, slot4)
	slot0_1.dormSceneMgr:LoadTimelineScene({
		name = slot1,
		assetRootName = slot0_1.apartment:getConfig("asset_name"),
		isCache = slot2,
		waitForTimeline = slot3,
		loadSceneFunc = function (slot0, slot1)
			local slot2
			slot2 = Dorm3dHxHelper.GetTimelineMainCharacter()

			Dorm3dHxHelper.HideCharacterPart(slot2, nil, true)
			slot0_1:HXCharacter(slot2)
		end
	}, slot4)
end

slot0_0.UnloadTimelineScene = function(slot0, slot1, slot2, slot3)
	slot0.dormSceneMgr:UnloadTimelineScene(slot1, slot2, slot3)
end

slot0_0.ChangeArtScene = function(slot0_1, slot1_1, slot2)
	local slot4, slot3_1
	if Dorm3dSceneMgr.IsSameSceneInfo(slot1_1, slot0_1.dormSceneMgr.artSceneInfo) then
		existCall(slot2)

		return
	end

	slot3_1 = Dorm3dSceneMgr.IsSameSceneInfo(slot1_1, slot0_1.dormSceneMgr.sceneInfo)
	slot4 = {}

	table.insert(slot4, function (slot0)
		slot0_1:emit(slot0_0.ART_SCENE_WILL_CHANGE, slot1_1, slot3_1)
		slot0()
	end)
	table.insert(slot4, function (slot0)
		slot0_1.dormSceneMgr:ChangeArtScene(slot1_1, slot0)
	end)
	table.insert(slot4, function (slot0)
		slot0_1:RefreshArtSceneRefs()
		slot0_1:emit(slot0_0.ART_SCENE_CHANGED, slot1_1, slot3_1)
		slot0()
	end)
	table.insert(slot4, function (slot0)
		setActive(slot0_1.slotRoot, false)
		slot0()
	end)

	if Dorm3dSceneMgr.IsSameSceneInfo(slot1_1, slot0_1.dormSceneMgr.sceneInfo) then
		table.insert(slot4, function (slot0)
			slot0_1:SwitchDayNight(1)
			slot0_1:emit(CollectionSystem.TEMP_HIDE, true)
			slot0()
		end)
	end

	seriesAsync(slot4, slot2)
end

slot0_0.RefreshArtSceneRefs = function(slot0)
	slot1 = GameObject.Find("scene_root")

	assert(slot1, "Missing scene_root after art scene change")

	slot0.modelRoot = slot1.transform
end

slot0_0.MoveObjectToBaseScene = function(slot0, slot1)
	local slot3
	slot3 = SceneManager.GetSceneByName(Dorm3dSceneMgr.ParseInfo(slot0.dormSceneMgr.sceneInfo) .. "_base")

	slot1.transform:SetParent(nil)
	SceneManager.MoveGameObjectToScene(slot1, slot3)
end

slot0_0.RevertArtScene = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot4 = {}

	table.insert(slot4, function (slot0)
		slot0_1:ChangeArtScene(slot1_1, slot0)
	end)
	table.insert(slot4, function (slot0)
		setActive(slot0_1.slotRoot, true)
		slot0()
	end)
	table.insert(slot4, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:SwitchDayNight(slot0_1.contextData.timeIndex)
		onNextTick(function ()
			local slot0, slot4
			slot0 = function()
				slot0_1:emit(CollectionSystem.TEMP_HIDE, false)
				slot0_2()
			end

			slot4 = slot3_1

			slot0_1:RefreshSlots(nil, slot4 and slot0 or nil)

			if not slot3_1 then
				slot0()
			end
		end)
	end)
	seriesAsync(slot4, slot2)
end

slot0_0.ChangeSubScene = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1, slot5_1
	slot3 = {}

	table.insert(slot3, function (slot0)
		slot0_1.dormSceneMgr:ChangeSubScene(slot1_1, slot0)
	end)

	slot4_1 = slot0_1:GetCurrentLadyEnv()
	slot5_1 = slot0_1:GetBlackboardValue(slot4_1, "groupId")

	table.insert(slot3, function (slot0)
		if Dorm3dSceneMgr.IsSameSceneInfo(slot1_1, slot0_1.dormSceneMgr.sceneInfo) then
			slot0_1:SetLadyActiveZone(slot5_1, slot4_1.walkBornPoint or slot0_1:GetLadyBaseZone(slot5_1))
		else
			slot0_1:SetLadyActiveZone(slot5_1, slot4_1.walkBornPoint or "Default")
		end

		slot0()
	end)

	if not Dorm3dSceneMgr.IsSameSceneInfo(slot1_1, slot0_1.dormSceneMgr.subSceneInfo) then
		table.insert(slot3, function (slot0)
			local slot1, slot2
			slot1, slot2 = Dorm3dSceneMgr.ParseInfo(slot1_1)

			slot0_1:ResetSceneStructure(SceneManager.GetSceneByName(slot1 .. "_base"))

			if Dorm3dSceneMgr.IsSameSceneInfo(slot1_1, slot0_1.dormSceneMgr.sceneInfo) then
				slot0_1:RefreshSlots()
			else
				slot0_1:SwitchAnim(slot4_1, slot0_0.ANIM.IDLE)
			end

			if not Dorm3dSceneMgr.IsSameSceneInfo(slot0_1.dormSceneMgr.subSceneInfo, slot0_1.dormSceneMgr.sceneInfo) then
				slot0_1:RefreshSlotsEmpty()
			end

			slot0()
		end)
	end

	table.insert(slot3, function (slot0_2)
		onNextTick(function ()
			slot0_1:ChangeCharacterPosition(slot4_1)
			slot0_1:ChangePlayerPosition(slot0_1:GetLadyActiveZone(slot5_1))
			slot0_1:TriggerLadyDistance()
			slot0_1:CheckInSector()
			slot0_2()
		end)
	end)
	seriesAsync(slot3, slot2)
end

slot0_0.IsPointInSector = function(slot0, slot1)
	local slot2
	slot2 = slot1 - slot0.Position

	if slot0.Radius < slot2.y then
		return false
	end

	slot2.y = 0

	if slot0.Radius < slot2.magnitude then
		return false
	end

	return Vector3.Angle(slot0.Rotation * Vector3.forward, slot2) <= slot0.Angle / 2
end

slot0_0.GetRestritedHeightRange = function(slot0)
	local slot5
	if not slot0.isMultiFloor then
		return slot0.restrictedHeightRange
	else
		for slot4 = #slot0.restrictedHeightRange, 1, -1 do
			slot5 = slot0.restrictedHeightRange[slot4]

			if slot5[1] <= slot0.mainCameraTF.position.y then
				return slot5
			end
		end

		return slot0.restrictedHeightRange[1]
	end
end

slot0_0.willExit = function(slot0_1)
	slot0_0.super.willExit(slot0_1)
	slot0_1.joystickTimer:Stop()
	slot0_1.moveStickTimer:Stop()
	UpdateBeat:RemoveListener(slot0_1.updateHandler)

	if slot0_1.moveTimer then
		slot0_1.moveTimer:Stop()

		slot0_1.moveTimer = nil
	end

	if slot0_1.moveWaitTimer then
		slot0_1.moveWaitTimer:Stop()

		slot0_1.moveWaitTimer = nil
	end

	GlobalClickEventMgr.Inst:RemoveBeginPinchFunc()
	GlobalClickEventMgr.Inst:RemovePinchFunc()
	GlobalClickEventMgr.Inst:RemoveEndPinchFunc()
	pg.IKMgr.GetInstance():ResetActiveIKs()

	for slot4, slot5 in pairs(slot0_1.ladyDict) do
		GetComponent(slot5.lady, typeof(EventTriggerListener)):ClearEvents()
	end

	slot0_1.camBrainEvenetHandler.OnBlendStarted = nil
	slot0_1.camBrainEvenetHandler.OnBlendFinished = nil

	slot0_1:UnOverlayPanel(slot0_1.blockLayer, slot0_1._tf)
	table.Foreach(slot0_1.expressionDict, function (slot0)
		slot0_1:RemoveExpression(slot0)
	end)
	slot0_1.dormLoader:Dispose()

	slot0_1.hxHelper = nil

	pg.ClickEffectMgr.GetInstance():SetClickEffect("NORMAL")

	if not IsNil(slot0_1.globalBlackboard) then
		Destroy(slot0_1.globalBlackboard.gameObject)

		slot0_1.globalBlackboard = nil
	end

	pg.NodeCanvasMgr.GetInstance():Clear()
	slot0_1.dormSceneMgr:Dispose()

	slot0_1.dormSceneMgr = nil

	ReflectionHelp.RefSetProperty(typeof("UnityEngine.LightmapSettings"), "lightmaps", nil, nil)

	if slot0_1.transformFilter then
		slot0_1.transformFilter:Dispose()
	end
end

return slot0_0
