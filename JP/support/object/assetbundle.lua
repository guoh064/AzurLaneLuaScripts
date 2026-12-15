pg = pg or {}
slot1 = class("AssetBundle")
pg.AssetBundle = slot1

slot1.Ctor = function(slot0, slot1)
	slot0.path = slot1
end

slot1.Load = function(slot0_1, slot1_1, slot2_1, slot3_1)
	assert(not slot0_1.ab)

	slot0_1.abs = {}

	if slot1_1 then
		seriesAsync({
			function (slot0)
				if not slot2_1 then
					return slot0()
				end

				parallelAsync(underscore.map(table.CArrayToArray(ResourceMgr.Inst:GetAllDependencies(slot0_1.path)), function (slot0_3)
					return function (slot0_4)
						AssetBundleHelper.LoadAssetBundle(slot0_3, slot1_1, false, function (slot0)
							table.insert(slot0_1.abs, slot0)
							slot0_4()
						end)
					end
				end), slot0)
			end
		}, function ()
			ResourceMgr.Inst:loadAssetBundleAsync(slot0_1.path, function (slot0)
				slot0_1.ab = slot0

				existCall(slot3_1, slot0_1)
			end)
		end)
	else
		if slot2_1 then
			for slot8, slot9 in ipairs(table.CArrayToArray(ResourceMgr.Inst:GetAllDependencies(slot0_1.path))) do
				table.insert(slot0_1.abs, AssetBundleHelper.LoadAssetBundle(slot9, slot1_1, false, nil))
			end
		end

		slot0_1.ab = ResourceMgr.Inst:loadAssetBundleSync(slot0_1.path)

		existCall(slot3_1, slot0_1)

		return slot0_1
	end
end

slot1.LoadAssetSync = function(slot0, slot1, ...)
	slot1 = slot0:ChangeAssetName(slot1)

	if not slot0.ab then
		warning(string.format("without assetbundle:%s", slot0.path))

		return nil
	end

	return ResourceMgr.Inst:LoadAssetSync(slot0.ab, slot1, ...)
end

slot1.LoadAssetAsync = function(slot0, slot1, slot2, slot3, ...)
	slot1 = slot0:ChangeAssetName(slot1)

	if not slot0.ab then
		warning(string.format("without assetbundle:%s", slot0.path))

		return nil
	end

	return ResourceMgr.Inst:LoadAssetAsync(slot0.ab, slot1, slot2, UnityEngine.Events.UnityAction_UnityEngine_Object(slot3), ...)
end

slot1.GetAllAssetNames = function(slot0)
	return table.CArrayToArray(slot0.ab:GetAllAssetNames())
end

slot1.ChangeAssetName = function(slot0, slot1)
	if slot1 == nil or slot1 == "" or string.find(slot1, "/") then
		return slot1 or ""
	elseif not AssetBundleHelper.bundleDic[slot0.path] then
		slot0:BuildAssetNameDic()
	end

	return AssetBundleHelper.bundleDic[slot0.path][string.lower(slot1)] or slot1
end

slot1.BuildAssetNameDic = function(slot0)
	if AssetBundleHelper.bundleDic[slot0.path] then
		return
	end

	AssetBundleHelper.BuildAssetNameDic(slot0.path, slot0:GetAllAssetNames())
end

slot1.ClearDependenciesBundle = function(slot0)
	for slot4, slot5 in ipairs(slot0.abs) do
		slot5:Dispose()
	end

	slot0.abs = {}
end

slot1.ForceClearRef = function(slot0, slot1)
	slot0:ClearDependenciesBundle()
	AssetBundleHelper.UnloadAssetBundle(slot0.path, slot1)

	slot0.ab = nil
end

slot1.Dispose = function(slot0, slot1)
	if slot0.ab then
		slot0:ForceClearRef(slot1)
	end
end
