local slot1, slot2, slot3, slot0_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleDataFunction
slot4_0 = class("BattleSingleChallengeCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleSingleChallengeCommand = slot4_0
slot4_0.__name = "BattleSingleChallengeCommand"

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)

	slot0._challengeConst = slot0_0.Battle.BattleConfig.CHALLENGE_ENHANCE
end

slot4_0.onInitBattle = function(slot0)
	slot4_0.super.onInitBattle(slot0)

	slot0._enhancemntP = math.max(slot0._dataProxy:GetInitData().ChallengeInfo:getRound() - slot0._challengeConst.K, 0)
	slot0._enhancemntPPercent = slot0._enhancemntP * 0.01

	slot0._dataProxy:SetDungeonLevel(slot0._dataProxy:GetDungeonLevel() + slot0._challengeConst.A * slot0._enhancemntP)

	slot0._enahanceDURAttr = slot0._challengeConst.X1 * slot0._enhancemntPPercent
	slot0._enahanceATKAttr = slot0._challengeConst.X2 * slot0._enhancemntPPercent
	slot0._enahanceEVDAttr = slot0._challengeConst.Y1 * slot0._enhancemntP
	slot0._enahanceLUKAttr = slot0._challengeConst.Y2 * slot0._enhancemntP
end

slot4_0.initWaveModule = function(slot0_1)
	slot0_1._waveUpdater = slot0_0.Battle.BattleWaveUpdater.New(function (slot0, slot1, slot2)
		local slot3
		slot3 = slot0_1._dataProxy:SpawnMonster(slot0, slot1, slot2, slot0_0.Battle.BattleConfig.FOE_CODE, function (slot0)
			slot0_1:monsterEnhance(slot0)
		end)
	end, function (slot0)
		slot0_1._dataProxy:SpawnAirFighter(slot0)
	end, function ()
		if slot0_1._vertifyFail then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = slot0_1._vertifyFail
			})

			return
		end

		slot0_1._dataProxy:TriggerFinishBattle()
		slot0_1._dataProxy:CalcChallengeScore(true)
		slot0_1._state:BattleEnd()
	end, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1._dataProxy:SpawnCubeArea(slot0_0.Battle.BattleConst.AOEField.SURFACE, -1, slot0, slot1, slot2, slot3, slot4)
	end)
end

slot4_0.DoPrologue = function(slot0_1)
	pg.UIMgr.GetInstance():Marching()
	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, function ()
		slot0_1._uiMediator:OpeningEffect(function ()
			local slot0
			slot0 = getProxy(PlayerProxy)

			slot0_1._uiMediator:ShowAutoBtn()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:GetCommandByName(slot0_0.Battle.BattleControllerWeaponCommand.__name):TryAutoSub()
			slot0_1._waveUpdater:Start()
		end)
		slot0_1._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE):FleetWarcry()
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
		slot0_1._dataProxy:TirggerBattleStartBuffs()

		slot0_1._challengeStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	end)
end

slot4_0.onPlayerShutDown = function(slot0, slot1)
	if slot0._state:GetState() ~= slot0._state.BATTLE_STATE_FIGHT then
		return
	end

	if slot1.Data.unit == slot0._userFleet:GetFlagShip() then
		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcChallengeScore(false)
		slot0._state:BattleEnd()

		return
	end

	if #slot0._userFleet:GetScoutList() == 0 then
		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcChallengeScore(false)
		slot0._state:BattleEnd()
	end
end

slot4_0.onUpdateCountDown = function(slot0, slot1)
	if slot0._dataProxy:GetCountDown() <= 0 then
		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcChallengeScore(false)
		slot0._state:BattleEnd()
	end
end

slot4_0.monsterEnhance = function(slot0, slot1)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "maxHP", slot0._enahanceDURAttr)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "cannonPower", slot0._enahanceATKAttr)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "torpedoPower", slot0._enahanceATKAttr)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "airPower", slot0._enahanceATKAttr)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "dodgeRate", slot0._enahanceEVDAttr)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "luck", slot0._enahanceLUKAttr)
end
