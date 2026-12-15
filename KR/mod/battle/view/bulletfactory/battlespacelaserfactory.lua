local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattleSpaceLaserFactory", slot0_0.Battle.BattleBulletFactory)
slot1_0.__name = "BattleSpaceLaserFactory"
slot0_0.Battle.BattleSpaceLaserFactory = slot1_0

slot1_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleLaserArea.New()
end

slot1_0.MakeModel = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot5_1
	slot3 = slot1:GetBulletData()
	slot4 = slot3:GetTemplate()
	slot5_1 = slot0:GetDataProxy()
	slot6 = slot0:GetBulletPool():InstFX(slot1:GetModleID())

	if slot6 then
		slot1:AddModel(slot6)
	else
		slot1:AddTempModel(slot0:GetTempGOPool():GetObject())
	end

	slot0_0.Battle.PlayBattleSFX(slot3:GetHitSFX())
	slot1:SetSpawn(slot2)
	slot1:SetFXFunc(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11
		slot3 = slot0:GetBulletData()
		slot4 = slot3:GetTemplate()
		slot5 = slot3:GetDiveFilter()
		slot6, slot7 = slot3:GetCollidedList()

		if slot3:IsAlert() then
			return
		end

		if pg.TimeMgr.GetInstance():GetCombatTime() < (slot7[slot1] or 0) + slot3:GetHitInterval() then
			return
		end

		slot9 = slot1_0:GetSceneMediator():GetCharacter(slot1):GetUnitData()

		if slot9:GetCldData().Active then
			slot10 = false
			slot11 = slot9:GetCurrentOxyState()

			for slot15, slot16 in ipairs(slot5) do
				if slot11 == slot16 then
					slot10 = true
				end
			end

			if not slot10 then
				slot5_1:HandleDamage(slot3, slot9)
			end
		end

		slot7[slot1] = pg.TimeMgr.GetInstance():GetCombatTime()
	end, function (slot0)
	end)
	slot0:GetSceneMediator():AddBullet(slot1)
end

slot1_0.OutRangeFunc = function(slot0)
	slot0:ExecuteLifeEndCallback()
	slot1_0.GetDataProxy():RemoveBulletUnit(slot0:GetUniqueID())
end
