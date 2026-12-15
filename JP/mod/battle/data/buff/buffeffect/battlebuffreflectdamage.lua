local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffReflectDamage = class("BattleBuffReflectDamage", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffReflectDamage.__name = "BattleBuffReflectDamage"
slot1_0 = slot0_0.Battle.BattleBuffReflectDamage

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot3 = slot0._tempData.arg_list
	slot0._triggerValve = slot3.valve
	slot0._reflectRate = slot3.reflectRate
	slot0._reflectTargetChoice = slot3.reflectTarget.target_choise
	slot0._reflectTargetParam = slot3.reflectTarget.arg_list
end

slot1_0.onDamageConclude = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	if slot0:damageCheck(slot3) and not slot3.isReflect then
		slot4, slot5 = slot1:GetHP()
		slot6 = -slot3.validDHP

		if math.floor(slot5 * slot0._triggerValve) <= slot6 then
			slot7 = slot0_0.Battle.BattleDataProxy.GetInstance()
			slot8 = slot0:getTargetList(slot1, slot0._reflectTargetChoice, slot0._reflectTargetParam, {})

			if #slot8 ~= 0 then
				slot7:HandleDirectDamage(slot8[1], math.floor(slot0._reflectRate * slot6), slot1, nil, true)
			end
		end
	end
end
