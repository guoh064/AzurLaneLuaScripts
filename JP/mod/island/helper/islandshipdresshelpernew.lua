local slot0_0
slot0_0 = class("IslandShipDressHelperNew")
slot0_0.DressType = {
	Flotage = 2,
	Face = 5,
	Hat = 7,
	Body = 6,
	Footprint = 3,
	BackDecorate = 1,
	Hair = 4
}
slot0_0.CommanderCustom = {
	slot0_0.DressType.Hair,
	slot0_0.DressType.Face,
	slot0_0.DressType.Body,
	slot0_0.DressType.Hat
}
slot0_0.ExtraDressType = {
	slot0_0.DressType.BackDecorate,
	slot0_0.DressType.Flotage,
	slot0_0.DressType.Footprint
}
slot0_0.ComponentType = {
	Face = 2,
	Body = 1,
	Headware = 4,
	Hair = 3
}
slot0_0.DressType2ComponentType = {
	[slot0_0.DressType.Body] = slot0_0.ComponentType.Body,
	[slot0_0.DressType.Face] = slot0_0.ComponentType.Face,
	[slot0_0.DressType.Hair] = slot0_0.ComponentType.Hair,
	[slot0_0.DressType.Hat] = slot0_0.ComponentType.Headware
}

slot0_0.Ctor = function(slot0, slot1)
	if slot1 then
		slot0.curIsland = slot1
		slot0.isOtherIsland = getProxy(PlayerProxy):getRawData().id ~= slot0.curIsland.id
	end

	slot0.gcCnt = 0
end

slot0_0.GetInitDressByType = function(slot0)
	local slot1
	slot1 = function(slot0)
		for slot5, slot6 in ipairs(pg.island_set.default_dress.key_value_varchar) do
			if pg.island_dress_template[slot6].type == slot0 then
				return slot6
			end
		end

		return 0
	end

	if slot0 == slot0_0.DressType.Hat then
		return pg.island_dress_template.get_id_list_by_related_dress[slot1(slot0_0.DressType.Body)][1]
	end

	return slot1(slot0)
end

slot0_0.PreLoadVisterDressupItem = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot5, slot6, slot8, slot15, slot9_1, slot10_1
	slot0.roleTF = slot1.transform
	slot0.isScene = true
	slot0.shipId = 0
	slot0.playerId = slot2
	slot0.hasTF = true
	slot0.currentDressDataDic = {}
	slot0.pageDressTFDic = {}
	slot5 = {
		slot0_0.DressType.BackDecorate,
		slot0_0.DressType.Flotage,
		slot0_0.DressType.Footprint
	}
	slot6 = slot3 and getProxy(IslandProxy):GetIsland()
	slot6 = slot6 or getProxy(IslandProxy):GetSharedIsland()
	slot8 = slot6:GetVisitorAgency():GetPlayer(slot0.playerId)
	slot9_1 = 0

	for slot13, slot14 in ipairs(slot5) do
		slot15 = slot8:GetDressByType(slot14)

		if slot15 and slot15 ~= 0 then
			slot0.currentDressDataDic[slot14] = {
				id = slot15,
				colorId = 0
			}
			slot9_1 = slot9_1 + 1
		end
	end

	slot0:InitVisterCustomDressData(slot2, slot6)

	if slot9_1 == 0 then
		slot4_1()

		return
	end

	slot10_1 = 0

	for slot14, slot15 in pairs(slot0.currentDressDataDic) do
		slot0:LoadDressObjectItem(slot14, slot15.id, function ()
			slot10_1 = slot10_1 + 1

			if slot10_1 == slot9_1 then
				slot4_1()
			end
		end)
	end
end

slot0_0.InitVisterCustomDressData = function(slot0, slot1, slot2)
	local slot4, slot10
	slot0.commanderDressDic = {}
	slot4 = slot2:GetVisitorAgency():GetPlayer(slot0.playerId)

	for slot8, slot9 in pairs(slot0_0.CommanderCustom) do
		slot10 = slot4:GetDressByType(slot9)

		if slot10 then
			slot0.commanderDressDic[slot9] = slot10
		end
	end
end

