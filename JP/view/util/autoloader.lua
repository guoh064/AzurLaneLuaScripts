local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0
slot0_0 = class("AutoLoader")
slot1_0 = false
slot2_0 = false
slot3_0 = import("view.util.RequestPackages.LoadPrefabRequestPackage")
slot4_0 = import("view.util.RequestPackages.LoadReferenceRequestPackage")
slot5_0 = import("view.util.RequestPackages.LoadLive2dRequestPackage")
slot6_0 = import("view.util.RequestPackages.LoadBundleRequesetPackage")
slot7_0 = import("view.util.RequestPackages.GetSpineRequestPackage")
slot8_0 = import("view.util.RequestPackages.GetPrefabRequestPackage")
slot9_0 = import("view.util.RequestPackages.GetSpriteRequestPackage")
slot10_0 = import("view.util.RequestPackages.ReturnPrefabRequestPackage")
slot11_0 = import("view.util.RequestPackages.ReturnSpineRequestPackage")
slot12_0 = import("view.util.RequestPackages.UnloadBundleRequesetPackage")
slot13_0 = import("view.util.RequestPackages.DestroyAtlasPoolRequestPackage")
slot0_0.PartLoading = bit.lshift(1, 0)
slot0_0.PartLoaded = bit.lshift(1, 1)

slot0_0.Ctor = function(slot0)
	slot0._loadingRequest = {}
	slot0._returnRequest = {}
	slot0._instKeyDict = {}
	slot0._keyInstDict = {}
	slot0._groupDict = {}
end

slot0_0.GenerateUID4LoadingRequest = function(slot0)
	slot0._uidCounter = (slot0._uidCounter or 0) + 1

	assert(slot0._uidCounter ~= 0, "Error on Generating UID Too much times")

	return slot0._uidCounter
end

