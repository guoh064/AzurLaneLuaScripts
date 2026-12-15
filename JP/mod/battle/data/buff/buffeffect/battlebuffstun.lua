local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffStun = class("BattleBuffStun", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffStun.__name = "BattleBuffStun"
slot1_0 = slot0_0.Battle.BattleBuffStun

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot3 = slot0._tempData.arg_list
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot0:onTrigger(slot1, slot2)
end

slot1_0.onUpdate = function(slot0, slot1, slot2)
	slot0:onTrigger(slot1, slot2)
end

slot1_0.onTrigger = function(slot0, slot1, slot2)
	slot1_0.super.onTrigger(slot0, slot1, slot2)
	slot0_0.Battle.BattleAttr.Stun(slot1)
	slot1:UpdateMoveLimit()
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleAttr.CancelStun(slot1)
	slot1:UpdateMoveLimit()
end
