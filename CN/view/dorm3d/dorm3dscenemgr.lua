local slot0_0
slot0_0 = class("Dorm3dSceneMgr")

slot0_0.ParseInfo = function(slot0)
	return unpack(string.split(slot0, "|"))
end

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1
	slot0_1.sceneInfo = slot1
	slot0_1.artSceneInfo = slot0_1.sceneInfo
	slot0_1.subSceneInfo = slot0_1.sceneInfo
	slot0_1.lastSceneRootDict = {}
	slot0_1.cacheSceneDic = {}
	slot3_1, slot4_1 = slot0_0.ParseInfo(slot0_1.sceneInfo)

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot4_1 .. "/" .. slot3_1 .. "_scene"), slot3_1, LoadSceneMode.Additive, function (slot0, slot1)
				local slot2
				slot0_1.originArtScene = slot0

				SceneManager.SetActiveScene(slot0)

				slot2 = getSceneRootTFDic(slot0).MainCamera

				if slot2 then
					setActive(slot2, false)
				end

				slot0_2()
			end)
		end,
		function (slot0)
			SceneOpMgr.Inst:LoadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot4_1 .. "/" .. slot3_1 .. "_base_scene"), slot3_1 .. "_base", LoadSceneMode.Additive, slot0)
		end
	}, slot2)
end

slot0_0.EnableSceneDisplay = function(slot0_1, slot1_1, slot2)
	local slot3
	assert(tobool(slot0_1.lastSceneRootDict[slot1_1]) == slot2)

	if slot2 then
		table.Foreach(slot0_1.lastSceneRootDict[slot1_1], function (slot0, slot1)
			if IsNil(slot0) then
				return
			end

			setActive(slot0, slot1)
		end)

		slot0_1.lastSceneRootDict[slot1_1] = nil
	else
		slot0_1.lastSceneRootDict[slot1_1] = {}
		slot3 = SceneManager.GetSceneByName(slot1_1)

		table.IpairsCArray(slot3:GetRootGameObjects(), function (slot0, slot1)
			if tostring(slot1.hideFlags) ~= "None" then
				return
			end

			slot0_1.lastSceneRootDict[slot1_1][slot1] = isActive(slot1)

			setActive(slot1, false)
		end)
	end
end

slot0_0.LoadTimelineScene = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1
	slot3 = {}
	slot4_1 = nil

	if not slot0_1.cacheSceneDic[slot1_1.name] then
		slot0_1.cacheSceneDic[slot1_1.name] = slot1_1

		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = pg.SceneAnimMgr.GetInstance()

			slot1:Dorm3DSceneChange(function (slot0)
				if slot1_1.waitForTimeline then
					slot1_1.waitForTimeline(slot0)
				else
					slot4_1 = slot0
				end

				slot0_2()
			end)
		end)
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(string.lower("dorm3d/character/" .. slot1_1.assetRootName .. "/timeline/" .. slot1_1.name .. "/" .. slot1_1.name .. "_scene"), slot1_1.name, LoadSceneMode.Additive, function (slot0, slot1)
				existCall(slot1_1.loadSceneFunc, slot0, slot1)
				setActive(GameObject.Find("[camera]").transform:GetComponentInChildren(typeof(Camera)), false)
				slot0_2()
			end)
		end)
	end

	table.insert(slot3, function (slot0)
		if tobool(slot0_1.lastSceneRootDict[slot1_1.name]) ~= tobool(slot1_1.isCache) then
			slot0_1:EnableSceneDisplay(slot1_1.name, not slot1_1.isCache)
		end

		slot0()
		existCall(slot4_1)
	end)
	seriesAsync(slot3, slot2)
end

slot0_0.UnloadTimelineScene = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot6
	assert(slot0_1.cacheSceneDic[slot1_1])

	slot4 = slot0_1.cacheSceneDic[slot1_1]

	if tobool(slot2) == tobool(slot4.isCache) then
		slot6 = SceneOpMgr.Inst

		slot6:UnloadSceneAsync(string.lower("dorm3d/character/scenes/" .. slot4.assetRootName .. "/timeline/" .. slot1_1 .. "/" .. slot1_1 .. "_scene"), slot1_1, function ()
			slot0_1.cacheSceneDic[slot1_1] = nil
			slot0_1.lastSceneRootDict[slot1_1] = nil

			existCall(slot3_1)
		end)
	else
		slot0_1:EnableSceneDisplay(slot1_1, false)
		existCall(slot3_1)
	end
end

