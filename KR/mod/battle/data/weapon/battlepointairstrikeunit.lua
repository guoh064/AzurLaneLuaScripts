local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleUnitEvent
slot3 = slot0_0.Battle.BattleAttr
slot4_0 = class("BattlePointAirStrikeUnit", slot0_0.Battle.BattlePointHitWeaponUnit)
slot0_0.Battle.BattlePointAirStrikeUnit = slot4_0
slot4_0.__name = "BattlePointAirStrikeUnit"

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)

	slot4_0._strikePoint = nil
	slot4_0._strikeMode = false
end

slot4_0.RemoveAllLock = function(slot0)
	slot0._lockList = {}
end

slot4_0.Charge = function(slot0)
	slot0._currentState = slot0.STATE_PRECAST
	slot0._lockList = {}

	slot0:DispatchEvent(slot0_0.Event.New(slot2_0.POINT_HIT_CHARGE, {}))

	slot0._strikeMode = true
end

slot4_0.CancelCharge = function(slot0)
	if slot0._currentState ~= slot0.STATE_PRECAST then
		return
	end

	slot0:RemoveAllLock()

	slot0._currentState = slot0.STATE_READY

	slot0:DispatchEvent(slot0_0.Event.New(slot2_0.POINT_HIT_CANCEL, {}))

	slot0._strikeMode = nil
end

slot4_0.SetAirUnit = function(slot0, slot1)
	local slot7
	slot0._hiveList = {}

	for slot5, slot6 in ipairs(slot1) do
		slot7 = slot0_0.Battle.BattleDataFunction.CreateWeaponUnit(slot6, slot0._host, nil, -1)

		slot0._host:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CREATE_TEMPORARY_WEAPON, {
			weapon = slot7
		}))
		table.insert(slot0._hiveList, slot7)
	end
end

slot4_0.DoAttack = function(slot0, slot1)
	slot0_0.Battle.PlayBattleSFX(slot0._tmpData.fire_sfx)
	slot0:DispatchEvent(slot0_0.Event.New(slot2_0.CHARGE_WEAPON_FIRE, {
		weapon = slot0
	}))
	slot0._host:TriggerBuff(slot1_0.BuffEffectType.ON_POINT_STRIKE_STEADY, {})

	for slot6, slot7 in ipairs(slot0._hiveList) do
		slot7:SetStrikePoint(slot0._strikePoint or slot0._lockList[1]:GetPosition())
		slot7:updateMovementInfo()
		slot7:SingleFire()
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot2_0.MANUAL_WEAPON_FIRE, {}))
	slot0:TriggerBuffOnFire()

	slot0._strikePoint = nil

	slot0:RemoveAllLock()
end

slot4_0.SetReloadTime = function(slot0, slot1)
	slot0._reloadMax = slot1
end

slot4_0.AddCDTimer = function(slot0, slot1)
	slot0._currentState = slot0.STATE_OVER_HEAT
	slot0._CDstartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0._reloadRequire = slot1
end

slot4_0.TriggerBuffOnReady = function(slot0)
	slot0._host:TriggerBuff(slot1_0.BuffEffectType.ON_POINT_STRIKE_READY, {})
end

slot4_0.TriggerBuffOnFire = function(slot0)
	slot0._host:TriggerBuff(slot1_0.BuffEffectType.ON_POINT_STRIKE, {})
end

slot4_0.GetReloadFinishTimeStamp = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0._reloadBoostList) do
		slot1 = slot1 + slot6
	end

	return slot0._reloadRequire + slot0._CDstartTime + slot0._jammingTime + slot1
end

slot4_0.GetLockList = function(slot0)
	return slot0._lockList
end

slot4_0.GetFilteredList = function(slot0)
	return slot0:filterEnemyUnitType(slot4_0.super.GetFilteredList(slot0))
end

slot4_0.filterEnemyUnitType = function(slot0, slot1)
	local slot2, slot3, slot4, slot10
	slot2 = {}
	slot3 = {}
	slot4 = -9999

	for slot8, slot9 in ipairs(slot1) do
		slot10 = slot9:GetTargetedPriority()

		if slot10 == nil then
			slot3[#slot3 + 1] = slot9
		elseif slot4 < slot10 then
			slot4 = slot10
			slot2 = {}
			slot2[#slot2 + 1] = slot9
		elseif slot4 == slot10 then
			slot2[#slot2 + 1] = slot9
		end
	end

	for slot8, slot9 in ipairs(slot3) do
		slot2[#slot2 + 1] = slot9
	end

	return slot2
end

slot4_0.handleCoolDown = function(slot0)
	slot0._currentState = slot0.STATE_READY

	slot0._playerChargeWeaponVo:Plus(slot0)
	slot0:DispatchEvent(slot0_0.Event.New(slot2_0.MANUAL_WEAPON_READY, {}))
	slot0:TriggerBuffOnReady()

	slot0._CDstartTime = nil
	slot0._reloadBoostList = {}
end

slot4_0.FlushReloadMax = function(slot0, slot1)
	if slot4_0.super.FlushReloadMax(slot0, slot1) then
		return true
	end

	slot0._playerChargeWeaponVo:RefreshReloadingBar()
end

slot4_0.FlushReloadRequire = function(slot0)
	if slot4_0.super.FlushReloadRequire(slot0) then
		return true
	end

	slot0._playerChargeWeaponVo:RefreshReloadingBar()
end

slot4_0.QuickCoolDown = function(slot0)
	if slot0._currentState == slot0.STATE_OVER_HEAT then
		slot0._currentState = slot0.STATE_READY

		slot0._playerChargeWeaponVo:InstantCoolDown(slot0)
		slot0:DispatchEvent(slot0_0.Event.New(slot2_0.MANUAL_WEAPON_INSTANT_READY, {}))

		slot0._CDstartTime = nil
		slot0._reloadBoostList = {}
	end
end

slot4_0.IsStrikeMode = function(slot0)
	return slot0._strikeMode
end
