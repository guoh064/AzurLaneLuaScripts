local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0
slot0 = class("IslandPoolMgr")
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8_0 = 8
slot9_0 = 9
slot10_0 = 10
slot11_0 = 11
slot12_0 = 12
slot13_0 = 13
slot14_0 = 14
slot15_0 = 15
slot16_0 = 16

slot0.Ctor = function(slot0, slot1)
	slot0.pools = {
		[slot1_0] = IslandObjectPoolSet.New(slot1, 3, 2),
		[slot3_0] = IslandObjectPoolSet.New(slot1, 8, 2),
		[slot6_0] = IslandObjectPoolSet.New(slot1, 3, 5),
		[slot7_0] = IslandObjectPoolSet.New(slot1, 3, 5),
		[slot8_0] = IslandObjectPoolSet.New(slot1, 10, 3),
		[slot9_0] = IslandRootTplPool.New(slot1, "ui/agorafurnituretpl", 1, 20),
		[slot10_0] = IslandObjectPoolSet.New(slot1, 2, 6),
		[slot11_0] = IslandUITplPoolSet.New(slot1, "ui/IslandOpUI", 1, 1, false),
		[slot12_0] = IslandObjectPoolSet.New(slot1, 1, 1),
		[slot13_0] = IslandObjectPoolSet.New(slot1, 3, 1),
		[slot14_0] = IslandObjectPoolSet.New(slot1, 3, 1),
		[slot15_0] = IslandObjectPoolSet.New(slot1, 4, 1),
		[slot16_0] = IslandObjectPoolSet.New(slot1, 6, 2),
		[slot2_0] = IslandPublicAssetPoolSet.New(slot1, 5, 2),
		[slot4_0] = IslandPublicAssetPoolSet.New(slot1, 5, 2),
		[slot5_0] = IslandBtAssetPoolSet.New(slot1, 5, 2)
	}
	slot0.loadingIdList = {}
end

slot0.Init = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in pairs(slot0.pools) do
		table.insert(slot2, function (slot0)
			slot7_1:Init(slot0)
		end)
	end

	parallelAsync(slot2, slot1)
end

slot0.GetPool = function(slot0, slot1)
	assert(slot0.pools[slot1], "pool is nil >>>" .. slot1)

	return slot0.pools[slot1]
end

slot17_0 = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5, slot6_1, slot7_1
	slot5 = {}
	slot6_1, slot7_1 = nil

	table.insert(slot5, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:GetObject(slot2_1, typeof(GameObject), function (slot0)
			slot6_1 = slot0

			slot0_2()
		end)
	end)
	table.insert(slot5, function (slot0_2)
		local slot1
		slot1 = slot1_1

		slot1:GetObject(slot3_1, typeof(RuntimeAnimatorController), function (slot0)
			slot7_1 = slot0

			slot0_2()
		end)
	end)
	seriesAsync(slot5, function ()
		GetOrAddComponent(slot6_1.transform, typeof(Animator)).runtimeAnimatorController = slot7_1

		slot4_1(slot6_1)
	end)
end

slot18_0 = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = GetOrAddComponent(slot4, typeof(Animator))

	slot1:ReturnObject(slot3, slot5.runtimeAnimatorController)

	slot5.runtimeAnimatorController = nil

	slot0:ReturnObject(slot2, slot4)
end

slot19_0 = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = {}

	table.insert(slot5, function (slot0)
		slot17_0(slot0_1, slot1_1, slot2_1, slot3_1, slot0)
	end)
	seriesAsync(slot5, function (slot0)
		local slot1
		slot1 = GameObject.New(slot0.name)

		setParent(slot0, slot1.transform, false)
		slot4_1(slot1)
	end)
end

slot20_0 = function(slot0, slot1, slot2, slot3, slot4)
	slot18_0(slot0, slot1, slot2, slot3, slot4.transform:GetChild(0).gameObject)
	Object.Destroy(slot4)
end

slot0.GetCharacter = function(slot0, slot1, slot2, slot3)
	slot19_0(slot0:GetPool(slot1_0), slot0:GetPool(slot2_0), slot1, slot2, slot3)
end

slot0.ReturnCharacter = function(slot0, slot1, slot2, slot3)
	if not slot0.pools then
		return
	end

	slot20_0(slot0:GetPool(slot1_0), slot0:GetPool(slot2_0), slot1, slot2, slot3)
end

slot0.GetCharacterModel = function(slot0, slot1, slot2, slot3)
	slot17_0(slot0:GetPool(slot1_0), slot0:GetPool(slot2_0), slot1, slot2, slot3)
end

slot0.ReturnCharacterModel = function(slot0, slot1, slot2, slot3)
	slot18_0(slot0:GetPool(slot1_0), slot0:GetPool(slot2_0), slot1, slot2, slot3)
