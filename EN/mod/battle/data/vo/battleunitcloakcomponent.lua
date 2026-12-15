local slot2, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattleConfig
slot4_0 = slot0_0.Battle.BattleAttr
slot0_0.Battle.BattleUnitCloakComponent = class("BattleUnitCloakComponent")
slot0_0.Battle.BattleUnitCloakComponent.__name = "BattleUnitCloakComponent"
slot5_0 = slot0_0.Battle.BattleUnitCloakComponent
slot5_0.STATE_CLOAK = "STATE_CLOAK"
slot5_0.STATE_UNCLOAK = "STATE_UNCLOAK"

slot5_0.Ctor = function(slot0, slot1)
	slot0._client = slot1

	slot0:initCloak()
end

slot5_0.Update = function(slot0, slot1)
	slot0._lastCloakUpdateStamp = slot0._lastCloakUpdateStamp or slot1

	slot0:updateCloakValue(slot1)
	slot0:UpdateCloakState()

	slot0._lastCloakUpdateStamp = slot1

	slot0_0.Battle.BattleBuffDOT.UpdateCloakLock(slot0._client)
end

slot5_0.UpdateCloakConfig = function(slot0)
	slot0._exposeBase = slot4_0.GetCurrent(slot0._client, "cloakExposeBase")
	slot0._exposeExtra = slot4_0.GetCurrent(slot0._client, "cloakExposeExtra")
	slot0._restoreValue = slot4_0.GetCurrent(slot0._client, "cloakRestore")
	slot0._recovery = slot4_0.GetCurrent(slot0._client, "cloakRecovery")

	slot0:adjustCloakAttr()
	slot0._client:DispatchEvent(slot0_0.Event.New(slot1_0.UPDATE_CLOAK_CONFIG))
end

slot5_0.SetRecoverySpeed = function(slot0, slot1)
	slot0._fieldRecoveryOverride = slot1
end

slot5_0.AppendExpose = function(slot0, slot1)
	slot0._cloakValue = Mathf.Clamp(slot0._cloakValue + slot1, slot0:GetCloakBottom(), slot0._exposeValue)

	slot0:UpdateCloakState()
end

slot5_0.AppendStrikeExpose = function(slot0)
	local slot1
	slot1 = math.min(slot0._strikeExposeAdditive * slot0._strikeCount, slot0._strikeExposeAdditiveLimit)
	slot0._strikeCount = slot0._strikeCount + 1

	slot0:AppendExpose(slot1)
end

slot5_0.AppendBombardExpose = function(slot0)
	local slot1
	slot1 = math.min(slot0._bombardExposeAdditive * slot0._bombardCount, slot0._bombardExposeAdditiveLimit)
	slot0._bombardCount = slot0._bombardCount + 1

	slot0:AppendExpose(slot1)
end

slot5_0.AppendExposeSpeed = function(slot0, slot1)
	slot0._exposeSpeed = slot1
end

slot5_0.ForceToMax = function(slot0)
	slot0:ForceToRate(1)
end

slot5_0.ForceToRate = function(slot0, slot1)
	slot0._cloakValue = math.floor(slot1 * slot0._exposeValue)

	slot0:UpdateCloakState()
end

slot5_0.UpdateDotExpose = function(slot0, slot1)
	if slot1 ~= slot0._cloakBottom then
		slot0._cloakBottom = slot1

		slot0._client:DispatchEvent(slot0_0.Event.New(slot1_0.UPDATE_CLOAK_LOCK))
	end
end

slot5_0.UpdateTauntExpose = function(slot0, slot1)
	if slot1 then
		slot0._tauntCloakBottom = slot0._restoreValue
	else
		slot0._tauntCloakBottom = nil
	end
end

