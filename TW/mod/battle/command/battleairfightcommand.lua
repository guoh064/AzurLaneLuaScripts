local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleAirFightCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleAirFightCommand = slot3_0
slot3_0.__name = "BattleAirFightCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.AddEvent = function(slot0, ...)
	slot3_0.super.AddEvent(slot0, ...)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.COMMON_DATA_INIT_FINISH, slot0.onBattleDataInitFinished)
end

slot3_0.RemoveEvent = function(slot0, ...)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.COMMON_DATA_INIT_FINISH)
	slot3_0.super.RemoveEvent(slot0, ...)
end

slot3_0.DoPrologue = function(slot0_1)
	local slot2
	pg.UIMgr.GetInstance():Marching()
	slot0_1._uiMediator:SeaSurfaceShift(1, 15, nil, function ()
		slot0_1._uiMediator:OpeningEffect(function ()
			local slot0_3, slot1_3
			slot0_3 = slot0_0.Battle.BattleFormulas
			slot1_3 = slot0_3.CreateContextCalculateDamage()

			slot0_1._dataProxy:SetupCalculateDamage(function (slot0, slot1, ...)
				local slot2
				slot2 = slot1:GetIFF()

				if slot2 == slot0_0.Battle.BattleConfig.FRIENDLY_CODE then
					return 1, {
						isMiss = false,
						isCri = false,
						isDamagePrevent = false
					}
				elseif slot2 == slot0_0.Battle.BattleConfig.FOE_CODE then
					return slot1_3(slot0, slot1, ...)
				end
			end)
			slot0_1._dataProxy:SetupDamageKamikazeShip(slot0_0.Battle.BattleFormulas.CalcDamageLockS2M)
			slot0_1._dataProxy:SetupDamageCrush(function (slot0, slot1)
				local slot2, slot3, slot4
				slot2, slot3 = slot0_3.CalculateCrashDamage(slot0, slot1)
				slot4 = 1

				if slot1:GetIFF() == slot0_0.Battle.BattleConfig.FRIENDLY_CODE then
					slot3 = 1
				end

				return slot4, slot3
			end)
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._waveUpdater:Start()
		end, SYSTEM_AIRFIGHT)
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
	end)
	slot0_1._dataProxy:AutoStatistics(0)

	slot2 = slot0_1._state:GetSceneMediator()

	slot0_1._uiMediator:ShowAirFightScoreBar()
end

slot3_0.initWaveModule = function(slot0_1)
	slot0_1._waveUpdater = slot0_0.Battle.BattleWaveUpdater.New(function (slot0, slot1, slot2)
		slot0_1._dataProxy:SpawnMonster(slot0, slot1, slot2, slot0_0.Battle.BattleConfig.FOE_CODE)
	end, nil, function ()
		if slot0_1._vertifyFail then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = slot0_1._vertifyFail
			})

			return
		end

		slot0_1._dataProxy:TriggerFinishBattle()
		slot0_1._dataProxy:CalcAirFightScore()
		slot0_1._state:BattleEnd()
	end, nil)
end

slot3_0.onBattleDataInitFinished = function(slot0)
	slot0._dataProxy:AirFightInit()

	for slot5, slot6 in ipairs(slot0._userFleet:GetScoutList()) do
		slot6:HideWaveFx()
	end
end

slot3_0.RegisterUnitEvent = function(slot0, slot1, ...)
	slot3_0.super.RegisterUnitEvent(slot0, slot1, ...)

	if slot1:GetUnitType() == slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
		slot1:RegisterEventListener(slot0, slot1_0.UPDATE_HP, slot0.onPlayerHPUpdate)
	end
end

slot3_0.UnregisterUnitEvent = function(slot0, slot1, ...)
	if slot1:GetUnitType() == slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
		slot1:UnregisterEventListener(slot0, slot1_0.UPDATE_HP)
	end

	slot3_0.super.UnregisterUnitEvent(slot0, slot1, ...)
end

slot3_0.ShipType2Point = {
	[ShipType.YuLeiTing] = 200,
	[ShipType.JinBi] = 300,
	[ShipType.ZiBao] = 3000
}
slot3_0.BeenHitDecreasePoint = 10

slot3_0.onWillDie = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1.Dispatcher
	slot3 = slot2:GetDeathReason()
	slot4 = slot2:GetTemplate().type

	if slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.CRUSH or slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.KILLED then
		slot5 = slot3_0.ShipType2Point[slot4]

		if slot5 and slot5 > 0 then
			slot0._dataProxy:AddAirFightScore(slot5)
		end
	end
end

slot3_0.onPlayerHPUpdate = function(slot0, slot1)
	if slot1.Data.dHP <= 0 then
		slot0._dataProxy:DecreaseAirFightScore(slot3_0.BeenHitDecreasePoint * -slot1.Data.dHP)
	end
end
