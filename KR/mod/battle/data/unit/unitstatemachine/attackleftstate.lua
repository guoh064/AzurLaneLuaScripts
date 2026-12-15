local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst.ActionName
slot0.Battle.AttackLeftState = class("AttackLeftState", slot0.Battle.IUnitState)
slot0.Battle.AttackLeftState.__name = "AttackLeftState"
slot2_0 = slot0.Battle.AttackLeftState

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
end

slot2_0.AddDiveLeftState = function(slot0, slot1, slot2)
end

slot2_0.AddInterruptState = function(slot0, slot1, slot2)
	slot0:OnTrigger(slot1)
	slot1:OnInterruptState()
end

slot2_0.AddDivingState = function(slot0, slot1, slot2)
	slot0:OnTrigger(slot1)
	slot1:OnDivingState()
end

slot2_0.AddSkillStartState = function(slot0, slot1, slot2)
	slot1:OnSkillStartState()
end

slot2_0.AddSkillEndState = function(slot0, slot1, slot2)
end

slot2_0.OnTrigger = function(slot0, slot1)
	slot1:GetTarget():SendAttackTrigger()
end

slot2_0.OnStart = function(slot0, slot1)
end

slot2_0.OnEnd = function(slot0, slot1)
	slot1:ChangeToMoveState()
end

slot2_0.CacheWeapon = function(slot0)
	return false
end

slot2_0.FreshActionKeyOffset = function(slot0)
	return true
end

slot2_0.GetActionName = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot2 .. "_left"
	slot4 = slot1:ActionKeyOffset()

	if slot4 then
		slot3 = slot3 .. slot4
	end

	return slot3
end