end

slot0.GetSceneCharacter = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot6, slot5_1, slot7_1
	slot5_1 = slot0_1:GetPool(slot5_0)
	slot6 = {}
	slot7_1 = nil

	table.insert(slot6, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:GetCharacter(slot1_1, slot2_1, function (slot0)
			slot7_1 = slot0

			slot0_2()
		end)
	end)

	if slot3_1 and slot3_1 ~= "" then
		table.insert(slot6, function (slot0_2)
			local slot1
			slot1 = slot5_1

			slot1:GetObject(slot3_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTree), function (slot0)
				GetOrAddComponent(slot7_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner)).graph = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot6, function ()
		slot4_1(slot7_1)
	end)
end

slot0.ReturnSceneCharacter = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6
	slot5 = slot0:GetPool(slot5_0)

	if slot3 and slot3 ~= "" then
		slot6 = GetOrAddComponent(slot4, typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner))

		slot5:ReturnObject(slot3, slot6.graph)

		slot6.graph = nil
	end

	slot0:ReturnCharacter(slot1, slot2, slot4)
end

slot0.GetSceneDelegateItem = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot7, slot5_1, slot6_1, slot8_1
	slot5_1 = slot0_1:GetPool(slot16_0)
	slot6_1 = slot0_1:GetPool(slot2_0)
	slot7 = {}
	slot8_1 = nil

	table.insert(slot7, function (slot0_2)
		local slot1
		slot1 = slot5_1

		slot1:GetObject(slot1_1, typeof(GameObject), function (slot0)
			slot8_1 = slot0

			slot0_2()
		end)
	end)
	table.insert(slot7, function (slot0_2)
		local slot1
		slot1 = slot6_1

		slot1:GetObject(slot2_1, typeof(RuntimeAnimatorController), function (slot0)
			GetOrAddComponent(slot8_1, typeof(Animator)).runtimeAnimatorController = slot0

			slot0_2()
		end)
	end)
	table.insert(slot7, function (slot0)
		slot8_1 = slot0_1:NestModel(slot8_1)

		slot0()
	end)

	if slot3_1 and slot3_1 ~= "" then
		table.insert(slot7, function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:GetPool(slot5_0)

			slot1:GetObject(slot3_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTree), function (slot0)
				GetOrAddComponent(slot8_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner)).graph = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot7, function ()
		slot4_1(slot8_1)
	end)
end

slot0.ReturnSceneDelegateItem = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot8
	slot5 = slot0:GetPool(slot16_0)
	slot8 = GetOrAddComponent(slot4, typeof(Animator))

	slot0:GetPool(slot2_0):ReturnObject(slot2, slot8.runtimeAnimatorController)

	slot8.runtimeAnimatorController = nil

	slot5:ReturnObject(path, slot4.transform:GetChild(0).gameObject)
	Object.Destroy(slot4)
end

slot0.ClearSceneDelegateItem = function(slot0, slot1, slot2)
end

slot0.GetSceneProductItem = function(slot0, slot1, slot2)
	slot0:GetPool(slot6_0):GetObject(slot1, typeof(GameObject), slot2)
end

slot0.ReturnSceneProductItem = function(slot0, slot1, slot2)
	slot0:GetPool(slot6_0):ReturnObject(slot1, slot2)
end

slot0.ClearSceneProductItem = function(slot0, slot1, slot2)
	slot0:GetPool(slot6_0):Clear()
end

slot0.GetSceneProductEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot7_0):GetObject(slot1, typeof(GameObject), slot2)
end

slot0.ReturnSceneProductEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot7_0):ReturnObject(slot1, slot2)
end

slot0.ClearSceneProductEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot7_0):Clear()
end

slot0.GetAgoraObj = function(slot0, slot1, slot2)
	slot0:GetPool(slot8_0):GetObject(slot1, typeof(GameObject), slot2)
end

slot0.ReturnAgoraObj = function(slot0, slot1, slot2)
	slot0:GetPool(slot8_0):ReturnObject(slot1, slot2)
end

slot0.GetAgoraRoot = function(slot0)
	return slot0:GetPool(slot9_0):GetObject()
end

slot0.ReturnAgoraRoot = function(slot0, slot1)
	slot0:GetPool(slot9_0):ReturnObject(slot1)
end

slot0.ClearAograPools = function(slot0)
	slot0:GetPool(slot8_0):Clear()
	slot0:GetPool(slot9_0):Clear()
end

slot0.GetOpUI = function(slot0)
	return slot0:GetPool(slot11_0):GetObject()
end

slot0.ReturnOpUI = function(slot0, slot1)
	slot0:GetPool(slot11_0):ReturnObject(slot1)
end

