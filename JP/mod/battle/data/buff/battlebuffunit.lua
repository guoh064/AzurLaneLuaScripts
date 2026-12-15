local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleBuffEvent
slot2_0 = slot0_0.Battle.BattleConst.BuffEffectType
slot3_0 = slot0_0.Battle.BattleConfig
slot4_0 = class("BattleBuffUnit")
slot0_0.Battle.BattleBuffUnit = slot4_0
slot4_0.__name = "BattleBuffUnit"
slot4_0.DEFAULT_ANI_FX_CONFIG = {
	effect = "jineng",
	offset = {
		0,
		-2,
		0
	}
}

slot4_0.Ctor = function(slot0, slot1, slot2, slot3)
	local slot9, slot16
	slot2 = slot2 or 1
	slot0._id = slot1

	slot0:SetTemplate(slot1, slot2)

	slot0._time = slot0._tempData.time
	slot0._RemoveTime = 0
	slot0._effectList = {}
	slot0._triggerSearchTable = {}
	slot0._level = slot2
	slot0._caster = slot3
	slot0._forceStack = slot0._tempData.force_stack
	slot0._stackCap = slot0._tempData.stack_cap or slot0._tempData.stack

	for slot7, slot8 in ipairs(slot0._tempData.effect_list) do
		slot9 = slot0_0.Battle[slot8.type].New(slot8)
		slot0._effectList[slot7] = slot9

		for slot14, slot15 in ipairs(slot8.trigger) do
			slot16 = slot0._triggerSearchTable[slot15]

			if slot16 == nil then
				slot16 = {}
				slot0._triggerSearchTable[slot15] = slot16
			end

			slot16[#slot16 + 1] = slot9
		end
	end
end

slot4_0.GetTriggerPriority = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot3_0.TRIGGER_PRIORITY[slot1]
	slot3 = math.huge

	for slot7, slot8 in ipairs(slot0._tempData.effect_list) do
		slot3 = math.min(slot3, slot2[slot8.type] or slot3_0.TRIGGER_PRIORITY_LOWEST)
	end

	return slot3
end

slot4_0.SetTemplate = function(slot0, slot1, slot2)
	slot0._tempData = slot0_0.Battle.BattleDataFunction.GetBuffTemplate(slot1, slot2)
end

slot4_0.Attach = function(slot0, slot1)
	slot0._owner = slot1
	slot0._stack = 1

	slot0:SetArgs(slot1)
	slot0:onTrigger(slot2_0.ON_ATTACH, slot1)
	slot0:SetRemoveTime()
end

slot4_0.Stack = function(slot0, slot1)
	slot0._stack = math.min(slot0._stack + 1, slot0._tempData.stack)

	slot0:onTrigger(slot2_0.ON_STACK, slot1)
	slot0:SetRemoveTime()
end

slot4_0.SetOrb = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot0._effectList) do
		slot7:SetOrb(slot0, slot1, slot2)
	end
end

slot4_0.SetOrbDuration = function(slot0, slot1)
	slot0._time = slot1 + slot0._time
end

slot4_0.SetOrbLevel = function(slot0, slot1)
	slot0._level = slot1
end

slot4_0.SetGroupLevel = function(slot0, slot1)
	slot0._groupLevel = slot1
end

slot4_0.GetGroupLevel = function(slot0)
	return slot0._groupLevel or 1
end

slot4_0.SetInfection = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._effectList) do
		if slot6.SetInfection then
			slot6:SetInfection(slot1)
		end
	end
end

slot4_0.SetCommander = function(slot0, slot1)
	slot0._commander = slot1

	for slot5, slot6 in ipairs(slot0._effectList) do
		slot6:SetCommander(slot1)
	end
end

slot4_0.GetEffectList = function(slot0)
	return slot0._effectList
end

slot4_0.GetCommander = function(slot0)
	return slot0._commander
end

slot4_0.UpdateStack = function(slot0, slot1, slot2)
	if slot0._stack == slot2 then
		return
	end

	slot0._stack = math.min(slot2, slot0._tempData.stack)

	slot0:onTrigger(slot2_0.ON_STACK, slot1)
	slot0:SetRemoveTime()
	slot1:DispatchEvent(slot0_0.Event.New(slot1_0.BUFF_STACK, {
		unit_id = slot1:GetUniqueID(),
		buff_id = slot0._id,
		stack_count = slot0._stack
	}))
end

slot4_0.Remove = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._owner
	slot3 = slot0._id

	slot2:DispatchEvent(slot0_0.Event.New(slot1_0.BUFF_REMOVE, {
		unit_id = slot2:GetUniqueID(),
		buff_id = slot3
	}))
	slot0:onTrigger(slot2_0.ON_REMOVE, slot2)
	slot0:Clear()

	slot2:GetBuffList()[slot3] = nil
end

slot4_0.Update = function(slot0, slot1, slot2)
	if slot0:IsTimeToRemove(slot2) then
		slot0:Remove(slot2)
	else
		slot0:onTrigger(slot2_0.ON_UPDATE, slot1, {
			timeStamp = slot2
		})
	end
end

slot4_0.SetArgs = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._effectList) do
		slot6:SetCaster(slot0._caster)
		slot6:SetArgs(slot1, slot0)
	end
end

