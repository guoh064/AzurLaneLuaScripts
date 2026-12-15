local slot0, slot2_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleSubmarineAidVO = class("BattleSubmarineAidVO", slot0.Battle.BattlePlayerWeaponVO)
slot0.Battle.BattleSubmarineAidVO.__name = "BattleSubmarineAidVO"
slot2_0 = slot0.Battle.BattleSubmarineAidVO
slot2_0.GCD = slot0.Battle.BattleConfig.AirAssistCFG.GCD

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0, slot2_0.GCD)
end

slot2_0.SetUseable = function(slot0, slot1)
	slot0._useable = slot1
	slot0._current = slot1 and 1 or 0
	slot0._max = 1

	slot0:DispatchOverLoadChange()
	slot0:DispatchCountChange()
end

slot2_0.GetUseable = function(slot0)
	return slot0._useable
end

slot2_0.IsOverLoad = function(slot0)
	return slot0._current < slot0._max or slot0._count < 1
end

slot2_0.Cast = function(slot0)
	slot0._count = slot0._count - 1

	slot0:resetCurrent()
	slot0:DispatchOverLoadChange()
	slot0:DispatchCountChange()
end
