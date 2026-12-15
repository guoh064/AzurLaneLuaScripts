local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst
slot2_0 = class("BattleTriggerAOEData", slot0.Battle.BattleAOEData)
slot0.Battle.BattleTriggerAOEData = slot2_0
slot2_0.__name = "BattleTriggerAOEData"

slot2_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot2_0.super.Ctor(slot0, slot1, slot2, slot3)
end

slot2_0.Settle = function(slot0)
	if #slot0._cldObjList > 0 then
		slot0.SortCldObjList(slot0._cldObjList)
		slot0._cldComponent:GetCldData().func(slot0._cldObjList)

		slot0._flag = false
	end
end
