local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleFormulas
slot2 = slot0_0.Battle.BattleConfig
slot0_0.Battle.CardPuzzleControlStrategy = class("CardPuzzleControlStrategy", slot0_0.Battle.BattleJoyStickBotBaseStrategy)
slot3_0 = slot0_0.Battle.CardPuzzleControlStrategy
slot3_0.__name = "CardPuzzleControlStrategy"

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1)
	slot0._fleetVO:GetCardPuzzleComponent():AttachMoveController(slot0)

	slot0._moveState = slot0_0.Battle.CardPuzzleMoveState.New(slot0._fleetVO)
end

slot3_0.GetStrategyType = function(slot0)
	return slot0_0.Battle.BattleJoyStickAutoBot.CARD_PUZZLE_CONTROL
end

slot3_0.InputTargetPoint = function(slot0, slot1, slot2)
	slot0._moveState:SetReferencePoint(slot1)
	slot0._moveState:FinishCallback(slot2)
	slot0._moveState:ChangeState(slot0._moveState.STATE_MOVE)
end

slot3_0.analysis = function(slot0)
	slot0._hrz, slot0._vtc = slot0._moveState:GetDirection()
end

slot3_0.Output = function(slot0)
	slot0._moveState:Update()
	slot0:analysis()

	return slot0._hrz, slot0._vtc
end
