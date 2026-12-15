local slot0_0
slot0_0 = class("IslandProductTimeHelper")

slot0_0.GetSpeedAddtionTypeByPlaceId = function(slot0)
	return switch(slot0, {
		[IslandProductConst.FellingPlaceId] = function ()
			return IslandAblityAgency.TYPE_PRODUCT_FELLING
		end,
		[IslandProductConst.MinePlaceId] = function ()
			return IslandAblityAgency.TYPE_PRODUCT_MINING
		end,
		[IslandProductConst.FarmlandPlaceId] = function ()
			return IslandAblityAgency.TYPE_PRODUCT_FARM
		end,
		[IslandProductConst.OrchardPlaceId] = function ()
			return IslandAblityAgency.TYPE_PRODUCT_ORCHARD
		end,
		[IslandProductConst.GardenPlaceId] = function ()
			return IslandAblityAgency.TYPE_PRODUCT_GARDEN
		end,
		[IslandProductConst.FisheryPlaceId] = function ()
			return IslandAblityAgency.TYPE_PRODUCT_FISH
		end
	}, function ()
		return nil
	end)
end

slot0_0.GetAllAddPercent = function(slot0, slot1, slot2)
	return slot0_0.GetAttributeAddPercent(slot0, slot2), slot0_0.GetPlaceAddPercent(slot0, slot1), slot0_0.GetSkillAddPercent(slot0, slot1), slot0_0.GetShipBuffPercent(slot0, slot1)
end

slot0_0.GetAttributeGradeId = function(slot0, slot1)
	local slot4, slot5, slot7, slot8
	slot4 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0)
	slot5 = slot4:GetAttr(IslandShipAttr.ATTRS[slot1])
	slot6 = slot4:GetAttrGradeByValue(slot5)
	slot7 = slot4:GetVaildStatusByType(IslandBuffType.SHIP_ATTR)

	if #slot7 == 0 then
		return slot6
	end

	slot8 = 0

	for slot12, slot13 in ipairs(slot7) do
		for slot18, slot19 in ipairs(slot13:GetBuffEffect()) do
			if slot19[1] == slot1 then
				slot8 = slot8 + slot19[2]
			end
		end
	end

	return slot4:GetAttrGradeByValue(math.floor(slot5 * (1 + slot8 * 0.01)))
end

slot0_0.GetAttributeAddPercent = function(slot0, slot1)
	local slot4, slot5, slot8, slot9
	slot4 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0)
	slot5 = slot4:GetAttr(IslandShipAttr.ATTRS[slot1])
	slot7 = pg.island_chara_att[slot4:GetAttrGradeByValue(slot5)].effect
	slot8 = slot4:GetVaildStatusByType(IslandBuffType.SHIP_ATTR)

	if #slot8 == 0 then
		return slot7
	end

	slot9 = 0

	for slot13, slot14 in ipairs(slot8) do
		for slot19, slot20 in ipairs(slot14:GetBuffEffect()) do
			if slot20[1] == slot1 then
				slot9 = slot9 + slot20[2]
			end
		end
	end

	return pg.island_chara_att[slot4:GetAttrGradeByValue(math.floor(slot5 * (1 + slot9 * 0.01)))].effect
end

slot0_0.GetAttributeAddPercentByAttribute = function(slot0, slot1)
	local slot5, slot6
	slot5 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0):GetVaildStatusByType(IslandBuffType.SHIP_ATTR)

	if #slot5 == 0 then
		return 0
	end

	slot6 = 0

	for slot10, slot11 in ipairs(slot5) do
		for slot16, slot17 in ipairs(slot11:GetBuffEffect()) do
			if slot17[1] == slot1 then
				slot6 = slot6 + slot17[2]
			end
		end
	end

	return slot6
end

slot0_0.GetPlaceAddPercent = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = 0
	slot3 = getProxy(IslandProxy):GetIsland()
	slot4 = slot0_0.GetSpeedAddtionTypeByPlaceId(slot1)

	if slot4 then
		slot2 = slot2 + slot3:GetAblityAgency():GetProductAdditionSpeedByAblityType(slot4)
	end

	return slot2
end

slot0_0.GetSkillAddPercent = function(slot0, slot1_1)
	local slot5, slot11, slot12
	slot5 = 0

	for slot9, slot10 in ipairs(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0):GetSkill():GetUnlockShipEffectIds()) do
		slot11 = pg.island_buff_template[slot10]

		if slot11.buff_type == IslandBuffType.SHIP_PRODUCT_RATIO then
			slot12 = slot11.type_use

			if underscore.any(slot12[1], function (slot0)
				return slot0 == slot1_1
			end) then
				slot5 = slot5 + slot12[2]
			end
		end
	end

	return slot5
end

slot0_0.GetShipBuffPercent = function(slot0, slot1_1)
	local slot6, slot12
	slot6 = 0

	for slot10, slot11 in ipairs(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0):GetVaildStatusByType(IslandBuffType.SHIP_PRODUCT_RATIO)) do
		slot12 = slot11:GetBuffEffect()

		if underscore.any(slot12[1], function (slot0)
			return slot0 == slot1_1
		end) then
			slot6 = slot6 + slot12[2]
		end
	end

	return slot6
end

