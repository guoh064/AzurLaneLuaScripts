local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("Dorm3dLoader")
slot1_0 = nil

slot2_0 = function()
	local slot0, slot1, slot2
	if slot1_0 ~= nil then
		return slot1_0
	end

	slot0 = PLATFORM_CODE == PLATFORM_JP and DORM3D_USE_LEGACY_LOADER
	slot1 = AutoLoader.GetAsset and AutoLoader.CancelRequest and AutoLoader.StoreBundle and AutoLoader.StartRequest
	slot2 = AutoLoader.LoadReference and AutoLoader.ClearRequest and AutoLoader.LoadBundle and AutoLoader.RegisterLoaded

	assert(slot1 or slot2, "Dorm3D: unsupported AutoLoader")

	slot1_0 = slot2 and not slot0 and not slot1 or false

	if slot1_0 ~= slot0 then
		warning("Dorm3D: loader configuration mismatch, using " .. (slot1_0 and "legacy" or "new") .. " AutoLoader")
	end

	return slot1_0
end

slot0.Ctor = function(slot0, slot1)
	slot0.legacy = slot2_0()
	slot0.owned = slot0.legacy or not slot1

	if slot0.owned then
		slot0.loader = AutoLoader.New()
	else
		slot0.loader = slot1._loader

		if not slot0.loader then
			error("Dorm3D: bind scene loader during preload")
		end
	end

	if slot0.legacy then
		slot0.pending = {}
	end
end

slot0.GetPrefab = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot6, slot5_1
	if not slot0.legacy then
		return slot0.loader:GetPrefab(slot1, slot2, slot3, slot4_1)
	end

	assert(slot3, "Dorm3D: legacy GetPrefab requires async")

	slot5_1 = {}
	slot6 = slot0.loader

	return slot6:GetPrefab(slot1, slot2, function (slot0)
		slot4_1(slot0, slot5_1)
	end, slot5_1)
end

slot0.GetAsset = function(slot0, slot1_1, slot2, slot3, slot4, slot5_1)
	local slot7, slot6_1
	if not slot0.legacy then
		return slot0.loader:GetAsset(slot1_1, slot2, slot3, slot4, slot5_1)
	end

	assert(slot4, "Dorm3D: legacy GetAsset requires async")

	slot6_1 = {}
	slot7 = slot0.loader

	return slot7:LoadReference(slot1_1, slot2, slot3, function (slot0)
		if IsNil(slot0) then
			warning("Dorm3D: failed to load asset " .. slot1_1)

			return
		end

		slot5_1(slot0, slot6_1)
	end, slot6_1)
end

slot3_0 = function(slot0, slot1_1)
	local slot2, slot3_1
	slot2, slot3_1 = HXSet.autoHxShiftPath(slot0, "")

	AssetBundleHelper.LoadAssetBundle(slot2, true, true, function (slot0)
		local slot1
		if not EDITOR_TOOL and IsNil(slot0.ab) then
			slot0:ClearDependenciesBundle()

			return slot1_1(nil)
		end

		AssetBundleHelper.AutoUnloadAssetBundle(slot0, true)

		slot1 = nil

		if EDITOR_TOOL or #slot0:GetAllAssetNames() > 0 then
			slot1 = slot0:LoadAssetSync(slot3_1, typeof(GameObject), false, false)
		end

		slot1_1(slot1)
	end)
end

slot0.LoadPrefabWithResult = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	if not slot0_1.legacy then
		slot4_1 = GetPrefabRequestPackage.New(slot1, "", true, slot2_1)

		slot4_1:SetLoadResultCallback(function (slot0)
			if not slot0 then
				slot3_1()
			end
		end)
		slot0_1.loader:StartRequest(slot4_1)

		return slot4_1
	end

	slot4_1 = {}
	slot0_1.pending[slot4_1] = true

	slot3_0(slot1, function (slot0)
		local slot1
		if not slot0_1.pending[slot4_1] then
			return
		end

		slot0_1.pending[slot4_1] = nil

		if IsNil(slot0) then
			return slot3_1()
		end

		slot1 = Object.Instantiate(slot0)

		slot0_1.loader:RegisterLoaded(slot4_1, slot1)
		slot2_1(slot1, slot4_1)
	end)

	return slot4_1
end

slot0.CancelRequest = function(slot0, slot1)
	if not slot1 or not slot0.loader then
		return
	end

	if slot0.legacy then
		slot0.pending[slot1] = nil

		slot0.loader:ClearRequest(slot1)
	else
		slot0.loader:CancelRequest(slot1)
	end
end

slot0.ClearRequests = function(slot0)
	if not slot0.owned then
		error("Dorm3D: cannot clear a borrowed scene loader")
	end

	if slot0.pending then
		table.clear(slot0.pending)
	end

	slot0.loader:ClearRequests()
end

slot0.Dispose = function(slot0)
	if not slot0.loader then
		return
	end

	if slot0.pending then
		table.clear(slot0.pending)
	end

	if slot0.owned then
		slot0.loader:Clear()
	end

	slot0.loader = nil
end

slot0.LoadFrameInstance = function(slot0, slot1_1)
	if slot2_0() then
		slot3_0(slot0, function (slot0)
			slot1_1(not IsNil(slot0) and Object.Instantiate(slot0) or nil)
		end)
	else
		LoadAnyAsync(slot0, "", typeof(GameObject), slot1_1)
	end
end

slot0.LoadSpriteAsync = function(slot0, slot1, slot2)
	if slot2_0() then
		GetSpriteFromAtlasAsync(slot0, slot1, slot2)
	else
		LoadSpriteAsync(slot0, slot1, slot2)
	end
end

slot4_0 = function(slot0)
	return string.lower(string.gsub(slot0, "\\", "/"))
end

slot0.StoreBundle = function(slot0, slot1_1, slot2_1)
	local slot3
	if not slot0.legacy then
		slot3 = slot0.loader

		return slot3:StoreBundle(slot1_1, function ()
			slot2_1(function (slot0, slot1)
				return AssetBundleHelper.LoadAsset(slot1_1, slot0, slot1)
			end)
		end)
	end

	slot3 = slot0.loader

	return slot3:LoadBundle(slot1_1, function (slot0_2)
		local slot1_2
		assert(slot0_2 and (EDITOR_TOOL or not IsNil(slot0_2.ab)), "Missing Dorm3D bundle: " .. slot1_1)

		slot1_2 = {}

		for slot5, slot6 in ipairs(slot0_2:GetAllAssetNames()) do
			slot1_2[slot4_0(slot6)] = slot6
		end

		slot2_1(function (slot0, slot1)
			local slot2
			slot2 = slot1_2[slot4_0(slot0)]

			assert(slot2, "Missing Dorm3D asset: " .. slot1_1 .. " / " .. slot0)

			return slot0_2:LoadAssetSync(slot2, slot1, false, false)
		end)
	end)
end

return slot0