slot0_0.PreLoadShipDressupItem = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5, slot6, slot13, slot14, slot8_1_1, slot9_1
	slot0.roleTF = slot1.transform
	slot0.isScene = true
	slot0.shipId = slot2
	slot0.hasTF = true
	slot0.currentDressDataDic = {}
	slot0.pageDressTFDic = {}
	slot4 = {
		slot0_0.DressType.BackDecorate,
		slot0_0.DressType.Flotage,
		slot0_0.DressType.Footprint
	}
	slot5 = getProxy(IslandProxy):GetIsland()

	if slot0.shipId == 0 then
		local slot7_1, slot8_1
		slot6 = slot5:GetDressUpAgency()
		slot7_1 = 0

		for slot11, slot12 in ipairs(slot4) do
			slot13 = slot6:GetDressByType(slot12)

			if slot13 and slot13 ~= 0 then
				slot0.currentDressDataDic[slot12] = {
					id = slot13,
					colorId = 0
				}
				slot7_1 = slot7_1 + 1
			end
		end

		slot0:InitCommanderCustomDressData()

		if slot7_1 == 0 then
			slot3_1()

			return
		end

		slot8_1 = 0

		for slot12, slot13 in pairs(slot0.currentDressDataDic) do
			slot0:LoadDressObjectItem(slot12, slot13.id, function ()
				slot8_1 = slot8_1 + 1

				if slot8_1 == slot7_1 then
					slot3_1()
				end
			end)
		end

		return
	end

	if slot0.isOtherIsland then
		slot3_1()

		return
	end

	slot6 = slot5:GetCharacterAgency()
	slot0.modelData = slot6:GetShipById(slot0.shipId):GetModel()
	slot8_1_1 = 0

	for slot12, slot13 in pairs(slot4) do
		slot14 = slot6:GetCurDressIdByShipId(slot0.shipId, slot13)

		if slot14 then
			slot0.currentDressDataDic[slot13] = {
				id = slot14.dress_id,
				colorId = 0
			}
			slot8_1_1 = slot8_1_1 + 1
		end
	end

	if slot8_1_1 == 0 then
		slot3_1()

		return
	end

	slot9_1 = 0

	for slot13, slot14 in pairs(slot0.currentDressDataDic) do
		slot0:LoadDressObjectItem(slot13, slot14.id, function ()
			slot9_1 = slot9_1 + 1

			if slot9_1 == slot8_1_1 then
				slot3_1()
			end
		end)
	end
end

slot0_0.SetShipId = function(slot0, slot1)
	slot0.shipId = slot1
	slot0.hasTF = false
	slot0.currentDressDataDic = {}
	slot0.dataAfterRoleInit = {}

	slot0:RemoveDressTF()
	slot0:InitDressData()
end

slot0_0.InitCommanderCustomDressData = function(slot0)
	local slot2, slot8
	slot0.commanderDressDic = {}
	slot2 = getProxy(IslandProxy):GetIsland():GetDressUpAgency()

	for slot6, slot7 in pairs(slot0_0.CommanderCustom) do
		slot8 = slot2:GetDressByType(slot7)

		if slot8 then
			slot0.commanderDressDic[slot7] = slot8
		end
	end
end

slot0_0.InitDressData = function(slot0)
	local slot1, slot2, slot3, slot9
	slot1 = {
		slot0_0.DressType.BackDecorate,
		slot0_0.DressType.Flotage,
		slot0_0.DressType.Footprint
	}
	slot2 = getProxy(IslandProxy):GetIsland()

	if slot0.shipId == 0 then
		slot3 = slot2:GetDressUpAgency()

		for slot7, slot8 in pairs(slot1) do
			slot9 = slot3:GetDressByType(slot8)

			if slot9 then
				slot0.dataAfterRoleInit[slot8] = {
					id = slot9,
					colorId = 0
				}
			end
		end

		slot0:InitCommanderCustomDressData()
	else
		slot3 = slot2:GetCharacterAgency()

		for slot7, slot8 in pairs(slot1) do
			slot9 = slot3:GetCurDressIdByShipId(slot0.shipId, slot8)

			if slot9 then
				slot0.dataAfterRoleInit[slot8] = {
					id = slot9.dress_id,
					colorId = 0
				}
			end
		end
	end
end

slot0_0.InitDressTF = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.dataAfterRoleInit) do
		slot0:ChangeDressByType(slot5, slot6, slot1)
	end

	slot0.dataAfterRoleInit = {}
end

slot0_0.OnRoleLoaded = function(slot0, slot1, slot2, slot3)
	slot0.modelData = slot2
	slot0.roleTF = slot1
	slot0.hasTF = true
	slot0.commanderPartTokens = {}

	slot0:InitDressTF(slot3)
