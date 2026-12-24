local slot0_0, slot1_0, slot2_0
slot0_0 = class("Dorm3dHxHelper")

slot0_0.Ctor = function(slot0)
	slot0.materialsBySkin = {}
	slot0.loadedGroups = {}
	slot0.loadingGroups = {}
	slot0.appliedMaterials = setmetatable({}, {
		__mode = "k"
	})
end

slot1_0 = function(slot0)
	local slot1, slot2
	slot1 = pg.dorm3d_resource[slot0].hx_material
	slot2 = type(slot1)

	return slot2 == "table" and slot1 or {}
end

slot2_0 = function(slot0)
	return string.lower(string.gsub(slot0, "%s*%(Instance%)$", ""))
end

slot0_0.GetMaterialResources = function(slot0)
	local slot1, slot2, slot3
	slot1 = {}

	if not HXSet.isHx() then
		return slot1
	end

	slot2 = ipairs
	slot3 = pg.dorm3d_resource.get_id_list_by_ship_group[slot0] or {}

	for slot5, slot6 in slot2(slot3) do
		for slot10, slot11 in ipairs(slot1_0(slot6)) do
			if not table.contains(slot1, slot11[1]) then
				table.insert(slot1, slot11[1])
			end
		end
	end

	return slot1
end

slot0_0.LoadMaterials = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot5, slot6, slot7, slot12, slot13, slot16, slot17, slot4_1
	if not HXSet.isHx() or slot0_1.loadedGroups[slot2_1] then
		existCall(slot3)

		return
	end

	if slot0_1.loadingGroups[slot2_1] then
		table.insert(slot0_1.loadingGroups[slot2_1], slot3)

		return
	end

	slot0_1.loadingGroups[slot2_1] = {
		slot3
	}
	slot4_1 = {}
	slot5 = {}
	slot6 = ipairs
	slot7 = pg.dorm3d_resource.get_id_list_by_ship_group[slot2_1] or {}

	for slot9, slot10_1 in slot6(slot7) do
		local slot11_1
		slot4_1[slot10_1] = {}
		slot11_1, slot12, slot13 = ipairs(slot1_0(slot10_1))

		for slot14, slot15 in slot11_1, slot12, slot13 do
			slot16, slot17 = unpack(slot15)
			slot5[slot16] = slot5[slot16] or {}

			table.insert(slot5[slot16], {
				slot10_1,
				slot17
			})
		end
	end

	slot6 = {}

	for slot10_1, slot11_1 in pairs(slot5) do
		table.insert(slot6, function (slot0_2)
			local slot1
			slot1 = slot1_1

			slot1:StoreBundle(slot10_1, function (slot0)
				local slot6, slot7, slot8
				for slot4, slot5 in ipairs(slot11_1) do
					slot6, slot7 = unpack(slot5)
					slot8 = slot0(slot7, typeof(Material))

					assert(not IsNil(slot8), string.format("Failed to load Dorm3D HX material: skin=%s bundle=%s asset=%s", slot6, slot10_1, slot7))

					slot4_1[slot6][slot2_0(slot8.name)] = slot8
				end

				slot0_2()
			end)
		end)
	end

	parallelAsync(slot6, function ()
		for slot3, slot4 in pairs(slot4_1) do
			slot0_1.materialsBySkin[slot3] = slot4
		end

		slot0_1.loadedGroups[slot2_1] = true
		slot0_1.loadingGroups[slot2_1] = nil

		for slot4, slot5 in ipairs(slot0_1.loadingGroups[slot2_1]) do
			slot5()
		end
	end)
end

