local slot2, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = slot0_0.Battle.BattleFormulas
slot4_0 = class("BattleEnvironmentBehaviourSpawn", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourSpawn = slot4_0
slot4_0.__name = "BattleEnvironmentBehaviourSpawn"

slot4_0.Ctor = function(slot0)
	slot0._moveEndTime = nil
	slot0._targetIndex = 0

	slot4_0.super.Ctor(slot0)
end

slot4_0.SetTemplate = function(slot0, slot1)
	slot4_0.super.SetTemplate(slot0, slot1)

	slot0._content = slot1.content
	slot0._route = slot1.route or {}
	slot0._reloadTime = slot1.reload_time
	slot0._rounds = slot1.rounds
end

slot4_0.doBehaviour = function(slot0_1)
	local slot1, slot3, slot4, slot10, slot15, slot16
	slot0_1._targetIndex = slot0_1._targetIndex + 1

	if slot0_1._targetIndex <= slot0_1._rounds then
		local slot2_1, slot5_1, slot6_1, slot7_1, slot8_1
		slot1 = slot0_1._route[slot0_1._targetIndex]
		slot2_1 = slot0_0.Battle.BattleDataProxy.GetInstance()
		slot3 = slot0_1._unit._aoeData
		slot4 = slot3:GetPosition()
		slot5_1 = Clone(slot0_1._content)

		if slot1 then
			table.merge(slot5_1, slot1)
		end

		slot6_1 = slot5_1.count
		slot7_1 = slot5_1.child_prefab
		slot8_1 = nil

		if slot3:GetAreaType() == slot1_0.AreaType.CUBE then
			slot16, slot10 = unpack(slot7_1.cld_data)
			slot8_1 = slot0_1.GenerateRandomRectanglePosition(slot3:GetWidth(), slot3:GetHeight(), slot6_1, math.max(slot16, slot10 or 0))
		elseif slot3:GetAreaType() == slot1_0.AreaType.COLUMN then
			slot15, slot10 = unpack(slot7_1.cld_data)
			slot8_1 = slot0_1.GenerateRandomCirclePosition(slot3:GetRange(), slot6_1, math.max(slot15, slot10 or 0))
		end

		for slot12 = 1, slot6_1 do
			slot8_1[slot12] = slot8_1[slot12] + slot4
		end

		seriesAsync({
			function (slot0)
				if not slot5_1.alert then
					slot0()

					return
				end

				for slot4 = 1, slot6_1 do
					slot0_1.PlayAlert(slot5_1.alert, slot8_1[slot4])
				end

				slot0_1:RemoveAlertTimer()

				slot0_1._alertTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", 1, slot5_1.alert.delay or 1, slot0, true)
			end,
			function (slot0)
				local slot5, slot6
				for slot4 = 1, slot6_1 do
					slot5 = Clone(slot7_1)
					slot6 = slot8_1[slot4]
					slot5.coordinate = {
						slot6.x,
						slot6.y,
						slot6.z
					}

					slot2_1:SpawnEnvironment(slot5)
				end
			end
		})
		slot4_0.super.doBehaviour(slot0_1)

		return
	end

	slot0_1:doExpire()
end

slot4_0.RemoveAlertTimer = function(slot0)
	if slot0._alertTimer then
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._alertTimer)
	end

	slot0._alertTimer = nil
end

slot4_0.PlayAlert = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot0.range
	slot3 = slot0.alert_fx

	if not slot3 then
		return
	end

	slot4 = slot0_0.Battle.BattleFXPool.GetInstance():GetFX(slot3)
	slot5 = slot4.transform
	slot6 = 0
	slot7 = pg.effect_offset

	if slot7[slot3] and slot7[slot3].y_scale == true then
		slot6 = slot2
	end

	slot5.localScale = Vector3(slot2, slot6, slot2)

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot4, slot1)
end

slot5_0 = math

slot4_0.GenerateRandomRectanglePosition = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot11, slot12, slot13, slot14
	slot4 = slot5_0.ceil(slot5_0.sqrt(slot2))
	slot5 = {}

	for slot9 = 1, slot4 * slot4 do
		table.insert(slot5, {
			weight = 65536,
			rst = slot9
		})
	end

	slot6 = {}

	for slot10 = 1, slot2 do
		slot11 = slot3_0.WeightRandom(slot5)
		slot5[slot11].weight = 0
		slot12 = slot5_0.floor((slot11 - 1) / slot4)
		slot13 = slot12 * slot4

		for slot17 = 0, slot4 - 1 do
			slot5[slot13 + slot17 + 1].weight = slot5[slot13 + slot17 + 1].weight / 2
		end

		slot14 = slot11 - slot12 * slot4

		for slot18 = 0, slot4 - 1 do
			slot5[slot14 + slot18 * slot4].weight = slot5[slot14 + slot18 * slot4].weight / 2
		end

		slot3 = slot3 / 2

		table.insert(slot6, Vector3((slot14 - 1 - slot4 / 2) * slot0 / slot4 + slot5_0.random(1, 1000) / 1000 * (slot0 / slot4 - 2 * slot3) + slot3, 0, (slot12 - slot4 / 2) * slot1 / slot4 + slot5_0.random(1, 1000) / 1000 * (slot1 / slot4 - 2 * slot3) + slot3))
	end

	return slot6
end

slot6_0 = {
	Vector2(0, 0),
	Vector2(-0.66, 0),
	Vector2(-0.33, 0.58),
	Vector2(0.33, 0.58),
	Vector2(0.66, 0),
	Vector2(0.33, -0.58),
	Vector2(-0.33, -0.58)
}

slot4_0.GenerateRandomCirclePosition = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot12, slot13, slot14, slot15, slot16, slot17, slot18
	slot3 = 1
	slot4 = 1
	slot5 = slot0

	while slot4 < slot1 do
		slot4 = slot4 * 7
		slot3 = slot3 + 1
		slot5 = slot5 / 3
	end

	slot6 = {}

	for slot10 = 1, slot4 do
		table.insert(slot6, {
			weight = 256,
			rst = slot10
		})
	end

	slot7 = {}

	for slot11 = 1, slot1 do
		slot12 = slot3_0.WeightRandom(slot6)
		slot6[slot12].weight = 0
		slot13 = slot12 - 1
		slot14 = 1
		slot15 = Vector2(0, 0)
		slot16 = slot5

		for slot20 = slot3, 2, -1 do
			slot13 = slot5_0.floor(slot13 / 7)

			slot15:Add(slot16 * 3 * slot6_0[slot13 - slot13 * 7 + 1])

			slot14 = slot14 * 7

			if slot20 > 2 and slot20 == slot3 then
				for slot26 = slot13 * slot14 + 1, slot13 * slot14 + slot14 do
					slot6[slot26].weight = slot6[slot26].weight / 2
				end
			end
		end

		slot17 = slot5_0.random(1, 360)
		slot18 = slot5_0.random(1, 1000) / 1000 * slot5_0.max(slot5 - slot2, 0)

		slot15:Add(Vector2(slot18 * slot5_0.cos(slot17), slot18 * slot5_0.sin(slot17)))
		table.insert(slot7, Vector3(slot15.x, 0, slot15.y))
	end

	return slot7
end

slot4_0.Dispose = function(slot0)
	slot0:RemoveAlertTimer()
	table.clear(slot0)
	slot4_0.super.Dispose(slot0)
end
