slot0 = class("IslandBaseBuilder")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.view = slot1

	assert(slot2)

	slot0.unitListType = slot2
	slot0.loadingIdList = {}
	slot0.insIdList = {}
end

slot0.Build = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1:GetModule(slot0_1.view, slot1_1)

	assert(slot0_1.unitListType)
	slot3_1:SetUnitType(slot0_1.unitListType)

	slot4_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:Load(slot1_1, function (slot0)
				slot4_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:LoadTimeline(slot4_1, slot3_1, slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:LoadOtherPart(slot4_1, slot3_1, slot1_1, slot0)
		end
	}, function ()
		slot0_1:AddTypeAndID(slot4_1, slot3_1)
		slot0_1:AddComponents(slot4_1, slot1_1)
		slot0_1:SetTag(slot4_1)
		slot3_1:Init(slot4_1, slot0_1)
		existCall(slot2_1, slot3_1)
	end)

	return slot3_1
end

slot0.AddTypeAndID = function(slot0, slot1, slot2)
	slot3 = GetOrAddComponent(slot1, typeof(WorldObjectItem))
	slot3.type = slot2:GetUnitType()
	slot3.id = slot2.id
end

slot0.GetView = function(slot0)
	return slot0.view
end

slot0.GetPoolMgr = function(slot0)
	return slot0.view:GetPoolMgr()
end

slot0.AddLoadingID = function(slot0, slot1)
	table.insert(slot0.loadingIdList, slot1)
end

slot0.Dispose = function(slot0)
	for slot4, slot5 in ipairs(slot0.insIdList) do
		FrameAsyncInstantiateManager.Instance:Cancel(slot5)
	end

	slot0.insIdList = nil

	for slot4, slot5 in ipairs(slot0.loadingIdList) do
		IslandAssetLoadDispatcher.Instance:Cancel(slot5)
	end

	slot0.loadingIdList = nil
end

slot0.Load = function(slot0, slot1, slot2)
	assert(false, "overwrite !!!")
end

slot0.Recycle = function(slot0, slot1, slot2)
	assert(false, "overwrite !!!")
end

slot0.GetModule = function(slot0, slot1, slot2)
	assert(false, "overwrite !!!")
end

slot0.SetTag = function(slot0, slot1)
end

slot0.AddComponents = function(slot0, slot1)
end

slot0.LoadTimeline = function(slot0, slot1, slot2, slot3, slot4)
	slot4()
end

slot0.LoadOtherPart = function(slot0, slot1, slot2, slot3, slot4)
	slot4()
end

slot0.OnDispose = function(slot0)
end

return slot0
