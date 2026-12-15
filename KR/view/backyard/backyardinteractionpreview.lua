local slot0, slot1_0
slot0 = class("BackYardInteractionPreview")
slot1_0 = 0.5

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.container = slot1
	slot0.initPosition = slot2
end

slot0.Flush = function(slot0, slot1, slot2, slot3, slot4)
	if slot0.furnitureId == slot2 and slot0.shipSkinId == slot1 then
		return
	end

	slot0.scale = slot3 or 1

	if slot4 then
		slot0.position = Vector3(slot4[1], slot4[2], 0)
	else
		slot0.position = slot0.initPosition
	end

	slot0:StartLoad(slot1, slot2)

	slot0.shipSkinId = slot1
	slot0.furnitureId = slot2
end

slot0.StartLoad = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot0_1:UnloadSpines()

	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()
	seriesAsync({
		function (slot0)
			slot0_1:LoadFurniture(slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:LoadShip(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:StartInteraction(slot2_1, slot1_1, slot0)
		end
	}, function ()
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0.LoadShip = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = pg.ship_skin_template[slot1].prefab
	slot0_1.loadedShip = SpineAnimChar.New()
	slot4 = slot0_1.loadedShip

	slot4:SetPaint(slot3_1)

	slot4 = slot0_1.loadedShip

	slot4:Load(true, function (slot0)
		if slot0_1.loadedAnimator then
			slot0:SetParent(slot0_1.loadedAnimator)
		else
			slot0:SetParent(slot0_1.loadedFurniture)
		end

		slot0:SetName(slot3_1)
		slot0:SetLocalScale(Vector3(slot1_0, slot1_0, 1))
		slot0:SetLocalPosition(Vector3())
		slot2_1()
	end)
end

slot0.LoadFurniture = function(slot0_1, slot1, slot2)
	local slot3, slot4_1, slot5_1, slot6_1
	slot3 = pg.furniture_data_template
	slot4_1 = slot3[slot1].spine[1][1]
	slot5_1 = nil

	if slot3[slot1].spine[2] then
		slot5_1 = slot3[slot1].spine[2][1]
	end

	slot6_1 = nil

	if slot3[slot1].animator and slot3[slot1].animator[1] then
		slot6_1 = slot3[slot1].animator[1][1]
	end

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadRes("sfurniture/" .. slot4_1, function (slot0)
				setParent(slot0, slot0_1.container)

				slot0_1.loadedFurniture = slot0

				slot0_1:AdjustTranform(slot0)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			if not slot6_1 then
				slot0_2()

				return
			end

			slot1 = slot0_1

			slot1:LoadRes("sfurniture/" .. slot6_1, function (slot0)
				setActive(slot0, false)
				setParent(slot0, slot0_1.loadedFurniture)

				slot0_1.loadedAnimator = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			if not slot5_1 then
				slot0_2()

				return
			end

			slot1 = slot0_1

			slot1:LoadRes("sfurniture/" .. slot5_1, function (slot0)
				setParent(slot0, slot0_1.container)

				slot0_1.loadedFurnitureMask = slot0

				slot0_1:AdjustTranform(slot0)
				slot0_2()
			end)
		end
	}, slot2)
end

slot0.AdjustTranform = function(slot0, slot1)
	slot1.transform.localScale = Vector3(slot0.scale, slot0.scale, 1)
	slot1.transform.localPosition = slot0.position
end

slot0.StartInteraction = function(slot0, slot1, slot2, slot3)
	local slot6, slot7
	slot5 = pg.furniture_data_template[slot1].spine_action_replace
	slot6 = {}
	slot7 = {}

	for slot11, slot12 in ipairs(pg.furniture_data_template[slot1].spine[3][2]) do
		slot13, slot14 = nil

		if type(slot12) == "string" then
			slot13 = slot12
			slot14 = slot12
		elseif type(slot12) == "table" then
			slot13 = slot12[3] or slot12[1]
			slot14 = slot12[1]
		end

		slot15, slot16 = slot0:GetReplaceAction(slot5, slot2, slot14, slot13)

		table.insert(slot6, slot15)
		table.insert(slot7, slot16)
	end

	slot0:StartActions(slot1, slot6, slot7)
	slot3()
end

slot0.GetReplaceAction = function(slot0, slot1, slot2_1, slot3, slot4_1)
	local slot5, slot6
	if not slot1 or slot1 == "" or #slot1 == 0 then
		return slot3, slot4_1
	end

	slot5 = _.detect(slot1, function (slot0)
		return _.any(slot0[2], function (slot0)
			return slot0 == slot2_1
		end) and slot4_1 == slot0[1] and slot0[5] == 1
	end)

	if slot5 then
		slot6 = slot5[4]
		slot6 = slot6 or 0

		if slot6 == 0 then
			return slot5[3], slot5[3]
		elseif slot6 == 1 then
			return slot3, slot5[3]
		elseif slot6 == 2 then
			return slot5[3], slot4_1
		end
	else
		return slot3, slot4_1
	end
end

slot0.StartActions = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1, slot5_1, slot6_1, slot7_1
	slot4_1 = 1
	slot5_1 = 0
	slot6_1 = nil

	slot7_1 = function()
		slot5_1 = slot5_1 + 1

		if slot5_1 == 3 then
			slot4_1 = slot4_1 + 1
			slot5_1 = 0

			slot6_1(slot4_1)
		end
	end

	slot6_1 = function(slot0)
		local slot1, slot2
		if slot0 > #slot2_1 then
			if slot0_1.loadedAnimator then
				setActive(slot0_1.loadedAnimator, false)
			end

			return
		end

		slot1 = slot2_1[slot0]
		slot2 = slot3_1[slot0]

		slot0_1:PlayAction(slot0_1.loadedFurniture.transform:Find("spine"), slot1, slot7_1)

		if slot0_1.loadedFurnitureMask then
			slot0_1:PlayAction(slot0_1.loadedFurniture.transform:Find("spine"), slot1, slot7_1)
		else
			slot7_1()
		end

		slot0_1:PlayAction(slot0_1.loadedShip, slot2, slot7_1)
	end

	slot6_1(slot4_1)

	if slot0_1.loadedAnimator then
		setActive(slot0_1.loadedAnimator, true)
	else
		slot0_1:StartFollowBone(slot1)
	end
end

slot0.StartFollowBone = function(slot0, slot1)
	local slot2
	slot2 = pg.furniture_data_template[slot1].followBone

	if not slot2 then
		return
	end

	slot0.loadedShip:SetLocalScale(Vector3(slot2[2] * slot1_0, slot1_0, 1))

	SpineAnimUI.AddFollower(slot2[1], slot0.loadedFurniture.transform:Find("spine"), slot0.loadedShip.transform):GetComponent("Spine.Unity.BoneFollowerGraphic").followLocalScale = true

	slot0.loadedShip:SetLocalPosition(Vector3(0, 0, 0))
end

slot0.PlayAction = function(slot0, slot1_1, slot2, slot3_1)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot1_1:SetActionCallBack(nil)
			slot3_1()
		end
	end)
	slot1_1:SetAction(slot2, 0)
end

slot0.UnloadSpines = function(slot0)
	if not IsNil(slot0.loadedShip) then
		slot0.loadedShip:Dispose()
	end

	if not IsNil(slot0.loadedAnimator) then
		Object.Destroy(slot0.loadedAnimator)
	end

	if not IsNil(slot0.loadedFurniture) then
		Object.Destroy(slot0.loadedFurniture)
	end

	if not IsNil(slot0.loadedFurnitureMask) then
		Object.Destroy(slot0.loadedFurnitureMask)
	end

	slot0.shipSkinId = nil
	slot0.furnitureId = nil
end

slot0.Dispose = function(slot0)
	slot0:UnloadSpines()
end

slot0.LoadRes = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync(slot1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot2_1(Instantiate(slot0))
	end), true, true)
end

return slot0