slot0_0.ReplaceMaterials = function(slot0_1, slot1, slot2_1)
	local slot9, slot3_1, slot4_1
	if not HXSet.isHx() or IsNil(slot1) then
		return false
	end

	slot2_1 = slot2_1 or slot0_0.GetSkinIdByModelName(slot1.name)

	if not slot2_1 then
		return false
	end

	slot3_1 = slot0_1.materialsBySkin[slot2_1]

	if not slot3_1 then
		if #slot1_0(slot2_1) > 0 then
			error("Dorm3D HX materials are not loaded for skin: " .. tostring(slot2_1))
		end

		return false
	end

	if not next(slot3_1) then
		return false
	end

	slot4_1 = {}

	table.IpairsCArray(slot1:GetComponentsInChildren(typeof(Renderer), true), function (slot0, slot1)
		local slot2_2, slot3_2, slot4_2
		slot2_2 = slot1.sharedMaterials
		slot3_2 = slot0_1.appliedMaterials[slot1]
		slot4_2 = false

		table.IpairsCArray(slot2_2, function (slot0, slot1)
			local slot2
			if IsNil(slot1) then
				return
			end

			slot2 = slot3_1[slot2_0(slot1.name)]

			if not slot2 or slot1 == slot2 then
				return
			end

			if slot3_2 and slot3_2.skinId == slot2_1 and slot3_2.materials[slot0] == slot1 then
				return
			end

			slot2_2[slot0] = slot2
			slot4_2 = true

			warning("DORM3D HX REPLACE MATERIAL", slot1.name)
		end)

		if slot4_2 then
			slot1.sharedMaterials = slot2_2

			table.insert(slot4_1, slot1)
		end
	end)

	if #slot4_1 == 0 then
		return false
	end

	slot9 = slot1

	GraphicsInterface.Instance:UpdateCharacterMaterialLst(go(slot9))

	for slot9, slot10 in ipairs(slot4_1) do
		slot0_1.appliedMaterials[slot10] = {
			skinId = slot2_1,
			materials = slot10.sharedMaterials
		}
	end

	return true
end

slot0_0.Apply = function(slot0, slot1, slot2)
	if not HXSet.isHx() or IsNil(slot1) then
		return false
	end

	if slot0_0.ReplaceCharacterParts(slot1, slot2) then
		return true
	end

	return slot0:ReplaceMaterials(slot1, slot2)
end

slot0_0.GetTimelineMainCharacter = function()
	local slot0, slot1_1
	slot0 = GameObject.Find("[actor]").transform
	slot1_1 = nil

	table.IpairsCArray(slot0:GetComponentsInChildren(typeof("BLHXCharacterPropertiesController")), function (slot0, slot1)
		if slot0 == 0 or slot0_0.GetSkinIdByModelName(slot1.gameObject.name) then
			slot1_1 = slot1.transform
		end
	end)

	return slot1_1
end

slot0_0.GetSkinIdByModelName = function(slot0)
	local slot6
	slot4 = ""
	slot0 = string.gsub(slot0, "%s*%(Clone%)$", slot4)

	for slot4, slot5 in ipairs(pg.dorm3d_resource.all) do
		slot6 = pg.dorm3d_resource[slot5]

		if slot6.origin_model == slot0 or slot6.model_id == slot0 then
			return slot5
		end
	end

	return nil
end

slot0_0.ReplaceCharacterParts = function(slot0_1, slot1)
	local slot2, slot3_1
	if not HXSet.isHx() then
		return false
	end

	slot1 = slot1 or slot0_0.GetSkinIdByModelName(slot0_1.name)

	if not slot1 then
		return false
	end

	slot2 = pg.dorm3d_resource[slot1].hx_component

	if not slot2 or slot2 == "" or #slot2 == 0 then
		return false
	end

	slot3_1 = false

	_.each(slot2, function (slot0)
		if not checkABExist(slot0) then
			warning("要替换的部件不存在", slot0)

			return
		end

		GraphicsInterface.Instance:LoadCharacterComponent(go(slot0_1), slot0)
		warning("ReplaceCharacterPart", slot0)

		slot3_1 = true
	end)

	return slot3_1
end

