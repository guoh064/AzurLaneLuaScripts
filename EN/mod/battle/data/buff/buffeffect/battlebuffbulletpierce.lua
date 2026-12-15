local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffBulletPierce = class("BattleBuffBulletPierce", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffBulletPierce.__name = "BattleBuffBulletPierce"

slot0_0.Battle.BattleBuffBulletPierce.Ctor = function(slot0, slot1)
	slot0_0.Battle.BattleBuffBulletPierce.super.Ctor(slot0, slot1)
end

slot0_0.Battle.BattleBuffBulletPierce.SetArgs = function(slot0, slot1, slot2)
	slot0._number = slot0._tempData.arg_list.number
	slot0._rate = slot0._tempData.arg_list.rate
	slot0._bulletType = slot0._tempData.arg_list.bulletType or 0
end

slot0_0.Battle.BattleBuffBulletPierce.onBulletCreate = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3._bullet

	if slot0:IsHappen(tonumber(slot0._rate)) and (slot0._bulletType == slot4._tempData.type or slot0._bulletType == 0) then
		slot4._pierceCount = slot0._number
	end
end
