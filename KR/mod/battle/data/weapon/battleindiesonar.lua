local slot0, slot1, slot2, slot4, slot5, slot6, slot7, slot9, slot3_0, slot8_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleEvent
slot2 = slot0.Battle.BattleFormulas
slot3_0 = slot0.Battle.BattleConst
slot4 = slot0.Battle.BattleConfig
slot5 = slot0.Battle.BattleDataFunction
slot6 = slot0.Battle.BattleAttr
slot7 = slot0.Battle.BattleVariable
slot8_0 = slot0.Battle.BattleTargetChoise
slot9 = class("BattleIndieSonar")
slot0.Battle.BattleIndieSonar = slot9
slot9.__name = "BattleIndieSonar"

slot9.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._fleetVO = slot1
	slot0._range = 180
	slot0._duration = slot3
end

slot9.SwitchHost = function(slot0, slot1)
	slot0._host = slot1
end

slot9.Detect = function(slot0)
	local slot1
	slot0._snoarStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot1 = slot0:FilterTarget()

	for slot5, slot6 in ipairs(slot1) do
		slot6:Detected(slot0._duration)
	end

	slot0._detectedList = slot1

	slot0._fleetVO:DispatchSonarScan(true)
end

slot9.Update = function(slot0, slot1)
	if slot1 > slot0._snoarStartTime + slot0._duration then
		slot0._detectedList = nil

		slot0._fleetVO:RemoveIndieSonar(slot0)
	end
end

slot9.FilterTarget = function(slot0)
	local slot1
	slot1 = slot8_0.LegalTarget(slot0._host)

	return slot8_0.TargetDiveState(slot0._host, {
		diveState = slot3_0.OXY_STATE.DIVE
	}, slot1)
end