slot0_0.ChangeArtScene = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1, slot6_1, slot7_1, slot8_1, slot9_1
	if slot0_0.IsSameSceneInfo(slot1_1, slot0_1.artSceneInfo) then
		existCall(slot2_1)

		return
	end

	slot3 = {}
	slot4_1 = nil

	table.insert(slot3, function (slot0_2)
		local slot1
		slot1 = pg.SceneAnimMgr.GetInstance()

		slot1:Dorm3DSceneChange(function (slot0)
			slot4_1 = slot0

			slot0_2()
		end)
	end)

	slot6_1, slot7_1 = slot0_0.ParseInfo(slot1_1)

	table.insert(slot3, function (slot0_2)
		local slot1
		slot1 = SceneOpMgr.Inst

		slot1:LoadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot7_1 .. "/" .. slot6_1 .. "_scene"), slot6_1, LoadSceneMode.Additive, function (slot0, slot1)
			local slot2
			SceneManager.SetActiveScene(slot0)

			slot2 = getSceneRootTFDic(slot0).MainCamera

			if slot2 then
				setActive(slot2, false)
			end

			slot0_2()
		end)
	end)

	slot8_1, slot9_1 = slot0_0.ParseInfo(slot0_1.artSceneInfo)

	table.insert(slot3, function (slot0)
		SceneOpMgr.Inst:UnloadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot9_1 .. "/" .. slot8_1 .. "_scene"), slot8_1, slot0)
	end)
	table.insert(slot3, function (slot0)
		slot0_1.artSceneInfo = slot1_1

		slot0()
	end)
	seriesAsync(slot3, function ()
		existCall(slot2_1)
		existCall(slot4_1)
	end)
end

slot0_0.ChangeSubScene = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1, slot5_1
	if slot0_0.IsSameSceneInfo(slot1_1, slot0_1.subSceneInfo) then
		return existCall(slot2)
	end

	slot3 = {}
	slot4_1 = false
	slot5_1 = nil

	if not slot0_0.IsSameSceneInfo(slot1_1, slot0_1.sceneInfo) then
		local slot6_1, slot7_1
		slot4_1 = true

		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = pg.SceneAnimMgr.GetInstance()

			slot1:Dorm3DSceneChange(function (slot0)
				slot5_1 = slot0

				slot0_2()
			end)
		end)

		slot6_1, slot7_1 = slot0_0.ParseInfo(slot1_1)
		slot6_1 = slot6_1 .. "_base"

		table.insert(slot3, function (slot0)
			SceneOpMgr.Inst:LoadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot7_1 .. "/" .. slot6_1 .. "_scene"), slot6_1, LoadSceneMode.Additive, slot0)
		end)
	end

	if not slot0_0.IsSameSceneInfo(slot0_1.subSceneInfo, slot0_1.sceneInfo) then
		local slot6_1_1, slot7_1_1
		slot6_1_1, slot7_1_1 = slot0_0.ParseInfo(slot0_1.subSceneInfo)
		slot6_1_1 = slot6_1_1 .. "_base"

		table.insert(slot3, function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot7_1_1 .. "/" .. slot6_1_1 .. "_scene"), slot6_1_1, slot0)
		end)
	end

	table.insert(slot3, function (slot0)
		slot0_1.subSceneInfo = slot1_1

		slot0()

		if slot4_1 then
			slot5_1()
		end
	end)
	seriesAsync(slot3, slot2)
end

slot0_0.Dispose = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = {}

	for slot5_1, slot6 in pairs(slot0_1.cacheSceneDic) do
		if slot6 then
			local slot7_1
			slot7_1 = slot6.assetRootName

			table.insert(slot1, function (slot0)
				SceneOpMgr.Inst:UnloadSceneAsync(string.lower("dorm3d/character/scenes/" .. slot7_1 .. "/timeline/" .. slot5_1 .. "/" .. slot5_1 .. "_scene"), slot5_1, slot0)
			end)
		end
	end

	slot2 = {
		slot0_1.sceneInfo
	}

	if not slot0_0.IsSameSceneInfo(slot0_1.subSceneInfo, slot0_1.sceneInfo) then
		table.insert(slot2, slot0_1.subSceneInfo)
	end

	for slot6, slot7 in ipairs(slot2) do
		local slot8_1, slot9_1
		slot8_1, slot9_1 = slot0_0.ParseInfo(slot7)
		slot8_1 = slot8_1 .. "_base"

		table.insert(slot1, function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot9_1 .. "/" .. slot8_1 .. "_scene"), slot8_1, slot0)
		end)
	end

	slot3 = {
		slot0_1.sceneInfo
	}

	if not slot0_0.IsSameSceneInfo(slot0_1.artSceneInfo, slot0_1.sceneInfo) then
		table.insert(slot3, slot0_1.artSceneInfo)
	end

	for slot7, slot8 in ipairs(slot3) do
		local slot9_1_1, slot10_1
		slot9_1_1, slot10_1 = slot0_0.ParseInfo(slot8)

		table.insert(slot1, function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot10_1 .. "/" .. slot9_1_1 .. "_scene"), slot9_1_1, slot0)
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1.sceneInfo = nil
		slot0_1.artSceneInfo = nil
		slot0_1.subSceneInfo = nil
		slot0_1.lastSceneRootDict = nil
		slot0_1.cacheSceneDic = nil

		print("unload scene finish !")
	end)
end

slot0_0.IsSameSceneInfo = function(slot0, slot1)
	return string.lower(slot0) == string.lower(slot1)
end

return slot0_0
