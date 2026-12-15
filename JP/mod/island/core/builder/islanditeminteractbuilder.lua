slot0 = class("IslandItemInteractBuilder", import(".IslandGenericBuilder"))

slot0.GetModule = function(slot0, slot1, slot2)
	return IslandInteractUnit.New(slot1, slot2)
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
	seriesAsync(slot3, function ()
		slot2_1(slot4_1)
	end)
end

slot0.AddComponents = function(slot0, slot1, slot2)
	GetOrAddComponent(slot1, "DftCommonSignalReceiver")
end

slot0.LoadTimeline = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot6, slot7_1
	if not slot3:HasTimeline() then
		slot4_1()

		return
	end

	slot6 = {}
	slot7_1 = {}

	for slot11_1, slot12_1 in ipairs(slot3:GetTimeline()) do
		table.insert(slot6, function (slot0_2)
			local slot1, slot2
			slot1 = IslandAssetLoadDispatcher.Instance
			slot2 = slot0_1

			slot2:AddLoadingID(slot1:Enqueue(slot12_1.name, "", typeof(UnityEngine.Playables.PlayableAsset), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				slot7_1[slot11_1] = Object.Instantiate(slot0)

				slot0_2()
			end), true, true))
		end)
	end

	parallelAsync(slot6, function ()
		local slot0
		slot0 = GetOrAddComponent(slot1_1, typeof(UnityEngine.Playables.PlayableDirector))
		slot0.playableAsset = slot7_1[1]

		slot0:Stop()

		slot0.playOnAwake = false

		slot2_1:SetTimelineDic(slot7_1)
		slot4_1()
	end)
end

return slot0
