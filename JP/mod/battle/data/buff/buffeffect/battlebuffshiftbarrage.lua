local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffShiftBarrage = class("BattleBuffShiftBarrage", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffShiftBarrage.__name = "BattleBuffShiftBarrage"
slot1_0 = slot0.Battle.BattleBuffShiftBarrage

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._barrageID = slot0._tempData.arg_list.barrage_id
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot0:shiftBarrage(slot1, slot0._barrageID)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0:shiftBarrage(slot1)
end

slot1_0.shiftBarrage = function(slot0, slot1, slot2)
	slot3 = slot1:GetAllWeapon()

	for slot7, slot8 in ipairs(slot0._indexRequire) do
		for slot12, slot13 in ipairs(slot3) do
			if slot13:GetEquipmentIndex() == slot8 then
				if slot2 then
					slot13:ShiftBarrage(slot2)
				else
					slot13:RevertBarrage()
				end
			end
		end
	end
end
