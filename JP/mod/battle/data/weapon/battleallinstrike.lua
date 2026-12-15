local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleFormulas
slot3_0 = slot0_0.Battle.BattleUnitEvent
slot4_0 = slot0_0.Battle.BattleDataFunction
slot5_0 = slot0_0.Battle.BattleAttr
slot0_0.Battle.BattleAllInStrike = class("BattleAllInStrike")
slot6_0 = slot0_0.Battle.BattleAllInStrike
slot6_0.__name = "BattleAllInStrike"
slot6_0.EMITTER_NORMAL = "BattleBulletEmitter"
slot6_0.EMITTER_SHOTGUN = "BattleShotgunEmitter"
slot6_0.STATE_DISABLE = "DISABLE"
slot6_0.STATE_READY = "READY"
slot6_0.STATE_PRECAST = "PRECAST"
slot6_0.STATE_PRECAST_FINISH = "STATE_PRECAST_FINISH"
slot6_0.STATE_ATTACK = "ATTACK"
slot6_0.STATE_OVER_HEAT = "OVER_HEAT"

slot6_0.Ctor = function(slot0, slot1)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)

	slot0._skill = slot0_0.Battle.BattleSkillUnit.New(slot1)
	slot0._skillID = slot1
	slot0._reloadFacotrList = {}
	slot0._reloadBoostList = {}
	slot0._jammingTime = 0
end

slot6_0.Update = function(slot0)
	slot0:UpdateReload()
end

slot6_0.UpdateReload = function(slot0)
	if slot0._CDstartTime and not slot0._jammingStartTime then
		if slot0:GetReloadFinishTimeStamp() <= pg.TimeMgr.GetInstance():GetCombatTime() then
			slot0:handleCoolDown()
		else
			return
		end
	end
end

slot6_0.Clear = function(slot0)
	slot0._skill:Clear()
end

slot6_0.Dispose = function(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end

slot6_0.SetHost = function(slot0, slot1)
	local slot2, slot8, slot9, slot10, slot11, slot12
	slot0._host = slot1
	slot2 = nil
	slot0._hiveList = slot1:GetHiveList()

	for slot6, slot7 in ipairs(slot0._hiveList) do
		slot8 = slot7:GetSkinID()

		if slot8 then
			slot9, slot10, slot11, slot12 = slot4_0.GetEquipSkin(slot8)

			if slot12 then
				slot2 = slot12

				break
			end
		end
	end

	if slot2 and slot2 ~= "" then
		for slot7, slot8 in ipairs(slot0._skill:GetSkillEffectList()) do
			if slot8.__name == slot0_0.Battle.BattleSkillFire.__name then
				slot8:SetWeaponSkin(slot2)
			end
		end
	end

	slot0:FlushTotalReload()
	slot0:FlushReloadMax(1)
end

slot6_0.FlushTotalReload = function(slot0)
	slot0._totalReload = slot2_0.CaclulateAirAssistReloadMax(slot0._hiveList)
end

slot6_0.FlushReloadMax = function(slot0, slot1)
	slot0._reloadMax = slot0._totalReload * (slot1 or 1)

	if not slot0._CDstartTime or slot0._reloadRequire == 0 then
		return true
	end

	slot0._reloadRequire = slot0_0.Battle.BattleWeaponUnit.FlushRequireByInverse(slot0, slot5_0.GetCurrent(slot0._host, "loadSpeed"))

	slot0._allInWeaponVo:RefreshReloadingBar()
end

slot6_0.AppendReloadFactor = function(slot0, slot1, slot2)
	slot0._reloadFacotrList[slot1] = slot2
end

slot6_0.RemoveReloadFactor = function(slot0, slot1)
	if slot0._reloadFacotrList[slot1] then
		slot0._reloadFacotrList[slot1] = nil
	end
end

slot6_0.GetReloadFactorList = function(slot0)
	return slot0._reloadFacotrList
end

slot6_0.SetAllInWeaponVO = function(slot0, slot1)
	slot0._allInWeaponVo = slot1
	slot0._currentState = slot6_0.STATE_READY
end

slot6_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot6_0.GetHost = function(slot0)
	return slot0._host
end

slot6_0.GetType = function(slot0)
	return slot1_0.EquipmentType.AIR_ASSIST
end

slot6_0.Fire = function(slot0)
	if slot0._host:IsCease() then
		return false
	else
		slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ALL_IN_STRIKE_STEADY, {})

		for slot4, slot5 in ipairs(slot0._hiveList) do
			slot5:SingleFire()
		end

		slot0._skill:Cast(slot0._host)
		slot0._host:StrikeExpose()
		slot0._host:StateChange(slot0_0.Battle.UnitState.STATE_ATTACK, "attack")
		slot0:DispatchEvent(slot0_0.Event.New(slot3_0.MANUAL_WEAPON_FIRE, {}))
		slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ALL_IN_STRIKE, {})
	end

	return true
