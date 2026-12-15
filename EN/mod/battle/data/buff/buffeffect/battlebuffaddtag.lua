local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleBuffAddTag", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffAddTag = slot1_0
slot1_0.__name = "BattleBuffAddTag"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._labelTag = slot0._tempData.arg_list.tag
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1:AddLabelTag(slot0._labelTag)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot1:RemoveLabelTag(slot0._labelTag)
end
