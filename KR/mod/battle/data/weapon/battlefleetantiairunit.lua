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
slot8_0 = class("BattleFleetAntiAirUnit")
slot0_0.Battle.BattleFleetAntiAirUnit = slot8_0
slot8_0.__name = "BattleFleetAntiAirUnit"
slot8_0.STATE_DISABLE = "DISABLE"
slot8_0.STATE_READY = "READY"
slot8_0.STATE_PRECAST = "PRECAST"
slot8_0.STATE_PRECAST_FINISH = "STATE_PRECAST_FINISH"
slot8_0.STATE_ATTACK = "ATTACK"
slot8_0.STATE_OVER_HEAT = "OVER_HEAT"

slot8_0.Ctor = function(slot0)
	slot0:init()
end

slot8_0.init = function(slot0)
	slot0._crewUnitList = {}
	slot0._hitFXResIDList = {}
	slot0._currentState = slot8_0.STATE_DISABLE
	slot0._dataProxy = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot0._range = 0
end

slot8_0.AppendCrewUnit = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetFleetAntiAirList()

	if #slot2 > 0 then
		slot0._currentState = slot8_0.STATE_READY
		slot0._crewUnitList[slot1] = slot2

		slot0:flush()
	end
end

slot8_0.RemoveCrewUnit = function(slot0, slot1)
	if slot0._crewUnitList[slot1] then
		slot0._crewUnitList[slot1] = nil

		slot0:flush()
	end
end

slot8_0.FlushCrewUnit = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetFleetAntiAirList()

	if #slot2 <= 0 then
		slot0:RemoveCrewUnit(slot1)
	elseif slot0._crewUnitList[slot1] == nil then
		slot0:AppendCrewUnit(slot1)
	else
		slot0._crewUnitList[slot1] = slot2

		slot0:flush()
	end
end

slot8_0.SwitchHost = function(slot0, slot1)
	slot0._host = slot1
end

slot8_0.GetCrewUnitList = function(slot0)
	return slot0._crewUnitList
end

slot8_0.GetRange = function(slot0)
	return slot0._range
end

slot8_0.flush = function(slot0)
	local slot1, slot2, slot3, slot14
	slot0._range = 0
	slot0._interval = 0
	slot0._hitFXResIDList = {}
	slot0._SFXID = nil
	slot1 = {}
	slot2 = 0
	slot3 = 0

	for slot7, slot8 in pairs(slot0._crewUnitList) do
		slot3 = slot3 + slot7:GetAttrByName("extraAntiAirRange")

		for slot12, slot13 in ipairs(slot8) do
			slot2 = slot2 + 1
			slot0._interval = slot0._interval + slot13:GetReloadTime()
			slot14 = slot13:GetTemplateData()
			slot0._range = slot0._range + slot14.range
			slot0._hitFXResIDList[slot13] = slot0_0.Battle.BattleDataFunction.GetBulletTmpDataFromID(slot14.bullet_ID[1]).hit_fx
			slot0._SFXID = slot14.fire_sfx
		end

		slot1[#slot1 + 1] = {
			weight = slot2_0.AntiAirPowerWeight(slot7:GetAttrByName("antiAirPower")),
			rst = slot7
		}
	end

	if slot2 == 0 then
		slot0._currentState = slot8_0.STATE_DISABLE

		if slot0._precastTimer then
			slot0:RemovePrecastTimer()
		end
	else
		slot0._range = slot0._range / slot2 + slot3
		slot0._interval = slot0._interval / slot2 + 0.5
		slot0._weightList, slot0._totalWeight = slot2_0.GenerateWeightList(slot1)
	end
end

slot8_0.Update = function(slot0)
	if slot0._currentState == slot8_0.STATE_READY and #slot0:FilterRange(slot0:FilterTarget()) > 0 then
		slot0:AddPreCastTimer()
	end
end

slot8_0.AddPreCastTimer = function(slot0_1)
	slot0_1._currentState = slot8_0.STATE_PRECAST
	slot0_1._precastTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", 0, slot4_0.AntiAirConfig.Precast_duration, function ()
		slot0_1:RemovePrecastTimer()
		slot0_1:Fire()
	end, true)
end

slot8_0.RemovePrecastTimer = function(slot0)
	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._precastTimer)

	slot0._precastTimer = nil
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

slot8_0.FilterRange = function(slot0, slot1)
	for slot5 = #slot1, 1, -1 do
		if slot0:IsOutOfRange(slot1[slot5]) then
			table.remove(slot1, slot5)
		end
	end

	return slot1
end

slot8_0.IsOutOfRange = function(slot0, slot1)
	return slot0._range < slot0:getTrackingHost():GetDistance(slot1)
end

slot8_0.getTrackingHost = function(slot0)
	return slot0._host
end

slot8_0.Fire = function(slot0_1)
	if slot0_1._currentState == slot0_1.DISABLE then
		return
	end

	slot0_1._dataProxy:SpawnColumnArea(slot3_0.AOEField.AIR, slot0_1._host:GetIFF(), slot0_1._host:GetPosition(), slot0_1._range * 2, -1, function (slot0)
		local slot1, slot2, slot3, slot4, slot8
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

		slot3 = slot2_0.CalculateFleetAntiAirTotalDamage(slot0_1)
		slot4 = slot2_0.GetMeteoDamageRatio(#slot1)

		for slot8, slot9 in ipairs(slot1) do
			slot0_1._dataProxy:HandleDirectDamage(slot9, math.max(1, math.floor(slot3 * slot4[slot8])), slot2_0.WeightListRandom(slot0_1._weightList, slot0_1._totalWeight))
		end
	end)
	slot0_1:EnterCoolDown()

	for slot5, slot6 in pairs(slot0_1._crewUnitList) do
		slot5:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ANTIAIR_FIRE_NEAR, {})
		slot5:PlayFX(slot6[1]:GetTemplateData().fire_fx, true)
	end

	for slot5, slot6 in pairs(slot0_1._hitFXResIDList) do
		pg.EffectMgr.GetInstance():PlayBattleEffect(slot0_0.Battle.BattleFXPool.GetInstance():GetFX(slot6), slot0_1._host:GetPosition() + Vector3((math.random() * 2 - 1) * slot0_1._range, 10, (math.random() * 2 - 1) * slot0_1._range), true)
	end

	slot0_0.Battle.PlayBattleSFX(slot0_1._SFXID)
end

slot8_0.EnterCoolDown = function(slot0)
	slot0._currentState = slot0.STATE_OVER_HEAT

	slot0:AddCDTimer(slot0._interval)
end

slot8_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot8_0.AddCDTimer = function(slot0_1, slot1)
	slot0_1:RemoveCDTimer()

	slot0_1._cdTimer = pg.TimeMgr.GetInstance():AddBattleTimer("weaponTimer", -1, slot1, function ()
		slot0_1._currentState = slot0_1.STATE_READY

		slot0_1:RemoveCDTimer()
	end, true)
end

slot8_0.RemoveCDTimer = function(slot0)
	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._cdTimer)

	slot0._cdTimer = nil
end

slot8_0.Dispose = function(slot0)
	slot0:RemoveCDTimer()
	slot0:RemovePrecastTimer()

	slot0._crewUnitList = nil
	slot0._weightList = nil
	slot0._hitFXResIDList = nil
	slot0._dataProxy = nil
	slot0._SFXID = nil
end
