local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2_0 = class("BattleBombWeaponUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleBombWeaponUnit = slot2_0
slot2_0.__name = "BattleBombWeaponUnit"

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)

	slot0._alertCache = {}
	slot0._cacheList = {}
end

slot2_0.Clear = function(slot0)
	if slot0._alertTimer then
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._alertTimer)
	end

	slot0._alertTimer = nil

	for slot4, slot5 in pairs(slot0._cacheList) do
		slot5:Destroy()
	end

	slot2_0._cacheList = nil

	slot2_0.super.Clear(slot0)
end

slot2_0.HostOnEnemy = function(slot0_1)
	local slot2
	slot2_0.super.HostOnEnemy(slot0_1)

	if slot0_1._preCastInfo.alertTime ~= nil then
		slot0_1._showPrecastAlert = true
		slot2 = pg.TimeMgr.GetInstance()
		slot0_1._alertTimer = slot2:AddBattleTimer("", -1, slot0_1._preCastInfo.alertTime or 3, function ()
			slot0_1._alertTimer:Stop()
			slot0_1:Fire()
		end, true, true)
	end
end

slot2_0.Update = function(slot0, slot1)
	local slot2, slot3, slot4
	slot0:UpdateReload()

	if slot0._currentState == slot0.STATE_READY then
		slot0:updateMovementInfo()

		slot2 = slot0:Tracking()

		if slot2 then
			if slot0._showPrecastAlert then
				slot0:PreCast(slot2)
			else
				slot0._currentState = slot0.STATE_PRECAST_FINISH
			end
		end
	end

	if slot0._currentState == slot0.STATE_PRECAST_FINISH then
		slot0:updateMovementInfo()

		slot2 = slot0:Tracking()
		slot3 = slot0:GetDirection()
		slot4 = slot0:GetAttackAngle()

		for slot8, slot9 in ipairs(slot0._majorEmitterList) do
			slot9:Ready()
		end

		for slot8, slot9 in ipairs(slot0._majorEmitterList) do
			slot9:Fire(slot2, slot3, slot4)
		end

		slot2_0.super.Fire(slot0, slot2)
	end
end

slot2_0.PreCast = function(slot0, slot1)
	slot0:cacheBulletID()

	for slot5, slot6 in ipairs(slot0._majorEmitterList) do
		slot6:Ready()
	end

	for slot5, slot6 in ipairs(slot0._majorEmitterList) do
		slot6:Fire(slot1, slot0:GetDirection(), slot0:GetAttackAngle())
	end

	slot2_0.super.PreCast(slot0)
	slot0._alertTimer:Start()
end

slot2_0.AddPreCastTimer = function(slot0_1)
	slot0_1._precastTimer = pg.TimeMgr.GetInstance():AddBattleTimer("weaponPrecastTimer", 0, slot0_1._preCastInfo.time, function ()
		local slot1
		slot0_1._currentState = slot0_1.STATE_OVER_HEAT

		slot0_1:RemovePrecastTimer()

		slot1 = slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.WEAPON_PRE_CAST_FINISH, slot0_1._preCastInfo)

		slot0_1._host:SetWeaponPreCastBound(false)
		slot0_1:DispatchEvent(slot1)
	end, true)
end

slot2_0.createMajorEmitter = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	local slot7, slot9, slot6_1
	slot6_1 = {}
	slot7 = nil
	slot9 = nil
	slot9 = slot0_0.Battle.BattleBulletEmitter.New(function ()
		slot0_1:DispatchBulletEvent(table.remove(slot6_1, 1))
	end, function ()
		for slot3, slot4 in ipairs(slot0_1._cacheList) do
			if slot4:GetState() ~= slot4.STATE_STOP then
				return
			end
		end

		slot0_1:EnterCoolDown()
	end, slot1)
	slot0_1._cacheList[slot9] = slot9

	slot2_0.super.createMajorEmitter(slot0_1, slot1, slot2_1, nil, function (slot0, slot1, slot2, slot3, slot4)
		local slot6
		slot6 = slot0_1:Spawn(slot0_1._emitBulletIDList[slot2_1], slot4)

		slot6:SetOffsetPriority(slot3)
		slot6:SetShiftInfo(slot0, slot1)

		if slot0_1._tmpData.aim_type == slot0_0.Battle.BattleConst.WeaponAimType.AIM and slot4 ~= nil then
			slot6:SetRotateInfo(slot4:GetBeenAimedPosition(), slot0_1:GetBaseAngle(), slot2)
		else
			slot6:SetRotateInfo(nil, slot0_1:GetBaseAngle(), slot2)
		end

		table.insert(slot6_1, slot6)
		slot0_1:showBombAlert(slot6)
	end, function ()
	end)
end

slot2_0.DoAttack = function(slot0)
	slot0:TriggerBuffOnSteday()

	for slot4, slot5 in pairs(slot0._cacheList) do
		slot5:Ready()
	end

	for slot4, slot5 in pairs(slot0._cacheList) do
		slot5:Fire(nil, slot0:GetDirection())
	end

	slot0_0.Battle.PlayBattleSFX(slot0._tmpData.fire_sfx)
	slot0:TriggerBuffOnFire()
	slot0:CheckAndShake()
end

slot2_0.showBombAlert = function(slot0, slot1)
	slot1:SetExist(false)

	if slot1:GetTemplate().alert_fx ~= "" then
		slot0_0.Battle.BattleBombBulletFactory.CreateBulletAlert(slot1)
	end
end
