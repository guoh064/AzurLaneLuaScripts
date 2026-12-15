local slot1, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst.UnitType
slot2_0 = slot0_0.Battle.BattleConst.AircraftUnitType
slot3_0 = slot0_0.Battle.BattleConst.CharacterUnitType
slot0_0.Battle.BattleCannonBulletFactory = singletonClass("BattleCannonBulletFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleCannonBulletFactory.__name = "BattleCannonBulletFactory"
slot4_0 = slot0_0.Battle.BattleCannonBulletFactory

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)
end

slot4_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleCannonBullet.New()
end

slot5_0 = Quaternion.Euler(-90, 0, 0)

slot4_0.onBulletHitFunc = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot14, slot15
	slot3 = slot4_0.GetDataProxy()
	slot4 = slot0:GetBulletData()
	slot5 = slot4:GetTemplate()
	slot6 = nil

	if table.contains(slot2_0, slot2) then
		slot6 = slot4_0.GetSceneMediator():GetAircraft(slot1)
	elseif table.contains(slot3_0, slot2) then
		slot6 = slot4_0.GetSceneMediator():GetCharacter(slot1)
	end

	if not slot6 then
		return
	end

	slot7 = slot6:GetUnitData()

	slot4:BuffTrigger(slot0_0.Battle.BattleConst.BuffEffectType.ON_BULLET_COLLIDE_BEFORE, {
		_bullet = slot4,
		equipIndex = slot4:GetWeapon():GetEquipmentIndex(),
		bulletTag = slot4:GetExtraTag()
	})

	slot9, slot10 = slot3:HandleDamage(slot4, slot7)
	slot11 = nil

	if slot6:GetGO() then
		if slot9 then
			slot12, slot13 = slot4_0.GetFXPool():GetFX(slot0:GetMissFXID())
			slot14 = slot6:GetUnitData():GetBoxSize()

			if math.random(0, 1) == 0 then
				slot15 = -1
			end

			pg.EffectMgr.GetInstance():PlayBattleEffect(slot12, Vector3((math.random() - 0.5) * slot14.x, 0, slot14.z * slot15):Add(slot6:GetPosition()):Add(slot13), true)
			slot0_0.Battle.PlayBattleSFX(slot4:GetMissSFX())
		else
			slot11 = slot6:AddFX(slot0:GetFXID())

			slot0_0.Battle.PlayBattleSFX(slot4:GetHitSFX())

			slot13 = slot0:GetPosition() - slot6:GetPosition()
			slot13.x = slot13.x * slot7:GetDirection()
			slot14 = slot11.transform.localPosition
			slot13.y = math.cos(math.deg2Rad * (slot5_0 * slot6:GetTf().localRotation).eulerAngles.x) * slot13.z
			slot13.z = 0

			slot14:Add(slot13 / slot6:GetInitScale())

			slot11.transform.localPosition = slot14
		end
	end

	if slot11 and slot7:GetIFF() == slot3:GetFoeCode() then
		slot12 = slot11.transform
		slot13 = slot12.localRotation
		slot12.localRotation = Vector3(slot13.x, 180, slot13.z)
	end

	if slot4:GetPierceCount() <= 0 then
		slot3:RemoveBulletUnit(slot4:GetUniqueID())
	end
end

slot4_0.onBulletMissFunc = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0:GetBulletData()
	slot2 = slot1:GetTemplate()
	slot3, slot4 = slot4_0.GetFXPool():GetFX(slot0:GetMissFXID())

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot3, slot4:Add(slot0:GetPosition()), true)
	slot0_0.Battle.PlayBattleSFX(slot1:GetMissSFX())
end

slot4_0.MakeModel = function(slot0, slot1_1, slot2, slot3, slot4)
	local slot5, slot6
	slot5 = slot0:GetDataProxy()
	slot6 = slot1_1:GetBulletData()

	if not slot0:GetBulletPool():InstBullet(slot1_1:GetModleID(), function (slot0)
		slot1_1:AddModel(slot0)
	end) then
		slot1_1:AddTempModel(slot0:GetTempGOPool():GetObject())
	end

	slot1_1:SetSpawn(slot2)
	slot1_1:SetFXFunc(slot0.onBulletHitFunc, slot0.onBulletMissFunc)
	slot0:GetSceneMediator():AddBullet(slot1_1)
end
