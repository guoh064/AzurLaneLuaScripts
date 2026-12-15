local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleFormulas
slot2 = slot0_0.Battle.BattleConfig
slot0_0.Battle.IdleStrategy = class("IdleStrategy", slot0_0.Battle.BattleJoyStickBotBaseStrategy)
slot3_0 = slot0_0.Battle.IdleStrategy
slot3_0.__name = "IdleStrategy"

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1)
end

slot3_0.GetStrategyType = function(slot0)
	return slot0_0.Battle.BattleJoyStickAutoBot.IDLE
end

slot3_0.analysis = function(slot0)
	slot0._hrz = 0
	slot0._vtc = 0
end