slot4_0.Trigger = function(slot0, slot1, slot2)
	local slot3, slot4, slot10
	slot3 = slot0:GetBuffList() or {}
	slot4 = {}

	for slot8, slot9 in pairs(slot3) do
		slot10 = slot9._triggerSearchTable[slot1]

		if slot10 ~= nil and #slot10 > 0 then
			slot4[#slot4 + 1] = slot9
		end
	end

	slot4_0.sortTriggerBuff(slot4, slot1)

	for slot8, slot9 in ipairs(slot4) do
		slot9:onTrigger(slot1, slot0, slot2)
	end
end

slot4_0.sortTriggerBuff = function(slot0, slot1_1)
	local slot2
	if not slot3_0.TRIGGER_PRIORITY[slot1_1] then
		return slot0
	end

	slot2 = slot3_0.TRIGGER_PRIORITY[slot1_1]

	table.sort(slot0, function (slot0, slot1)
		return slot0:GetTriggerPriority(slot1_1) < slot1:GetTriggerPriority(slot1_1)
	end)
end

slot4_0.DisptachSkillFloat = function(slot0, slot1, slot2, slot3)
	local slot4, slot6, slot7, slot8, slot9, slot10
	if slot3.trigger == nil or table.contains(slot3.trigger, slot2) then
		slot4 = nil

		if slot3.painting and type(slot3.painting) == "string" then
			slot4 = slot3
		end

		slot1:DispatchSkillFloat(getSkillName(slot3.displayID or slot0._id), nil, slot4)

		slot6 = nil

		if slot3.castCV ~= false then
			slot6 = slot3.castCV or "skill"
		end

		slot7 = type(slot6)

		if slot7 == "string" then
			slot1:DispatchVoice(slot6)
		elseif slot7 == "table" then
			slot8, slot9, slot10 = ShipWordHelper.GetWordAndCV(slot6.skinID, slot6.key)

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot9)
		end

		slot8 = slot3.aniEffect
		slot8 = slot8 or slot4_0.DEFAULT_ANI_FX_CONFIG

		slot1:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.ADD_EFFECT, {
			effect = slot8.effect,
			offset = slot8.offset
		}))
	end
end

slot4_0.IsSubmarineSpecial = function(slot0)
	local slot1
	slot1 = slot0._triggerSearchTable[slot0_0.Battle.BattleConst.BuffEffectType.ON_SUBMARINE_FREE_SPECIAL] or {}

	for slot5, slot6 in ipairs(slot1) do
		if slot6:HaveQuota() then
			return true
		end
	end

	return false
end

slot4_0.onTrigger = function(slot0, slot1, slot2, slot3)
	local slot4, slot10
	slot4 = slot0._triggerSearchTable[slot1]

	if slot4 == nil or #slot4 == 0 then
		return
	end

	for slot8, slot9 in ipairs(slot4) do
		assert(type(slot9[slot1]) == "function", "buff效果的触发名字和触发函数不相符,buff id:>>" .. slot0._id .. "<<, trigger:>>" .. slot1 .. "<<")

		if slot9:HaveQuota() and slot9:IsActive() then
			slot9:NotActive()
			slot9:Trigger(slot1, slot2, slot0, slot3)

			slot10 = slot9:GetPopConfig()

			if slot10 then
				slot0:DisptachSkillFloat(slot2, slot1, slot10)
			end

			slot9:SetActive()
		end

		if slot0._isCancel then
			break
		end
	end

	if slot0._isCancel then
		slot0._isCancel = nil

		slot0:Remove()
	end
end

slot4_0.SetRemoveTime = function(slot0)
	slot1 = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0._buffStartTimeStamp = slot1
	slot0._RemoveTime = slot1 + slot0._time
	slot0._cancelTime = nil
end

slot4_0.IsTimeToRemove = function(slot0, slot1)
	if slot0._isCancel then
		return true
	elseif slot0._cancelTime and slot0._cancelTime <= slot1 then
		return true
	elseif slot0._time == 0 then
		return false
	else
		return slot0._RemoveTime <= slot1
	end
end

slot4_0.GetBuffLifeTime = function(slot0)
	return slot0._time
end

slot4_0.GetBuffStartTime = function(slot0)
	return slot0._buffStartTimeStamp
end

slot4_0.Interrupt = function(slot0)
	for slot4, slot5 in ipairs(slot0._effectList) do
		slot5:Interrupt()
	end
end

slot4_0.Clear = function(slot0)
	for slot4, slot5 in ipairs(slot0._effectList) do
		slot5:Clear()
	end
end

slot4_0.GetID = function(slot0)
	return slot0._id
end

slot4_0.GetCaster = function(slot0)
	return slot0._caster
end

slot4_0.GetLv = function(slot0)
	return slot0._level or 1
end

slot4_0.GetDuration = function(slot0)
	return slot0._time
end

slot4_0.GetStack = function(slot0)
	return slot0._stack or 1
end

slot4_0.IsForceStack = function(slot0)
	return slot0._forceStack
end

slot4_0.SetToCancel = function(slot0, slot1)
	if slot1 then
		if not slot0._cancelTime then
			slot0._cancelTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot1
		end
	else
		slot0._isCancel = true
	end
end

slot4_0.Dispose = function(slot0)
	slot0._triggerSearchTable = nil
	slot0._commander = nil
end
