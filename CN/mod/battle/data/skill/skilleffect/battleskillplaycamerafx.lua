local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleFormulas
slot2_0 = class("BattleSkillPlayCameraFX", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillPlayCameraFX = slot2_0
slot2_0.__name = "BattleSkillPlayCameraFX"

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)

	slot0._FXID = slot0._tempData.arg_list.effect
	slot0._scale = slot0._tempData.arg_list.scale
	slot0._order = slot0._tempData.arg_list.order
end

slot2_0.DoDataEffect = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleDataProxy.GetInstance():SpawnCameraFX(slot0._FXID, slot0.calcCorrdinate(slot0._tempData.arg_list, slot1, slot2), slot0._scale, slot0._order)
end

slot2_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0_0.Battle.BattleDataProxy.GetInstance():SpawnCameraFX(slot0._FXID, slot0.calcCorrdinate(slot0._tempData.arg_list, slot1), slot0._scale, slot0._order)
end
