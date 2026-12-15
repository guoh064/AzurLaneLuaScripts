local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
slot0 = class("CourtYardFurnitureJob")
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.poolMgr = slot1
	slot0.state = slot1_0
	slot0.callback = slot2
	slot0.rollBacks = {}
end

slot0.IsWorking = function(slot0)
	return slot0.state == slot2_0
end

slot0.InstantiateObj = function(slot0, slot1, slot2)
	slot3 = Object.Instantiate(slot1, slot2)

	table.insert(slot0.rollBacks, slot3)

	return slot3
end

slot0.CloneTplTo = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = Object.Instantiate(slot1, slot2).transform

	if slot3 then
		slot4.name = slot3
	end

	return slot4
end

slot0.Work = function(slot0_1, slot1_1, slot2)
	local slot4, slot5, slot3_1
	slot0_1.id = slot2.id

	if slot1_1:IsExit() then
		slot0_1:FinishWork(false)

		return
	end

	slot0_1.state = slot2_0
	slot3_1 = slot1_1._tf
	slot0_1.module = slot1_1

	slot4 = function()
		if slot1_1:IsExit() then
			slot0_1:FinishWork(false)
		else
			slot1_1:Init(slot3_1)
			slot0_1:FinishWork(true)
		end
	end

	slot5 = function()
		slot1_1:OnIconLoaed()
	end

	slot0_1.rollBacks = {}

	if slot2:IsSpine() then
		slot0_1:LoadSpine(slot3_1, slot2, slot4, slot5)
	else
		slot0_1:Load(slot3_1, slot2, slot4, slot5)
	end
end

slot4_0 = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot4 = ResourceMgr.Inst

	slot4:getAssetAsync("furnitrues/" .. slot2:GetPicture(), "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		if slot0_1:IsStop() or IsNil(slot1_1) or IsNil(slot0) then
			slot0_1:OnStop()

			return
		end

		slot1 = slot0_1:InstantiateObj(slot0, slot1_1).transform
		slot1.name = "icon"

		slot1:SetSiblingIndex(1)

		slot1.anchorMin = slot1.pivot
		slot1.anchorMax = slot1.pivot

		slot0_1:AdjustModel(slot1_1, slot1.sizeDelta, slot1.pivot)
		slot3_1()
	end), true, true)
end

slot5_0 = function(slot0_1, slot1_1, slot2, slot3)
	local slot5
	slot5 = {}

	for slot9_1, slot10_1 in pairs(slot2:GetMaskNames()) do
		table.insert(slot5, function (slot0_2)
			local slot1
			slot1 = ResourceMgr.Inst

			slot1:getAssetAsync("furnitrues/" .. slot10_1, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				local slot1
				if slot0_1:IsStop() or IsNil(slot1_1) or IsNil(slot0) then
					slot0_1:OnStop()

					return
				end

				slot1 = slot0_1:InstantiateObj(slot0, slot1_1:Find("masks"))
				slot1.name = "icon_front_" .. slot9_1
				slot1.transform.anchorMin = slot1.transform.pivot
				slot1.transform.anchorMax = slot1.transform.pivot

				slot1.transform:SetSiblingIndex(2)
				setActive(slot1, false)
				slot0_2()
			end), true, true)
		end)
	end

	seriesAsync(slot5, slot3)
end

slot6_0 = function(slot0, slot1, slot2, slot3)
	local slot11
	slot5 = slot0.poolMgr.root:Find("mask")

	for slot9, slot10 in pairs(slot2:GetBodyMasks()) do
		slot11 = slot0:CloneTplTo(slot5, slot1:Find("interaction"), "body_mask" .. slot9)
		slot11.anchoredPosition = slot10.offset
		slot11.sizeDelta = slot10.size

		if slot10.img then
			slot11:GetComponent(typeof(Image)).sprite = ResourceMgr.Inst:getAssetSync("furnitrues/" .. slot10.img, "", true, true):GetComponent(typeof(Image)).sprite
		end
	end

	slot3()
end

slot7_0 = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6
	if slot2:GetType() == Furniture.TYPE_ARCH then
		slot5 = slot2:GetArchMask()

		if not checkABExist("furnitrues/" .. slot5) then
			slot3_1()

			return
		end

		slot6 = ResourceMgr.Inst

		slot6:getAssetAsync("furnitrues/" .. slot5, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			local slot1
			if slot0_1:IsStop() or IsNil(slot1_1) or IsNil(slot0) then
				slot0_1:OnStop()

				return
			end

			slot1 = slot0_1:InstantiateObj(slot0, slot1_1:Find("masks"))
			slot1.name = "icon_front_arch"
			slot1.transform.anchorMin = slot1.transform.pivot
			slot1.transform.anchorMax = slot1.transform.pivot

			slot3_1()
		end), true, true)
	else
		slot3_1()
	end
end