end

slot6_0.TriggerBuffOnReady = function(slot0)
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_AIR_ASSIST_READY, {})
end

slot6_0.SingleFire = function(slot0)
	for slot4, slot5 in ipairs(slot0._hiveList) do
		slot5:SingleFire()
	end

	slot0._skill:Cast(slot0._host)
	slot0._host:StrikeExpose()
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ALL_IN_STRIKE, {})
end

slot6_0.GetReloadTime = function(slot0)
	local slot1
	slot1 = slot5_0.GetCurrent(slot0._host, "loadSpeed")

	if slot0._reloadMax ~= slot0._cacheReloadMax or slot1 ~= slot0._cacheHostReload then
		slot0._cacheReloadMax = slot0._reloadMax
		slot0._cacheHostReload = slot1
		slot0._cacheReloadTime = slot2_0.CalculateReloadTime(slot0._reloadMax, slot5_0.GetCurrent(slot0._host, "loadSpeed"))
	end

	return slot0._cacheReloadTime
end

slot6_0.GetReloadTimeByRate = function(slot0, slot1)
	return slot2_0.CalculateReloadTime(slot0._cacheReloadMax * slot1, slot5_0.GetCurrent(slot0._host, "loadSpeed"))
end

slot6_0.SetModifyInitialCD = function(slot0)
	slot0._modInitCD = true
end

slot6_0.GetModifyInitialCD = function(slot0)
	return slot0._modInitCD
end

slot6_0.InitialCD = function(slot0)
	slot0:AddCDTimer(slot0:GetReloadTime())
	slot0._allInWeaponVo:InitialDeduct(slot0)
	slot0._allInWeaponVo:Charge(slot0)
end

slot6_0.EnterCoolDown = function(slot0)
	slot0:AddCDTimer(slot0:GetReloadTime())
	slot0._allInWeaponVo:Charge(slot0)
end

slot6_0.OverHeat = function(slot0)
	slot0._currentState = slot0.STATE_OVER_HEAT

	slot0._allInWeaponVo:Deduct(slot0)
end

slot6_0.AddCDTimer = function(slot0, slot1)
	slot0._currentState = slot6_0.STATE_OVER_HEAT
	slot0._CDstartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0._reloadRequire = slot1
end

slot6_0.GetCDStartTimeStamp = function(slot0)
	return slot0._CDstartTime
end

slot6_0.handleCoolDown = function(slot0)
	slot0._currentState = slot6_0.STATE_READY

	slot0._allInWeaponVo:Plus(slot0)
	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.MANUAL_WEAPON_READY, {}))
	slot0:TriggerBuffOnReady()

	slot0._CDstartTime = nil
	slot0._jammingTime = 0
	slot0._reloadBoostList = {}
end

