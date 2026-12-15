local slot2, slot3, slot5, slot6, slot0_0, slot1_0, slot4_0, slot7_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2 = slot0_0.Battle.BattleFormulas
slot3 = slot0_0.Battle.BattleAttr
slot4_0 = slot0_0.Battle.BattleConst
slot5 = slot4_0.EquipmentType
slot6 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattleSubUnit = class("BattleSubUnit", slot0_0.Battle.BattlePlayerUnit)
slot0_0.Battle.BattleSubUnit.__name = "BattleSubUnit"
slot7_0 = slot0_0.Battle.BattleSubUnit

slot7_0.Ctor = function(slot0, slot1, slot2)
	slot7_0.super.Ctor(slot0, slot1, slot2)

	slot0._type = slot4_0.UnitType.PLAYER_UNIT
end

slot7_0.setWeapon = function(slot0_1, slot1_1)
	local slot2, slot5, slot6, slot7, slot8, slot9, slot14, slot15, slot16, slot21, slot3_1, slot4_1
	slot2 = slot0_1._tmpData.default_equip_list
	slot3_1 = slot0_1._tmpData.base_list
	slot4_1 = slot0_1._proficiencyList
	slot5 = slot0_1._tmpData.preload_count
	slot6 = 0

	for slot10, slot11_1 in ipairs(slot1_1) do
		if Ship.WEAPON_COUNT < slot10 and slot11_1 then
			slot6 = slot6 + slot11_1.torpedoAmmo
		end
	end

	slot7 = {}

	for slot11_1, slot12 in ipairs(slot1_1) do
		if slot12 and slot12.skin and slot12.skin ~= 0 and Equipment.IsOrbitSkin(slot12.skin) then
			slot0_1._orbitSkinIDList = slot0_1._orbitSkinIDList or {}

			table.insert(slot0_1._orbitSkinIDList, slot12.skin)
		end

		if slot11_1 <= Ship.WEAPON_COUNT then
			local slot13_1
			slot13_1 = slot4_1[slot11_1]

			slot14 = function(slot0, slot1, slot2)
				local slot3, slot5
				slot3 = slot1_0.GetWeaponPropertyDataFromID(slot0)

				if slot3.type == slot4_0.EquipmentType.TORPEDO then
					return slot3.torpedo_ammo
				else
					slot5 = slot3_1[slot11_1]

					for slot9 = 1, slot5 do
						slot0_1:AddWeapon(slot0, slot1, slot2, slot13_1, slot11_1)
					end

					return false
				end
			end

			if slot12.equipment then
				for slot19, slot20 in ipairs(slot12.equipment.weapon_id) do
					if slot20 and slot20 ~= -1 then
						slot21 = slot14(slot20, slot12.equipment.label, slot12.skin)

						if slot21 then
							table.insert(slot7, {
								id = slot20,
								ammo = slot21,
								index = slot11_1
							})
						end
					end
				end
			else
				slot15 = slot2[slot11_1]
				slot16 = slot14(slot15)

				if slot16 then
					table.insert(slot7, {
						id = slot15,
						ammo = slot16,
						index = slot11_1
					})
				end
			end
		end
	end

	slot8 = function(slot0, slot1)
		local slot2, slot3, slot4
		slot2 = slot1_1[slot1]
		slot3, slot4 = nil

		if slot2.equipment then
			slot3 = slot2.equipment.label
			slot4 = slot2.skin
		end

		slot0_1:AddDisposableTorpedo(slot0, slot3, slot4, slot4_1[slot1], slot1):SetModifyInitialCD()
	end

	while true do
		slot9 = 0

		for slot13, slot14 in ipairs(slot7) do
			if slot14.ammo <= 0 and slot6 > 0 then
				slot14.ammo = slot14.ammo + 1
				slot6 = slot6 - 1
			end

			if slot14.ammo > 0 then
				slot8(slot14.id, slot14.index)

				slot14.ammo = slot14.ammo - 1
			end

			slot9 = slot9 + slot14.ammo
		end

		if slot9 == 0 and slot6 == 0 then
			break
		end
	end
end

slot7_0.AddDisposableTorpedo = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	slot6 = slot0_0.Battle.BattleDataFunction.CreateWeaponUnit(slot1, slot0, slot4, slot5, slot4_0.EquipmentType.DISPOSABLE_TORPEDO)
	slot0._totalWeapon[#slot0._totalWeapon + 1] = slot6

	if slot2 then
		slot6:SetEquipmentLabel(slot2)
	end

	slot0._manualTorpedoList[#slot0._manualTorpedoList + 1] = slot6

	slot0._weaponQueue:AppendManualTorpedo(slot6)

	if slot3 and slot3 ~= 0 then
		slot6:SetSkinData(slot3)
		slot0:SetPriorityWeaponSkin(slot3)
	end

	return slot6
end