slot0.BuildPreviewPart = function(slot0, slot1_1, slot2_1, slot3_1, slot4)
	local slot5
	slot5 = {}

	table.insert(slot5, function (slot0)
		IslandShipDressHelperNew.BuildCommanderCustomParts(slot1_1, function (slot0)
			return slot2_1[slot0] or 0
		end, function (slot0)
			return slot3_1[slot0] or 0
		end, slot0)
	end)
	seriesAsync(slot5, slot4)
end

slot0.BuildCommanderPart = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = {}

	table.insert(slot3, function (slot0)
		local slot1, slot2_2, slot3_2
		slot1 = getProxy(IslandProxy)
		slot1 = slot1:GetIsland()
		slot2_2 = slot1:GetDressUpAgency()
		slot3_2 = slot2_2:IsNew()

		IslandShipDressHelperNew.BuildCommanderCustomParts(slot1_1, function (slot0)
			return slot3_2 and IslandShipDressHelperNew.GetInitDressByType(slot0) or slot2_2:GetDressByType(slot0)
		end, function (slot0)
			return slot2_2:GetCurrentColorByDressId(slot0)
		end, slot0)
	end)
	seriesAsync(slot3, slot2)
end

slot0.BuildVisterPart = function(slot0, slot1_1, slot2_1, slot3_1, slot4)
	local slot5
	slot5 = {}

	table.insert(slot5, function (slot0)
		local slot1, slot3_2
		slot1 = slot3_1 and getProxy(IslandProxy):GetIsland()
		slot1 = slot1 or getProxy(IslandProxy):GetSharedIsland()
		slot3_2 = slot1:GetVisitorAgency():GetPlayer(slot2_1)

		if not slot3_2 then
			slot0()

			return
		end

		IslandShipDressHelperNew.BuildCommanderCustomParts(slot1_1, function (slot0)
			return slot3_2:GetDressByType(slot0)
		end, function (slot0)
			return slot3_2:GetCurrentColorByDressId(slot0)
		end, slot0)
	end)
	seriesAsync(slot5, slot4)
end

slot0.LoadAnimator = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1, slot5_1)
	local slot6
	slot6 = IslandAssetLoadDispatcher.Instance

	table.insert(slot0_1.loadingIdList, slot6:Enqueue(slot3, "", typeof(RuntimeAnimatorController), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot2, slot3, slot4, slot1_2
		slot1_2 = GetOrAddComponent(slot1_1.transform, typeof(Animator))
		slot1_2.runtimeAnimatorController = slot0
		slot2 = slot2_1
		slot2_1 = slot2 or "idle"

		slot1_2:Play(slot2_1, 4)

		if slot5_1 and true then
			slot2 = slot5_1 ~= 0 and pg.island_dress_template[slot5_1]

			if not slot2 then
				slot2 = nil
			end
		end

		slot3 = slot2 and slot2.special_animator
		slot3 = slot3 or ""

		if slot3 == "" then
			slot4_1()

			return
		end

		slot4 = IslandAssetLoadDispatcher.Instance

		table.insert(slot0_1.loadingIdList, slot4:Enqueue(slot3, "", typeof(UnityEngine.RuntimeAnimatorController), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if not IsNil(slot1_1) then
				slot1_2.runtimeAnimatorController = slot0
			end

			slot4_1()
		end), true, true))
	end), true, true))
end

slot0.NestModel = function(slot0, slot1)
	slot3 = GameObject.New(slot1.name)

	setParent(slot1.transform, slot3.transform, false)

	return slot3
end

slot0.GetPreviewModel = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5, slot6_1
	slot5 = {}
	slot6_1 = nil

	table.insert(slot5, function (slot0_2)
		local slot1
		slot1 = IslandAssetLoadDispatcher.Instance

		table.insert(slot0_1.loadingIdList, slot1:Enqueue(slot1_1.model, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			slot6_1 = Object.Instantiate(slot0)

			slot0_2()
		end), true, true))
	end)
	table.insert(slot5, function (slot0)
		local slot4, slot5
		slot4 = slot3_1
		slot5 = slot4_1

		slot0_1:BuildPreviewPart(slot6_1, slot4 or {}, slot5 or {}, slot0)
	end)
	table.insert(slot5, function (slot0, slot1, slot2)
		slot0_1:LoadAnimator(slot6_1, slot1, slot1_1.animator, slot0, slot2)
	end)
	table.insert(slot5, function (slot0)
		slot6_1 = slot0_1:NestModel(slot6_1)

		slot0()
	end)
	seriesAsync(slot5, function ()
		slot2_1(slot6_1)
	end)
end

