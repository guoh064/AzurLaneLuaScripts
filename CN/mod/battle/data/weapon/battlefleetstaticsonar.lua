local slot1, slot2, slot5, slot6, slot7, slot0_0, slot3_0, slot4_0, slot8_0, slot9_0, slot10_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleEvent
slot2 = slot0_0.Battle.BattleFormulas
slot3_0 = slot0_0.Battle.BattleConst
slot4_0 = slot0_0.Battle.BattleConfig
slot5 = slot0_0.Battle.BattleDataFunction
slot6 = slot0_0.Battle.BattleAttr
slot7 = slot0_0.Battle.BattleVariable
slot8_0 = slot0_0.Battle.BattleTargetChoise
slot9_0 = slot4_0.VAN_SONAR_PROPERTY
slot10_0 = class("BattleFleetStaticSonar")
slot0_0.Battle.BattleFleetStaticSonar = slot10_0
slot10_0.__name = "BattleFleetStaticSonar"
slot10_0.STATE_DISABLE = "DISABLE"
slot10_0.STATE_READY = "READY"

slot10_0.Ctor = function(slot0, slot1)
	slot0:init()

	slot0._fleetVO = slot1
	slot0._currentState = slot10_0.STATE_DISABLE
end

slot10_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot10_0.Dispose = function(slot0)
	slot0._detectedList = nil
	slot0._crewUnitList = nil
	slot0._host = nil
end

slot10_0.init = function(slot0)
	slot0._crewUnitList = {}
	slot0._detectedList = {}
	slot0._skillDiameter = 0
	slot0._radius = 0
	slot0._diameter = 0
end

slot10_0.AppendExtraSkillRange = function(slot0, slot1)
	slot0._skillDiameter = slot0._skillDiameter + slot1

	if slot0._radius ~= 0 then
		slot0._radius = slot0._radius + slot1 * 0.5
	end
end

slot10_0.AppendCrewUnit = function(slot0, slot1)
	slot0._crewUnitList[slot1:GetUniqueID()] = slot1

	slot0:flush()
end

slot10_0.RemoveCrewUnit = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetUniqueID()

	if slot0._crewUnitList[slot2] then
		slot0._crewUnitList[slot2] = nil

		slot0:updateSonarState()

		if slot0._currentState == slot10_0.STATE_DISABLE then
			slot0:Undetect()
		end
	end
end

slot10_0.SwitchHost = function(slot0, slot1)
	slot0._host = slot1
end

slot10_0.GetRange = function(slot0)
	return slot0._diameter
end

slot10_0.flush = function(slot0)
	slot0._diameter = 0
	slot1, slot2, slot3 = slot0:calcSonarRange()

	if slot1 ~= 0 then
		slot0._diameter = slot1 + slot3 + slot2
		slot0._radius = slot0._diameter * 0.5
	end

	slot0:updateSonarState()
end

slot10_0.calcSonarRange = function(slot0)
	local slot1, slot2, slot3, slot4, slot9, slot10, slot11
	slot1 = 0
	slot2 = 0
	slot3 = 0

	for slot7, slot8 in pairs(slot0._crewUnitList) do
		slot9, slot10, slot11 = slot0.getSonarProperty(slot8)

		if slot9 > 0 then
			slot1 = math.max(slot9, slot1)
		end

		slot2 = slot2 + slot10
		slot3 = slot3 + slot11
	end

	slot4 = slot4_0.MAIN_SONAR_PROPERTY

	return slot1, Mathf.Clamp(slot3 / slot4.a, slot4.minRange, slot4.maxRange), slot2
end

slot10_0.updateSonarState = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0._crewUnitList) do
		if slot0.getSonarProperty(slot6) > 0 then
			slot1 = slot1 + 1
		end
	end

	if slot1 > 0 then
		slot0._currentState = slot10_0.STATE_READY
	else
		slot0._currentState = slot10_0.STATE_DISABLE
	end

	slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.SONAR_UPDATE))
end

slot10_0.getSonarProperty = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0:GetTemplate().type
	slot2 = slot9_0[slot1]
	slot3 = 0

	if slot2 then
		slot3 = Mathf.Clamp(slot0:GetAttrByName("baseAntiSubPower") / slot2.a - slot2.b, slot2.minRange, slot2.maxRange)
	end

	slot4 = slot0:GetAttrByName("sonarRange")
	slot5 = 0

	if table.contains(ShipType.MainShipType, slot1) then
		slot5 = slot0:GetAttrByName("baseAntiSubPower")
	end

	return slot3, slot4, slot5
end

slot10_0.Update = function(slot0, slot1)
	if slot0._currentState ~= slot10_0.STATE_DISABLE then
		slot0._fleetVO:DispatchSonarScan()
		slot0:updateDetectedList()
	end
end

slot10_0.Undetect = function(slot0)
	for slot5, slot6 in ipairs(slot0._detectedList) do
		if slot6:IsAlive() then
			slot6:Undetected()
		end
	end

	slot0._detectedList = {}
end

slot10_0.updateDetectedList = function(slot0)
	local slot1, slot2, slot3, slot9, slot10
	slot1 = slot8_0.LegalTarget(slot0._host)
	slot2 = slot8_0.TargetDiveState(slot0._host, {
		diveState = slot3_0.OXY_STATE.DIVE
	}, slot1)
	slot3 = slot0:FilterRange(slot2)

	for slot7, slot8 in ipairs(slot2) do
		slot9 = table.contains(slot3, slot8)
		slot10 = table.contains(slot0._detectedList, slot8)

		if slot10 then
			if not slot9 then
				slot8:Undetected()
			end
		elseif not slot10 and slot9 then
			slot8:Detected()
		end
	end

	slot0._detectedList = slot3
end

slot10_0.FilterTarget = function(slot0)
	local slot1
	slot1 = slot8_0.LegalTarget(slot0._host)

	return slot0:FilterRange(slot8_0.TargetDiveState(slot0._host, {
		diveState = slot3_0.OXY_STATE.DIVE
	}, slot1))
end

slot10_0.FilterRange = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		if not slot0:isOutOfRange(slot7) then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot10_0.isOutOfRange = function(slot0, slot1)
	return slot0._radius < slot0._host:GetDistance(slot1)
end

slot10_0.GetTotalRangeDetail = function(slot0)
	slot1, slot2, slot3 = slot0:calcSonarRange()

	return slot1, slot2, slot3, slot0._skillDiameter
end
