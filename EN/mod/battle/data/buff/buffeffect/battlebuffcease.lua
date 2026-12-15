local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleBuffCease", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffCease = slot1_0
slot1_0.__name = "BattleBuffCease"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1:CeaseAllWeapon(true)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot1:CeaseAllWeapon(false)
end