end

slot0_0.IsRoleValid = function(slot0, slot1)
	if not slot0.hasTF then
		return false
	end

	if not slot0.roleTF or IsNil(slot0.roleTF) or slot0.roleTF.childCount <= 0 then
		return false
	end

	if slot1 and IsNil(slot1) then
		return false
	end

	return true
end

slot0_0.ResetFootprint = function(slot0)
	local slot1
	if not slot0.roleTF or IsNil(slot0.roleTF) then
		return
	end

	slot1 = slot0.roleTF:GetComponent(typeof(CharacterFootprintMgr))

	if slot1 then
		slot1:ResetFootprint()
	end
end

slot0_0.RemoveDressTF = function(slot0)
	slot1 = pairs
	slot2 = slot0.pageDressTFDic or {}

	for slot4, slot5 in slot1(slot2) do
		Object.Destroy(slot5.gameObject)
	end

	slot0.pageDressTFDic = {}

	slot0:ResetFootprint()
end

slot0_0.ChangeCommanderPartColor = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.DressType2ComponentType[slot1]

	if not slot3 then
		return
	end

	if not slot0:IsRoleValid() then
		return
	end

	if slot2 == 0 then
		GraphicsInterface.Instance:ResetCharacterComponentMaterialData(slot0.roleTF:GetChild(0).gameObject, slot3)
	else
		GraphicsInterface.Instance:SetCharacterComponentMaterialData(slot0.roleTF:GetChild(0).gameObject, pg.island_dress_colordiff_template[slot2].model)
	end
end

slot0_0.SetCommanderHairBlendShape = function(slot0, slot1)
	local slot2, slot3
	if not slot1 or slot1 == 0 then
		GraphicsInterface.Instance:SetCharacterBlendShape(slot0, slot0_0.ComponentType.Hair, 0, 0)
		GraphicsInterface.Instance:SetCharacterBlendShape(slot0, slot0_0.ComponentType.Hair, 1, 0)

		return
	end

	slot2 = pg.island_dress_template[slot1]

	if not slot2 then
		return
	end

	if slot2.type == slot0_0.DressType.Body and pg.island_dress_template.get_id_list_by_related_dress[slot1] then
		return
	end

	slot3 = slot2.sub_type - 1

	GraphicsInterface.Instance:SetCharacterBlendShape(slot0, slot0_0.ComponentType.Hair, slot3, 100)
	GraphicsInterface.Instance:SetCharacterBlendShape(slot0, slot0_0.ComponentType.Hair, 1 - slot3, 0)
end

slot0_0.SetCommanderHairAndFaceShow = function(slot0, slot1)
	GraphicsInterface.Instance:SetCharacterComponentShow(slot0, slot0_0.ComponentType.Hair, slot1)
	GraphicsInterface.Instance:SetCharacterComponentShow(slot0, slot0_0.ComponentType.Face, slot1)
end

slot0_0.RefreshCommanderHatState = function(slot0, slot1)
	local slot2, slot3
	slot0_0.SetCommanderHairBlendShape(slot0, slot1)

	slot2 = true

	if slot1 and slot1 ~= 0 then
		slot3 = pg.island_dress_template[slot1]
		slot2 = not slot3 or slot3.head_hide ~= 1
	end

	slot0_0.SetCommanderHairAndFaceShow(slot0, slot2)
end

slot0_0.LoadCommanderComponent = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = pg.island_dress_template[slot1]

	if not slot4 then
		existCall(slot3)

		return
	end

	slot5 = slot4.model

	if slot2 == 0 or slot2 == nil then
		GraphicsInterface.Instance:LoadCharacterComponent(slot0, slot5, slot3)
	else
		GraphicsInterface.Instance:LoadCharacterComponentAndMaterial(slot0, slot5, pg.island_dress_colordiff_template[slot2].model, slot3)
	end
end

slot0_0.LoadCommanderBaseAnimator = function(slot0_1)
	local slot1, slot2, slot3
	if slot0_0.CommanderBaseRuntimeController then
		existCall(slot0_1, slot0_0.CommanderBaseRuntimeController)

		return
	end

	slot1 = pg.island_unit_character[0]
	slot2 = slot1 and slot1.animator
	slot2 = slot2 or ""

	if slot2 == "" then
		existCall(slot0_1)

		return
	end

	slot3 = IslandAssetLoadDispatcher.Instance

	slot3:Enqueue(slot2, "", typeof(RuntimeAnimatorController), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot0_0.CommanderBaseRuntimeController = slot0

		existCall(slot0_1, slot0)
	end), true, true)
