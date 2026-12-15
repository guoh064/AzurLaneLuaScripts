local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleAntiAirBulletFactory = singletonClass("BattleAntiAirBulletFactory", slot0.Battle.BattleBulletFactory)
slot0.Battle.BattleAntiAirBulletFactory.__name = "BattleAntiAirBulletFactory"
slot1_0 = slot0.Battle.BattleAntiAirBulletFactory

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

slot1_0.CreateBullet = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot7_1, slot8_1, slot9_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1, slot19_1
	slot7_1 = slot2_1:GetTemplate().hit_type
	slot8_1 = slot0_1:GetDataProxy()
	slot9_1 = slot2_1:GetDirectHitUnit()

	if not slot9_1 then
		slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())

		return
	end

	slot11_1 = slot0_1:GetSceneMediator():GetAircraft(slot9_1:GetUniqueID())

	if slot11_1 == nil then
		slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())

		return
	end

	slot12_1 = slot11_1:GetPosition():Clone()
	slot13_1 = slot7_1.range

	slot14_1 = function(slot0)
		local slot1, slot7, slot8
		slot1 = {}

		for slot5, slot6 in ipairs(slot0) do
			if slot6.Active then
				slot7 = slot0_1:GetSceneMediator():GetAircraft(slot6.UID)

				if slot7 then
					slot8 = slot7:GetUnitData()

					if slot8:IsVisitable() then
						slot1[#slot1 + 1] = slot8
					end
				end
			end
		end

		slot8_1:HandleMeteoDamage(slot2_1, slot1)
	end

	slot15_1 = function()
		slot8_1:SpawnColumnArea(slot2_1:GetEffectField(), slot2_1:GetIFF(), slot12_1, slot13_1, slot7_1.time, slot14_1)
		slot8_1:RemoveBulletUnit(slot2_1:GetUniqueID())
	end

	slot16_1 = function()
		local slot0, slot1, slot2
		slot0 = nil

		if slot9_1:IsAlive() and slot11_1 then
			slot0 = slot11_1:GetPosition():Clone():Add(Vector3(math.random(slot13_1) - slot13_1 * 0.5, 0, math.random(slot13_1) - slot13_1 * 0.5))
			slot12_1 = slot0
		else
			slot0 = slot12_1
		end

		slot1, slot2 = slot0_1:GetFXPool():GetFX(slot2_1:GetTemplate().hit_fx)

		pg.EffectMgr.GetInstance():PlayBattleEffect(slot1, slot2:Add(slot0), true)
	end

	slot17_1, slot18_1 = nil

	slot19_1 = function()
		if slot4_1 == nil then
			slot15_1()
		else
			slot0_1:PlayFireFX(slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot18_1)
		end
	end

	slot18_1 = function()
		if slot0_1._tmpTimerList[slot17_1] ~= nil then
			slot19_1()
			slot16_1()
		else
			slot15_1()
		end
	end

	slot17_1 = pg.TimeMgr.GetInstance():AddBattleTimer("antiAirTimer", -1, 0.5, function ()
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot17_1)

		slot0_1._tmpTimerList[slot17_1] = nil
		slot17_1 = nil
	end, true)
	slot0_1._tmpTimerList[slot17_1] = slot17_1

	slot19_1()
end
