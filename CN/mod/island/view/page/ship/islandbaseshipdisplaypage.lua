local slot0_0
slot0_0 = class("IslandBaseShipDisplayPage", import("...base.IslandBasePage"))

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.displayUnit = IslandDisplayShipUnit.New()
	slot0.gcCounter = 0
end

slot0_0.Preload = function(slot0, slot1)
	slot0:PrepareCharacterScene(slot1)
end

slot0_0.PrepareCharacterScene = function(slot0_1, slot1)
	slot0_1.isLoadCharacterScene = true

	seriesAsync({
		function (slot0)
			slot0_1:CreateCharacterContainer()
			slot0_1:CreateToolContainer()
			slot0_1:LoadCharacterScene(slot0)
		end,
		function (slot0)
			slot0_1:ModifyCameraMask()
			slot0_1:ActivityCharacterCamera()
			slot0_1:InitSceneTimeline()
			slot0()
		end
	}, slot1)
end

slot0_0.CreateCharacterContainer = function(slot0)
	slot0.roleContainer = GameObject.New("roleContainer").transform

	pg.ViewUtils.SetLayer(slot0.roleContainer, Layer.Character3D)
end

slot0_0.LoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:LoadSceneAsyncWithProgress("island/scenesres/scenes/character/map_shipmainui_scene", "map_shipmainui", LoadSceneMode.Additive, function (slot0)
		if slot0 == 1 then
			slot1_1()
		end
	end)
end

slot0_0.ModifyCameraMask = function(slot0)
	local slot1
	slot1 = IslandCameraMgr.instance

	if IsNil(slot1) then
		slot1 = CheatTavernCameraMgr.instance
	end

	slot2 = slot1._mainCamera
	slot0.defaultCullingMask = slot2.cullingMask

	LuaHelper.SetCamCullingMask(slot2, "Character3D")
end

slot0_0.ActivityCharacterCamera = function(slot0)
	local slot2
	slot1 = slot0:GetActiveCamName()
	slot2 = IslandCameraMgr.instance

	if IsNil(slot2) then
		slot2 = CheatTavernCameraMgr.instance
	end

	slot3 = slot2:GetVirtualCamera(slot1)
	slot3.Follow = slot0.roleContainer
	slot3.LookAt = slot0.roleContainer

	slot2:ActiveVirtualCamera(slot1)
end

slot0_0.InitSceneTimeline = function(slot0)
	local slot1
	slot1 = GameObject.Find("[sequence]")

	if slot1 then
		slot2 = slot1:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))

		TimelineSupport.DynamicBinding(slot2)
		slot2:Play()
	end
end

slot0_0.ClearCharacterScene = function(slot0, slot1)
	if slot0.isLoadCharacterScene then
		slot0:UnLoadCharacterScene(slot1)
		slot0:ClearCharacterContainer()
		slot0:ClearToolContainer()
		slot0:ResetCameraMask()
		slot0:ActivityPlayerCamera()
		slot0:emitCore(ISLAND_EVT.REFRESH_WEATHER_SYSTEM)
	end

	slot0.isLoadCharacterScene = false
end

slot0_0.OnHome = function(slot0_1)
	slot0_1:ClearCharacterScene(function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end)
end

slot0_0.LoadCharacter = function(slot0_1, slot1, slot2)
	local slot3_1
	slot0_1:UnloadCharacter(slot0_1.loadData)

	slot3_1 = {
		isCommander = slot2,
		modelData = slot1
	}
	slot0_1.loadData = slot3_1

	slot0_1:_LoadModel(slot3_1, function (slot0, slot1)
		local slot2, slot3, slot5, slot7
		if slot3_1.modelData.model ~= slot0_1.loadData.modelData.model then
			slot0_1:UnloadCharacter(slot3_1)

			return
		end

		slot0_1.role = slot0

		pg.ViewUtils.SetLayer(slot0_1.role.transform, Layer.Character3D)
		setParent(slot0_1.role, slot0_1.roleContainer)

		slot0_1.role.transform.eulerAngles = Vector3(0, 180, 0)
		slot2 = 0
		slot3 = slot0_1._tf.rect.width / slot0_1._tf.rect.height

		if slot3 < 1.7777777777777777 then
			slot2 = 0.5 * (1.7777777777777777 - slot3) / 0.4444444444444444
		end

		slot0_1.role.transform.localPosition = Vector3(slot2, 0, 0)
		slot5 = GetOrAddComponent(slot0_1:GetSmoothRotateObject(), typeof(SmoothRotateObject))

		slot5:SetUp(slot0_1.role.transform)

		slot5.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int

		slot0_1.displayUnit:OnAttach(slot0, slot0_1.toolContainer)

		if slot1 and slot1 ~= "" then
			slot7 = GetOrAddComponent(slot0_1.role.transform:GetChild(0), typeof(Animator))

			for slot11 = 1, slot7.layerCount do
				slot7:CrossFadeInFixedTime(slot1, 0, slot11 - 1)
			end
		end

		GetOrAddComponent(slot0_1.role, typeof(CharacterFootprintMgr)):SetSpawnMode(1)
		slot0_1:OnCharLoaded(slot3_1.modelData)
	end)
