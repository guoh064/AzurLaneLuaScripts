local slot0_0
slot0_0 = class("IslandSceneLoader")

slot0_0.Load = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot5
	slot0_1.sceneIndex = slot4 or 1

	pg.UIMgr.GetInstance():LoadingOn(false)

	slot5 = {
		function (slot0)
			slot0_1:LoadProgressUI(slot2_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			IslandHelper.RunGC(true)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:LoadScene(slot1_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:LoadNavigationMesh(slot2_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end
	}

	for slot9 = 1, #slot3 do
		table.insert(slot5, #slot5, slot3[slot9])
	end

	seriesAsync(slot5, function ()
		slot0_1:UnloadProgressUI()
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.LoadProgressUI = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot3 = "Dorm3DLoading"

	if slot0_0.lastMapId and slot1 then
		slot3 = (pg.island_map[slot0_0.lastMapId].loading == 1 or pg.island_map[slot1].loading == 1) and "IslandplaneLoading" or "IslandcarLoading"
	end

	slot0_0.lastMapId = slot1
	slot4 = pg.SceneAnimMgr.GetInstance()

	slot4:CommonSceneChange(slot3, function (slot0)
		slot0_1.resumeCallback = slot0

		return slot2_1()
	end)
end

slot0_0.UnloadProgressUI = function(slot0)
	local slot1
	slot1 = slot0.resumeCallback
	slot0.resumeCallback = nil

	existCall(slot1)
end

slot0_0.LoadSceneWithProgress = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6
	slot3 = string.lower(slot1)
	slot4 = string.match(slot3, "[^/]+$")
	slot5 = slot3 .. "_scene"
	slot0_1.scenePath = slot5
	slot0_1.sceneName = slot4
	slot6 = SceneOpMgr.Inst

	slot6:LoadSceneAsyncWithProgress(slot5, slot4, LoadSceneMode.Additive, function (slot0)
		if slot0 == 1 then
			SceneOpMgr.Inst:SetActiveSceneByIndex(slot0_1.sceneIndex)
		end

		slot2_1(slot0)
	end)
end

slot0_0.LoadScene = function(slot0, slot1, slot2_1)
	slot0:LoadSceneWithProgress(slot1, function (slot0)
		if slot0 == 1 then
			existCall(slot2_1)
		end
	end)
end

slot0_0.LoadNavigationMesh = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if not slot1_1 then
		slot2_1()

		return
	end

	if slot1_1 == IslandConst.CheaterTavernMapId then
		slot2_1()

		return
	end

	slot3 = IslandAssetLoadDispatcher.Instance
	slot0_1.navMeshLoadingId = slot3:Enqueue("island/Navmesh/" .. slot1_1, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot2
		assert(slot0, "导航网格不能为空>>>>>" .. slot1_1)

		slot2 = FrameAsyncInstantiateManager.Instance
		slot0_1.navMeshInstId = slot2:EnqueueInstantiate(slot0, function (slot0)
			slot2_1()
		end)
	end), true, true)
end

slot0_0.UnLoad = function(slot0, slot1)
	local slot2, slot3
	slot0:UnloadProgressUI()

	slot2 = slot0.scenePath
	slot3 = slot0.sceneName

	if not slot2 or not slot3 then
		return
	end

	slot4 = SceneOpMgr.Inst

	slot4:UnloadSceneAsync(slot2, slot3, function ()
	end)

	slot0.scenePath = nil
	slot0.sceneName = nil
end

slot0_0.Dispose = function(slot0, slot1)
	slot0:UnLoad(slot1)

	if slot0.navMeshInstId then
		FrameAsyncInstantiateManager.Instance:Cancel(slot0.navMeshInstId)

		slot0.navMeshInstId = nil
	end

	if slot0.navMeshLoadingId then
		IslandAssetLoadDispatcher.Instance:Cancel(slot0.navMeshLoadingId)

		slot0.navMeshLoadingId = nil
	end
end

return slot0_0
