local slot2, slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot1_0.ActionName
slot0_0.Battle.UnitState = class("UnitState")
slot0_0.Battle.UnitState.__name = "UnitState"
slot0_0.Battle.UnitState.STATE_IDLE = "STATE_IDLE"
slot0_0.Battle.UnitState.STATE_MOVE = "STATE_MOVE"
slot0_0.Battle.UnitState.STATE_ATTACK = "STATE_ATTACK"
slot0_0.Battle.UnitState.STATE_ATTACKLEFT = "STATE_ATTACKLEFT"
slot0_0.Battle.UnitState.STATE_DEAD = "STATE_DEAD"
slot0_0.Battle.UnitState.STATE_MOVELEFT = "STATE_MOVELEFT"
slot0_0.Battle.UnitState.STATE_SKILL = "STATE_SKILL"
slot0_0.Battle.UnitState.STATE_VICTORY = "STATE_VICTORY"
slot0_0.Battle.UnitState.STATE_STAND = "STATE_STAND"
slot0_0.Battle.UnitState.STATE_INTERRUPT = "STATE_INTERRUPT"
slot0_0.Battle.UnitState.STATE_SKILL_START = "STATE_SKILL_START"
slot0_0.Battle.UnitState.STATE_SKILL_END = "STATE_SKILL_END"
slot0_0.Battle.UnitState.STATE_DIVING = "STATE_DIVING"
slot0_0.Battle.UnitState.STATE_DIVE = "STATE_DIVE"
slot0_0.Battle.UnitState.STATE_DIVELEFT = "STATE_DIVELEFT"
slot0_0.Battle.UnitState.STATE_RAID = "STATE_RAID"
slot0_0.Battle.UnitState.STATE_RAIDLEFT = "STATE_RAIDLEFT"

slot0_0.Battle.UnitState.Ctor = function(slot0, slot1)
	slot0._target = slot1
	slot0._idleState = slot0_0.Battle.IdleState.New()
	slot0._moveState = slot0_0.Battle.MoveState.New()
	slot0._attackState = slot0_0.Battle.AttackState.New()
	slot0._attackLeftState = slot0_0.Battle.AttackLeftState.New()
	slot0._deadState = slot0_0.Battle.DeadState.New()
	slot0._moveLeftState = slot0_0.Battle.MoveLeftState.New()
	slot0._victoryState = slot0_0.Battle.VictoryState.New()
	slot0._victorySwimState = slot0_0.Battle.VictorySwimState.New()
	slot0._standState = slot0_0.Battle.StandState.New()
	slot0._spellState = slot0_0.Battle.SpellState.New()
	slot0._interruptState = slot0_0.Battle.InterruptState.New()
	slot0._skillStartState = slot0_0.Battle.SkillStartState.New()
	slot0._skillEndState = slot0_0.Battle.SkillEndState.New()
	slot0._diveState = slot0_0.Battle.DiveState.New()
	slot0._diveLeftState = slot0_0.Battle.DiveLeftState.New()
	slot0._raidState = slot0_0.Battle.RaidState.New()
	slot0._raidLeftState = slot0_0.Battle.RaidLeftState.New()

	slot0:OnIdleState()
end

slot0_0.Battle.UnitState.FreshActionKeyOffset = function(slot0)
	local slot1
	slot1 = slot0:ActionKeyOffset()

	if slot1 then
		if string.find(slot0._currentAction, slot1) == nil then
			slot0:SendAction(slot0._currentAction .. slot1)
		end
	elseif slot0._offset ~= nil then
		slot0:SendAction(string.sub(slot0._currentAction, 1, string.find(slot0._currentAction, slot0._offset) - 1))
	end

	slot0._offset = slot1
end