end

slot0_0.BuildCommanderCustomParts = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot6, slot12, slot13, slot4_1, slot5_1
	slot4_1 = nil
	slot5_1 = 0

	slot6 = function()
		local slot1
		slot5_1 = slot5_1 + 1

		if slot5_1 == #slot0_0.CommanderCustom then
			slot1 = slot1_1(slot0_0.DressType.Body)
			slot1 = slot1 or 0

			slot0_0.RefreshCommanderHatState(slot0_1, slot1_1(slot0_0.DressType.Hat) or 0)
			slot0_0.SetCommanderHairBlendShape(slot0_1, slot1)
			existCall(slot3_1, slot4_1, slot1)
		end
	end

	for slot10, slot11 in ipairs(slot0_0.CommanderCustom) do
		slot12 = slot1_1(slot11)
		slot12 = slot12 or 0

		if slot12 == 0 then
			if slot11 == slot0_0.DressType.Hat then
				GraphicsInterface.Instance:SetCharacterComponentShow(slot0_1, slot0_0.ComponentType.Headware, false, slot6)
			else
				slot6()
			end
		else
			slot13 = pg.island_dress_template[slot12]

			if slot13 and slot13.face_clip ~= "" then
				slot4_1 = slot13.face_clip
			end

			slot0_0.LoadCommanderComponent(slot0_1, slot12, slot2 and slot2(slot12) or 0, slot6)
		end
	end
end

slot0_0.ChangeCommanderPart = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot8, slot4_1, slot6_1, slot7_1
	if not slot0_1:IsRoleValid() then
		existCall(slot3_1)

		return
	end

	slot4_1 = slot2.id
	slot5 = slot2.colorId
	slot6_1 = slot0_1.roleTF:GetChild(0).gameObject
	slot0_1.commanderPartTokens = slot0_1.commanderPartTokens or {}
	slot0_1.commanderPartTokens[slot1_1] = (slot0_1.commanderPartTokens[slot1_1] or 0) + 1
	slot7_1 = slot0_1.commanderPartTokens[slot1_1]
	slot0_1.commanderDressDic[slot1_1] = slot4_1

	slot8 = function()
		local slot0, slot1, slot2
		if slot7_1 ~= (slot0_1.commanderPartTokens and slot0_1.commanderPartTokens[slot1_1] or 0) or not slot0_1:IsRoleValid(slot6_1) then
			existCall(slot3_1)

			return
		end

		if slot1_1 == slot0_0.DressType.Hat then
			slot0_1:ChangeCommanderPartShow(slot1_1, true)
			slot0_0.RefreshCommanderHatState(slot6_1, slot4_1)
		elseif slot1_1 == slot0_0.DressType.Hair then
			slot0_0.RefreshCommanderHatState(slot6_1, slot0_1.commanderDressDic[slot0_0.DressType.Hat] or 0)
			slot0_0.SetCommanderHairBlendShape(slot6_1, slot0_1.commanderDressDic[slot0_0.DressType.Body] or 0)
		elseif slot1_1 == slot0_0.DressType.Face then
			slot0 = pg.island_dress_template[slot4_1]
			slot1 = slot0.face_clip == "" and "idle" or slot0.face_clip
			slot2 = slot6_1:GetComponent(typeof(Animator))

			if slot2 and not IsNil(slot2) then
				slot2:Play(slot1, 4)
			end
		elseif slot1_1 == slot0_0.DressType.Body then
			slot0_0.SetCommanderHairBlendShape(slot6_1, slot4_1)
			slot0_1:ApplyAnimatorOverride(slot4_1, slot3_1)
		end
	end

	if slot4_1 ~= 0 then
		slot0_0.LoadCommanderComponent(slot6_1, slot4_1, slot5, slot8)
	end

	if slot1_1 == slot0_0.DressType.Hat then
		if slot4_1 == 0 then
			slot0_1:ChangeCommanderPartShow(slot1_1, false)
			slot0_0.RefreshCommanderHatState(slot6_1, 0)
			existCall(slot3_1)
		end
	elseif slot1_1 == slot0_0.DressType.Body and slot4_1 == 0 then
		slot0_0.SetCommanderHairBlendShape(slot6_1, slot4_1)
		slot0_1:ApplyAnimatorOverride(0, slot3_1)
	end
end

