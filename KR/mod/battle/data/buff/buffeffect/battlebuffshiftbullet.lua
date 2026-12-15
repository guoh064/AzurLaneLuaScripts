local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffShiftBullet = class("BattleBuffShiftBullet", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffShiftBullet.__name = "BattleBuffShiftBullet"
slot1_0 = slot0.Battle.BattleBuffShiftBullet

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._bulletID = slot0._tempData.arg_list.bullet_id
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot0:shiftBullet(slot1, slot0._bulletID)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0:shiftBullet(slot1)
end

slot1_0.shiftBullet = function(slot0, slot1, slot2)
	slot3 = slot1:GetAllWeapon()

	for slot7, slot8 in ipairs(slot0._indexRequire) do
		for slot12, slot13 in ipairs(slot3) do
			if slot13:GetEquipmentIndex() == slot8 then
				if slot2 then
					slot13:ShiftBullet(slot2)
				else
					slot13:RevertBullet()
				end
			end
		end
	end
end
