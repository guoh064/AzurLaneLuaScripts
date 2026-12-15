local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBombBulletFactory = singletonClass("BattleBombBulletFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleBombBulletFactory.__name = "BattleBombBulletFactory"
slot1_0 = slot0_0.Battle.BattleBombBulletFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.OutRangeFunc = function(slot0_1)
	local slot1, slot5, slot8, slot2_1, slot3_1, slot4_1, slot7_1_1
	slot1 = slot0_1:GetTemplate()
	slot2_1 = slot1.hit_type
	slot3_1 = slot1_0.GetDataProxy()
	slot4_1 = slot1.extra_param
	slot5 = slot0_1:GetDiveFilter()

	slot0_1:BuffTrigger(slot0_0.Battle.BattleConst.BuffEffectType.ON_BOMB_BULLET_BANG, {
		_bullet = slot0_1,
		equipIndex = slot0_1:GetWeapon():GetEquipmentIndex(),
		bulletTag = slot0_1:GetExtraTag()
	})

	if slot4_1.directDMG then
		local slot7_1, slot8_1
		slot7_1 = slot4_1.buff_id
		slot8_1 = slot4_1.buff_level
		slot8_1 = slot8_1 or 1

		slot3_1:SpawnLastingColumnArea(slot0_1:GetEffectField(), slot0_1:GetIFF(), slot0_1:GetExplodePostion(), slot2_1.range, slot2_1.time, function (slot0)
			local slot7
			if slot0_1:CanDealDamage() then
				for slot4, slot5 in ipairs(slot0) do
					if slot5.Active then
						slot7 = slot1_0.GetSceneMediator():GetCharacter(slot5.UID):GetUnitData()

						slot7:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot7_1, slot8_1))
						slot3_1:HandleDirectDamage(slot7, slot4_1.directDMG, slot0_1)
					end
				end

				slot0_1:DealDamage()
			end
		end, function (slot0)
			if slot0.Active then
				slot1_0:GetSceneMediator():GetCharacter(slot0.UID):GetUnitData():RemoveBuff(slot7_1)
			end
		end, false, slot4_1.area_FX or slot1.hit_fx, function (slot0)
			local slot6
			for slot4, slot5 in ipairs(slot0) do
				if slot5.Active then
					slot6 = slot1_0:GetSceneMediator():GetCharacter(slot5.UID):GetUnitData()

					if slot6:IsAlive() then
						slot6:RemoveBuff(slot7_1)
					end
				end
			end

			slot3_1:RemoveBulletUnit(slot0_1:GetUniqueID())
		end, true):SetDiveFilter(slot5)
		slot0_1:HideBullet()

		return
	end

	slot7_1_1 = nil

	slot8 = function(slot0)
		local slot1, slot7, slot8
		slot1 = slot2_1.decay

		if slot1 then
			slot7_1_1:UpdateDistanceInfo()
		end

		for slot5, slot6 in ipairs(slot0) do
			if slot6.Active then
				slot7 = slot6.UID
				slot8 = 0

				if slot1 then
					slot8 = slot7_1_1:GetDistance(slot7) / (slot2_1.range * 0.5) * slot1
				end

				slot3_1:HandleDamage(slot0_1, slot1_0.GetSceneMediator():GetCharacter(slot7):GetUnitData(), slot8)
			end
		end
	end

	slot7_1_1 = slot3_1:SpawnColumnArea(slot0_1:GetEffectField(), slot0_1:GetIFF(), slot0_1:GetExplodePostion(), slot2_1.range, slot2_1.time, slot8)

	slot7_1_1:SetDiveFilter(slot5)

	if slot4_1.friendlyFire then
		slot3_1:SpawnColumnArea(slot0_1:GetEffectField(), slot3_1.GetOppoSideCode(slot0_1:GetIFF()), slot0_1:GetExplodePostion(), slot2_1.range, slot2_1.time, slot8):SetDiveFilter(slot5)
	end

	slot7_1_1:SetIndiscriminate(slot4_1.indiscriminate)
	slot3_1:RemoveBulletUnit(slot0_1:GetUniqueID())
end

slot1_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleBombBullet.New()
end

slot1_0.onBulletHitFunc = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot0:GetBulletData()
	slot4 = slot3:GetTemplate()

	slot0_0.Battle.PlayBattleSFX(slot3:GetHitSFX())

	slot5, slot6 = slot1_0.GetFXPool():GetFX(slot0:GetFXID())

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot5, pg.Tool.FilterY(slot3:GetPosition()):Add(slot6), true)
end

slot1_0.onBulletMissFunc = function()
end

slot1_0.MakeModel = function(slot0, slot1_1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot9
	slot3 = slot1_1:GetBulletData()
	slot5, slot6, slot7, slot8 = slot0:GetDataProxy():GetTotalBounds()

	if slot3:GetExplodePostion().z > slot5 + 3 then
		slot0:GetDataProxy():RemoveBulletUnit(slot3:GetUniqueID())

		return
	end

	slot9 = slot3:GetTemplate()

	if not slot0:GetBulletPool():InstBullet(slot1_1:GetModleID(), function (slot0)
		slot1_1:AddModel(slot0)
	end) then
		slot1_1:AddTempModel(slot0:GetTempGOPool():GetObject())
	end

	slot1_1:SetSpawn(slot2)

	if slot3:GetIFF() ~= slot0:GetDataProxy():GetFriendlyCode() and slot3:GetExist() and slot9.alert_fx ~= "" then
		slot1_0.CreateBulletAlert(slot3)
	end

	slot3:SetExist(true)
	slot1_1:SetFXFunc(slot0.onBulletHitFunc, slot0.onBulletMissFunc)
	slot0:GetSceneMediator():AddBullet(slot1_1)
end

slot1_0.CreateBulletAlert = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0:GetTemplate().hit_type.range
	slot2 = slot0:GetTemplate().alert_fx
	slot3 = slot0_0.Battle.BattleFXPool.GetInstance():GetFX(slot2)
	slot4 = slot3.transform
	slot5 = 0
	slot6 = pg.effect_offset

	if slot6[slot2] and slot6[slot2].y_scale == true then
		slot5 = slot1
	end

	slot4.localScale = Vector3(slot1, slot5, slot1)

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot3, slot0:GetExplodePostion())
end
