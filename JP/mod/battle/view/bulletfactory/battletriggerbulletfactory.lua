local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleTriggerBulletFactory = singletonClass("BattleTriggerBulletFactory", slot0_0.Battle.BattleBombBulletFactory)
slot0_0.Battle.BattleTriggerBulletFactory.__name = "BattleTriggerBulletFactory"
slot1_0 = slot0_0.Battle.BattleTriggerBulletFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.OutRangeFunc = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot6_1
	slot1_1 = slot0_1:GetTemplate()
	slot2_1 = slot1_1.hit_type
	slot3_1 = slot1_1.extra_param.multy
	slot3_1 = slot3_1 or 1
	slot4_1 = slot1_0.GetDataProxy()
	slot6_1 = nil
	slot6_1 = slot4_1:SpawnTriggerColumnArea(slot0_1:GetEffectField(), slot0_1:GetIFF(), slot0_1:GetExplodePostion(), slot2_1.range, slot2_1.time, false, slot1_1.miss_fx, function (slot0)
		local slot1, slot7, slot8, slot9, slot10
		slot1 = slot2_1.decay

		if slot1 then
			slot6_1:UpdateDistanceInfo()
		end

		for slot5, slot6 in ipairs(slot0) do
			if slot6.Active then
				slot7 = slot6.UID
				slot8 = 0

				if slot1 then
					slot8 = slot6_1:GetDistance(slot7) / (slot2_1.range * 0.5) * slot1
				end

				slot9 = slot1_0.GetSceneMediator():GetCharacter(slot7):GetUnitData()
				slot10 = 0

				while slot9:IsAlive() and slot10 < slot3_1 do
					slot4_1:HandleDamage(slot0_1, slot9, slot8)

					slot10 = slot10 + 1
				end
			end
		end

		slot0_0.Battle.PlayBattleSFX(slot0_1:GetHitSFX())
		slot4_1:SpawnEffect(slot1_1.hit_fx, slot0_1:GetExplodePostion())
	end)

	slot6_1:SetDiveFilter(slot0_1:GetDiveFilter())
	slot4_1:RemoveBulletUnit(slot0_1:GetUniqueID())
end

slot1_0.onBulletHitFunc = function(slot0, slot1, slot2)
end

slot1_0.CreateBulletAlert = function(slot0)
end