end

slot0_0._LoadModel = function(slot0, slot1, slot2_1)
	local slot5, slot3_1
	pg.UIMgr.GetInstance():LoadingOn()

	slot3_1 = slot1.modelData

	if slot1.isCommander then
		slot5 = slot0:GetPoolMgr()

		slot5:GetCommanderModel(slot3_1, function (slot0)
			slot2_1(slot0, slot3_1.personal_ani)
			pg.UIMgr.GetInstance():LoadingOff()
		end)
	elseif slot0:IsPreviewScene() then
		slot0:GetPoolMgr():GetPreviewModel(slot3_1, function (slot0)
			slot2_1(slot0, slot3_1.personal_ani)
			pg.UIMgr.GetInstance():LoadingOff()
		end, slot0:GetDressByType(), slot0:GetColorByDressId())
	else
		slot5 = slot0:GetPoolMgr()

		slot5:GetCharacter(slot3_1.model, slot3_1.animator, function (slot0)
			slot2_1(slot0, slot3_1.personal_ani)
			pg.UIMgr.GetInstance():LoadingOff()
		end)
	end
end

slot0_0.UnloadCharacter = function(slot0, slot1)
	local slot5
	if not slot1 then
		return
	end

	slot2 = slot1.modelData
	slot3 = slot1.isCommander
	slot5 = slot0:GetSmoothRotateObject():GetComponent(typeof(SmoothRotateObject))

	if slot5 then
		Object.Destroy(slot5)

		slot5 = nil
	end

	if slot0.role then
		slot0.displayUnit:OnDetach()
		pg.ViewUtils.SetLayer(slot0.role.transform, Layer.Default)

		if slot0.isCommander then
			slot0:GetPoolMgr():ReturnCommanderModel(slot0.role)
		elseif slot0:IsPreviewScene() then
			Object.Destroy(slot0.role)
		else
			slot0:GetPoolMgr():ReturnCharacter(slot2.model, slot2.animator, slot0.role)
		end

		slot0.role = nil
	end

	if slot0.gcCounter >= 3 then
		slot0.gcCounter = 0

		IslandHelper.RunGC(true)
	else
		slot0.gcCounter = slot0.gcCounter + 1
	end
end

slot0_0.ClearCharacterContainer = function(slot0)
	slot0:UnloadCharacter(slot0.loadData)

	slot0.loadData = nil

	if not IsNil(slot0.roleContainer) then
		Object.Destroy(slot0.roleContainer.gameObject)

		slot0.roleContainer = nil
	end
end

slot0_0.UnLoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:UnloadSceneAsync("island/scenesres/scenes/character/map_shipmainui_scene", "map_shipmainui", function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.ResetCameraMask = function(slot0)
	local slot1
	slot1 = IslandCameraMgr.instance

	if IsNil(slot1) then
		slot1 = CheatTavernCameraMgr.instance
	end

	if slot0.defaultCullingMask and slot1 then
		LuaHelper.ResetCamCullingMask(slot1._mainCamera, slot0.defaultCullingMask)
	end
end

slot0_0.ActivityPlayerCamera = function(slot0)
	if not IslandCameraMgr.instance then
		return
	end

	IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOLLOW_CAMERA_NAME)
end

slot0_0.CreateToolContainer = function(slot0)
	slot0.toolContainer = GameObject.New("toolContainer").transform

	pg.ViewUtils.SetLayer(slot0.roleContainer, Layer.Default)
end

slot0_0.ClearToolContainer = function(slot0)
	if not IsNil(slot0.toolContainer) then
		Object.Destroy(slot0.toolContainer.gameObject)

		slot0.toolContainer = nil
	end
end

slot0_0.OnClearItemAnimator = function(slot0)
	slot0.displayUnit:OnClearItemAnimator()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:ClearCharacterScene()
end

slot0_0.OnDisable = function(slot0)
	slot0:ClearCharacterScene()
end

slot0_0.OnDestroy = function(slot0)
	slot0:ClearCharacterScene()

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

slot0_0.GetActiveCamName = function(slot0)
	return IslandConst.CHARA_CAMERA_NAME
end

slot0_0.GetSmoothRotateObject = function(slot0)
	assert(false, "Write me")
end

slot0_0.OnCharLoaded = function(slot0)
end

slot0_0.IsPreviewScene = function(slot0)
	return false
end

slot0_0.GetDressByType = function(slot0)
	return {}
end

slot0_0.GetColorByDressId = function(slot0)
	return {}
end

return slot0_0
