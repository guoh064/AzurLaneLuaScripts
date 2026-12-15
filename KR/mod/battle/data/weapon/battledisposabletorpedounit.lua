local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2_0 = class("BattleDisposableTorpedoUnit", slot0_0.Battle.BattleManualTorpedoUnit)
slot0_0.Battle.BattleDisposableTorpedoUnit = slot2_0
slot2_0.__name = "BattleDisposableTorpedoUnit"

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.EnterCoolDown = function(slot0)
end

slot2_0.Fire = function(slot0)
	slot2_0.super.Fire(slot0)
	slot0._playerTorpedoVO:Deduct(slot0)
	slot0._playerTorpedoVO:DispatchOverLoadChange()

	return true
end

slot2_0.OverHeat = function(slot0)
	slot0._currentState = slot0.STATE_OVER_HEAT
end

slot2_0.GetType = function(slot0)
	return slot0_0.Battle.BattleConst.EquipmentType.DISPOSABLE_TORPEDO
end

slot2_0.createMajorEmitter = function(slot0, slot1, slot2, slot3, slot4, slot5)
	return slot2_0.super.createMajorEmitter(slot0, 1, slot2, slot3, slot4, slot5)
end
