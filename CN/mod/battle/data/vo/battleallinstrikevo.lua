local slot0, slot2_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleAllInStrikeVO = class("BattleAllInStrikeVO", slot0.Battle.BattlePlayerWeaponVO)
slot0.Battle.BattleAllInStrikeVO.__name = "BattleAllInStrikeVO"
slot2_0 = slot0.Battle.BattleAllInStrikeVO
slot2_0.GCD = slot0.Battle.BattleConfig.AirAssistCFG.GCD

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0, slot2_0.GCD)
end

slot2_0.AppendWeapon = function(slot0, slot1)
	slot1:SetAllInWeaponVO(slot0)
	slot2_0.super.AppendWeapon(slot0, slot1)
end

slot2_0.GetCurrentWeaponIconIndex = function(slot0)
	return 3
end
