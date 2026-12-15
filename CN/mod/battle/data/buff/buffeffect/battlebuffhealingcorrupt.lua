local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffHealingCorrupt = class("BattleBuffHealingCorrupt", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffHealingCorrupt.__name = "BattleBuffHealingCorrupt"
slot1_0 = slot0_0.Battle.BattleBuffHealingCorrupt
slot1_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TYPE_LINK

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._tempData.arg_list
	slot0._corruptRate = slot3.corruptRate or 1
	slot0._damageRate = slot3.damageRate or 1
	slot0._proxy = slot0_0.Battle.BattleDataProxy.GetInstance()
end

slot1_0.onTakeHealing = function(slot0, slot1, slot2, slot3)
	if slot3.incorrupt then
		return
	end

	slot4 = slot3.damage
	slot5 = math.ceil(slot4 * slot0._corruptRate)
	slot3.damage = slot4 - slot5

	slot0._proxy:HandleDirectDamage(slot1, math.ceil(slot5 * slot0._damageRate))
end
