local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffActionKeyOffset = class("BattleBuffActionKeyOffset", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffActionKeyOffset.__name = "BattleBuffActionKeyOffset"
slot1_0 = slot0.Battle.BattleBuffActionKeyOffset

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._actionKey = slot0._tempData.arg_list.key
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	if slot1:ActionKeyOffsetUseable() then
		slot1:SetActionKeyOffset(slot0._actionKey)
	end
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	if slot1:ActionKeyOffsetUseable() then
		slot1:SetActionKeyOffset(nil)
	end
end
