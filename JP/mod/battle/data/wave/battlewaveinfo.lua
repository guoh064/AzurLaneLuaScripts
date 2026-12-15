local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst.WaveTriggerType
slot0_0.Battle.BattleWaveInfo = class("BattleWaveInfo")
slot0_0.Battle.BattleWaveInfo.__name = "BattleWaveInfo"
slot2_0 = slot0_0.Battle.BattleWaveInfo
slot2_0.LOGIC_AND = 0
slot2_0.LGOIC_OR = 1
slot2_0.STATE_DEACTIVE = "STATE_DEACTIVE"
slot2_0.STATE_ACTIVE = "STATE_ACTIVE"
slot2_0.STATE_PASS = "STATE_PASS"
slot2_0.STATE_FAIL = "STATE_FAIL"

slot2_0.Ctor = function(slot0)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)

	slot0._preWaves = {}
	slot0._postWaves = {}
	slot0._branchWaves = {}
end

slot2_0.IsReady = function(slot0)
	return slot0:IsPreWavesFinished()
end

slot2_0.IsFlagsPass = function(slot0)
	local slot2
	if not slot0._blockFlags or not next(slot0._blockFlags) then
		return true
	end

	slot2 = slot0_0.Battle.BattleDataProxy.GetInstance():GetWaveFlags()

	if not slot2 or not next(slot2) then
		return false
	end

	for slot6, slot7 in ipairs(slot0._blockFlags) do
		if not table.contains(slot2, slot7) then
			return false
		end
	end

	return true
end

slot2_0.IsPreWavesFinished = function(slot0)
	local slot1, slot2
	slot1 = #slot0._preWaves
	slot2 = nil

	if #slot0._preWaves == 0 then
		slot2 = true
	elseif slot0._logicType == slot2_0.LOGIC_AND then
		slot2 = true

		for slot6, slot7 in ipairs(slot0._preWaves) do
			if not slot7:IsFinish() then
				slot2 = false

				break
			end
		end
	elseif slot0._logicType == slot2_0.LGOIC_OR then
		slot2 = false

		for slot6, slot7 in ipairs(slot0._preWaves) do
			if slot7:IsFinish() then
				slot2 = true

				break
			end
		end
	end

	return slot2
end

slot2_0.IsFinish = function(slot0)
	return slot0:GetState() == slot2_0.STATE_PASS or slot0:GetState() == slot2_0.STATE_FAIL
end

slot2_0.DoBranch = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(slot0._branchWaves) do
		slot6 = slot0._branchWaveIDs[slot5:GetIndex()]

		if not slot6 or slot5:GetState() ~= slot2_0.STATE_PASS then
			if slot6 or slot5:GetState() ~= slot2_0.STATE_FAIL then
				slot0:doFail()

				return
			end
		end
	end

	if not slot0:IsFlagsPass() then
		slot0:doFail()

		return
	end

	slot0:DoWave()
end

slot2_0.DoWave = function(slot0)
	slot0._state = slot2_0.STATE_ACTIVE
end

slot2_0.AddMonster = function(slot0)
end

slot2_0.RemoveMonster = function(slot0)
end

slot2_0.SetWaveData = function(slot0, slot1)
	slot0._index = slot1.waveIndex
	slot0._isKeyWave = slot1.key
	slot0._logicType = slot1.conditionType or slot2_0.LOGIC_AND
	slot0._param = slot1.triggerParams or {}
	slot0._preWaveIDs = slot1.preWaves or {}
	slot0._branchWaveIDs = slot1.conditionWaves or {}
	slot0._blockFlags = slot1.blockFlags
	slot0._type = slot1.triggerType
	slot0._state = slot2_0.STATE_DEACTIVE
end

slot2_0.SetCallback = function(slot0, slot1, slot2)
	slot0._spawnFunc = slot1
	slot0._airFunc = slot2
end

slot2_0.AppendBranchWave = function(slot0, slot1)
	slot0._branchWaves[#slot0._branchWaves + 1] = slot1
end

slot2_0.AppendPreWave = function(slot0, slot1)
	slot0._preWaves[#slot0._preWaves + 1] = slot1
end

slot2_0.AppendPostWave = function(slot0, slot1)
	slot0._postWaves[#slot0._postWaves + 1] = slot1
end

slot2_0.IsKeyWave = function(slot0)
	return slot0._isKeyWave
end

slot2_0.GetPostWaves = function(slot0)
	return slot0._postWaves
end

slot2_0.GetIndex = function(slot0)
	return slot0._index
end

slot2_0.GetType = function(slot0)
	return slot0._type
end

slot2_0.GetState = function(slot0)
	return slot0._state
end

slot2_0.GetPreWaveIDs = function(slot0)
	return slot0._preWaveIDs
end

slot2_0.GetBranchWaveIDs = function(slot0)
	return slot0._branchWaveIDs
end

slot2_0.Dispose = function(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end

slot2_0.doPass = function(slot0)
	if not slot0:IsFinish() then
		slot0._state = slot2_0.STATE_PASS

		slot0:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.WAVE_FINISH, {}))
	end
end

slot2_0.doFail = function(slot0)
	if not slot0:IsFinish() then
		slot0._state = slot2_0.STATE_FAIL

		slot0:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.WAVE_FINISH, {}))
	end
end
