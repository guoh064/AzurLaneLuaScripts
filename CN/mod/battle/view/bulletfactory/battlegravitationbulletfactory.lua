local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleGravitationBulletFactory = singletonClass("BattleGravitationBulletFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleGravitationBulletFactory.__name = "BattleGravitationBulletFactory"
slot1_0 = slot0_0.Battle.BattleGravitationBulletFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleTorpedoBullet.New()
end

slot1_0.onBulletHitFunc = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot8, slot6_1, slot7_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1
	slot3 = slot0_1:GetBulletData()

	if slot3:GetPierceCount() <= 0 then
		return
	end

	slot5 = slot3:GetTemplate().hit_type
	slot6_1 = slot1_0.GetDataProxy()
	slot7_1 = slot0_1:GetBulletData()
	slot8 = slot7_1:GetTemplate()

	slot0_0.Battle.PlayBattleSFX(slot7_1:GetHitSFX())

	slot9_1 = slot7_1:GetDiveFilter()
	slot10_1 = slot7_1:GetPosition():Clone()
	slot11_1 = slot7_1:GetTemplate().extra_param
	slot12_1 = slot11_1.buff_id
	slot13_1 = slot11_1.buff_level
	slot13_1 = slot13_1 or 1

	slot6_1:SpawnLastingColumnArea(slot7_1:GetEffectField(), slot7_1:GetIFF(), pg.Tool.FilterY(slot10_1), slot5.range, slot5.time, function (slot0)
		local slot6, slot8, slot9
		if slot7_1:CanDealDamage() then
			for slot4, slot5 in ipairs(slot0) do
				if slot5.Active then
					slot6 = slot1_0:GetSceneMediator():GetCharacter(slot5.UID):GetUnitData()

					slot6:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot12_1, slot13_1))

					if not slot11_1.noIntervalDMG then
						slot6_1:HandleDamage(slot7_1, slot6)
					end

					slot8 = slot11_1.force
					slot8 = slot8 or 0.1

					if slot8 ~= 0 then
						slot9 = pg.Tool.FilterY(slot10_1 - slot6:GetPosition())

						if slot9.magnitude < slot8 then
							slot6:SetUncontrollableSpeed(slot9, 0.001, 1e-06)
						else
							slot6:SetUncontrollableSpeed(slot9, slot8, 1e-07)
						end
					end
				end
			end

			slot7_1:DealDamage()
		end
	end, function (slot0)
		local slot1
		if slot0.Active then
			slot1 = slot1_0:GetSceneMediator():GetCharacter(slot0.UID):GetUnitData()

			slot1:ClearUncontrollableSpeed()
			slot1:RemoveBuff(slot12_1)
		end
	end, false, slot0_1:GetFXID(), function (slot0)
		local slot1, slot2, slot3, slot4, slot8, slot9, slot10, slot11
		slot1 = slot11_1.exploDMG
		slot2 = slot11_1.knockBack

		for slot6, slot7 in ipairs(slot0) do
			if slot7.Active then
				slot8 = slot1_0:GetSceneMediator():GetCharacter(slot7.UID):GetUnitData()
				slot9 = false
				slot10 = slot8:GetCurrentOxyState()

				for slot14, slot15 in ipairs(slot9_1) do
					if slot10 == slot15 then
						slot9 = true
					end
				end

				if not slot9 then
					slot6_1:HandleDirectDamage(slot8, slot1, slot7_1)

					if slot8:IsAlive() then
						slot11 = pg.Tool.FilterY(slot8:GetPosition() - slot10_1)

						if slot2 ~= false then
							slot8:SetUncontrollableSpeed(slot11, 1, 0.2, 6)
						end

						slot8:RemoveBuff(slot12_1)
					end
				end
			end
		end

		slot3, slot4 = slot1_0.GetFXPool():GetFX(slot0_1:GetMissFXID())

		pg.EffectMgr.GetInstance():PlayBattleEffect(slot3, slot4:Add(slot10_1), true)
		slot6_1:RemoveBulletUnit(slot7_1:GetUniqueID())
	end, true):SetDiveFilter(slot9_1)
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
