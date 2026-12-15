local slot0_0
slot0_0 = class("IslandBaseDressupPage", import("...base.IslandBasePage"))

slot0_0.Preload = function(slot0, slot1)
	slot0:PrepareCharacterScene(slot1)
end

slot0_0.PrepareCharacterScene = function(slot0_1, slot1)
	slot0_1.isLoadCharacterScene = true

	seriesAsync({
		function (slot0)
			slot0_1:LoadCharacterScene(slot0)
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1

			slot1:CreateCharacterContainer()

			slot1 = slot0_1

			slot1:ModifyCameraMask()
			onNextTick(function ()
				slot0_1:ActivityCharacterCamera()
			end)
			slot0()
		end
	}, slot1)
end

slot0_0.LoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:LoadSceneAsyncWithProgress("island/scenesres/scenes/character/map_ship_dressup_scene", "map_ship_dressup", LoadSceneMode.Additive, function (slot0)
		if slot0 == 1 then
			SceneOpMgr.Inst:SetActiveSceneByIndex(1)
			slot1_1()
		end
	end)
end

slot0_0.CreateCharacterContainer = function(slot0)
	slot0.roleContainer = GameObject.New("roleContainer").transform

	pg.ViewUtils.SetLayer(slot0.roleContainer, Layer.Character3D)
end

slot0_0.ModifyCameraMask = function(slot0)
	slot1 = IslandCameraMgr.instance._mainCamera
	slot0.defaultCullingMask = slot1.cullingMask

	LuaHelper.SetCamCullingMask(slot1, "Character3D")
end

slot0_0.ActivityCharacterCamera = function(slot0)
	slot1 = slot0:GetActiveCamName()
	slot2 = IslandCameraMgr.instance:GetVirtualCamera(slot1)
	slot2.Follow = slot0.roleContainer
	slot2.LookAt = slot0.roleContainer

	IslandCameraMgr.instance:ActiveVirtualCamera(slot1)
end

slot0_0.GetActiveCamName = function(slot0)
	return IslandConst.DRESSUP_CAMERA_NAME
end

slot0_0.UnLoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:UnloadSceneAsync("island/scenesres/scenes/character/map_ship_dressup_scene", "map_ship_dressup", function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.ClearCharacterScene = function(slot0, slot1)
	if slot0.isLoadCharacterScene then
		slot0:UnLoadCharacterScene(slot1)
		slot0:ClearCharacterContainer()
	end

	slot0.isLoadCharacterScene = false
end

slot0_0.ClearCharacterContainer = function(slot0)
	slot0:UnloadCharacter()

	if slot0.roleContainer then
		Object.Destroy(slot0.roleContainer.gameObject)

		slot0.roleContainer = nil
	end
end

slot0_0.LoadCharacter = function(slot0_1, slot1)
	local slot2
	slot0_1:UnloadCharacter()

	slot2 = slot0_1:GetPoolMgr()

	slot2:GetCommanderModel(slot1, function (slot0)
		local slot6
		slot0_1.role = slot0

		pg.ViewUtils.SetLayer(slot0_1.role.transform, Layer.Character3D)
		setParent(slot0_1.role, slot0_1.roleContainer)

		slot0_1.role.transform.eulerAngles = Vector3(0, 180, 0)

		IslandCameraMgr.instance:CinemachineComposerTrackObjOffset(slot0_1:GetActiveCamName(), Vector3(0.9 - (1.7777777777777777 - Screen.width / Screen.height) * 0.5, 1, 0))

		slot0_1.role.transform.localPosition = Vector3(0, 0, 0)
		slot6 = GetOrAddComponent(slot0_1:GetSmoothRotateObject(), typeof(SmoothRotateObject))

		slot6:SetUp(slot0_1.role.transform)

		slot6.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int

		slot0_1:OnCharLoaded()
		GetOrAddComponent(slot0_1.role, typeof(CharacterFootprintMgr)):SetSpawnMode(1)
	end)
end

slot0_0.UnloadCharacter = function(slot0)
	local slot2
	slot2 = slot0:GetSmoothRotateObject():GetComponent(typeof(SmoothRotateObject))

	if slot2 then
		Object.Destroy(slot2)
	end

	if slot0.role then
		slot0:GetPoolMgr():ReturnCommanderModel(slot0.role)

		slot0.role = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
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

return slot0_0
