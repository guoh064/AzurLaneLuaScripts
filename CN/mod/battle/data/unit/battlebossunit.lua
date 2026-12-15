local slot1, slot2, slot3, slot4, slot5, slot0_0, slot6_0, slot7_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleDataFunction
slot2 = slot0_0.Battle.BattleConst
slot3 = slot0_0.Battle.BattleFormulas
slot4 = slot0_0.Battle.BattleAttr
slot5 = slot0_0.Battle.BattleConfig
slot6_0 = slot0_0.Battle.BattleUnitEvent
slot7_0 = class("BattleBossUnit", slot0_0.Battle.BattleEnemyUnit)
slot0_0.Battle.BattleBossUnit = slot7_0
slot7_0.__name = "BattleBossUnit"

slot7_0.Ctor = function(slot0, slot1, slot2)
	slot7_0.super.Ctor(slot0, slot1, slot2)

	slot0._isBoss = true
end

slot7_0.IsBoss = function(slot0)
	return true
end

slot7_0.BarrierStateChange = function(slot0, slot1, slot2)
	slot0:DispatchEvent(slot0_0.Event.New(slot6_0.BARRIER_STATE_CHANGE, {
		barrierDurability = slot1,
		barrierDuration = slot2
	}))
end

slot7_0.UpdateHP = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot7_0.super.UpdateHP(slot0, slot1, slot2, slot3, slot4)
	slot5 = slot5 or 0

	if slot5 < 0 then
		for slot9, slot10 in ipairs(slot0._autoWeaponList) do
			slot10:UpdatePrecastArmor(slot5)
		end
	end

	return slot5
end
