local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConfig.TorpedoCFG
slot2_0 = class("BattleTorpedoWeaponVO", slot0.Battle.BattlePlayerWeaponVO)
slot0.Battle.BattleTorpedoWeaponVO = slot2_0
slot2_0.__name = "BattleTorpedoWeaponVO"

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0, slot1_0.GCD)
end

slot2_0.AppendWeapon = function(slot0, slot1)
	slot2_0.super.AppendWeapon(slot0, slot1)
	slot1:SetPlayerTorpedoWeaponVO(slot0)
end

slot2_0.GetCurrentWeaponIconIndex = function(slot0)
	return 2
end
