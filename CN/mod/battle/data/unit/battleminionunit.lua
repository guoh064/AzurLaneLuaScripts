local slot0, slot3, slot5, slot6, slot7, slot1_0, slot2_0, slot4_0, slot8_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleDataFunction
slot2_0 = slot0.Battle.BattleConst
slot3 = slot0.Battle.BattleFormulas
slot4_0 = slot0.Battle.BattleAttr
slot5 = slot0.Battle.BattleConfig
slot6 = slot0.Battle.BattleUnitEvent
slot7 = slot0.Battle.UnitState
slot8_0 = class("BattleMinionUnit", slot0.Battle.BattleEnemyUnit)
slot0.Battle.BattleMinionUnit = slot8_0
slot8_0.__name = "BattleMinionUnit"

slot8_0.Ctor = function(slot0, slot1, slot2)
	slot8_0.super.Ctor(slot0, slot1, slot2)
end

slot8_0.GetUnitType = function(slot0)
	return slot2_0.UnitType.MINION_UNIT
end

slot8_0.SetMaster = function(slot0, slot1)
	slot0._master = slot1
end

slot8_0.InheritMasterAttr = function(slot0)
	slot4_0.SetMinionAttr(slot0)
	slot4_0.InitDOTAttr(slot0._attr, slot0._tmpData)
	slot0:setStandardLabelTag()
end

slot8_0.SetTemplate = function(slot0, slot1, slot2)
	slot0._tmpID = slot1
	slot0._tmpData = slot1_0.GetMonsterTmpDataFromID(slot0._tmpID)

	slot0:configWeaponQueueParallel()
	slot0:InitCldComponent()
end

slot8_0.IsShowHPBar = function(slot0)
	return false
end

slot8_0.GetMaster = function(slot0)
	return slot0._master
end

slot8_0.DispatchVoice = function(slot0)
end

slot8_0.Retreat = function(slot0)
	slot8_0.super.Retreat(slot0)
	slot0:SetDeathReason(slot2_0.UnitDeathReason.LEAVE)
	slot0:DeacActionClear()
	slot0._battleProxy:KillUnit(slot0:GetUniqueID())
end
