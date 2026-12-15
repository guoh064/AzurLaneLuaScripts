local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleAntiSeaBulletFactory = singletonClass("BattleAntiSeaBulletFactory", slot0.Battle.BattleBulletFactory)
slot0.Battle.BattleAntiSeaBulletFactory.__name = "BattleAntiSeaBulletFactory"
slot1_0 = slot0.Battle.BattleAntiSeaBulletFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0._tmpTimerList = {}
end

slot1_0.NeutralizeBullet = function(slot0)
	for slot4, slot5 in pairs(slot0._tmpTimerList) do
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot5)

		slot0._tmpTimerList[slot5] = nil
	end
end

slot1_0.CreateBullet = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	local slot7, slot14, slot15, slot16, slot8_1, slot9_1, slot11_1, slot12_1, slot13_1
	slot7 = slot2_1:GetTemplate().hit_type
	slot8_1 = slot0_1:GetDataProxy()
	slot9_1 = slot2_1:GetDirectHitUnit()

	if not slot9_1 then
		slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())

		return
	end

	slot11_1 = slot0_1:GetSceneMediator():GetCharacter(slot9_1:GetUniqueID())

	if not slot11_1 then
		slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())

		return
	end

	slot12_1 = slot7.range
	slot13_1, slot14, slot15 = nil

	slot16 = function()
		local slot0, slot1, slot2, slot3
		if slot13_1 then
			slot0 = nil
			slot1 = slot11_1:GetPosition():Clone()
			slot2, slot3 = slot0_1:GetFXPool():GetFX(slot2_1:GetTemplate().hit_fx)

			pg.EffectMgr.GetInstance():PlayBattleEffect(slot2, slot3:Add((not slot9_1:IsAlive() or not slot11_1 or slot1:Add(Vector3(math.random(slot12_1) - slot12_1 * 0.5, 0, math.random(slot12_1) - slot12_1 * 0.5))) and slot1), true)
		end
	end

	slot13_1 = pg.TimeMgr.GetInstance():AddBattleTimer("antiAirTimer", 0, 0.5, function ()
		if slot9_1:IsAlive() then
			slot8_1:HandleDamage(slot2_1, slot9_1)
			slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())
		end

		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot13_1)

		slot0_1._tmpTimerList[slot13_1] = nil
		slot13_1 = nil
	end, true)
	slot0_1._tmpTimerList[slot13_1] = slot13_1

	if slot4 ~= nil then
		slot0_1:PlayFireFX(slot1, slot2_1, slot3, slot4, slot5, nil)

		slot14 = pg.TimeMgr.GetInstance():AddBattleTimer("showHitFXTimer", -1, 0.1, slot16, true)
		slot0_1._tmpTimerList[slot14] = slot14

		slot16()
	else
		slot8_1:HandleDamage(slot2_1, slot9_1)
		slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())
	end
end