slot0_0.ShowHolyLight = function(slot0, slot1, slot2_1)
	local slot9, slot10, slot11, slot3_1
	for slot6, slot7 in ipairs(slot0) do
		if slot7 then
			GetOrAddComponent(slot7, typeof(DormAnimationEventDispatcher))
		end
	end

	if not HXSet.isHx() then
		return false
	end

	slot2_1 = slot2_1 or false
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0) do
		if slot8 then
			slot9 = slot0_0.GetSkinIdByModelName(slot8.name)

			if slot9 then
				slot10 = ipairs
				slot11 = pg.dorm3d_holylight.get_id_list_by_skin_id[slot9] or {}

				for slot13, slot14 in slot10(slot11) do
					table.insert(slot3_1, {
						slot8,
						pg.dorm3d_holylight[slot14]
					})
				end
			end
		end
	end

	UIItemList.StaticAlign(slot1, slot1:GetChild(0), #slot3_1, function (slot0, slot1, slot2_2)
		local slot3, slot5, slot4_2
		slot3, slot4_2 = unpack(slot3_1[slot1 + 1])
		slot5 = slot2_2:GetComponent(typeof(HolyLightController))
		slot5.targetBone = slot3:Find(slot4_2.target_bone)
		slot5.localAxis = Vector3(unpack(slot4_2.axis))
		slot5.invertAxis = slot4_2.invert ~= 0
		slot5.defaultAxisThreshold = slot4_2.default_threshold
		slot5.axisThreshold = slot5.defaultAxisThreshold
		slot5.rotationOffset = Vector3(unpack(slot4_2.rotation_offset))

		Dorm3dLoader.LoadSpriteAsync(slot4_2.texture, "", function (slot0)
			local slot1
			if IsNil(slot2_2) then
				return
			end

			slot1 = slot2_2:GetComponent(typeof(Image))
			slot1.sprite = slot0
			slot1.color = Color.New(unpack(slot4_2.color))
		end)

		slot5.baseSize = Vector2(unpack(slot4_2.base_size))
		slot5.useRaycastOcclusion = slot2_1
		slot5.targetDispatcher = GetOrAddComponent(slot3, typeof(DormAnimationEventDispatcher))
	end)
end

slot0_0.SetModelHolyLightActive = function(slot0, slot1, slot2)
	local slot8, slot9
	if not HXSet.isHx() or IsNil(slot0) then
		return false
	end

	slot3 = false

	for slot7 = 0, slot1.childCount - 1 do
		slot8 = slot1:GetChild(slot7)
		slot9 = slot8:GetComponent(typeof(HolyLightController)).targetBone

		if not IsNil(slot9) and slot9:IsChildOf(slot0) then
			setActive(slot8, slot2)

			slot3 = true
		end
	end

	return slot3
end

slot0_0.GetHolyLightScreenShotInfo = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = {}
	slot3 = not SystemInfo.graphicsUVStartsAtTop

	for slot7 = 0, slot0.childCount - 1 do
		slot8 = slot0:GetChild(slot7).gameObject

		if isActive(slot8) then
			slot9, slot10, slot11 = slot8:GetComponent(typeof(HolyLightController)):GetScreenShotInfo(nil, nil)

			if slot9 then
				if slot3 then
					slot10.w = 1 - slot10.w - slot10.y
				end

				table.insert(slot1, slot10)
				table.insert(slot2, slot11)
			end
		end
	end

	return slot2, slot1
end

slot0_0.HideCharacterPart = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot0_0.GetSkinIdByModelName(slot0_1.name)

	warning("HideCharacterPart skinId", slot3)

	if not slot3 then
		return
	end

	slot4 = Dorm3dSkin.New({
		configId = slot3
	})

	if slot2 and not slot4:ShouldApplyHiddenPartInTimeline() then
		return
	end

	slot5 = slot4:GetGroupId()
	slot6, slot7 = slot4:GetActiveAndHiddenPartNames(slot1 or getProxy(ApartmentProxy):getApartment(slot5):GetHiddenParts(slot3))

	_.each(slot6, function (slot0)
		setActive(slot0_1:Find(slot0), true)
	end)
	_.each(slot7, function (slot0)
		setActive(slot0_1:Find(slot0), false)
	end)
end

return slot0_0
