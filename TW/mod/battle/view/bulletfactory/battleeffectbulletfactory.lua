local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleEffectBulletFactory = singletonClass("BattleEffectBulletFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleEffectBulletFactory.__name = "BattleEffectBulletFactory"
slot1_0 = slot0_0.Battle.BattleEffectBulletFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleTorpedoBullet.New()
end

slot1_0.onBulletHitFunc = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot1_0.GetDataProxy()
	slot4 = slot0:GetBulletData()
	slot5 = slot4:GetTemplate()

	slot0_0.Battle.PlayBattleSFX(slot4:GetHitSFX())

	if not slot4:IsFlare() then
		slot4:spawnArea()
	end

	slot6, slot7 = slot1_0.GetFXPool():GetFX(slot0:GetFXID())

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot6, slot7:Add(slot0:GetTf().localPosition), true)

	if slot4:GetPierceCount() <= 0 then
		slot3:RemoveBulletUnit(slot4:GetUniqueID())
	end
end

slot1_0.onBulletMissFunc = function(slot0)
	slot1_0.onBulletHitFunc(slot0)
end

slot1_0.MakeModel = function(slot0, slot1_1, slot2)
	local slot4, slot5
	slot4 = slot1_1:GetBulletData():GetTemplate()
	slot5 = slot0:GetDataProxy()

	if not slot0:GetBulletPool():InstBullet(slot1_1:GetModleID(), function (slot0)
		slot1_1:AddModel(slot0)
	end) then
		slot1_1:AddTempModel(slot0:GetTempGOPool():GetObject())
	end

	slot1_1:SetSpawn(slot2)
	slot1_1:SetFXFunc(slot0.onBulletHitFunc, slot0.onBulletMissFunc)
	slot0:GetSceneMediator():AddBullet(slot1_1)
end
