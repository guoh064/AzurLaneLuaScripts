local slot0, slot1_0
AssetBundleHelper = {}
slot0 = AssetBundleHelper
slot1_0 = ResourceMgr.Inst

slot0.LoadAsset = function(slot0, slot1, slot2)
	return slot1_0:LoadAsset(string.lower(slot0), slot1, slot2)
end

slot0.LoadAssetAsync = function(slot0, slot1, slot2, slot3)
	slot1_0:LoadAssetAsync(string.lower(slot0), slot1, slot2, slot3)
end

slot0.LoadManyAssets = function(slot0, slot1, slot2)
	return slot1_0:LoadManyAssets(string.lower(slot0), slot1, slot2):ToTable()
end

slot0.LoadAllAssets = function(slot0, slot1, slot2)
	return slot1_0:LoadAllAssets(string.lower(slot0), slot1):ToTable()
end

slot0.LoadAllAssetsAsync = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = slot1_0

	slot3:LoadAllAssetsAsync(string.lower(slot0), slot1, function (slot0)
		existCall(slot2_1, slot0:ToTable())
	end)
end

slot0.StoreAssetBundle = function(slot0, slot1)
	slot1_0:StoreAssetBundle(string.lower(slot0), slot1)
end

slot0.UnstoreAssetBundle = function(slot0, slot1)
	slot1_0:UnstoreAssetBundle(string.lower(slot0), slot1)
end

slot0.BundleExist = function(slot0)
	return slot1_0:BundleExist(string.lower(slot0))
end

slot0.LoadShaderAndCached = function(slot0, slot1)
	slot1_0:LoadShaderAndCached(string.lower(slot0), slot1)
end

slot0.GetShader = function(slot0)
	return slot1_0:GetShader(slot0)
end

slot0.GetTotalRefList = function(slot0)
	if not slot0 or #slot0 == 0 then
		return {}
	else
		return slot1_0:GetTotalRefList(slot0):ToTable()
	end
end

slot0.UnloadUnusedAssetBundles = function()
	return slot1_0:UnloadUnusedAssetBundles()
end

slot0.ResUnloadAsync = function()
	return slot1_0:ResUnloadAsync()
end

return slot0
