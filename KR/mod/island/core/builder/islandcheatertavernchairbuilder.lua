slot0 = class("IslandCheaterTavernChairBuilder", import(".IslandGenericBuilder"))

slot0.GetModule = function(slot0, slot1, slot2)
	return IslandCheaterTavernCharUnit.New(slot1, slot2)
end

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
	table.insert(slot3, function (slot0)
		slot4_1 = slot0_1:NestModel(slot4_1)

		slot0()
	end)
	seriesAsync(slot3, function ()
		slot2_1(slot4_1)
	end)
end

slot0.NestModel = function(slot0, slot1)
	slot3 = GameObject.New(slot1.name)

	setParent(slot1.transform, slot3.transform, false)

	return slot3
end

slot0.SetTag = function(slot0, slot1)
	slot1.tag = IslandConst.TAG_NPC
end

slot0.Recycle = function(slot0, slot1, slot2)
	Object.Destroy(slot2)
end

slot0.LoadOtherPart = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot5
	slot5 = IslandAssetLoadDispatcher.Instance

	slot0_1:AddLoadingID(slot5:Enqueue("Island/Effect/Prefab/game/bar/vfx_bar_heidong", "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = FrameAsyncInstantiateManager.Instance

		table.insert(slot0_1.insIdList, slot1:EnqueueInstantiate(slot0, function (slot0)
			setActive(slot0, false)

			slot0.transform.localPosition = Vector3(0, 0.05, 0)

			setParent(slot0, slot1_1)
			slot2_1:SetEffect(slot0)
			slot4_1(slot0)
		end))
	end), true, true))
end

return slot0
