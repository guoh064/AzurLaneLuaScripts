local slot1, slot5, slot6, slot7, slot0_0, slot2_0, slot3_0, slot4_0, slot8_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleEvent
slot2_0 = slot0_0.Battle.BattleFormulas
slot3_0 = slot0_0.Battle.BattleConst
slot4_0 = slot0_0.Battle.BattleConfig
slot5 = slot0_0.Battle.BattleDataFunction
slot6 = slot0_0.Battle.BattleAttr
slot7 = slot0_0.Battle.BattleVariable
slot8_0 = class("BattleRepeaterAntiAirUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleRepeaterAntiAirUnit = slot8_0
slot8_0.__name = "BattleRepeaterAntiAirUnit"

slot8_0.Ctor = function(slot0)
	slot8_0.super.Ctor(slot0)

	slot0._dataProxy = slot0_0.Battle.BattleDataProxy.GetInstance()
end

slot8_0.FilterTarget = function(slot0)
	local slot2
	slot2 = {}
	slot3 = slot0._host:GetIFF()
	slot4 = 1

	for slot8, slot9 in pairs(slot0._dataProxy:GetAircraftList()) do
		if slot9:GetIFF() ~= slot3 and slot9:IsVisitable() then
			slot2[slot4] = slot9
			slot4 = slot4 + 1
		end
	end

	return slot2
end

slot8_0.Fire = function(slot0_1)
	slot0_1._dataProxy:SpawnColumnArea(slot3_0.AOEField.AIR, slot0_1._host:GetIFF(), slot0_1._host:GetPosition(), slot0_1._tmpData.range * 2, -1, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot8
		if not slot0_1._dataProxy then
			return
		end

		slot1 = {}
		slot2 = slot0_1._dataProxy:GetAircraftList()

		for slot6, slot7 in ipairs(slot0) do
			if slot7.Active then
				slot8 = slot2[slot7.UID]

				if slot8 and slot8:IsVisitable() then
					slot1[#slot1 + 1] = slot8
				end
			end
		end

		slot3 = slot2_0.CalculateRepaterAnitiAirTotalDamage(slot0_1)

		while slot3 > 0 and #slot1 > 0 do
			slot4 = math.random(#slot1)
			slot5 = slot1[slot4]
			slot6 = slot5:GetMaxHP()
			slot3 = slot3 - (slot6 + math.random(slot4_0.AnitAirRepeaterConfig.lower_range, slot4_0.AnitAirRepeaterConfig.upper_range))

			if slot3 < 0 then
				slot6 = slot6 + slot3
			end

			if not slot2_0.RollRepeaterHitDice(slot0_1, slot5) then
				table.remove(slot1, slot4)
				slot0_1._dataProxy:HandleDirectDamage(slot5, slot6, slot0_1:GetHost())
			end
		end
	end)
	slot0_1:EnterCoolDown()
	slot0_1._host:PlayFX(slot0_1._tmpData.fire_fx, true)
	slot0_0.Battle.PlayBattleSFX(slot0_1._tmpData.fire_sfx)
end
