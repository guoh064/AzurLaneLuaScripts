local slot0_0
slot0_0 = class("CarWashScene", import("view.dorm3d.Core.Dorm3dBaseScene"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dCarWashUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	for slot5, slot6 in ipairs(Dorm3dHxHelper.GetMaterialResources(slot0.contextData.groupId)) do
		table.insert(slot1, slot6)
	end

	return slot1
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.GetDefaultSystemClasses = function()
	return CarWashConst.GetDefaultSystemClasses()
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

slot0_0.preload = function(slot0_1, slot1)
	slot0_1.dormLoader = Dorm3dLoader.New(slot0_1)
	slot0_1.sceneInfo = {
		{
			name = "map_carwash_01",
			path = "dorm3d/scenesres/scenes/carwash/map_carwash_01_scene"
		},
		{
			name = "carwash_gameplay",
			path = "dorm3d/scenesres/scenes/carwash/carwash_gameplay_scene"
		}
	}
	slot0_1.hxHelper = Dorm3dHxHelper.New()

	seriesAsync({
		function (slot0)
			slot0_1.hxHelper:LoadMaterials(slot0_1.dormLoader, slot0_1.contextData.groupId, slot0)
		end,
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(slot0_1.sceneInfo[1].path, slot0_1.sceneInfo[1].name, LoadSceneMode.Additive, function (slot0, slot1)
				SceneManager.SetActiveScene(slot0)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(slot0_1.sceneInfo[2].path, slot0_1.sceneInfo[2].name, LoadSceneMode.Additive, function (slot0, slot1)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot2
			slot2 = slot0_1.dormLoader

			slot2:GetPrefab(pg.dorm3d_carwash[slot0_1.contextData.groupId].character_prefab, "", true, function (slot0)
				slot0_1.ladyGO = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			local slot1
			slot0_1.extraProps = {}
			slot1 = slot0_1:CollectExtraPropABPaths()

			if #slot1 == 0 then
				slot0()

				return
			end

			parallelAsync(underscore.map(slot1, function (slot0_3)
				return function (slot0_4)
					local slot1
					slot1 = slot0_1.dormLoader

					slot1:GetPrefab(slot0_3, "", true, function (slot0)
						local slot1
						setActive(slot0, false)

						slot1 = slot0:GetComponent(typeof(Animator))
						slot1 = slot1 or slot0:GetComponentInChildren(typeof(Animator), true)

						assert(slot1, "CarWash extra prop Animator not found: " .. tostring(slot0_3))

						slot0_1.extraProps[slot0_3] = {
							ab = slot0_3,
							go = slot0,
							tf = slot0.transform,
							animator = slot1
						}

						slot0_4()
					end)
				end
			end), slot0)
		end
	}, slot1)
end

slot0_0.CollectExtraPropABPaths = function(slot0)
	local slot1, slot4, slot5, slot6, slot7, slot11, slot12, slot13, slot17, slot2_1, slot3_1
	slot1 = pg.dorm3d_carwash[slot0.contextData.groupId]
	slot2_1 = {}
	slot3_1 = {}

	slot4 = function(slot0)
		local slot1
		if type(slot0) ~= "table" or not slot0[1] or slot0[1] == "" then
			return
		end

		slot1 = slot0[1]

		if not slot3_1[slot1] then
			slot3_1[slot1] = true

			table.insert(slot2_1, slot1)
		end
	end

	slot5 = {}
	slot6 = ipairs
	slot7 = slot1.pos or {}

	for slot9, slot10 in slot6(slot7) do
		table.insert(slot5, slot10)
	end

	if slot1.pos_phase2 and slot1.pos_phase2 ~= 0 then
		table.insert(slot5, slot1.pos_phase2)
	end

	for slot9, slot10 in ipairs(slot5) do
		slot11 = pg.dorm3d_carwash_pos[slot10]

		if slot11 then
			slot4(slot11.extra_item)

			slot12 = ipairs
			slot13 = slot11.fury_anim or {}

			for slot15, slot16 in slot12(slot13) do
				slot17 = pg.dorm3d_carwash_animation[slot16]

				if slot17 then
					slot4(slot17.extra_item)
				end
			end
		end
	end

	return slot2_1
end

slot0_0.willExit = function(slot0)
	local slot1
	slot0_0.super.willExit(slot0)

	if slot0.updateHandler then
		UpdateBeat:RemoveListener(slot0.updateHandler)

		slot0.updateHandler = nil
	end

	slot1 = slot0.dormLoader

	slot1:Dispose()

	slot0.hxHelper = nil

	seriesAsync(underscore.map(slot0.sceneInfo, function (slot0_2)
		return function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(slot0_2.path, slot0_2.name, slot0)
		end
	end), function ()
	end)
end

slot0_0.init = function(slot0)
	slot0:InitSceneRefs()
	slot0:InitExtraSystem({
		CarWashGameFlowSystem
	})
	slot0:InitPage()
	slot0:InitExtraSystem(CarWashConst.GetGameplaySystemClasses())
	slot0:InitHX()
end

slot0_0.InitHX = function(slot0)
	slot0.holyLightRoot = slot0._tf:Find("HolyLightRoot")

	slot0.hxHelper:Apply(slot0.ladyGO.transform)
	Dorm3dHxHelper.HideCharacterPart(slot0.ladyGO.transform, nil, true)
	Dorm3dHxHelper.ShowHolyLight({
		slot0.ladyGO.transform
	}, slot0.holyLightRoot, true)
end

slot0_0.InitPage = function(slot0)
	slot0.mainPage = CarWashMainPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.gamePage = CarWashGamePage.New(slot0._tf:Find("game"), slot0.event, slot0.contextData)
	slot0.phase2Page = CarWashPhase2Page.New(slot0._tf:Find("phase2"), slot0.event, slot0.contextData)
	slot0.endPage = CarWashEndPage.New(slot0._tf:Find("end"), slot0.event, slot0.contextData)
end

slot0_0.InitSceneRefs = function(slot0)
	setActive(GameObject.Find("Camera"), false)

	slot0.mainCameraGO = GameObject.Find("BackYardMainCamera")
	slot0.mainCameraTF = slot0.mainCameraGO.transform
	slot0.mainCamera = slot0.mainCameraGO:GetComponent(typeof(Camera))
	slot0.cameraRoot = GameObject.Find("CM Cameras").transform
	slot0.raycastCamera = slot0.mainCameraTF:Find("CameraForRaycast"):GetComponent(typeof(Camera))
	slot0.sceneRaycaster = slot0.raycastCamera:GetComponent(typeof(UnityEngine.EventSystems.PhysicsRaycaster))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:emit(CarWashGameFlowSystem.START_GAME, function ()
		slot0_1:StartUpdate()
	end)
end

slot0_0.StartUpdate = function(slot0_1)
	if slot0_1.updateHandler then
		return
	end

	slot0_1.updateHandler = UpdateBeat:CreateListener(function ()
		xpcall(function ()
			slot0_1:Update()
		end, function (...)
			errorMsg(debug.traceback(...))
		end)
	end)

	UpdateBeat:AddListener(slot0_1.updateHandler)
end

slot0_0.Update = function(slot0)
	if slot0.exited then
		return
	end

	if slot0.systemManager then
		slot0.systemManager:Update(Time.deltaTime)
	end
end

return slot0_0
