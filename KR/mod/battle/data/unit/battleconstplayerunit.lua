local slot0_0, slot2_0
ys.Battle.BattleConstPlayerUnit = class("BattleConstPlayerUnit", ys.Battle.BattlePlayerUnit)
ys.Battle.BattleConstPlayerUnit.__name = "BattleConstPlayerUnit"
slot0_0 = ys.Battle.BattleConstPlayerUnit
slot2_0 = ys.Battle.BattleConst.EquipmentType

slot0_0.setWeapon = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot0_1._tmpData.default_equip_list
	slot3_1 = slot0_1._tmpData.base_list
	slot0_1._proficiencyList = {}

	for slot7 = 1, #slot2 do
		local slot9_1
		slot9_1 = slot0_1._proficiencyList

		table.insert(slot9_1, slot0_1._tmpData.equipment_proficiency[slot7] or 1)
	end

	slot4 = slot0_1._proficiencyList
	slot5 = slot0_1._tmpData.preload_count

	for slot9_1, slot10 in ipairs(slot2) do
		if slot9_1 <= Ship.WEAPON_COUNT then
			local slot11_1, slot12_1
			slot11_1 = slot4[slot9_1]
			slot12_1 = slot5[slot9_1];

			(function (slot0, slot1, slot2)
				local slot3, slot8, slot9
				slot3 = slot3_1[slot9_1]

				for slot7 = 1, slot3 do
					slot8 = slot0_1:AddWeapon(slot0, slot1, slot2, slot11_1, slot9_1)
					slot9 = slot8:GetTemplateData().type

					if slot7 <= slot12_1 and (slot9 == slot2_0.POINT_HIT_AND_LOCK or slot9 == slot2_0.MANUAL_TORPEDO or slot9 == slot2_0.DISPOSABLE_TORPEDO) then
						slot8:SetModifyInitialCD()
					end
				end
			end)(slot1[slot9_1] or slot2[slot9_1])
		end
	end

	slot6 = #slot2

	for slot11, slot12 in ipairs(slot0_1._tmpData.fix_equip_list) do
		if slot12 and slot12 ~= -1 then
			slot0_1:AddWeapon(slot12, nil, nil, slot4[slot11 + slot6] or 1, slot11 + slot6)
		end
	end
end

slot0_0.IsAlive = function(slot0)
	return true
end

slot0_0.HideWaveFx = function(slot0)
	slot0:DispatchEvent(ys.Event.New(ys.Battle.BattleUnitEvent.HIDE_WAVE_FX))
end

slot0_0.UpdateHPAction = function(slot0, slot1, ...)
	slot0_0.super.UpdateHPAction(slot0, slot1, ...)

	if slot1.dHP <= 0 then
		slot0:DispatchEvent(ys.Event.New(ys.Battle.BattleUnitEvent.ADD_BLINK, {
			blink = {
				blue = 1,
				peroid = 0.1,
				red = 1,
				green = 1,
				duration = 0.1
			}
		}))
	end
end
