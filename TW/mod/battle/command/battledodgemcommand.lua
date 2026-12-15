local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleDodgemCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleDodgemCommand = slot3_0
slot3_0.__name = "BattleDodgemCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.Initialize = function(slot0)
	slot3_0.super.Initialize(slot0)
	slot0._dataProxy:DodgemCountInit()
end

slot3_0.DoPrologue = function(slot0_1)
	pg.UIMgr.GetInstance():Marching()
	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, function ()
		slot0_1._uiMediator:OpeningEffect(function ()
			slot0_1._dataProxy:SetupDamageKamikazeShip(slot0_0.Battle.BattleFormulas.CalcDamageLockS2M)
			slot0_1._dataProxy:SetupDamageCrush(slot0_0.Battle.BattleFormulas.UnilateralCrush)
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._waveUpdater:Start()
		end)
		slot0_1._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE):FleetWarcry()
	end)
	slot0_1._uiMediator:ShowDodgemScoreBar()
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
		slot0_1._dataProxy:CalcDodgemScore()
		slot0_1._state:BattleEnd()
	end, nil)
end

slot3_0.onWillDie = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Dispatcher

	slot0._dataProxy:CalcDodgemCount(slot2)

	slot3 = slot2:GetDeathReason()

	if slot2:GetTemplate().type == ShipType.JinBi and slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.CRUSH then
		slot2:DispatchScorePoint(slot0._dataProxy:GetScorePoint())
	end
end
