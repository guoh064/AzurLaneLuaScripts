local slot0, slot1, slot2, slot5, slot6, slot7, slot3_0, slot4_0, slot8_0, slot9_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleEvent
slot2 = slot0.Battle.BattleFormulas
slot3_0 = slot0.Battle.BattleConst
slot4_0 = slot0.Battle.BattleConfig
slot5 = slot0.Battle.BattleDataFunction
slot6 = slot0.Battle.BattleAttr
slot7 = slot0.Battle.BattleVariable
slot8_0 = slot0.Battle.BattleTargetChoise
slot9_0 = class("BattleFleetSonar")
slot0.Battle.BattleFleetSonar = slot9_0
slot9_0.__name = "BattleFleetSonar"
slot9_0.STATE_DISABLE = "DISABLE"
slot9_0.STATE_OVER_HEAT = "OVER_HEAT"
slot9_0.STATE_READY = "READY"
slot9_0.STATE_DETECTING = "DETECTING"

slot9_0.Ctor = function(slot0, slot1)
	slot0:init()

	slot0._fleetVO = slot1
end

slot9_0.Dispose = function(slot0)
	slot0._detectedList = nil
	slot0._crewUnitList = nil
	slot0._host = nil
end

slot9_0.init = function(slot0)
	slot0._crewUnitList = {}
	slot0._detectedList = {}
end

slot9_0.AppendCrewUnit = function(slot0, slot1)
	slot0._crewUnitList[slot1:GetUniqueID()] = slot1

	slot0:flush()

	slot0._currentState = slot9_0.STATE_READY
end

slot9_0.RemoveCrewUnit = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetUniqueID()

	if slot0._crewUnitList[slot2] then
		slot0._crewUnitList[slot2] = nil

		slot0:flush()
	end
end

slot9_0.SwitchHost = function(slot0, slot1)
	slot0._host = slot1
end

slot9_0.GetRange = function(slot0)
	return slot0._range
end

slot9_0.flush = function(slot0)
	local slot1, slot2, slot3, slot4, slot10
	slot0._duration = 0
	slot0._interval = 0
	slot0._range = 0
	slot1 = 0
	slot2 = 0
	slot3 = 0
	slot4 = 0

	for slot8, slot9 in pairs(slot0._crewUnitList) do
		slot10 = slot9:GetAttrByName("sonarRange")

		if slot10 > 0 then
			slot1 = slot1 + 1
			slot2 = math.max(slot2, slot10)
			slot3 = slot9:GetAttrByName("sonarInterval") + slot3
			slot4 = math.max(slot4, slot9:GetAttrByName("sonarDuration"))
		end
	end

	if slot1 > 0 then
		slot0._range = slot2
		slot0._interval = slot3 / slot1 * (1 - (slot1 - 1) * slot4_0.SONAR_INTERVAL_K)
		slot0._duration = slot4 * (1 + (slot1 - 1) * slot4_0.SONAR_DURATION_K)
	else
		slot0:Undetect()

		slot0._currentState = slot9_0.STATE_DISABLE
	end
end

slot9_0.Update = function(slot0, slot1)
	if slot0._currentState == slot9_0.STATE_DISABLE then
		-- Nothing
	elseif slot0._currentState == slot9_0.STATE_READY then
		slot0:Detect()
	elseif slot0._currentState == slot9_0.STATE_OVER_HEAT then
		if slot1 > slot0._interval + slot0._overheatStartTime then
			slot0:Ready()
		end
	elseif slot0._currentState == slot9_0.STATE_DETECTING then
		if slot1 > slot0._snoarStartTime + slot0._duration then
			slot0:Overheat()
		else
			slot0:updateDetectedList()
		end
	end
end

slot9_0.Detect = function(slot0)
	local slot1
	slot0._snoarStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0._currentState = slot9_0.STATE_DETECTING
	slot1 = slot0:FilterTarget()

	for slot5, slot6 in ipairs(slot1) do
		slot6:Detected(10)
	end

	slot0._detectedList = slot1

	slot0._fleetVO:DispatchSonarScan()
end

slot9_0.Undetect = function(slot0)
	slot0._snoarStartTime = nil
	slot0._currentState = slot9_0.STATE_OVER_HEAT

	for slot5, slot6 in ipairs(slot0._detectedList) do
		if slot6:IsAlive() then
			slot6:Undetected()
		end
	end

	slot0._detectedList = {}
end

slot9_0.updateDetectedList = function(slot0)
	local slot2, slot3
	slot1 = slot0:FilterTarget()
	slot2 = #slot0._detectedList

	while slot2 > 0 do
		slot3 = slot0._detectedList[slot2]

		if not slot3:IsAlive() then
			table.remove(slot0._detectedList, slot2)
		elseif not table.contains(slot1, slot3) then
			slot3:Undetected()
			table.remove(slot0._detectedList, slot2)
		end

		slot2 = slot2 - 1
	end
end

slot9_0.Overheat = function(slot0)
	slot0:Undetect()

	slot0._overheatStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
end

slot9_0.Ready = function(slot0)
	slot0._overheatStartTime = nil
	slot0._currentState = slot9_0.STATE_READY
end

slot9_0.FilterTarget = function(slot0)
	local slot1
	slot1 = slot8_0.LegalTarget(slot0._host)

	return slot0:FilterRange(slot8_0.TargetDiveState(slot0._host, {
		diveState = slot3_0.OXY_STATE.DIVE
	}, slot1))
end

slot9_0.FilterRange = function(slot0, slot1)
	for slot5 = #slot1, 1, -1 do
		if slot0:isOutOfRange(slot1[slot5]) then
			table.remove(slot1, slot5)
		end
	end

	return slot1
end

slot9_0.isOutOfRange = function(slot0, slot1)
	return slot0._range < slot0._host:GetDistance(slot1)
end