slot0_0.LoadDressObjectItem = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot6_1
	slot4_1 = pg.island_dress_template[slot2_1]
	slot6_1 = slot0_1.shipId

	table.insert(slot0_1.loadingIdList or {}, IslandAssetLoadDispatcher.Instance:Enqueue(slot4_1.model, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1, slot3, slot2_2
		if IsNil(slot0_1.roleTF) then
			return
		end

		if slot0_1.hasTF == false then
			return
		end

		slot1 = slot0_1.currentDressDataDic[slot1_1]

		if not slot1 then
			return
		end

		if slot6_1 ~= slot0_1.shipId then
			return
		end

		if slot1.id ~= slot2_1 then
			return
		end

		if slot1_1 == slot0_0.DressType.Footprint then
			slot2_2 = GetOrAddComponent(slot0_1.roleTF, typeof(CharacterFootprintMgr))
			slot3 = Vector3(0, 0, 0)

			if slot4_1.offset ~= "" then
				slot3 = Vector3(slot4_1.offset[1], slot4_1.offset[2], slot4_1.offset[3])
			end

			slot2_2:SetFootprintPrefab(slot4_1.footprint_type, slot0, slot3)
			existCall(slot3_1)

			return
		end

		slot2_2 = Object.Instantiate(slot0)

		pg.ViewUtils.SetLayer(slot2_2.transform, slot0_1.isScene and Layer.Default or Layer.Character3D)
		switch(slot1_1, {
			[slot0_0.DressType.BackDecorate] = function ()
				local slot0
				slot0 = slot0_1.roleTF.transform

				if slot4_1.attachmentPoint ~= "" then
					local slot1_3, slot2_3
					slot1_3 = slot4_1.attachmentPoint

					slot2_3 = function(slot0)
						local slot5, slot6
						for slot4 = 0, slot0.childCount - 1 do
							slot5 = slot0:GetChild(slot4)

							if slot5.name == slot1_3 then
								return slot5
							end

							slot6 = slot2_3(slot5, slot1_3)

							if slot6 then
								return slot6
							end
						end

						return nil
					end

					slot0 = slot2_3(slot0)
				end

				if slot4_1.offset ~= "" then
					slot2_2.transform.localPosition = Vector3(slot4_1.offset[1], slot4_1.offset[2], slot4_1.offset[3])
				end

				if slot4_1.rotation ~= "" then
					slot2_2.transform.rotation = Quaternion.Euler(slot4_1.rotation[1], slot4_1.rotation[2], slot4_1.rotation[3])
				end

				if slot4_1.scale ~= "" then
					slot2_2.transform.localScale = Vector3(slot4_1.scale[1], slot4_1.scale[1], slot4_1.scale[1])
				end

				setParent(slot2_2, slot0)
			end,
			[slot0_0.DressType.Flotage] = function ()
				local slot0, slot1, slot2, slot3
				slot0 = nil

				if slot4_1.offset ~= "" then
					slot0 = Vector3(slot4_1.offset[1], slot4_1.offset[2], slot4_1.offset[3])
					slot2 = GameObject.New(slot2_2.name)

					setParent(slot2_2.transform, slot2.transform, false)

					slot2_2 = slot2
					slot2_2.transform.position = slot0_1.roleTF:GetChild(0).transform:TransformPoint(slot0)
				end

				if slot4_1.scale ~= "" then
					slot2_2.transform.localScale = Vector3(slot4_1.scale[1], slot4_1.scale[1], slot4_1.scale[1])
				end

				slot1 = Vector3(0, 0, 0)

				if slot4_1.rotation ~= "" then
					slot1 = Vector3(slot4_1.rotation[1], slot4_1.rotation[2], slot4_1.rotation[3])
				end

				slot2_2.transform.rotation = slot1
				slot2 = GetOrAddComponent(slot2_2, typeof(DressFlow))
				slot3 = pg.island_set.island_dress_follow_param.key_value_varchar
				slot2.target = slot0_1.roleTF
				slot2.target = slot0_1.roleTF
				slot2.delayTime = slot3[1]
				slot2.lerpSpeed = slot3[2]
				slot2.recordInterval = slot3[3]

				if not not slot0 then
					slot2.offset = slot0
				end

				if not not slot1 then
					slot2.rotationOffest = slot1
				end
			end
		})

		slot0_1.pageDressTFDic[slot2_1] = slot2_2

		existCall(slot3_1, slot2_2)
	end), true, true))