slot0_0.Battle.UnitState.ChangeState = function(slot0, slot1, slot2)
	local slot3
	if slot1 == slot0.STATE_IDLE then
		slot0._currentState:AddIdleState(slot0)
	elseif slot1 == slot0.STATE_MOVE then
		slot0._currentState:AddMoveState(slot0)
	elseif slot1 == slot0.STATE_MOVE then
		slot0._currentState:AddMoveState(slot0)
	elseif slot1 == slot0.STATE_ATTACK then
		slot0._currentState:AddAttackState(slot0, slot2)
	elseif slot1 == slot0.STATE_DEAD then
		slot0._currentState:AddDeadState(slot0)
	elseif slot1 == slot0.STATE_MOVELEFT then
		slot0._currentState:AddMoveLeftState(slot0)
	elseif slot1 == slot0.STATE_VICTORY then
		slot3 = slot0:GetTarget():GetOxyState()

		if slot3 and slot3:GetCurrentDiveState() == slot1_0.OXY_STATE.DIVE then
			slot0._currentState:AddVictorySwimState(slot0)
		else
			slot0._currentState:AddVictoryState(slot0)
		end
	elseif slot1 == slot0.STATE_INTERRUPT then
		slot0._currentState:AddInterruptState(slot0)
	elseif slot1 == slot0.STATE_STAND then
		slot0._currentState:AddStandState(slot0)
	elseif slot1 == slot0.STATE_DIVE then
		slot0._currentState:AddDiveState(slot0)
	elseif slot1 == slot0.STATE_DIVELEFT then
		slot0._currentState:AddDiveLeftState(slot0)
	elseif slot1 == slot0.STATE_SKILL_START then
		slot0._currentState:AddSkillStartState(slot0)
	elseif slot1 == slot0.STATE_SKILL_END then
		slot0._currentState:AddSkillEndState(slot0)
	else
		assert(false, slot0._target.__name .. "'s state machine, unexcepted state: " .. slot1)
	end
end

slot0_0.Battle.UnitState.OnMoveState = function(slot0)
	slot0._currentState = slot0._moveState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnMoveLeftState = function(slot0)
	slot0._currentState = slot0._moveLeftState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnIdleState = function(slot0)
	slot0._currentState = slot0._idleState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnAttackState = function(slot0, slot1)
	slot0._currentState = slot0._attackState

	slot0:SendAction(slot0._currentState:GetActionName(slot0, slot1))
end

slot0_0.Battle.UnitState.OnAttackLeftState = function(slot0, slot1)
	slot0._currentState = slot0._attackLeftState

	slot0:SendAction(slot0._currentState:GetActionName(slot0, slot1))
end

slot0_0.Battle.UnitState.OnDiveState = function(slot0)
	slot0._currentState = slot0._diveState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnDiveLeftState = function(slot0)
	slot0._currentState = slot0._diveLeftState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnRaidState = function(slot0, slot1)
	slot0._currentState = slot0._raidState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnRaidLeftState = function(slot0, slot1)
	slot0._currentState = slot0._raidLeftState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnDeadState = function(slot0)
	slot0._currentState = slot0._deadState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnVictoryState = function(slot0)
	slot0._currentState = slot0._victoryState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnVictorySwimState = function(slot0)
	slot0._currentState = slot0._victorySwimState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnStandState = function(slot0)
	slot0._currentState = slot0._standState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnInterruptState = function(slot0)
	slot0._currentState = slot0._interruptState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnSkillStartState = function(slot0)
	slot0._currentState = slot0._skillStartState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.OnSkillEndState = function(slot0)
	slot0._currentState = slot0._skillEndState

	slot0:SendAction(slot0._currentState:GetActionName(slot0))
end

slot0_0.Battle.UnitState.ChangeToMoveState = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetTarget():GetSpeed().x
	slot2 = slot0:GetTarget():GetOxyState()

	if slot2 and slot2:GetCurrentDiveState() == slot1_0.OXY_STATE.DIVE then
		if slot1 >= 0 then
			slot0:OnDiveState()
		else
			slot0:OnDiveLeftState()
		end
	elseif slot1 >= 0 then
		slot0:OnMoveState()
	else
		slot0:OnMoveLeftState()
	end
end

slot0_0.Battle.UnitState.SendAction = function(slot0, slot1)
	slot0._currentAction = slot1

	slot0._target:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CHANGE_ACTION, {
		actionType = slot1
	}))
end

slot0_0.Battle.UnitState.ChangeOxyState = function(slot0, slot1)
	slot0._target:ChangeOxygenState(slot1)
end

slot0_0.Battle.UnitState.GetTarget = function(slot0)
	return slot0._target
end

slot0_0.Battle.UnitState.ActionKeyOffset = function(slot0)
	return slot0._target:GetActionKeyOffset()
end

slot0_0.Battle.UnitState.GetCurrentStateName = function(slot0)
	return slot0._currentState.__name
end

slot0_0.Battle.UnitState.NeedWeaponCache = function(slot0)
	return slot0._currentState:CacheWeapon()
end

slot0_0.Battle.UnitState.OnActionStart = function(slot0)
	slot0._currentState:OnStart(slot0)
end

slot0_0.Battle.UnitState.OnActionTrigger = function(slot0)
	slot0._currentState:OnTrigger(slot0)
end

slot0_0.Battle.UnitState.OnActionEnd = function(slot0)
	slot0._currentState:OnEnd(slot0)
end
