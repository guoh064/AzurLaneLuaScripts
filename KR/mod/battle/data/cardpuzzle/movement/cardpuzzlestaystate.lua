local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.CardPuzzleStayState = class("CardPuzzleStayState", slot0_0.Battle.CardPuzzleIMoveState)
slot1_0 = slot0_0.Battle.CardPuzzleStayState
slot1_0.__name = "CardPuzzleStayState"
slot1_0.STAY_DURATION = 5000

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.AddMoveToState = function(slot0, slot1)
	slot1:OnMoveToState()
end

slot1_0.AddRandomState = function(slot0, slot1)
	slot1:OnRandomState()
end

slot1_0.AddStayState = function(slot0, slot1)
	slot1:OnStayState()
end

slot1_0.IsFinish = function(slot0, slot1)
	return slot1_0.STAY_DURATION < slot0._currentTime - slot1:GetStateChangeTimeStamp()
end

slot1_0.NextState = function(slot0)
	return slot0_0.Battle.CardPuzzleMoveState.STATE_RANDOM
end
