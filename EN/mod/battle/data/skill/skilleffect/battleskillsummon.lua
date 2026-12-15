local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleFormulas
slot0_0.Battle.BattleSkillSummon = class("BattleSkillSummon", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillSummon.__name = "BattleSkillSummon"
slot3_0 = slot0_0.Battle.BattleSkillSummon

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1, lv)

	slot0._spawnData = slot0._tempData.arg_list.spawnData
end

slot3_0.DoDataEffectWithoutTarget = function(slot0, slot1, slot2)
	slot0:DoSummon(slot1, slot2)
end

slot3_0.DoDataEffect = function(slot0, slot1, slot2, slot3)
	slot0:DoSummon(slot1, slot3)
end

slot3_0.DoSummon = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot8
	slot3 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot4 = slot1:GetIFF()
	slot5 = nil

	if slot1:GetUnitType() == slot1_0.UnitType.PLAYER_UNIT then
		slot5 = slot3:SpawnNPC(slot0._spawnData, slot1)
	else
		slot5 = slot3:SpawnMonster(slot0._spawnData, slot1:GetWaveIndex(), slot1_0.UnitType.ENEMY_UNIT, slot4)

		slot5:SetMaster(slot1)

		if slot0._spawnData.relativeCorrdinate then
			slot7 = slot1:GetPosition()
			slot8 = slot2_0.RandomPos(slot0._spawnData.relativeCorrdinate)
			slot8.x = slot8.x + slot7.x
			slot8.y = slot8.y + slot7.y
			slot8.z = slot8.z + slot7.z

			slot5:SetPosition(slot8)
		end
	end

	if slot0._spawnData.damageSrcWarp then
		slot0_0.Battle.BattleAttr.SetCurrent(slot5, "id", nil)
	end
end
