slot0 = class("IslandGenericBuilder", import(".IslandBaseBuilder"))

slot0.Load = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = {}
	slot4_1 = nil

	table.insert(slot3, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:LoadAsset(slot1_1, function (slot0)
			slot4_1 = slot0

			slot0_2()
		end)
	end)
	table.insert(slot3, function (slot0)
		slot0_1:SetupBT(slot4_1, slot1_1:GetBehaviourTree(), slot0)
	end)
	seriesAsync(slot3, function ()
		slot2_1(slot4_1)
	end)
end

slot0.LoadAsset = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = IslandAssetLoadDispatcher.Instance

	slot0_1:AddLoadingID(slot3:Enqueue(slot1:GetAssetPath(), "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = FrameAsyncInstantiateManager.Instance

		table.insert(slot0_1.insIdList, slot1:EnqueueInstantiate(slot0, function (slot0)
			slot2_1(slot0)
		end))
	end), true, true))
end

slot0.SetupBT = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4
	if not slot2_1 or slot2_1 == "" then
		slot3_1()

		return
	end

	slot4 = IslandAssetLoadDispatcher.Instance

	slot0:AddLoadingID(slot4:Enqueue(slot2_1, "", typeof(NodeCanvas.BehaviourTrees.BehaviourTree), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		assert(slot0, slot2_1)

		GetOrAddComponent(slot1_1, typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner)).graph = slot0

		slot3_1()
	end), true, true))
end

slot0.Recycle = function(slot0, slot1, slot2)
	Object.Destroy(slot2)
end

return slot0
