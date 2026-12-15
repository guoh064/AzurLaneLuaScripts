local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = class("BattleManualTorpedoUnit", slot0_0.Battle.BattleTorpedoUnit)
slot0_0.Battle.BattleManualTorpedoUnit = slot2_0
slot2_0.__name = "BattleManualTorpedoUnit"

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.createMajorEmitter = function(slot0_1, slot1, slot2_1)
	slot2_0.super.createMajorEmitter(slot0_1, slot1, slot2_1, nil, function (slot0, slot1, slot2, slot3)
		local slot5
		slot5 = slot0_1:Spawn(slot0_1._emitBulletIDList[slot2_1], nil, slot2_0.INTERNAL)

		slot5:SetOffsetPriority(slot3)
		slot5:SetShiftInfo(slot0, slot1)
		slot5:SetRotateInfo(nil, slot0_1._botAutoAimAngle, slot2)
		slot0_1:DispatchBulletEvent(slot5)

		return slot5
	end, function ()
	end)
end

slot2_0.Update = function(slot0)
	slot0:UpdateReload()
end

slot2_0.SetPlayerTorpedoWeaponVO = function(slot0, slot1)
	slot0._playerTorpedoVO = slot1
end

slot2_0.TriggerBuffOnReady = function(slot0)
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_MANUAL_TORPEDO_READY, {})
end

slot2_0.Fire = function(slot0, slot1)
	local slot2, slot3, slot4
	if slot1 then
		slot0:updateMovementInfo()

		slot2 = slot0_0.Battle.BattleTargetChoise.TargetHarmRandomByWeight(slot0._host, nil, slot0:GetFilteredList())[1]

		if slot2 then
			slot3 = slot2:GetPosition()
			slot4 = slot0._host:GetPosition()
			slot0._botAutoAimAngle = math.rad2Deg * math.atan2(slot3.z - slot4.z, slot3.x - slot4.x)
		else
			slot0._botAutoAimAngle = slot0:GetBaseAngle()
		end
	else
		slot0._botAutoAimAngle = slot0:GetBaseAngle()
	end

	return slot2_0.super.Fire(slot0)
end

slot2_0.DoAttack = function(slot0)
	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.TORPEDO_WEAPON_FIRE, {}))
	slot2_0.super.DoAttack(slot0)
	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.MANUAL_WEAPON_FIRE, {}))
end

slot2_0.InitialCD = function(slot0)
	slot2_0.super.InitialCD(slot0)
	slot0._playerTorpedoVO:InitialDeduct(slot0)
	slot0._playerTorpedoVO:Charge(slot0)
end

slot2_0.EnterCoolDown = function(slot0)
	slot2_0.super.EnterCoolDown(slot0)
	slot0._playerTorpedoVO:Charge(slot0)
end

slot2_0.OverHeat = function(slot0)
	slot2_0.super.OverHeat(slot0)
	slot0._playerTorpedoVO:Deduct(slot0)
end

slot2_0.Cease = function(slot0)
	if slot0._currentState == slot2_0.STATE_OVER_HEAT then
		slot0:interruptAllEmitter()
	end
end

slot2_0.handleCoolDown = function(slot0)
	slot0._currentState = slot0.STATE_READY

	slot0._playerTorpedoVO:Plus(slot0)
	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.TORPEDO_WEAPON_READY, {}))
	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.MANUAL_WEAPON_READY, {}))
	slot0:TriggerBuffOnReady()

	slot0._CDstartTime = nil
	slot0._reloadBoostList = {}
end

slot2_0.FlushReloadMax = function(slot0, slot1)
	if slot2_0.super.FlushReloadMax(slot0, slot1) then
		return true
	end

	slot0._playerTorpedoVO:RefreshReloadingBar()
end

slot2_0.FlushReloadRequire = function(slot0)
	if slot2_0.super.FlushReloadRequire(slot0) then
		return true
	end

	slot0._playerTorpedoVO:RefreshReloadingBar()
end

slot2_0.QuickCoolDown = function(slot0)
	if slot0._currentState == slot0.STATE_OVER_HEAT then
		slot0._currentState = slot0.STATE_READY

		slot0._playerTorpedoVO:InstantCoolDown(slot0)
		slot0:DispatchEvent(slot0_0.Event.New(slot1_0.MANUAL_WEAPON_INSTANT_READY, {}))

		slot0._CDstartTime = nil
		slot0._reloadBoostList = {}
	end
end

slot2_0.Prepar = function(slot0)
	if slot0._host:IsCease() then
		return false
	else
		slot0._currentState = slot0.STATE_PRECAST

		slot0:DispatchEvent(slot0_0.Event.New(slot1_0.TORPEDO_WEAPON_PREPAR, {}))

		return true
	end
end

slot2_0.Cancel = function(slot0)
	slot0._currentState = slot0.STATE_READY

	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.TORPEDO_WEAPON_CANCEL, {}))
end

slot2_0.ReloadBoost = function(slot0, slot1)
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

slot2_0.AppendReloadBoost = function(slot0, slot1)
	if slot0._currentState == slot0.STATE_OVER_HEAT then
		slot0._playerTorpedoVO:ReloadBoost(slot0, slot1)
	end
end
