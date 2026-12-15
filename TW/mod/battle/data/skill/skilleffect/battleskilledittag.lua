local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSkillEditTag", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillEditTag = slot1_0
slot1_0.__name = "BattleSkillEditTag"
slot1_0.TAG_OPERATION_APPEND = 1
slot1_0.TAG_OPERATION_REMOVE = -1

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._tag = slot0._tempData.arg_list.tag
	slot0._op = slot0._tempData.arg_list.operation
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	if slot0._op == slot1_0.TAG_OPERATION_APPEND then
		slot2:AddLabelTag(slot0._tag)
	elseif slot0._op == slot1_0.TAG_OPERATION_REMOVE then
		slot2:RemoveLabelTag(slot0._tag)
	end
end
