local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleSkillEditCustomWarning", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillEditCustomWarning = slot1_0
slot1_0.__name = "BattleSkillEditCustomWarning"
slot1_0.OP_ADD = 1
slot1_0.OP_REMOVE = 0
slot1_0.OP_REMOVE_PERMANENT = -1
slot1_0.OP_REMOVE_TEMPLATE = -2

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1, lv)

	slot0._labelData = {
		op = slot0._tempData.arg_list.op,
		key = slot0._tempData.arg_list.key,
		x = slot0._tempData.arg_list.x,
		y = slot0._tempData.arg_list.y,
		dialogue = slot0._tempData.arg_list.dialogue,
		duration = slot0._tempData.arg_list.duration
	}
end

slot1_0.DoDataEffect = function(slot0)
	slot0:doEditWarning()
end

slot1_0.DoDataEffectWithoutTarget = function(slot0)
	slot0:doEditWarning()
end

slot1_0.doEditWarning = function(slot0)
	slot0_0.Battle.BattleDataProxy.GetInstance():DispatchCustomWarning(slot0._labelData)
end