end

slot0_0.ChangeDressObject = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = slot2.id
	slot5 = slot0.currentDressDataDic[slot1] and slot0.currentDressDataDic[slot1].id
	slot5 = slot5 or 0

	if slot5 then
		if slot5 == slot4 then
			return
		end

		if slot5 ~= 0 then
			if slot1 == slot0_0.DressType.Footprint then
				slot0:ResetFootprint()
			else
				slot6 = slot0.pageDressTFDic[slot5]

				if slot6 then
					Object.Destroy(slot6)

					slot0.pageDressTFDic[slot5] = nil
				end
			end

			slot0.currentDressDataDic[slot1] = nil
		end
	end

	if slot4 == 0 then
		return
	end

	slot0.currentDressDataDic[slot1] = slot2

	slot0:LoadDressObjectItem(slot1, slot4, slot3)
end

slot0_0.ChangeDressByType = function(slot0, slot1, slot2, slot3)
	if not slot0.hasTF then
		slot0.dataAfterRoleInit[slot1] = slot2

		return
	end

	if table.contains(slot0_0.CommanderCustom, slot1) then
		slot0:ChangeCommanderPart(slot1, slot2, slot3)
	else
		slot0:ChangeDressObject(slot1, slot2, slot3)
	end
end

slot0_0.ChangeCommanderPartShow = function(slot0, slot1, slot2)
	if not slot0.hasTF then
		return
	end

	if not slot0:IsRoleValid() then
		return
	end

	GraphicsInterface.Instance:SetCharacterComponentShow(slot0.roleTF:GetChild(0).gameObject, slot0_0.ComponentType.Headware, slot2)
end

slot0_0.ChangeModelTransfromByUnitId = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4
	slot0_1.gcCnt = slot0_1.gcCnt + 1
	slot4 = pg.island_unit_character[slot1]
	slot0_1.hasTF = false
	slot0_1.commanderPartTokens = {}
	slot0_1.animatorOverrideToken = (slot0_1.animatorOverrideToken or 0) + 1

	slot0_1:StopMorphSwitch()
	slot0_1:RemoveDressTF()

	slot0_1.dataAfterRoleInit = slot0_1.currentDressDataDic
	slot0_1.currentDressDataDic = {}

	pg.UIMgr.GetInstance():LoadingOn()
	_IslandCore:GetPoolMgr():ReturnCharacterModel(slot0_1.modelData.model, slot0_1.modelData.animator, slot0_1.roleTF:GetChild(0).gameObject, true)

	slot0_1.modelData = {
		model = slot4.model,
		animator = slot4.animator,
		personal_ani = slot4.personal_ani
	}

	_IslandCore:GetPoolMgr():GetCharacterModel(slot0_1.modelData.model, slot0_1.modelData.animator, function (slot0)
		local slot2, slot3
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.hasTF = true

		pg.ViewUtils.SetLayer(slot0.transform, slot0_1.isScene and Layer.Default or Layer.Character3D)
		setParent(slot0.transform, slot0_1.roleTF, false)
		slot0_1:InitDressTF()

		if slot3_1 then
			slot2 = slot0_1.modelData.personal_ani

			if slot2 and slot2 ~= "" then
				slot3 = GetOrAddComponent(slot0_1.roleTF.transform:GetChild(0), typeof(Animator))

				for slot7 = 1, slot3.layerCount do
					slot3:CrossFadeInFixedTime(slot2, 0, slot7 - 1)
				end
			end
		end

		existCall(slot2_1, slot0_1.roleTF)
	end, true)

	if slot0_1.gcCnt >= 5 then
		slot0_1.gcCnt = 0

		IslandHelper.RunGC(true)
	end
end

