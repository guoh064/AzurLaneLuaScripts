local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleBuffRemoteBone", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffRemoteBone = slot1_0
slot1_0.__name = "BattleBuffRemoteBone"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._group = slot2:GetID()
	slot0._targetChoice = slot0._tempData.arg_list.bone_target
	slot0._bone = slot0._tempData.arg_list.bone_name
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1:SetRemoteBoundBone(slot0._group, slot0._bone, slot0._targetChoice)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot1:RemoveRemoteBoundBone(slot0._group)
end