slot5_0.UpdateCloakState = function(slot0)
	local slot1
	slot1 = nil

	if slot0._exposeValue <= slot0._cloakValue then
		slot1 = slot5_0.STATE_UNCLOAK
	elseif slot0._cloakValue < slot0._restoreValue then
		slot1 = slot5_0.STATE_CLOAK
	end

	if slot1 and slot1 ~= slot0._currentState then
		slot0._currentState = slot1

		if slot0._currentState == slot5_0.STATE_UNCLOAK then
			slot4_0.Uncloak(slot0._client)
			slot0:triggerBuff()
		elseif slot0._currentState == slot5_0.STATE_CLOAK then
			slot4_0.Cloak(slot0._client)
			slot0:triggerBuff()
		end
	end
end

slot5_0.GetCloakValue = function(slot0)
	return slot0._cloakValue
end

slot5_0.GetCloakMax = function(slot0)
	return slot0._exposeValue
end

slot5_0.GetCloakLockMin = function(slot0)
	return slot0._fireLockValue
end

slot5_0.GetCloakRestoreValue = function(slot0)
	return slot0._restoreValue
end

slot5_0.GetCloakBottom = function(slot0)
	if slot0._tauntCloakBottom then
		return math.max(slot0._tauntCloakBottom, slot0._cloakBottom)
	else
		return slot0._cloakBottom
	end
end

slot5_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot5_0.GetExposeSpeed = function(slot0)
	return slot0._exposeSpeed
end

slot5_0.updateCloakValue = function(slot0, slot1)
	slot0:AppendExpose((slot0._exposeSpeed - (slot0._fieldRecoveryOverride or slot0._recovery)) * (slot1 - slot0._lastCloakUpdateStamp))
end

slot5_0.initCloak = function(slot0)
	slot0._exposeBase = slot4_0.GetCurrent(slot0._client, "cloakExposeBase")
	slot0._exposeExtra = slot4_0.GetCurrent(slot0._client, "cloakExposeExtra")
	slot0._restoreValue = slot4_0.GetCurrent(slot0._client, "cloakRestore")
	slot0._fireLockValue = slot4_0.GetCurrent(slot0._client, "cloakFireLock")
	slot0._cloakValue = 0
	slot0._exposeSpeed = 0
	slot0._cloakBottom = 0

	slot0:adjustCloakAttr()

	slot0._recovery = slot4_0.GetCurrent(slot0._client, "cloakRecovery")
	slot0._strikeExposeAdditive = slot4_0.GetCurrent(slot0._client, "cloakStrikeAdditive")
	slot0._bombardExposeAdditive = slot4_0.GetCurrent(slot0._client, "cloakBombardAdditive")
	slot0._strikeCount = 0
	slot0._bombardCount = 0
	slot0._strikeExposeAdditiveLimit = slot3_0.CLOAK_STRIKE_ADDITIVE_LIMIT
	slot0._bombardExposeAdditiveLimit = slot3_0.CLOAK_STRIKE_ADDITIVE_LIMIT
	slot0._exposeDotList = {}
	slot0._currentState = slot5_0.STATE_CLOAK

	slot4_0.Cloak(slot0._client)
	slot0:triggerBuff()
end

slot5_0.triggerBuff = function(slot0)
	local slot1
	slot1 = slot4_0.GetCurrent(slot0._client, "isCloak")

	slot0._client:DispatchCloakStateUpdate()
end

slot5_0.adjustCloakAttr = function(slot0)
	slot0._exposeBase = math.max(slot0._exposeBase, slot3_0.CLOAK_EXPOSE_BASE_MIN)
	slot0._exposeValue = math.max(slot0._exposeBase + slot0._exposeExtra, slot3_0.CLOAK_EXPOSE_SKILL_MIN)
	slot0._restoreValue = math.max(slot0._exposeValue + slot3_0.CLOAK_BASE_RESTORE_DELTA, 0)
	slot0._exposeValue = math.max(slot0._exposeBase + slot0._exposeExtra, slot3_0.CLOAK_EXPOSE_SKILL_MIN)
	slot0._cloakValue = Mathf.Clamp(slot0._cloakValue, 0, slot0._exposeValue)

	slot4_0.SetCurrent(slot0._client, "cloakExposeBase", slot0._exposeBase)
	slot4_0.SetCurrent(slot0._client, "cloakRestore", slot0._restoreValue)
	slot0:UpdateCloakState()
end
