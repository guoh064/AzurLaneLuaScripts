local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleFormulas
slot2 = slot0_0.Battle.BattleConfig
slot0_0.Battle.AutoPilotStrategy = class("AutoPilotStrategy", slot0_0.Battle.BattleJoyStickBotBaseStrategy)
slot3_0 = slot0_0.Battle.AutoPilotStrategy
slot3_0.__name = "AutoPilotStrategy"
slot3_0.FIX_FRONT = 0.5

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1)

	slot0._autoPilot = slot0_0.Battle.AutoPilot.New(slot1:GetMotionReferenceUnit(), slot0_0.Battle.BattleDataFunction.GetAITmpDataFromID(slot1:GetAutoBotAIID()))
end

slot3_0.GetStrategyType = function(slot0)
	return slot0_0.Battle.BattleJoyStickAutoBot.AUTO_PILOT
end

slot3_0.analysis = function(slot0)
	slot1 = slot0._autoPilot:GetDirection()
	slot0._hrz = slot1.x
	slot0._vtc = slot1.z
end
