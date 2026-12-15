local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleFleetBuffJam = class("BattleFleetBuffJam", slot0_0.Battle.BattleFleetBuffEffect)
slot0_0.Battle.BattleFleetBuffJam.__name = "BattleFleetBuffJam"
slot1_0 = slot0_0.Battle.BattleFleetBuffJam

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleDataProxy.GetInstance():JamManualCast(true)
	slot1:Jamming(true)
	slot1:SetWeaponBlock(1)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleDataProxy.GetInstance():JamManualCast(false)
	slot1:Jamming(false)
	slot1:SetWeaponBlock(-1)
end