slot8_0 = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5
	slot4 = slot2:GetFirstSlot()
	slot5 = ResourceMgr.Inst

	slot5:getAssetAsync("sfurniture/" .. slot4:GetName(), "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		if slot0_1:IsStop() or IsNil(slot1_1) or IsNil(slot0) then
			slot0_1:OnStop()

			return
		end

		slot1 = slot0_1:InstantiateObj(slot0, slot1_1)

		slot0_1:AdjustModel(slot1_1, slot1.transform.sizeDelta, slot1.transform.pivot)

		slot1.name = "spine_icon"
		slot1.transform.localPosition = Vector3(0, 0, 0)

		slot1.transform:SetSiblingIndex(1)
		slot3_1()
	end), true, true)
end

slot9_0 = function(slot0_1, slot1_1, slot2, slot3)
	local slot5
	slot5 = {}

	for slot9_1, slot10_1 in ipairs(slot2:GetMaskNames()) do
		table.insert(slot5, function (slot0_2)
			local slot1
			slot1 = ResourceMgr.Inst

			slot1:getAssetAsync("sfurniture/" .. slot10_1, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				local slot1
				if slot0_1:IsStop() or IsNil(slot1_1) or IsNil(slot0) then
					slot0_1:OnStop()

					return
				end

				slot1 = slot0_1:InstantiateObj(slot0, slot1_1:Find("masks"))
				slot1.name = "icon_front_" .. slot9_1
				slot1.transform.localPosition = Vector3(0, 0, 0)

				setActive(slot1, false)
				slot0_2()
			end), true, true)
		end)
	end

	seriesAsync(slot5, slot3)
end

slot10_0 = function(slot0_1, slot1_1, slot2, slot3)
	local slot5, slot6, slot4_1
	slot4_1 = slot2:GetAnimatorMask()

	if slot4_1 then
		slot6 = slot0_1:CloneTplTo(slot0_1.poolMgr.root:Find("mask"), slot1_1:Find("interaction"), "animtor_mask")
		slot6.sizeDelta = slot4_1.size

		setAnchoredPosition(slot6, slot4_1.offset)
	end

	slot5 = {}

	for slot9, slot10 in ipairs(slot2:GetAnimators()) do
		local slot11_1, slot12_1
		slot11_1 = slot10.key
		slot12_1 = slot10.value

		table.insert(slot5, function (slot0_2)
			local slot1
			slot1 = ResourceMgr.Inst

			slot1:getAssetAsync("sfurniture/" .. slot12_1, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				local slot1, slot3
				if slot0_1:IsStop() or IsNil(slot1_1) or IsNil(slot0) then
					slot0_1:OnStop()

					return
				end

				slot1 = slot1_1:Find("interaction")
				slot3 = slot0_1:InstantiateObj(slot0, slot4_1 and slot1:Find("animtor_mask") or slot1)
				slot3.name = "Animator" .. slot11_1

				setActive(slot3, false)
				slot0_2()
			end), true, true)
		end)
	end

	parallelAsync(slot5, slot3)
end

slot0.Load = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	seriesAsync({
		function (slot0)
			slot6_0(slot0_1, slot1_1.transform, slot2_1, slot0)
		end,
		function (slot0_2)
			slot4_0(slot0_1, slot1_1.transform, slot2_1, function ()
				slot4_1()
				slot0_2()
			end)
		end,
		function (slot0)
			slot5_0(slot0_1, slot1_1.transform, slot2_1, slot0)
		end,
		function (slot0)
			slot7_0(slot0_1, slot1_1.transform, slot2_1, slot0)
		end
	}, slot3)
end

slot0.LoadSpine = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	slot0_1.working = true

	seriesAsync({
		function (slot0)
			slot6_0(slot0_1, slot1_1.transform, slot2_1, slot0)
		end,
		function (slot0_2)
			slot8_0(slot0_1, slot1_1, slot2_1, function ()
				slot4_1()
				slot0_2()
			end)
		end,
		function (slot0)
			slot9_0(slot0_1, slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot10_0(slot0_1, slot1_1, slot2_1, slot0)
		end
	}, slot3)
end

slot0.AdjustModel = function(slot0, slot1, slot2, slot3)
	slot1.pivot = slot3
	slot1.sizeDelta = slot2
	slot1:Find("interaction").pivot = slot3
	slot1:Find("masks").pivot = slot3
	slot4 = slot1:Find("childs")
	slot4.anchorMin = slot3
	slot4.anchorMax = slot3
end

slot0.FinishWork = function(slot0, slot1)
	if slot1 then
		slot0.rollBacks = {}
	else
		slot0:RollBackLoaded()
	end

	slot0.state = slot1_0

	if slot0.callback then
		slot0.callback()
	end

	slot0.module = nil
end

slot0.RollBackLoaded = function(slot0)
	local slot5
	for slot4 = #slot0.rollBacks, 1, -1 do
		slot5 = slot0.rollBacks[slot4]

		if not IsNil(slot5) then
			Object.Destroy(slot5)
		end
	end

	slot0.rollBacks = {}
end

slot0.Stop = function(slot0)
	slot0.state = slot3_0
	slot0.callback = nil
end

slot0.OnStop = function(slot0)
	if slot0.state ~= slot3_0 then
		slot0:FinishWork(false)
	end
end

slot0.IsStop = function(slot0)
	return slot0.state == slot3_0 or slot0.module and slot0.module:IsExit()
end

return slot0
