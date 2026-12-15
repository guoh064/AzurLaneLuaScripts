local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst.ActionName
slot0_0.Battle.DeadState = class("DeadState", slot0_0.Battle.IUnitState)
slot0_0.Battle.DeadState.__name = "DeadState"
slot2_0 = slot0_0.Battle.DeadState

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor()
end

slot2_0.AddIdleState = function(slot0, slot1, slot2)
end

slot2_0.AddMoveState = function(slot0, slot1, slot2)
end

slot2_0.AddMoveLeftState = function(slot0, slot1, slot2)
end

slot2_0.AddAttackState = function(slot0, slot1, slot2)
end

slot2_0.AddDeadState = function(slot0, slot1, slot2)
end

slot2_0.AddSkillState = function(slot0, slot1, slot2)
end

slot2_0.AddSpellState = function(slot0, slot1, slot2)
end

slot2_0.AddVictoryState = function(slot0, slot1, slot2)
end

slot2_0.AddVictorySwimState = function(slot0, slot1, slot2)
end

slot2_0.AddStandState = function(slot0, slot1, slot2)
end

slot2_0.AddDiveState = function(slot0, slot1, slot2)
end

slot2_0.AddDiveLeftState = function(slot0, slot1, slot2)
end

slot2_0.AddInterruptState = function(slot0, slot1, slot2)
end

slot2_0.AddDivingState = function(slot0, slot1, slot2)
end

slot2_0.AddSkillStartState = function(slot0, slot1, slot2)
end

slot2_0.AddSkillEndState = function(slot0, slot1, slot2)
end

slot2_0.OnTrigger = function(slot0, slot1)
end

slot2_0.OnStart = function(slot0, slot1)
end

slot2_0.OnEnd = function(slot0, slot1)
	slot1:GetTarget():SendDeadEvent()
end

slot2_0.CacheWeapon = function(slot0)
	return true
end

slot2_0.FreshActionKeyOffset = function(slot0)
	return true
end

slot2_0.GetActionName = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = nil
	slot4 = slot1:GetTarget():GetOxyState()
	slot5 = slot1:ActionKeyOffset()

	return (not slot4 or slot4:GetCurrentDiveState() ~= slot0_0.Battle.BattleConst.OXY_STATE.DIVE or slot1_0.DEAD_SWIM) and (slot5 ~= nil and slot1_0.DEAD .. slot5 or slot1_0.DEAD)
end
