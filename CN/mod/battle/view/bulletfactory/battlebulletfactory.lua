local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot0_0.Battle.BattleBulletFactory = singletonClass("BattleBulletFactory")
slot0_0.Battle.BattleBulletFactory.__name = "BattleBulletFactory"
slot2_0 = slot0_0.Battle.BattleBulletFactory

slot2_0.Ctor = function(slot0)
end

slot2_0.RecyleTempModel = function(slot0, slot1)
	slot0._tempGOPool:Recycle(slot1)
end

slot2_0.Clear = function(slot0)
	if slot0._tempGOPool then
		slot0._tempGOPool:Dispose()

		slot0._tempGOPool = nil
	end
end

slot2_0.CreateBullet = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	slot2:SetOutRangeCallback(slot0.OutRangeFunc)

	slot6 = slot0:MakeBullet()

	slot6:SetFactory(slot0)
	slot6:SetBulletData(slot2)
	slot0:MakeModel(slot6, slot3, slot4, slot5)

	if slot4 and slot4 ~= "" then
		slot0:PlayFireFX(slot1, slot2, slot3, slot4, slot5, nil)
	end

	return slot6
end

slot2_0.GetSceneMediator = function(slot0)
	return slot0_0.Battle.BattleState.GetInstance():GetSceneMediator()
end

slot2_0.GetDataProxy = function(slot0)
	return slot0_0.Battle.BattleDataProxy.GetInstance()
end

slot2_0.GetFXPool = function(slot0)
	return slot0_0.Battle.BattleFXPool.GetInstance()
end

slot2_0.GetBulletPool = function(slot0)
	return slot0_0.Battle.BattleResourceManager.GetInstance()
end

slot2_0.OutRangeFunc = function(slot0)
	slot2_0.GetDataProxy():RemoveBulletUnit(slot0:GetUniqueID())
end

slot2_0.GetTempGOPool = function(slot0)
	if slot0._tempGOPool == nil then
		slot1 = GameObject("temp_bullet_OBJ")

		SetActive(slot1, false)

		slot2 = slot0:GetSceneMediator():GetBulletRoot().transform

		LuaHelper.SetGOParentTF(slot1, slot2, false)

		slot0._tempGOPool = pg.Pool.New(slot2, slot1, 1, 15, false, false):InitSize()
	end

	return slot0._tempGOPool
end

slot2_0.PlayFireFX = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	local slot7, slot8, slot9, slot10, slot11
	slot7 = slot2:GetWeaponTempData().effect_move == 1

	if slot4 == "" or slot4 == nil then
		if slot6 then
			slot6()
		end
	else
		slot8, slot9 = nil

		if slot7 then
			slot8, slot9 = slot0:GetFXPool():GetFX(slot4, slot1)
		else
			slot8, slot11 = slot0:GetFXPool():GetFX(slot4)
			slot9 = slot11:Add(slot3)
		end

		if slot5 == slot1_0.UnitDir.LEFT then
			slot10 = slot8.transform
			slot11 = slot10.localEulerAngles
			slot11.y = 180
			slot10.localEulerAngles = slot11
		end

		pg.EffectMgr.GetInstance():PlayBattleEffect(slot8, slot9, true, slot6, true)
	end
end

slot2_0.MakeBullet = function(slot0)
	return nil
end

slot2_0.MakeModel = function(slot0, slot1, slot2)
	return nil
end

slot2_0.MakeBombPreCastAlter = function(slot0, slot1, slot2)
	return slot0:MakeModel(slot1, slot2)
end

slot2_0.MakeModelAfterBombPreCastAlert = function(slot0, slot1)
	return nil
end

slot2_0.MakeTrack = function(slot0, slot1, slot2, slot3)
	slot1:AddTrack(slot2)
	pg.EffectMgr.GetInstance():PlayBattleEffect(slot2, slot3, true)
end

slot2_0.RemoveBullet = function(slot0, slot1)
	slot1:Dispose()
end

slot2_0.GetFactoryList = function()
	if slot2_0._factoryList == nil then
		slot2_0._factoryList = {
			[slot1_0.BulletType.CANNON] = slot0_0.Battle.BattleCannonBulletFactory.GetInstance(),
			[slot1_0.BulletType.BOMB] = slot0_0.Battle.BattleBombBulletFactory.GetInstance(),
			[slot1_0.BulletType.TORPEDO] = slot0_0.Battle.BattleTorpedoBulletFactory.GetInstance(),
			[slot1_0.BulletType.DIRECT] = slot0_0.Battle.BattleDirectBulletFactory.GetInstance(),
			[slot1_0.BulletType.SHRAPNEL] = slot0_0.Battle.BattleShrapnelBulletFactory.GetInstance(),
			[slot1_0.BulletType.ANTI_AIR] = slot0_0.Battle.BattleAntiAirBulletFactory.GetInstance(),
			[slot1_0.BulletType.ANTI_SEA] = slot0_0.Battle.BattleAntiSeaBulletFactory.GetInstance(),
			[slot1_0.BulletType.STRAY] = slot0_0.Battle.BattleStrayBulletFactory.GetInstance(),
			[slot1_0.BulletType.EFFECT] = slot0_0.Battle.BattleEffectBulletFactory.GetInstance(),
			[slot1_0.BulletType.BEAM] = slot0_0.Battle.BattleBeamBulletFactory.GetInstance(),
			[slot1_0.BulletType.G_BULLET] = slot0_0.Battle.BattleGravitationBulletFactory.GetInstance(),
			[slot1_0.BulletType.ELECTRIC_ARC] = slot0_0.Battle.BattleElectricArcBulletFactory.GetInstance(),
			[slot1_0.BulletType.SPACE_LASER] = slot0_0.Battle.BattleSpaceLaserFactory.GetInstance(),
			[slot1_0.BulletType.MISSILE] = slot0_0.Battle.BattleMissileFactory.GetInstance(),
			[slot1_0.BulletType.SCALE] = slot0_0.Battle.BattleScaleBulletFactory.GetInstance(),
			[slot1_0.BulletType.TRIGGER_BOMB] = slot0_0.Battle.BattleTriggerBulletFactory.GetInstance(),
			[slot1_0.BulletType.AAMissile] = slot0_0.Battle.BattleAAMissileFactory.GetInstance()
		}
	end

	return slot2_0._factoryList
end

slot2_0.DestroyFactory = function()
	slot2_0._factoryList = nil
end

slot2_0.NeutralizeBullet = function()
	slot0_0.Battle.BattleAntiAirBulletFactory.GetInstance():NeutralizeBullet()
	slot0_0.Battle.BattleAntiSeaBulletFactory.GetInstance():NeutralizeBullet()
end

slot2_0.GetRandomBone = function(slot0)
	return slot0[math.floor(math.Random(0, #slot0)) + 1]
end
