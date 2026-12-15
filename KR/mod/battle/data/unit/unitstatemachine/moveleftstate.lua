local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst.ActionName
slot0.Battle.MoveLeftState = class("MoveLeftState", slot0.Battle.IUnitState)
slot0.Battle.MoveLeftState.__name = "MoveLeftState"
slot2_0 = slot0.Battle.MoveLeftState

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor()
end

slot2_0.AddIdleState = function(slot0, slot1, slot2)
	slot1:OnIdleState()
end

slot2_0.AddMoveState = function(slot0, slot1, slot2)
	slot1:OnMoveState()
end

slot2_0.AddMoveLeftState = function(slot0, slot1, slot2)
end

slot2_0.AddAttackState = function(slot0, slot1, slot2)
	slot1:OnAttackLeftState(slot2)
end

slot2_0.AddDeadState = function(slot0, slot1, slot2)
	slot1:OnDeadState()
end

slot2_0.AddSkillState = function(slot0, slot1, slot2)
end

slot2_0.AddSpellState = function(slot0, slot1, slot2)
	slot1:OnSpellState()
end

slot2_0.AddVictoryState = function(slot0, slot1, slot2)
	slot1:OnVictoryState()
end

slot2_0.AddVictorySwimState = function(slot0, slot1, slot2)
	slot1:OnVictorySwimState()
end

slot2_0.AddStandState = function(slot0, slot1, slot2)
end

slot2_0.AddDiveState = function(slot0, slot1, slot2)
	slot1:OnDiveState()
end

slot2_0.AddDiveLeftState = function(slot0, slot1, slot2)
	slot1:OnDiveLeftState()
end

slot2_0.AddInterruptState = function(slot0, slot1, slot2)
	slot1:OnInterruptState()
end

slot2_0.AddDivingState = function(slot0, slot1, slot2)
	slot1:OnDivingState()
end

slot2_0.AddSkillStartState = function(slot0, slot1, slot2)
	slot1:OnSkillStartState()
end

slot2_0.AddSkillEndState = function(slot0, slot1, slot2)
end

slot2_0.OnTrigger = function(slot0, slot1)
end

slot2_0.OnStart = function(slot0, slot1)
end

slot2_0.OnEnd = function(slot0, slot1)
end

slot2_0.CacheWeapon = function(slot0)
	return true
end

slot2_0.FreshActionKeyOffset = function(slot0)
	return true
end

slot2_0.GetActionName = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1_0.MOVELEFT
	slot3 = slot1:ActionKeyOffset()

	if slot3 then
		slot2 = slot2 .. slot3
	end

	return slot2
end