slot0_0.ChangeModelTransfromByUnitIdAndChangeDress = function(slot0_1, slot1, slot2, slot3, slot4_1, slot5_1)
	local slot6, slot7, slot8, slot12
	slot6 = pg.island_unit_character[slot1]
	slot0_1.hasTF = false
	slot0_1.commanderPartTokens = {}
	slot0_1.animatorOverrideToken = (slot0_1.animatorOverrideToken or 0) + 1

	slot0_1:StopMorphSwitch()

	slot8 = slot0_1

	slot0_1.RemoveDressTF(slot8)

	slot0_1.dataAfterRoleInit = slot0_1.currentDressDataDic
	slot7 = ipairs
	slot8 = slot2 or {}

	for slot10, slot11 in slot7(slot8) do
		slot12 = pg.island_dress_template[slot11].type

		if slot0_1.dataAfterRoleInit[slot12].id == slot11 then
			slot0_1.dataAfterRoleInit[slot12] = nil
		end
	end

	slot7 = ipairs
	slot8 = slot3 or {}

	for slot10, slot11 in slot7(slot8) do
		slot0_1.dataAfterRoleInit[pg.island_dress_template[slot11].type] = {
			colorId = 0,
			id = slot11
		}
	end

	slot0_1.currentDressDataDic = {}
	slot7 = slot0_1.roleTF
	slot8 = _IslandCore
	slot8 = slot8:GetPoolMgr()

	slot8:ReturnCharacterModel(slot0_1.modelData.model, slot0_1.modelData.animator, slot7:GetChild(0).gameObject, true)

	slot0_1.modelData = {
		model = slot6.model,
		animator = slot6.animator,
		personal_ani = slot6.personal_ani
	}
	slot8 = _IslandCore
	slot8 = slot8:GetPoolMgr()

	slot8:GetCharacterModel(slot0_1.modelData.model, slot0_1.modelData.animator, function (slot0)
		local slot2, slot3
		slot0_1.hasTF = true

		pg.ViewUtils.SetLayer(slot0.transform, slot0_1.isScene and Layer.Default or Layer.Character3D)
		setParent(slot0.transform, slot0_1.roleTF, false)
		slot0_1:InitDressTF()

		if slot5_1 then
			slot2 = slot0_1.modelData.personal_ani

			if slot2 and slot2 ~= "" then
				slot3 = GetOrAddComponent(slot0_1.roleTF.transform:GetChild(0), typeof(Animator))

				for slot7 = 1, slot3.layerCount do
					slot3:CrossFadeInFixedTime(slot2, 0, slot7 - 1)
				end
			end
		end

		existCall(slot4_1, slot0_1.roleTF)
	end, true)
end

slot0_0.ApplyAnimatorOverride = function(slot0_1, slot1, slot2_1)
	local slot6, slot7, slot8, slot5_1
	if not slot0_1.hasTF then
		existCall(slot2_1)

		return
	end

	if IsNil(slot0_1.roleTF) then
		existCall(slot2_1)

		return
	end

	if not slot0_1.roleTF:GetChild(0).gameObject:GetComponent(typeof(Animator)) then
		existCall(slot2_1)

		return
	end

	slot0_1.animatorOverrideToken = (slot0_1.animatorOverrideToken or 0) + 1
	slot5_1 = slot0_1.animatorOverrideToken
	slot6 = slot1 ~= 0 and pg.island_dress_template[slot1]
	slot6 = slot6 or nil
	slot7 = slot6 and slot6.special_animator
	slot7 = slot7 or ""

	if slot7 == "" then
		slot0_0.LoadCommanderBaseAnimator(function (slot0)
			local slot1
			if IsNil(slot0_1.roleTF) then
				existCall(slot2_1)

				return
			end

			if not slot0_1.hasTF then
				existCall(slot2_1)

				return
			end

			if slot5_1 ~= slot0_1.animatorOverrideToken then
				existCall(slot2_1)

				return
			end

			slot1 = slot0_1.roleTF:GetChild(0).gameObject:GetComponent(typeof(Animator))

			if slot1 and not IsNil(slot1) and slot0 then
				slot1.runtimeAnimatorController = slot0

				slot1:Rebind()
				slot1:Update(0)
				slot1:Play("idle", 4)
			end

			existCall(slot2_1)
		end)

		return
	end

	slot8 = IslandAssetLoadDispatcher.Instance

	slot8:Enqueue(slot7, "", typeof(UnityEngine.RuntimeAnimatorController), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		if IsNil(slot0_1.roleTF) then
			existCall(slot2_1)

			return
		end

		if not slot0_1.hasTF then
			existCall(slot2_1)

			return
		end

		if slot5_1 ~= slot0_1.animatorOverrideToken then
			existCall(slot2_1)

			return
		end

		slot1 = slot0_1.roleTF:GetChild(0).gameObject:GetComponent(typeof(Animator))

		if slot1 and not IsNil(slot1) then
			slot1.runtimeAnimatorController = slot0
		end

		existCall(slot2_1)
	end), true, true)
end

