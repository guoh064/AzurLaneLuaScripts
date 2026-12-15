local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleDirectHitWeaponUnit = class("BattleDirectHitWeaponUnit", slot0.Battle.BattleWeaponUnit)
slot0.Battle.BattleDirectHitWeaponUnit.__name = "BattleDirectHitWeaponUnit"
slot1_0 = slot0.Battle.BattleDirectHitWeaponUnit

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.Spawn = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1_0.super.Spawn(slot0, slot1, slot2)

	slot3:SetDirectHitUnit(slot2)

	return slot3
end
