local slot0, slot2, slot3, slot5, slot1_0, slot4_0, slot6_0, slot7_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleDataFunction
slot2 = slot0.Battle.BattleFormulas
slot3 = slot0.Battle.BattleAttr
slot4_0 = slot0.Battle.BattleConst
slot5 = slot4_0.EquipmentType
slot6_0 = slot0.Battle.BattleConfig
slot0.Battle.BattleSupportUnit = class("BattleSupportUnit", slot0.Battle.BattlePlayerUnit)
slot0.Battle.BattleSupportUnit.__name = "BattleSupportUnit"
slot7_0 = slot0.Battle.BattleSupportUnit

slot7_0.Ctor = function(slot0, slot1, slot2)
	slot7_0.super.Ctor(slot0, slot1, slot2)

	slot0._type = slot4_0.UnitType.SUPPORT_UNIT
end

slot7_0.setWeapon = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot12, slot13, slot14, slot15, slot21, slot3_1
	slot2 = slot0_1._tmpData.default_equip_list
	slot3_1 = slot0_1._tmpData.base_list
	slot4 = slot0_1._proficiencyList
	slot5 = slot0_1._tmpData.preload_count

	for slot9_1, slot10_1 in ipairs(slot1) do
		if slot10_1 and slot10_1.skin and slot10_1.skin ~= 0 and Equipment.IsOrbitSkin(slot10_1.skin) then
			slot0_1._orbitSkinIDList = slot0_1._orbitSkinIDList or {}

			table.insert(slot0_1._orbitSkinIDList, slot10_1.skin)
		end

		if slot9_1 <= Ship.WEAPON_COUNT then
			local slot11_1
			slot11_1 = slot4[slot9_1]
			slot12 = slot5[slot9_1]

			slot13 = function(slot0, slot1, slot2)
				local slot3, slot4, slot9, slot10
				slot3 = slot1_0.GetWeaponPropertyDataFromID(slot0).type

				if slot3 == slot4_0.EquipmentType.INTERCEPT_AIRCRAFT or slot3 == slot4_0.EquipmentType.TORPEDO then
					slot4 = slot3_1[slot9_1]

					for slot8 = 1, slot4 do
						slot9 = slot0_1:AddWeapon(slot0, slot1, slot2, slot11_1, slot9_1)
						slot10 = slot9:GetTemplateData().type

						if slot10_1.equipment then
							slot9:SetSrcEquipmentID(slot10_1.equipment.id)
						end
					end
				end
			end

			if slot10_1.equipment and #slot10_1.equipment.weapon_id > 0 then
				if slot10_1.equipment.type == EquipType.FighterAircraft or slot10_1.equipment.type == EquipType.SubmarineTorpedo then
					for slot18, slot19 in ipairs(slot10_1.equipment.weapon_id) do
						slot21 = slot6_0.EQUIPMENT_ACTIVE_LIMITED_BY_TYPE[slot1_0.GetWeaponPropertyDataFromID(slot19).type]

						if (not slot21 or table.contains(slot21, slot0_1._tmpData.type)) and slot19 and slot19 ~= -1 then
							slot13(slot19, slot10_1.equipment.label, slot10_1.skin)
						end
					end
				end
			else
				slot14 = slot2[slot9_1]
				slot15 = slot1_0.GetWeaponDataFromID(slot14)

				if slot15.type == EquipType.FighterAircraft or slot15.type == EquipType.SubmarineTorpedo then
					slot13(slot14, slot15.label)
				end
			end
		end
	end

	slot6 = #slot2

	for slot11, slot12 in ipairs(slot0_1._tmpData.fix_equip_list) do
		if slot12 and slot12 ~= -1 then
			slot13 = slot1_0.GetWeaponPropertyDataFromID(slot12).type

			if slot13 == slot4_0.EquipmentType.INTERCEPT_AIRCRAFT or slot13 == slot4_0.EquipmentType.TORPEDO then
				slot0_1:AddWeapon(slot12, nil, nil, slot4[slot11 + slot6] or 1, slot11 + slot6):SetFixedFlag()
			end
		end
	end
end

slot7_0.AddWeapon = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	local slot7
	slot7 = slot1_0.CreateWeaponUnit(slot1, slot0, slot4, slot5)
	slot0._totalWeapon[#slot0._totalWeapon + 1] = slot7

	if slot2 then
		slot7:SetEquipmentLabel(slot2)
	end

	slot7:SetSupportWeapon()
	slot0:AddAutoWeapon(slot7)

	if slot3 and slot3 ~= 0 then
		slot7:SetSkinData(slot3)
		slot0:SetPriorityWeaponSkin(slot3)
	end

	return slot7
end