slot0_0.CalculateTimeToProductFormula = function(slot0, slot1, slot2, slot3_1, slot4)
	local slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot25, slot26, slot27, slot28, slot29, slot32, slot33, slot34, slot35, slot37, slot38, slot40, slot41, slot47, slot48, slot31_1, slot30_1
	slot5 = getProxy(IslandProxy):GetIsland()
	slot7 = slot5:GetCharacterAgency():GetShipById(slot0)
	slot8 = pg.island_set.base_efficiency.key_value_int
	slot9 = pg.island_formula[slot1]
	slot10 = slot9.attribute
	slot11 = 0

	for slot15, slot16 in ipairs(slot7:GetSkill():GetUnlockShipEffectIds()) do
		slot17 = pg.island_buff_template[slot16]

		if slot17.buff_type == IslandBuffType.SHIP_PRODUCT_RATIO then
			slot18 = slot17.type_use

			if underscore.any(slot18[1], function (slot0)
				return slot0 == slot3_1
			end) then
				slot11 = slot11 + slot18[2]
			end
		end
	end

	slot12 = 0
	slot13 = slot0_0.GetSpeedAddtionTypeByPlaceId(slot3_1)

	if slot13 then
		slot12 = slot12 + slot5:GetAblityAgency():GetProductAdditionSpeedByAblityType(slot13)
	end

	slot14 = slot7:GetAttr(IslandShipAttr.ATTRS[slot10])
	slot15 = slot7:GetAttrGradeByValue(slot14)
	slot16 = pg.island_chara_att[slot15].effect
	slot17 = slot11 + slot12
	slot18 = slot7:GetVaildStatusByType(IslandBuffType.SHIP_ATTR)

	table.sort(slot18, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:GetEndTime()
		slot3 = slot1:GetEndTime()

		if slot2 ~= slot3 then
			return slot2 < slot3
		end

		return slot0.id < slot1.id
	end)

	slot19 = pg.TimeMgr.GetInstance():GetServerTime()
	slot20 = {}
	slot21 = slot19
	slot22 = #slot18

	for slot26, slot27 in ipairs(slot18) do
		slot28 = slot27:GetEndTime()

		if slot21 ~= slot28 then
			slot21 = slot28

			table.insert(slot20, {
				timeLength = math.max(slot28 - slot21, 0),
				buffCount = slot22
			})
		end

		slot22 = slot22 - 1
	end

	slot23 = {}

	for slot27, slot28 in ipairs(slot20) do
		slot29 = 0
		slot31_1 = #slot18

		for slot35 = slot31_1, slot31_1 - slot28.buffCount + 1, -1 do
			for slot41, slot42 in ipairs(slot18[slot35]:GetBuffEffect()) do
				if slot42[1] == slot10 then
					slot29 = slot29 + slot42[2]
				end
			end
		end

		slot33 = slot7:GetAttrGradeByValue(math.floor(slot14 * (1 + slot29 * 0.01)))

		if slot33 == slot15 then
			break
		end

		table.insert(slot23, {
			buffAddPercent = pg.island_chara_att[slot33].effect - slot16,
			timeLength = slot28.timeLength
		})
	end

	slot25 = {}
	slot26 = 0

	for slot30_1, slot31_1 in ipairs(slot7:GetVaildStatusByType(IslandBuffType.SHIP_PRODUCT_RATIO)) do
		slot32 = slot31_1:GetBuffEffect()

		if underscore.any(slot32[1], function (slot0)
			return slot0 == slot3_1
		end) then
			table.insert(slot25, slot31_1)

			slot26 = slot26 + slot32[2]
		end
	end

	table.sort(slot25, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:GetEndTime()
		slot3 = slot1:GetEndTime()

		if slot2 ~= slot3 then
			return slot2 < slot3
		end

		return slot0.id < slot1.id
	end)

	slot27 = slot19
	slot28 = {}
	slot29 = 0

	for slot33, slot34 in ipairs(slot25) do
		slot35 = slot34:GetEndTime()
		slot37 = slot34:GetBuffEffect()[2]

		if slot27 ~= slot35 then
			slot38 = math.max(slot35 - slot27, 0)
			slot27 = slot35

			table.insert(slot28, {
				buffAddPercent = slot26 - slot29,
				timeLength = slot38
			})
		end

		slot29 = slot29 + slot37
	end

	slot30_1 = 1
	slot31_1 = 1
	slot33 = (function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = {}

		if #slot0 == 0 and #slot1 == 0 then
			return {}
		end

		if #slot0 == 0 then
			return slot1
		end

		if #slot1 == 0 then
			return slot0
		end

		while slot30_1 <= #slot0 and slot31_1 <= #slot1 do
			slot3 = slot0[slot30_1]
			slot4 = slot1[slot31_1]
			slot5 = math.min(slot3.timeLength, slot4.timeLength)

			table.insert(slot2, {
				timeLength = slot5,
				buffAddPercent = slot3.buffAddPercent + slot4.buffAddPercent
			})

			slot3.timeLength = slot3.timeLength - slot5
			slot4.timeLength = slot4.timeLength - slot5

			if slot3.timeLength <= 0 then
				slot30_1 = slot30_1 + 1
			end

			if slot4.timeLength <= 0 then
				slot31_1 = slot31_1 + 1
			end
		end

		return slot2
	end)(slot28, slot23)
	slot34 = {}
	slot35 = slot9.workload

	for slot39 = 1, slot2 do
		slot40 = slot35
		slot41 = 0

		for slot45, slot46 in ipairs(slot33) do
			slot47 = slot8 * (1 + 0.01 * (slot16 + slot46.buffAddPercent + slot17))
			slot48 = math.floor(slot40 / slot47)

			if slot48 <= slot46.timeLength then
				slot46.timeLength = slot46.timeLength - slot48
				slot41 = slot41 + slot48
				slot40 = 0

				break
			else
				slot41 = slot41 + slot46.timeLength
				slot40 = slot40 - slot46.timeLength * slot47
				slot46.timeLength = 0
			end
		end

		if slot40 > 0 then
			slot41 = slot41 + math.floor(slot40 / (slot8 * (1 + 0.01 * (slot16 + slot17))))
		end

		table.insert(slot34, slot41)
	end

	return slot34
end

return slot0_0
