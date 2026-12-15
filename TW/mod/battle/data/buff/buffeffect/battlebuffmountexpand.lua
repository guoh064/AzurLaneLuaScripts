local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleBuffMountExpand", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffMountExpand = slot1_0
slot1_0.__name = "BattleBuffMountExpand"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._weaponIndex = slot0._tempData.arg_list.index
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1:ExpandWeaponMount(slot0._weaponIndex)
end
