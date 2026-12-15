slot0 = class("IslandGroundSystemBuilder", import(".IslandSystemBuilder"))

slot0.Load = function(slot0, slot1, slot2_1)
	slot0:CreateNode(slot1, function (slot0)
		slot2_1(slot0)
	end)
end

slot0.CreateNode = function(slot0_1, slot1, slot2_1)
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

return slot0
