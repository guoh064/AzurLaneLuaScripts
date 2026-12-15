local slot0_0, slot1_0
AssetBundleHelper = {}
slot0_0 = AssetBundleHelper

slot0_0.GetClass = function()
	if EDITOR_TOOL then
		return pg.AssetBundleEditor
	else
		return pg.AssetBundle
	end
end

slot0_0.LoadAssetBundle = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0_0.GetClass().New(string.lower(slot0))

	slot4:Load(slot1, slot2, slot3)

	return slot4
end

slot0_0.UnloadAssetBundle = function(slot0, slot1, slot2)
	if not EDITOR_TOOL then
		ResourceMgr.Inst:ClearBundleRef(slot0, defaultValue(slot1, false), defaultValue(slot2, false))
	end
end

slot0_0.AutoUnloadAssetBundle = function(slot0_1, slot1_1)
	onNextTick(function ()
		if slot1_1 then
			slot0_1:Dispose()
		else
			slot0_1:ClearDependenciesBundle()
		end
	end)
end

slot0_0.LoadAsset = function(slot0, slot1_1, slot2_1, slot3, slot4_1, slot5_1)
	local slot6, slot8, slot9, slot10, slot7_1
	slot6 = slot0
	slot7_1 = slot1_1

	if HXSet.isHx() then
		if slot1_1 == "" or slot1_1 == nil then
			if checkABExist(slot6 .. "_hx") then
				slot6 = slot6 .. "_hx"
			end
		elseif slot7_1 ~= nil then
			slot7_1 = slot7_1 .. "_hx"
		end
	end

	if slot3 then
		AssetBundleHelper.LoadAssetBundle(slot6, slot3, true, function (slot0_2)
			local slot1, slot2, slot3, slot4
			slot1 = true

			if slot1_1 ~= "" then
				slot1 = table.contains(slot0_2:GetAllAssetNames(), slot0_2:ChangeAssetName(slot7_1))
			end

			slot3 = slot0_2
			slot2 = slot0_2.LoadAssetAsync
			slot4 = slot1 and slot7_1

			slot2(slot3, slot4 or slot1_1, slot2_1, function (slot0)
				slot4_1(slot0)
				slot0_0.AutoUnloadAssetBundle(slot0_2, slot5_1)
			end, false, false)
		end)
	else
		slot8 = AssetBundleHelper.LoadAssetBundle(slot6, slot3, true)
		slot9 = true

		if slot1_1 ~= "" then
			slot9 = table.contains(slot8:GetAllAssetNames(), slot8:ChangeAssetName(slot7_1))
		end

		slot10 = slot8:LoadAssetSync(slot9 and slot7_1 or slot1_1, slot2_1, false, false)

		existCall(slot4_1, slot10)
		slot0_0.AutoUnloadAssetBundle(slot8, slot5_1)

		return slot10
	end
end

slot0_0.LoadManyAssets = function(slot0, slot1_1, slot2_1, slot3, slot4_1, slot5_1)
	local slot7, slot6_1
	slot6_1 = {}

	if slot3 then
		AssetBundleHelper.LoadAssetBundle(slot0, slot3, true, function (slot0_2)
			parallelAsync(underscore.map(slot1_1, function (slot0_3)
				return function (slot0_4)
					local slot1
					slot1 = slot0_2

					slot1:LoadAssetAsync(slot0_3, slot2_1, function (slot0)
						slot6_1[slot0_3] = slot0

						slot0_4()
					end, false, false)
				end
			end), function ()
				slot4_1(slot6_1)
				slot0_0.AutoUnloadAssetBundle(slot0_2, slot5_1)
			end)
		end)
	else
		slot7 = AssetBundleHelper.LoadAssetBundle(slot0, slot3, true)

		for slot11, slot12 in ipairs(slot1_1) do
			slot6_1[slot12] = slot7:LoadAssetSync(slot12, slot2_1, false, false)
		end

		existCall(slot4_1, slot6_1)
		slot0_0.AutoUnloadAssetBundle(slot7, slot5_1)

		return slot6_1
	end
end

slot1_0 = {}

slot0_0.StoreAssetBundle = function(slot0, slot1, slot2, slot3)
	slot1_0[slot0] = slot1_0[slot0] or {}

	table.insert(slot1_0[slot0], slot0_0.LoadAssetBundle(slot0, slot1, slot2, slot3))
end

slot0_0.UnstoreAssetBundle = function(slot0, slot1)
	table.remove(slot1_0[slot0]):Dispose(slot1)
end

slot0_0.bundleDic = {}
slot0_0.bundleCount = 0

slot0_0.BuildAssetNameDic = function(slot0, slot1)
	local slot2, slot8
	if slot0_0.bundleDic[slot0] then
		return
	end

	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot7
		slot2[slot8] = slot7
		slot2[string.lower(slot8)] = slot7
		slot8 = GetFileName(slot8)
		slot2[slot8] = slot7
		slot2[string.lower(slot8)] = slot7
		slot8 = string.split(slot8, ".")[1]

		if slot8 then
			slot2[slot8] = slot7
			slot2[string.lower(slot8)] = slot7
		end
	end

	if slot0_0.bundleCount > 500 then
		slot0_0.bundleCount = 0
		slot0_0.bundleDic = {}
	end

	slot0_0.bundleCount = slot0_0.bundleCount + 1
	slot0_0.bundleDic[slot0] = slot2
end

slot0_0.GetTotalRefList = function(slot0)
	local slot2, slot3
	if not slot0 or #slot0 == 0 then
		return {}
	end

	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(ResourceMgr.Inst:GetFullDependencies(slot0):ToTable()) do
		if not slot2[slot8] then
			slot2[slot8] = true

			table.insert(slot3, slot8)
		end
	end

	return slot3
end

return slot0_0