slot0_0.GetPrefab = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot2_1 = slot2_1 or ""

	slot0_1:ClearRequest(slot4_1)

	slot4_1 = slot4_1 or slot0_1:GenerateUID4LoadingRequest()
	slot5 = nil
	slot5 = slot8_0.New(slot1_1, slot2_1, function (slot0)
		slot0_1._loadingRequest[slot4_1] = nil
		slot0_1._instKeyDict[slot0] = slot4_1
		slot0_1._keyInstDict[slot4_1] = slot0
		slot0_1._returnRequest[slot4_1] = slot10_0.New(slot1_1, slot2_1, slot0)

		if slot3_1 then
			slot3_1(slot0)
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Path: " .. slot1_1 .. " Name: " .. slot2_1 .. " ;")
	end

	slot0_1._loadingRequest[slot4_1] = slot5

	slot5:Start()

	return slot4_1
end

slot0_0.GetPrefabBYStopLoading = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot2_1 = slot2_1 or ""

	slot0_1:ClearRequest(slot4_1, slot0_0.PartLoading)

	slot4_1 = slot4_1 or slot0_1:GenerateUID4LoadingRequest()
	slot5 = nil
	slot5 = slot8_0.New(slot1_1, slot2_1, function (slot0)
		slot0_1._loadingRequest[slot4_1] = nil

		slot0_1:ClearRequest(slot4_1, slot0_0.PartLoaded)

		slot0_1._instKeyDict[slot0] = slot4_1
		slot0_1._keyInstDict[slot4_1] = slot0
		slot0_1._returnRequest[slot4_1] = slot10_0.New(slot1_1, slot2_1, slot0)

		if slot3_1 then
			slot3_1(slot0)
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Path: " .. slot1_1 .. " Name: " .. slot2_1 .. " ;")
	end

	slot0_1._loadingRequest[slot4_1] = slot5

	slot5:Start()

	return slot4_1
end

slot0_0.GetPrefabBYGroup = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = slot0:GetPrefab(slot1, slot2, slot3)
	slot0._groupDict[slot5] = slot4

	return slot5
end

slot0_0.ReturnPrefab = function(slot0, slot1)
	slot0:ClearRequest(slot0._instKeyDict[go(slot1)])
end

slot0_0.ReturnGroup = function(slot0, slot1)
	if not slot1 then
		return
	end

	for slot5, slot6 in pairs(slot0._groupDict) do
		if slot6 == slot1 then
			slot0:ClearRequest(slot5)
		end
	end
end

slot0_0.GetSpine = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	if not noEmptyStr(slot1_1) then
		return
	end

	slot1_1 = slot1_1 or ""

	slot0_1:ClearRequest(slot3_1)

	slot3_1 = slot3_1 or slot0_1:GenerateUID4LoadingRequest()
	slot4 = nil
	slot4 = slot7_0.New(slot1_1, function (slot0)
		slot0_1._loadingRequest[slot3_1] = nil
		slot0_1._instKeyDict[slot0] = slot3_1
		slot0_1._keyInstDict[slot3_1] = slot0
		slot0_1._returnRequest[slot3_1] = slot11_0.New(slot1_1, slot0)

		if slot2_1 then
			slot2_1(slot0)
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Spine: " .. slot1_1 .. " ;")
	end

	slot0_1._loadingRequest[slot3_1] = slot4

	slot4:Start()

	return slot3_1
end

slot0_0.ReturnSpine = function(slot0, slot1)
	slot0:ClearRequest(slot0._instKeyDict[go(slot1)])
end

slot0_0.GetSprite = function(slot0, slot1, slot2, slot3, slot4)
	slot3:GetComponent(typeof(Image)).enabled = false

	return slot0:GetSpriteQuiet(slot1, slot2, slot3, slot4)
end

slot0_0.GetSpriteQuiet = function(slot0, slot1, slot2, slot3_1, slot4_1)
	local slot5
	slot5 = tf(slot3_1)

	slot0:GetSpriteDirect(slot1, slot2 or "", function (slot0)
		local slot1
		slot1 = slot3_1:GetComponent(typeof(Image))
		slot1.enabled = true
		slot1.sprite = slot0

		if slot4_1 then
			slot1:SetNativeSize()
		end
	end, slot5)

	return slot5
end

slot0_0.GetSpriteDirect = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot7, slot8, slot5_1, slot6_1
	slot1_1, slot2_1 = HXSet.autoHxShiftPath(slot1_1, slot2_1)

	slot0_1:ClearRequest(slot4_1)

	slot4_1 = slot4_1 or slot0_1:GenerateUID4LoadingRequest()

	slot5_1 = function(slot0)
		slot0_1._loadingRequest[slot4_1] = nil

		if slot3_1 then
			slot3_1(slot0)
		end
	end

	slot6_1 = function(slot0, slot1, slot2)
		local slot3
		slot3 = slot9_0.New(slot0, slot1, slot2)

		if slot1_0 then
			warning("AutoLoader Loading Atlas: " .. slot0 .. " Name: " .. slot1 .. " ;")
		end

		slot0_1._loadingRequest[slot4_1] = slot3
		slot0_1._returnRequest[slot0] = slot13_0.New(slot0)

		slot3:Start()
	end

	if HXSet.isHx() then
		slot7 = slot1_1
		slot8 = slot2_1

		if slot2_1 == "" then
			if checkABExist(slot7 .. "_hx") then
				slot7 = slot7 .. "_hx"
			end
		else
			slot8 = slot8 .. "_hx"
		end

		slot6_1(slot7, slot8, function (slot0)
			if slot0 == nil then
				slot6_1(slot1_1, slot2_1, slot5_1)
			else
				slot5_1(slot0)
			end
		end)
	else
		slot6_1(slot1_1, slot2_1, slot5_1)
	end

	return slot4_1
end

slot0_0.GetOffSpriteRequest = function(slot0, slot1)
	slot0:ClearRequest(slot1)
end

slot0_0.LoadPrefab = function(slot0_1, slot1, slot2, slot3_1, slot4_1)
	local slot5
	slot2 = slot2 or ""

	slot0_1:ClearRequest(slot4_1)

	slot4_1 = slot4_1 or slot0_1:GenerateUID4LoadingRequest()
	slot5 = nil
	slot5 = slot3_0.New(slot1, slot2, function (slot0)
		slot0_1._loadingRequest[slot4_1] = nil

		if slot3_1 then
			slot3_1(slot0)
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Once Path: " .. slot1 .. " Name: " .. slot2 .. " ;")
	end

	slot0_1._loadingRequest[slot4_1] = slot5

	slot5:Start()

	return slot4_1
end

slot0_0.LoadLive2D = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5
	slot4 = nil
	slot5, slot1 = HXSet.autoHxShift("live2d/", slot1)
	slot4 = slot5 .. slot1

	slot0_1:ClearRequest(slot3_1)

	slot3_1 = slot3_1 or slot0_1:GenerateUID4LoadingRequest()
	slot5 = nil
	slot5 = slot5_0.New(slot4, "", function (slot0)
		slot0_1._loadingRequest[slot3_1] = nil

		if slot2_1 then
			slot2_1(slot0)
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Live2D Once Path: " .. slot4 .. " Name: " .. slot1 .. " ;")
	end

	slot0_1._loadingRequest[slot3_1] = slot5

	slot5:Start()

	return slot3_1
end

slot0_0.LoadSprite = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot7, slot5_1, slot6_1
	slot5_1 = slot3:GetComponent(typeof(Image))
	slot5_1.enabled = false
	slot2 = slot2 or ""
	slot6_1 = tf(slot3)

	slot0_1:ClearRequest(slot6_1)

	slot7 = nil
	slot7 = slot4_0.New(slot1, slot2, typeof(Sprite), function (slot0)
		slot0_1._loadingRequest[slot6_1] = nil
		slot5_1.enabled = true
		slot5_1.sprite = slot0

		if slot4_1 then
			slot5_1:SetNativeSize()
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Once Path: " .. slot1 .. " Name: " .. slot2 .. " ;")
	end

	slot0_1._loadingRequest[slot6_1] = slot7

	slot7:Start()

	return slot6_1
end

slot0_0.LoadReference = function(slot0_1, slot1, slot2, slot3, slot4_1, slot5_1)
	local slot6
	slot2 = slot2 or ""

	slot0_1:ClearRequest(slot5_1)

	slot5_1 = slot5_1 or slot0_1:GenerateUID4LoadingRequest()
	slot6 = nil
	slot6 = slot4_0.New(slot1, slot2, slot3, function (slot0)
		slot0_1._loadingRequest[slot5_1] = nil

		if slot4_1 then
			slot4_1(slot0)
		end
	end)

	if slot1_0 then
		warning("AutoLoader Loading Once Path: " .. slot1 .. " Name: " .. slot2 .. " ;")
	end

	slot0_1._loadingRequest[slot5_1] = slot6

	slot6:Start()

	return slot5_1
end

slot0_0.DestroyAtlas = function(slot0, slot1)
	slot0:ClearRequest(slot1)
end

slot0_0.LoadBundle = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot0_1:GenerateUID4LoadingRequest()
	slot4 = nil
	slot4 = slot6_0.New(slot1_1, function (slot0)
		slot0_1._loadingRequest[slot3_1] = nil
		slot0_1._returnRequest[slot3_1] = slot12_0.New(slot1_1)

		existCall(slot2_1, slot0)
	end)

	if slot1_0 then
		warning("AutoLoader Loading Bundle: " .. slot1_1 .. " ;")
	end

	slot0_1._loadingRequest[slot3_1] = slot4

	slot4:Start()

	return slot3_1
end

slot0_0.GetRequestPackage = function(slot0, slot1, slot2)
	slot2 = slot2 or slot0_0.PartLoading + slot0_0.PartLoaded

	return bit.band(slot2, slot0_0.PartLoading) > 0 and slot0._loadingRequest[slot1] or bit.band(slot2, slot0_0.PartLoaded) > 0 and slot0._returnRequest[slot1] or nil
end

slot0_0.GetLoadingRP = function(slot0, slot1)
	return slot0._loadingRequest[slot1]
end

slot0_0.ClearRequest = function(slot0, slot1, slot2)
	local slot3
	if (not slot2 or bit.band(slot2, slot0_0.PartLoading) > 0) and slot0._loadingRequest[slot1] then
		if slot2_0 then
			slot3 = slot0._loadingRequest[slot1]

			warning("AutoLoader Unload loading Path: " .. slot3.path .. " Name: " .. slot3.name .. " ;")
		end

		slot0._loadingRequest[slot1]:Stop()

		slot0._loadingRequest[slot1] = nil
	end

	if not slot2 or bit.band(slot2, slot0_0.PartLoaded) > 0 then
		if slot0._returnRequest[slot1] then
			if slot2_0 then
				slot3 = slot0._returnRequest[slot1]

				if isa(slot3, slot11_0) then
					warning("AutoLoader Unload Spine: " .. slot3.name .. " ;")
				elseif isa(slot3, slot13_0) then
					warning("AutoLoader Unload Atlas: " .. slot3.path .. " ;")
				elseif isa(slot3, slot12_0) then
					warning("AutoLoader Unload Bundle: " .. slot3.path .. " ;")
				elseif isa(slot3, slot10_0) then
					warning("AutoLoader Unload Path: " .. slot3.path .. " Name: " .. slot3.name .. " ;")
				else
					warning("Not Handle " .. slot3.__cname .. " " .. (slot3.name or "NIL"))
				end
			end

			slot0._returnRequest[slot1]:Start()

			slot0._returnRequest[slot1] = nil
		end

		if slot0._keyInstDict[slot1] then
			slot0._instKeyDict[slot0._keyInstDict[slot1]] = nil
			slot0._keyInstDict[slot1] = nil
		end
	end

	if slot1 then
		slot0._groupDict[slot1] = nil
	end
end

slot0_0.ClearLoadingRequests = function(slot0)
	for slot4 in pairs(slot0._loadingRequest) do
		slot0:ClearRequest(slot4)
	end

	table.clear(slot0._loadingRequest)
end

slot0_0.ClearLoadedRequests = function(slot0)
	for slot4 in pairs(slot0._returnRequest) do
		slot0:ClearRequest(slot4)
	end

	table.clear(slot0._returnRequest)
end

slot0_0.ClearRequests = function(slot0)
	slot0:ClearLoadingRequests()
	slot0:ClearLoadedRequests()
	table.clear(slot0._instKeyDict)
	table.clear(slot0._keyInstDict)
end

slot0_0.RegisterLoaded = function(slot0, slot1, slot2_1)
	slot0._instKeyDict[slot2_1] = slot1
	slot0._keyInstDict[slot1] = slot2_1
	slot0._returnRequest[slot1] = {
		Start = function ()
			Destroy(slot2_1)
		end
	}
end

slot0_0.Clear = function(slot0)
	slot0:ClearRequests()
end

return slot0_0
