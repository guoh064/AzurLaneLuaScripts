local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffRecoilShield = class("BattleBuffRecoilShield", slot0_0.Battle.BattleBuffShield)
slot0_0.Battle.BattleBuffRecoilShield.__name = "BattleBuffRecoilShield"
slot1_0 = slot0_0.Battle.BattleBuffRecoilShield

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot1_0.super.SetArgs(slot0, slot1, slot2)

	slot0._recoilRate = slot0._tempData.arg_list.recoilRate or 1
	slot0._proxy = slot0_0.Battle.BattleDataProxy.GetInstance()
end

slot1_0.onFinishGame = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._totalShield - slot0._shield

	if slot3 >= 1 then
		slot0._proxy:HandleDirectDamage(slot1, math.floor(slot3 * slot0._recoilRate), nil, nil, false, false, true)
	end
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1_0.super.onAttach(slot0, slot1, slot2)
	slot1:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleBuffEvent.BUFF_EFFECT_RECOIL_SHIELD))
end

slot1_0.CalcNumber = function(slot0, slot1)
	slot0._totalShield = slot1_0.super.CalcNumber(slot0, slot1)

	return slot0._totalShield
end

slot1_0.GetCurrentRate = function(slot0)
	return slot0._shield / slot0._totalShield
end