slot6_0.FlushReloadRequire = function(slot0)
	if not slot0._CDstartTime or slot0._reloadRequire == 0 then
		return true
	end

	slot0._reloadRequire = slot0_0.Battle.BattleWeaponUnit.FlushRequireByInverse(slot0, slot2_0.CaclulateReloadAttr(slot0._reloadMax, slot0._reloadRequire))

	slot0._allInWeaponVo:RefreshReloadingBar()
end

slot6_0.QuickCoolDown = function(slot0)
	if slot0._currentState == slot0.STATE_OVER_HEAT then
		slot0._currentState = slot6_0.STATE_READY

		slot0._allInWeaponVo:InstantCoolDown(slot0)
		slot0:DispatchEvent(slot0_0.Event.New(slot3_0.MANUAL_WEAPON_INSTANT_READY, {}))

		slot0._CDstartTime = nil
		slot0._reloadBoostList = {}
	end
end

slot6_0.ReloadBoost = function(slot0, slot1)
	local slot2, slot4
	slot2 = 0

	for slot6, slot7 in ipairs(slot0._reloadBoostList) do
		slot2 = slot2 + slot7
	end

	slot2 = slot2 + slot1
	slot4 = pg.TimeMgr.GetInstance():GetCombatTime() - slot0._jammingTime - slot0._CDstartTime
	slot5 = nil
	fixValue = ((slot2 >= 0 or math.max(slot2, (slot0._reloadRequire - slot4) * -1)) and math.min(slot2, slot4)) - slot2 + slot1

	table.insert(slot0._reloadBoostList, fixValue)
end

slot6_0.AppendReloadBoost = function(slot0, slot1)
	if slot0._currentState == slot0.STATE_OVER_HEAT then
		slot0._allInWeaponVo:ReloadBoost(slot0, slot1)
	end
end

slot6_0.GetReloadFinishTimeStamp = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0._reloadBoostList) do
		slot1 = slot1 + slot6
	end

	return slot0._reloadRequire + slot0._CDstartTime + slot0._jammingTime + slot1
end

slot6_0.StartJamming = function(slot0)
	slot0._jammingStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
end

slot6_0.JammingEliminate = function(slot0)
	if not slot0._jammingStartTime then
		return
	end

	slot0._jammingTime = pg.TimeMgr.GetInstance():GetCombatTime() - slot0._jammingStartTime
	slot0._jammingStartTime = nil
end

slot6_0.CLSBullet = function(slot0)
	slot0_0.Battle.BattleDataProxy.GetInstance():CLSBullet(slot0._host:GetIFF() * -1, true)
end

slot6_0.DispatchBlink = function(slot0, slot1)
	slot0:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CHARGE_WEAPON_FINISH, {
		callbackFunc = slot1,
		timeScale = slot0_0.Battle.BattleConfig.FOCUS_MAP_RATE
	}))
end

slot6_0.GetReloadRate = function(slot0)
	if slot0._currentState == slot0.STATE_READY then
		return 0
	elseif slot0._CDstartTime then
		return (slot0:GetReloadFinishTimeStamp() - pg.TimeMgr.GetInstance():GetCombatTime()) / slot0._reloadRequire
	else
		return 1
	end
end

slot6_0.GetDamageSUM = function(slot0)
	local slot1, slot2, slot9
	slot1 = 0
	slot2 = 0

	for slot6, slot7 in ipairs(slot0._hiveList) do
		for slot11, slot12 in ipairs(slot7:GetATKAircraftList()) do
			for slot17, slot18 in ipairs(slot12:GetWeapon()) do
				slot1 = slot1 + slot18:GetDamageSUM()
			end
		end
	end

	for slot7, slot8 in ipairs(slot0._skill:GetSkillEffectList()) do
		slot9 = slot8:GetDamageSum()

		if slot9 then
			slot2 = slot2 + slot9
		end
	end

	return slot1, slot2
end

slot6_0.GetStrikeSkillID = function(slot0)
	return slot0._skillID
end