slot0_0.Destroy = function(slot0)
	slot0.curIsland = nil
	slot0.hasTF = false
	slot0.commanderPartTokens = {}
	slot0.animatorOverrideToken = (slot0.animatorOverrideToken or 0) + 1

	slot0:StopMorphSwitch()
	slot0:RemoveDressTF()

	slot1 = ipairs
	slot2 = slot0.loadingIdList or {}

	for slot4, slot5 in slot1(slot2) do
		IslandAssetLoadDispatcher.Instance:Cancel(slot5)
	end

	slot0.loadingIdList = nil
	slot0.roleTF = nil
end

slot0_0.InvalidateRole = function(slot0)
	slot0.hasTF = false
	slot0.commanderPartTokens = {}
	slot0.animatorOverrideToken = (slot0.animatorOverrideToken or 0) + 1

	slot0:StopMorphSwitch()

	slot0.roleTF = nil
end

slot0_0.ResetDressUp = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(IslandProxy):GetIsland()

	if slot0.shipId == 0 then
		slot3 = slot1:GetDressUpAgency()

		for slot7, slot8 in ipairs({
			slot0_0.DressType.BackDecorate,
			slot0_0.DressType.Flotage,
			slot0_0.DressType.Footprint
		}) do
			slot0:ChangeDressByType(slot8, {
				id = slot3:GetDressByType(slot8) or 0,
				colorId = 0
			})
		end
	else
		slot2 = slot1:GetCharacterAgency()

		for slot7, slot8 in ipairs({
			slot0_0.DressType.BackDecorate,
			slot0_0.DressType.Flotage,
			slot0_0.DressType.Footprint
		}) do
			slot0:ChangeDressByType(slot8, {
				colorId = 0,
				id = (slot2:GetCurDressIdByShipId(slot0.shipId, slot8) or {}).dress_id or 0
			})
		end
	end
end

slot0_0.DoMorphSwitch = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5, slot6
	slot4 = slot0_1.roleTF

	if slot4 then
		slot6 = 0

		if slot4.childCount > slot6 then
			slot6 = slot4
			slot5 = slot4.GetChild(slot6, 0)
		else
			slot5 = false
		end
	end

	slot6 = slot5 and slot5.gameObject:GetComponent(typeof(Animator))

	if not slot6 then
		existCall(slot3_1)

		return
	end

	slot0_1:StopMorphSwitch()

	slot0_1.morphTimer = slot0_0.PlayMorphAndWait(slot6, pg.island_dress_template[slot1].cut_out_state, slot1, function ()
		slot0_1.morphTimer = nil

		existCall(slot3_1, slot2_1)
	end)
end

slot0_0.StopMorphSwitch = function(slot0)
	if slot0.morphTimer then
		slot0.morphTimer:Stop()

		slot0.morphTimer = nil
	end
end

slot0_0.PlayMorphAndWait = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1
	for slot7_1 = 1, slot0_1.layerCount do
		slot0_1:CrossFadeInFixedTime(slot1_1, 0, slot7_1 - 1)
	end

	slot4 = pg.island_dress_template[slot2]
	slot7_1 = false
	slot8_1 = false
	slot9_1 = false
	slot10_1, slot11_1 = nil

	slot12_1 = function()
		if slot8_1 then
			return
		end

		if slot7_1 then
			return
		end

		slot7_1 = true

		if slot10_1 then
			slot10_1:Stop()

			slot10_1 = nil
		end

		if slot11_1 then
			slot11_1:Stop()

			slot11_1 = nil
		end

		existCall(slot3_1)
	end

	slot10_1 = FrameTimer.New(function ()
		local slot0
		if IsNil(slot0_1) then
			slot12_1()

			return
		end

		if slot0_1:IsInTransition(0) then
			return
		end

		slot0 = slot0_1:GetCurrentAnimatorStateInfo(0)

		if slot0:IsName(slot1_1) then
			slot9_1 = true
		end

		if slot9_1 and slot0.normalizedTime >= 1 then
			slot12_1()
		end
	end, 1, -1)

	slot10_1:Start()

	slot11_1 = Timer.New(slot12_1, (slot4 and slot4.morph_wait_frames or 30) / 30 + 0.2, 1)

	slot11_1:Start()

	return {
		Stop = function ()
			if slot7_1 then
				return
			end

			slot8_1 = true
			slot7_1 = true

			if slot10_1 then
				slot10_1:Stop()

				slot10_1 = nil
			end

			if slot11_1 then
				slot11_1:Stop()

				slot11_1 = nil
			end
		end
	}
end

return slot0_0
