local slot0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst
slot2_0 = slot0.Battle.BattleDataFunction
slot3_0 = class("BattleBuffNewWeapon", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffNewWeapon = slot3_0
slot3_0.__name = "BattleBuffNewWeapon"

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1)
end

slot3_0.SetArgs = function(slot0, slot1, slot2)
	slot0._weaponID = slot0._tempData.arg_list.weapon_id
	slot0._reverse = slot0._tempData.arg_list.reverse
end

slot3_0.onAttach = function(slot0, slot1, slot2)
	if slot0._reverse then
		slot1:RemoveAutoWeaponByWeaponID(slot0._weaponID)
	elseif slot2_0.GetWeaponPropertyDataFromID(slot0._weaponID).type == slot1_0.EquipmentType.FLEET_ANTI_AIR then
		slot1:AddWeapon(slot0._weaponID)
		slot1:GetFleetVO():GetFleetAntiAirWeapon():FlushCrewUnit(slot1)
	else
		slot0._weapon = slot1:AddNewAutoWeapon(slot0._weaponID)
	end
end

slot3_0.onRemove = function(slot0, slot1, slot2)
	if slot0._reverse then
		slot1:AddNewAutoWeapon(slot0._weaponID)
	elseif slot0._weapon then
		if slot2_0.GetWeaponPropertyDataFromID(slot0._weaponID).type == slot1_0.EquipmentType.FLEET_ANTI_AIR then
			slot1:RemoveWeapon(slot0._weaponID)
			slot1:RemoveFleetAntiAirWeapon(slot0._weapon)
			slot1:GetFleetVO():GetFleetAntiAirWeapon():FlushCrewUnit(slot1)
		else
			slot0._weapon:Clear()
			slot1:RemoveAutoWeapon(slot0._weapon)
		end
	end
end

slot3_0.Dispose = function(slot0)
	slot3_0.super.Dispose(slot0)

	slot0._weapon = nil
end
