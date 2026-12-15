local slot1, slot0_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleFormulas
slot2_0 = slot0_0.Battle.BattleConfig
slot0_0.Battle.CounterMainRandomStrategy = class("CounterMainRandomStrategy", slot0_0.Battle.RandomStrategy)
slot3_0 = slot0_0.Battle.CounterMainRandomStrategy
slot3_0.__name = "CounterMainRandomStrategy"
slot3_0.FIX_FRONT = 0.5

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1)
end

slot3_0.GetStrategyType = function(slot0)
	return slot0_0.Battle.BattleJoyStickAutoBot.COUNTER_MAIN
end

slot3_0.generateTargetPoint = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot8, slot10
	slot1 = slot0._upperBound
	slot2 = slot0._lowerBound

	for slot6, slot7 in pairs(slot0._foeShipList) do
		slot8 = slot7:GetPosition().z
		slot1 = math.min(slot8, slot1)
		slot2 = math.max(slot8, slot2)
	end

	slot3 = slot0._fleetVO:GetLeaderPersonality()
	slot4 = slot3_0.FIX_FRONT
	slot5 = slot3.rear_rate

	if slot0._fleetVO:GetIFF() == slot2_0.FRIENDLY_CODE then
		slot4 = 1 - slot4
		slot5 = 1 - slot5
	end

	slot10 = nil

	return Vector3(math.random(slot0._totalWidth * slot5 + slot0._leftBound, slot0._totalWidth * slot4 + slot0._leftBound), 0, math.random(math.max(slot2, slot0._totalHeight * slot3.lower_rate + slot0._lowerBound), math.min(slot1, slot0._totalHeight * slot3.upper_rate + slot0._lowerBound)))
end
