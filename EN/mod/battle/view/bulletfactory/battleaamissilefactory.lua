local slot1, slot0_0, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst.UnitType
slot2_0 = slot0_0.Battle.BattleConst.AircraftUnitType
slot3_0 = slot0_0.Battle.BattleConst.CharacterUnitType
slot0_0.Battle.BattleAAMissileFactory = singletonClass("BattleAAMissileFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleAAMissileFactory.__name = "BattleAAMissileFactory"
slot4_0 = slot0_0.Battle.BattleAAMissileFactory

slot4_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleTorpedoBullet.New()
end

slot4_0.onBulletHitFunc = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12
	slot3 = slot0:GetBulletData()
	slot4 = slot3:getTrackingTarget()

	if slot4 == -1 then
		slot0_0.Battle.BattleCannonBulletFactory.onBulletHitFunc(slot0, slot1, slot2)

		return
	end

	slot5 = slot3:GetTemplate()
	slot6 = slot4_0.GetDataProxy()
	slot7 = nil

	if table.contains(slot2_0, slot2) then
		slot7 = slot4_0.GetSceneMediator():GetAircraft(slot1):GetUnitData()
	elseif table.contains(slot3_0, slot2) then
		slot7 = slot4_0.GetSceneMediator():GetCharacter(slot1):GetUnitData()
	end

	if not slot7 or not slot4 or slot7:GetUniqueID() ~= slot4:GetUniqueID() then
		return
	end

	slot0_0.Battle.PlayBattleSFX(slot3:GetHitSFX())

	slot8, slot9 = slot4_0.GetFXPool():GetFX(slot0:GetFXID())

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot8, slot9:Add(slot0:GetTf().localPosition), true)

	slot11, slot12 = slot6:HandleDamage(slot3, slot7)

	if slot3:GetPierceCount() <= 0 then
		slot3:CleanAimMark()
		slot6:RemoveBulletUnit(slot3:GetUniqueID())
	end
end

slot4_0.onBulletMissFunc = function(slot0)
	slot4_0.onBulletHitFunc(slot0)
end

slot4_0.MakeModel = function(slot0, slot1_1, slot2)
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
