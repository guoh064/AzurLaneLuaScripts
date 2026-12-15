local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.CardPuzzleMoveToState = class("CardPuzzleMoveToState", slot0_0.Battle.CardPuzzleIMoveState)
slot1_0 = slot0_0.Battle.CardPuzzleMoveToState
slot1_0.__name = "CardPuzzleMoveToState"
slot1_0.VALVE = 0.5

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
	return (slot0._referencePoint - slot1:GetFleetPosition()).magnitude < slot1_0.VALVE
end

slot1_0.GetOutput = function(slot0, slot1)
	slot3 = (slot0._referencePoint - slot1:GetFleetPosition()).normalized

	return slot3.x, slot3.z
end

slot1_0.NextState = function(slot0)
	return slot0_0.Battle.CardPuzzleMoveState.STATE_STAY
end
