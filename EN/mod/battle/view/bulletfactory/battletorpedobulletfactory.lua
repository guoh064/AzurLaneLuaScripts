local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleTorpedoBulletFactory = singletonClass("BattleTorpedoBulletFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleTorpedoBulletFactory.__name = "BattleTorpedoBulletFactory"
slot1_0 = slot0_0.Battle.BattleTorpedoBulletFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleTorpedoBullet.New()
end

slot1_0.onBulletHitFunc = function(slot0, slot1, slot2)
	local slot8, slot12, slot13, slot14, slot5_1, slot6_1, slot7_1, slot11_1
	slot5_1 = slot0:GetBulletData():GetTemplate().hit_type
	slot6_1 = slot1_0.GetDataProxy()
	slot7_1 = slot0:GetBulletData()
	slot8 = slot7_1:GetTemplate()

	slot0_0.Battle.PlayBattleSFX(slot7_1:GetHitSFX())
	slot7_1:BuffTrigger(slot0_0.Battle.BattleConst.BuffEffectType.ON_TORPEDO_BULLET_BANG, {
		_bullet = slot7_1,
		equipIndex = slot7_1:GetWeapon():GetEquipmentIndex(),
		bulletTag = slot7_1:GetExtraTag()
	})

	slot11_1 = nil

	slot12 = function(slot0)
		local slot1, slot7, slot8
		slot1 = slot5_1.decay

		if slot1 then
			slot11_1:UpdateDistanceInfo()
		end

		for slot5, slot6 in ipairs(slot0) do
			if slot6.Active then
				slot7 = slot6.UID
				slot8 = 0

				if slot1 then
					slot8 = slot11_1:GetDistance(slot7) / (slot5_1.range * 0.5) * slot1
				end

				slot6_1:HandleDamage(slot7_1, slot1_0:GetSceneMediator():GetCharacter(slot7):GetUnitData(), slot8)
			end
		end
	end

	slot11_1 = (not slot5_1.range or slot6_1:SpawnColumnArea(slot7_1:GetEffectField(), slot7_1:GetIFF(), pg.Tool.FilterY(slot0:GetPosition():Clone()), slot5_1.range, slot5_1.time, slot12)) and slot6_1:SpawnCubeArea(slot7_1:GetEffectField(), slot7_1:GetIFF(), pg.Tool.FilterY(slot0:GetPosition():Clone()), slot5_1.width, slot5_1.height, slot5_1.time, slot12)

	slot11_1:SetDiveFilter(slot7_1:GetDiveFilter())
	slot11_1:SetIndiscriminate(slot8.extra_param.indiscriminate)

	slot13, slot14 = slot1_0.GetFXPool():GetFX(slot0:GetFXID())

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot13, slot14:Add(slot0:GetTf().localPosition), true)

	if slot7_1:GetPierceCount() <= 0 then
		slot6_1:RemoveBulletUnit(slot7_1:GetUniqueID())
	end
end

slot1_0.onBulletMissFunc = function(slot0)
	slot1_0.onBulletHitFunc(slot0)
end

slot1_0.MakeModel = function(slot0, slot1_1, slot2)
	local slot3, slot4, slot5
	slot3 = slot1_1:GetBulletData()
	slot4 = slot3:GetTemplate()
	slot5 = slot0:GetDataProxy()

	if not slot0:GetBulletPool():InstBullet(slot1_1:GetModleID(), function (slot0)
		slot1_1:AddModel(slot0)
	end) then
		slot1_1:AddTempModel(slot0:GetTempGOPool():GetObject())
	end

	slot1_1:SetSpawn(slot2)
	slot1_1:SetFXFunc(slot0.onBulletHitFunc, slot0.onBulletMissFunc)
	slot0:GetSceneMediator():AddBullet(slot1_1)

	if slot3:GetIFF() ~= slot5:GetFriendlyCode() and slot4.alert_fx ~= "" then
		slot1_1:MakeAlert(slot0:GetFXPool():GetFX(slot4.alert_fx))
	end
end
