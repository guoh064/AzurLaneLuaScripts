local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffDeactiveCLDBox = class("BattleBuffDeactiveCLDBox", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffDeactiveCLDBox.__name = "BattleBuffDeactiveCLDBox"
slot1_0 = slot0.Battle.BattleBuffDeactiveCLDBox

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.GetEffectType = function(slot0)
	return slot1_0.FX_TYPE
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1:SetCldBoxImmune(true)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot1:SetCldBoxImmune(false)
end
