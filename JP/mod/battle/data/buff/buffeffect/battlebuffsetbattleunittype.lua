local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffSetBattleUnitType = class("BattleBuffSetBattleUnitType", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffSetBattleUnitType.__name = "BattleBuffSetBattleUnitType"
slot1_0 = slot0_0.Battle.BattleBuffSetBattleUnitType
slot2_0 = slot0_0.Battle.BattleAttr
slot1_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TTPE_MOD_BATTLE_UNIT_TYPE
slot1_0.ATTR_KEY = "battle_unit_type"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.GetEffectType = function(slot0)
	return slot1_0.FX_TYPE
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._value = slot0._tempData.arg_list.value
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot2_0.SetCurrent(slot1, slot1_0.ATTR_KEY, slot0._value)
	slot0.flash(slot1)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot2_0.SetCurrent(slot1, slot1_0.ATTR_KEY, nil)
	slot0.flash(slot1)
end

slot1_0.flash = function(slot0)
	slot0:UpdateBlindInvisibleBySpectre()
	slot0_0.Battle.BattleDataProxy.GetInstance():SwitchSpectreUnit(slot0)
end
