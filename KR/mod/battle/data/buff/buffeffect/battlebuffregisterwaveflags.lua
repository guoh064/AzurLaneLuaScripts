local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffRegisterWaveFlags", slot0_0.Battle.BattleBuffEffect)
slot1_0.__name = "BattleBuffRegisterWaveFlags"
slot0_0.Battle.BattleBuffRegisterWaveFlags = slot1_0

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._flags = slot0._tempData.arg_list.flags
end

slot1_0.onTrigger = function(slot0, slot1, slot2, slot3)
	local slot4
	slot1_0.super.onTrigger(slot0, slot1, slot2, slot3)

	slot4 = slot0_0.Battle.BattleDataProxy.GetInstance()

	for slot8, slot9 in ipairs(slot0._flags) do
		slot4:AddWaveFlag(slot9)
	end
end
