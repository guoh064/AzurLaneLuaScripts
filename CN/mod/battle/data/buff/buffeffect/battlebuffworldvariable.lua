local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffWorldVariable = class("BattleBuffWorldVariable", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffWorldVariable.__name = "BattleBuffWorldVariable"
slot1_0 = slot0_0.Battle.BattleBuffWorldVariable

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._variable = slot0._tempData.arg_list.variable
	slot0._key = slot0._tempData.arg_list.key
	slot0._number = slot0._tempData.arg_list.number
	slot0._resetNumber = slot0._tempData.arg_list.resetNumber
	slot0._speedFactorName = "buff_" .. slot0._tempData.id
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.Battle.BattleVariable

	if slot0._key then
		slot3.AppendIFFFactor(slot0._key, slot0._speedFactorName, slot0._number)
	else
		slot3.AppendMapFactor(slot0._speedFactorName, slot0._number)
	end
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.Battle.BattleVariable

	if slot0._key then
		slot3.RemoveIFFFactor(slot0._key, slot0._speedFactorName)
	else
		slot3.RemoveMapFactor(slot0._speedFactorName)
	end
end
