local slot0, slot3, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst
slot0.Battle.BattleDepthChargeUnit = class("BattleDepthChargeUnit", slot0.Battle.BattleWeaponUnit)
slot0.Battle.BattleDepthChargeUnit.__name = "BattleDepthChargeUnit"
slot2_0 = slot0.Battle.BattleDepthChargeUnit
slot3 = slot0.Battle.BattleTargetChoise

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.TriggerBuffOnFire = function(slot0)
	slot0._host:TriggerBuff(slot1_0.BuffEffectType.ON_DEPTH_CHARGE_DROP, {
		equipIndex = slot0._equipmentIndex
	})
end
