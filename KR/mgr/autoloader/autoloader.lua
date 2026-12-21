slot0 = class("AutoLoader")

slot0.Ctor = function(slot0)
	slot0._loadingRequest = {}
	slot0._instRequestDic = {}
	slot0._requestInstDict = {}
end

slot0.StartRequest = function(slot0_1, slot1_1)
	slot0_1._loadingRequest[slot1_1] = true

	slot1_1:Start(function (slot0)
		assert(slot0_1._loadingRequest[slot1_1])
		existCall(slot1_1.loadResultCallback, slot0)

		if not slot0 then
			slot0_1:CancelRequest(slot1_1)
		end
	end)
end

slot0.CancelRequest = function(slot0, slot1)
	if not slot0._loadingRequest[slot1] then
		return
	end

	slot0._loadingRequest[slot1] = nil

	if slot0._requestInstDict[slot1] then
		slot0:RemoveInst(slot0._requestInstDict[slot1])

		slot0._requestInstDict[slot1] = nil
	end

	slot1:Stop()
end

slot0.RegisterInst = function(slot0, slot1, ...)
	local slot2
	slot2 = slot0._instRequestDic[slot1]
	slot2 = slot2 or {}

	for slot6, slot7 in ipairs({
		...
	}) do
		assert(not slot0._requestInstDict[slot7])

		if slot0._loadingRequest[slot7] then
			table.insert(slot2, slot7)

			slot0._requestInstDict[slot7] = slot1
		end
	end

	slot0._instRequestDic[slot1] = slot2
end

slot0.RemoveInst = function(slot0, slot1)
	if not slot0._instRequestDic[slot1] then
		return
	end

	slot0._instRequestDic[slot1] = nil

	for slot6, slot7 in ipairs(slot0._instRequestDic[slot1]) do
		slot0:CancelRequest(slot7)
	end
end

slot0.GetInstRequest = function(slot0, slot1)
	return slot0._instRequestDic[slot1]
end

slot0.GetRequest = function(slot0, slot1, ...)
	slot2 = slot1.New(...)

	slot0:StartRequest(slot2)

	return slot2
end

slot0.GetAsset = function(slot0, ...)
	return slot0:GetRequest(RequestPackage, ...)
end

slot0.GetPrefab = function(slot0, ...)
	return slot0:GetRequest(GetPrefabRequestPackage, ...)
end

slot0.GetSpine = function(slot0, ...)
	return slot0:GetRequest(GetSpineRequestPackage, ...)
end

slot0.GetSpineChar = function(slot0, ...)
	return slot0:GetRequest(GetSpineCharRequestPackage, ...)
end

slot0.GetPainting = function(slot0, ...)
	return slot0:GetRequest(GetPaintingRequestPackage, ...)
end

slot0.GetSpinePainting = function(slot0, ...)
	return slot0:GetRequest(GetSpinePaintingRequestPackage, ...)
end

slot0.GetLive2D = function(slot0, ...)
	return slot0:GetRequest(GetLive2DRequestPackage, ...)
end

slot0.GetPaintingPrefab = function(slot0, slot1, slot2, slot3)
	slot4 = slot1[1]

	slot0:RemoveInst(slot4)

	slot5 = slot0:GetRequest(GetPaintingPrefabRequestPackage, slot1, slot2, slot3)

	slot0:RegisterInst(slot4, slot5)

	return slot5
end

slot0.GetImageSprite = function(slot0, slot1, slot2, slot3, slot4_1, slot5)
	local slot7, slot6_1
	slot0:RemoveInst(slot3)

	slot6_1 = slot3:GetComponent(typeof(Image))
	slot6_1.enabled = false
	slot7 = slot0:GetAsset(slot1, slot2, typeof(Sprite), true, function (slot0)
		if IsNil(slot6_1) then
			return
		end

		slot6_1.enabled = true
		slot6_1.sprite = slot0

		if slot4_1 then
			slot6_1:SetNativeSize()
		end
	end)

	slot0:RegisterInst(slot3, slot7)

	return slot7
end

slot0.GetLoveLetterMedal = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1, slot6_1
	slot0_1:RemoveInst(slot1_1)

	slot4_1 = {}
	slot5_1, slot6_1 = nil

	parallelAsync({
		function (slot0_2)
			slot4_1.prefab = slot0_1:GetPrefab(slot2_1:GetPrefabName(), "", true, function (slot0)
				slot5_1 = tf(slot0)

				setParent(slot5_1, slot1_1)
				SetComponentEnabled(slot5_1:Find("mask/icon"), typeof(Image), false)
				slot0_2()
			end)
		end,
		function (slot0_2)
			slot4_1.sprite = slot0_1:GetAsset("SquareIcon/" .. slot2_1:GetPainting(), "", typeof(Sprite), true, function (slot0)
				slot6_1 = slot0

				slot0_2()
			end)
		end
	}, function ()
		local slot0, slot2
		setImageSprite(slot5_1:Find("mask/icon"), slot6_1, false)
		SetComponentEnabled(slot5_1:Find("mask/icon"), typeof(Image), true)
		setText(slot5_1:Find("front/mark/Text"), slot2_1:GetDisplayLevelMark())

		slot2 = slot3_1

		setActive(slot5_1:Find("pick_up"), slot2 and slot3_1.showPickUp)
		setActive(slot5_1:Find("front/mark"), true)

		if slot3_1 and slot3_1.hideMark then
			setActive(slot5_1:Find("front/mark"), false)
		end

		if slot3_1 and slot3_1.position then
			slot0 = slot3_1.position
			slot5_1.localPosition = Vector3(slot0.x or slot5_1.localPosition.x, slot0.y or slot5_1.localPosition.y, slot0.z or slot5_1.localPosition.z)
		end
	end)
	slot0_1:RegisterInst(slot1_1, slot4_1.prefab, slot4_1.sprite)

	return slot4_1.prefab, slot4_1.sprite
end

slot0.StoreBundle = function(slot0, slot1, slot2)
	slot3 = StoreBundleRequestPackage.New(slot1, slot2)

	slot0:StartRequest(slot3)

	return slot3
end

slot0.ClearRequests = function(slot0)
	for slot4, slot5 in pairs(slot0._loadingRequest) do
		if slot5 then
			slot0:CancelRequest(slot4)
		end
	end

	slot0._loadingRequest = {}
end

slot0.Clear = function(slot0)
	slot0:ClearRequests()

	slot0._loadingRequest = nil
end

return slot0
