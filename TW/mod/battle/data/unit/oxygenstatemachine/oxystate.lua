local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleConst
slot0_0.Battle.OxyState = class("OxyState")
slot0_0.Battle.OxyState.__name = "OxyState"
slot3_0 = slot0_0.Battle.OxyState
slot3_0.STATE_IDLE = "STATE_IDLE"
slot3_0.STATE_DIVE = "STATE_DIVE"
slot3_0.STATE_FLOAT = "STATE_FLOAT"
slot3_0.STATE_RAID = "STATE_RAID"
slot3_0.STATE_RETREAT = "STATE_RETREAT"
slot3_0.STATE_FREE_DIVE = "STATE_FREE_DIVE"
slot3_0.STATE_FREE_FLOAT = "STATE_FREE_FLOAT"
slot3_0.STATE_FREE_BENCH = "STATE_FREE_BENCH"
slot3_0.STATE_DEEP_MINE = "STATE_DEEP_MINE"

slot3_0.Ctor = function(slot0, slot1)
	slot0._target = slot1
	slot0._idleState = slot0_0.Battle.IdleOxyState.New()
	slot0._diveState = slot0_0.Battle.DiveOxyState.New()
	slot0._floatState = slot0_0.Battle.FloatOxyState.New()
	slot0._raidState = slot0_0.Battle.RaidOxyState.New()
	slot0._retreatState = slot0_0.Battle.RetreatOxyState.New()
	slot0._freeDiveState = slot0_0.Battle.FreeDiveOxyState.New()
	slot0._freeFloatState = slot0_0.Battle.FreeFloatOxyState.New()
	slot0._freeBenchState = slot0_0.Battle.FreeBenchOxyState.New()
	slot0._deepMineState = slot0_0.Battle.DeepMineOxyState.New()

	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(8520))
	slot0:OnIdleState()
end

slot3_0.SetRecycle = function(slot0, slot1)
	slot0._recycle = slot1
end

slot3_0.SetBubbleTemplate = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1 or 0
	slot0._bubbleInitial = slot3
	slot0._bubbleInterval = slot2 or 0
	slot0._bubbleTimpStamp = nil
end

slot3_0.UpdateOxygen = function(slot0)
	slot0._currentState:DoUpdateOxy(slot0)
end

slot3_0.GetNextBubbleStamp = function(slot0)
	if slot0._currentState:GetBubbleFlag() then
		if slot0._target:GetPosition().x < slot0._bubbleInitial and slot0._bubbleTimpStamp == nil then
			slot0._bubbleTimpStamp = 0
		end

		return slot0._bubbleTimpStamp
	else
		return nil
	end
end

slot3_0.SetForceExpose = function(slot0, slot1)
	slot0._forceExpose = slot1

	slot0._target:SetForceVisible()
end

slot3_0.GetForceExpose = function(slot0)
	return slot0._forceExpose
end

slot3_0.FlashBubbleStamp = function(slot0, slot1)
	slot0._bubbleTimpStamp = slot1 + slot0._bubbleInterval
end

slot3_0.ChangeState = function(slot0, slot1, slot2)
	if slot1 == slot3_0.STATE_IDLE then
		slot0:OnIdleState()
	elseif slot1 == slot3_0.STATE_DIVE then
		slot0:OnDiveState()
	elseif slot1 == slot3_0.STATE_FLOAT then
		slot0:OnFloatState()
	elseif slot1 == slot3_0.STATE_RAID then
		slot0:OnRaidState()
	elseif slot1 == slot3_0.STATE_RETREAT then
		slot0:OnRetreatState()
	elseif slot1 == slot3_0.STATE_FREE_DIVE then
		slot0:OnFreeDiveState()
	elseif slot1 == slot3_0.STATE_FREE_FLOAT then
		slot0:OnFreeFloatState()
	elseif slot1 == slot3_0.STATE_FREE_BENCH then
		slot0:OnFreeBenchState()
	elseif slot1 == slot3_0.STATE_DEEP_MINE then
		slot0:OnDeepMineState()
	else
		assert(false, slot0._target.__name .. "'s oxygen state machine, unexcepted state: " .. slot1)
	end

	slot0._target:GetCldData().Surface = slot0._currentState:GetDiveState()
end

slot3_0.OxyConsume = function(slot0)
	slot0._target:OxyConsume()
end

slot3_0.OxyRecover = function(slot0, slot1)
	slot0._target:OxyRecover(slot1)
end

slot3_0.OnIdleState = function(slot0)
	slot0._currentState = slot0._idleState
end

slot3_0.OnDiveState = function(slot0)
	local slot2
	slot2 = slot0._currentState
	slot0._currentState = slot0._diveState

	slot0._currentState:UpdateCldData(slot0._target, slot2)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetCrash(false)
	slot0._target:SetAI(slot1_0.SUB_DEFAULT_ENGAGE_AI)

	if slot0._currentState:UpdateDive() then
		slot0._target:SetDiveInvisible(true)
	end

	slot0._target:StateChange(slot0_0.Battle.UnitState.STATE_DIVE)
	slot0._target:TriggerBuff(slot2_0.BuffEffectType.ON_SUBMARINE_DIVE, {})
	slot0._target:RemoveBuff(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF))