slot0.GetCommanderModel = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot6, slot7_1
	slot6 = {}
	slot7_1 = nil

	table.insert(slot6, function (slot0_2)
		local slot1
		slot1 = IslandAssetLoadDispatcher.Instance

		table.insert(slot0_1.loadingIdList, slot1:Enqueue(slot1_1.model, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			slot7_1 = Object.Instantiate(slot0)

			slot0_2()
		end), true, true))
	end)

	if slot3_1 then
		table.insert(slot6, function (slot0)
			slot0_1:BuildVisterPart(slot7_1, slot3_1, slot4_1, slot0)
		end)
	else
		table.insert(slot6, function (slot0)
			slot0_1:BuildCommanderPart(slot7_1, slot0)
		end)
	end

	table.insert(slot6, function (slot0, slot1, slot2)
		slot0_1:LoadAnimator(slot7_1, slot1, slot1_1.animator, slot0, slot2)
	end)
	table.insert(slot6, function (slot0)
		slot7_1 = slot0_1:NestModel(slot7_1)

		slot0()
	end)

	if slot5_1 and slot5_1 ~= "" then
		table.insert(slot6, function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:GetPool(slot5_0)

			slot1:GetObject(slot5_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTree), function (slot0)
				GetOrAddComponent(slot7_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner)).graph = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot6, function ()
		slot2_1(slot7_1)
	end)
end

slot0.ReturnCommanderModel = function(slot0, slot1, slot2)
	local slot4
	if slot2 and slot2 ~= "" then
		slot4 = GetOrAddComponent(slot1, typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner))

		slot0:GetPool(slot5_0):ReturnObject(slot2, slot4.graph)

		slot4.graph = nil
	end

	Object.Destroy(slot1)
end

slot0.GetDelegateEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot10_0):GetObject(slot1, typeof(GameObject), slot2)
end

slot0.ReturnDelegateEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot10_0):ReturnObject(slot1, slot2)
end

slot0.ClearDelegateEffect = function(slot0)
	slot0:GetPool(slot10_0):Clear()
end

slot0.GetFishRod = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1, slot6_1
	slot4_1 = slot0:GetPool(slot12_0)
	slot5_1 = slot0:GetPool(slot4_0)
	slot6_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot4_1

			slot1:GetObject(slot1_1, typeof(GameObject), function (slot0)
				slot6_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot5_1

			slot1:GetObject(slot2_1, typeof(RuntimeAnimatorController), function (slot0)
				GetOrAddComponent(slot6_1, typeof(Animator)).runtimeAnimatorController = slot0

				slot0_2()
			end)
		end
	}, function ()
		slot3_1(slot6_1)
	end)
end

slot0.ReturnFishRod = function(slot0, slot1, slot2, slot3)
	slot0:GetPool(slot4_0):ReturnObject(slot2, GetOrAddComponent(slot3, typeof(Animator)).runtimeAnimatorController)
	slot0:GetPool(slot12_0):ReturnObject(slot1, slot3)
end

slot0.GetFish = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1, slot6_1
	slot4_1 = slot0:GetPool(slot13_0)
	slot5_1 = slot0:GetPool(slot4_0)
	slot6_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot4_1

			slot1:GetObject(slot1_1, typeof(GameObject), function (slot0)
				slot6_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot5_1

			slot1:GetObject(slot2_1, typeof(RuntimeAnimatorController), function (slot0)
				GetOrAddComponent(slot6_1, typeof(Animator)).runtimeAnimatorController = slot0

				slot0_2()
			end)
		end
	}, function ()
		slot3_1(slot6_1)
	end)
end

slot0.ReturnFish = function(slot0, slot1, slot2, slot3)
	slot0:GetPool(slot4_0):ReturnObject(slot2, GetOrAddComponent(slot3, typeof(Animator)).runtimeAnimatorController)
	slot0:GetPool(slot13_0):ReturnObject(slot1, slot3)
end

slot0.GetUI = function(slot0, slot1, slot2)
	slot0:GetPool(slot14_0):GetObject("ui/" .. slot1, typeof(GameObject), slot2)
end

slot0.ReturnUI = function(slot0, slot1, slot2)
	slot0:GetPool(slot14_0):ReturnObject("ui/" .. slot1, slot2)
end

slot0.GetFishingEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot15_0):GetObject(slot1, typeof(GameObject), slot2)
end

slot0.ReturnFishingEffect = function(slot0, slot1, slot2)
	slot0:GetPool(slot15_0):ReturnObject(slot1, slot2)
end

slot0.ClearFishingEffect = function(slot0)
	slot0:GetPool(slot15_0):Clear()
end

slot0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0.pools) do
		slot5:Dispose()
	end

	slot0.pools = nil
	slot1 = ipairs
	slot2 = slot0.loadingIdList or {}

	for slot4, slot5 in slot1(slot2) do
		IslandAssetLoadDispatcher.Instance:Cancel(slot5)
	end

	slot0.loadingIdList = nil
end

return slot0