end

slot3_0.OnFloatState = function(slot0)
	local slot1
	slot1 = slot0._currentState
	slot0._currentState = slot0._floatState

	slot0._currentState:UpdateCldData(slot0._target, slot1)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetDiveInvisible(false)
	slot0._target:StateChange(slot0_0.Battle.UnitState.STATE_MOVE)
	slot0._target:RemoveSonarExpose()
	slot0._target:PlayFX("qianting_chushui", false)
	slot0._target:TriggerBuff(slot2_0.BuffEffectType.ON_SUBMARINE_FLOAT, {})
	slot0._target:RemoveBuff(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF))
end

slot3_0.OnRaidState = function(slot0)
	local slot2
	slot2 = slot0._currentState
	slot0._currentState = slot0._raidState

	slot0._currentState:UpdateCldData(slot0._target, slot2)
	slot0._target:ChangeWeaponDiveState()

	if slot0._currentState:UpdateDive() then
		slot0._target:SetDiveInvisible(true)
	end

	slot0._target:SetAI(slot1_0.SUB_DEFAULT_STAY_AI)
	slot0._target:TriggerBuff(slot2_0.BuffEffectType.ON_SUBMARINE_RAID, {})
	slot0._target:RemoveBuff(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF))
end

slot3_0.OnRetreatState = function(slot0)
	local slot1
	slot1 = slot0._currentState
	slot0._currentState = slot0._retreatState

	slot0._currentState:UpdateCldData(slot0._target, slot1)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetDiveInvisible(false)
	slot0._target:SetAI(slot1_0.SUB_DEFAULT_RETREAT_AI)
	slot0._target:TriggerBuff(slot2_0.BuffEffectType.ON_SUBMARINE_RETREAT, {})
	slot0._target:RemoveBuff(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF))
end

slot3_0.OnFreeDiveState = function(slot0)
	local slot1
	slot1 = slot0._currentState
	slot0._currentState = slot0._freeDiveState

	slot0._currentState:UpdateCldData(slot0._target, slot1)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetCrash(false)
	slot0._target:SetDiveInvisible(true)
	slot0._target:StateChange(slot0_0.Battle.UnitState.STATE_DIVE)
	slot0._target:PlayFX("qianting_rushui", false)
	slot0._target:TriggerBuff(slot2_0.BuffEffectType.ON_SUBMARINE_DIVE, {})
	slot0._target:RemoveBuff(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF))
end

slot3_0.OnFreeFloatState = function(slot0)
	local slot1
	slot1 = slot0._currentState
	slot0._currentState = slot0._freeFloatState

	slot0._currentState:UpdateCldData(slot0._target, slot1)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetDiveInvisible(false)
	slot0._target:StateChange(slot0_0.Battle.UnitState.STATE_MOVE)
	slot0._target:PlayFX("qianting_chushui", false)
	slot0._target:TriggerBuff(slot2_0.BuffEffectType.ON_SUBMARINE_FLOAT, {})
	slot0._target:RemoveBuff(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF))
end

slot3_0.OnFreeBenchState = function(slot0)
	local slot1
	slot1 = slot0._currentState
	slot0._currentState = slot0._freeBenchState

	slot0._currentState:UpdateCldData(slot0._target, slot1)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetDiveInvisible(false)
	slot0._target:StateChange(slot0_0.Battle.UnitState.STATE_MOVE)
	slot0._target:PlayFX("qianting_chushui", false)
	slot0._target:RemoveBuff(slot1_0.SUB_DIVE_IMMUNE_IGNITE_BUFF)
	slot0._target:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot1_0.SUB_FLOAT_DISIMMUNE_IGNITE_BUFF))
end

slot3_0.OnDeepMineState = function(slot0)
	local slot1
	slot1 = slot0._currentState
	slot0._currentState = slot0._deepMineState

	slot0._currentState:UpdateCldData(slot0._target, slot1)
	slot0._target:SetDiveInvisible(false)
	slot0._target:ChangeWeaponDiveState()
	slot0._target:SetAI(20005)
end

slot3_0.GetRecycle = function(slot0)
	return false
end

slot3_0.GetTarget = function(slot0)
	return slot0._target
end

slot3_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot3_0.GetCurrentStateName = function(slot0)
	return slot0._currentState.__name
end

slot3_0.GetWeaponType = function(slot0)
	return slot0._currentState:GetWeaponUseableList()
end

slot3_0.GetBarVisible = function(slot0)
	return slot0._currentState:GetBarVisible()
end

slot3_0.GetRundMode = function(slot0)
	return slot0._currentState:RunMode()
end

slot3_0.GetCurrentDiveState = function(slot0)
	return slot0._currentState:GetDiveState()
end
