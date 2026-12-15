local slot1, slot2, slot4, slot0_0, slot3_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConfig
slot2 = slot0_0.Battle.BattleTargetChoise
slot3_0 = slot0_0.Battle.BattleDataFunction
slot4 = slot0_0.Battle.BattleUnitEvent
slot0_0.Battle.BattlePatternFunnelUnit = class("BattlePatternFunnelUnit", slot0_0.Battle.BattleAircraftUnit)
slot0_0.Battle.BattlePatternFunnelUnit.__name = "BattlePatternFunnelUnit"
slot5_0 = slot0_0.Battle.BattlePatternFunnelUnit
slot5_0.STOP_STATE = "STOP_STATE"
slot5_0.MOVE_STATE = "MOVE_STATE"
slot5_0.CRASH_STATE = "CRASH_STATE"

slot5_0.Ctor = function(slot0, slot1)
	slot5_0.super.Ctor(slot0, slot1)

	slot0._untDir = slot0_0.Battle.BattleConst.UnitDir.LEFT
	slot0._type = slot0_0.Battle.BattleConst.UnitType.FUNNEL_UNIT
	slot0._move = slot0_0.Battle.MoveComponent.New()
end

slot5_0.Update = function(slot0, slot1)
	slot0:updatePatrol(slot1)
	slot0:UpdateWeapon()
	slot0:updatePosition()
end

slot5_0.OnMotherDead = function(slot0)
	slot0:onDead()
end

slot5_0.updateExist = function(slot0)
	if not slot0._existStartTime then
		return
	end

	if slot0._existStartTime + slot0._existDuration < pg.TimeMgr.GetInstance():GetCombatTime() then
		slot0:changePartolState(slot5_0.CRASH_STATE)
	end
end

slot5_0.UpdateWeapon = function(slot0)
	for slot4, slot5 in ipairs(slot0:GetWeapon()) do
		slot5:Update()
	end
end

slot5_0.SetMotherUnit = function(slot0, slot1)
	slot5_0.super.SetMotherUnit(slot0, slot1)

	slot0._upperBound, slot0._lowerBound, slot0._leftBound, slot0._rightBound = slot0_0.Battle.BattleDataProxy.GetInstance():GetFleetBoundByIFF(slot0:GetIFF() * -1)
end

slot5_0.SetTemplate = function(slot0, slot1)
	slot5_0.super.SetTemplate(slot0, slot1)

	slot0._existDuration = slot1.funnel_behavior.exist
end

slot5_0.changePartolState = function(slot0, slot1)
	if slot1 == slot5_0.MOVE_STATE then
		slot0:changeToMoveState()
	end

	slot0._portalState = slot1
end

slot5_0.AddCreateTimer = function(slot0_1, slot1, slot2)
	slot0_1._currentState = slot0_1.STATE_CREATE
	slot0_1._speedDir = slot1
	slot0_1._velocity = slot0_0.Battle.BattleFormulas.ConvertAircraftSpeed(30)
	slot0_1.updatePatrol = slot0_1._updateCreate
	slot0_1._createTimer = pg.TimeMgr.GetInstance():AddBattleTimer("AddCreateTimer", 0, 0.5, function ()
		slot0_1._existStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
		slot0_1._velocity = slot0_0.Battle.BattleFormulas.ConvertAircraftSpeed(slot0_1._tmpData.speed)

		slot0_1:changePartolState(slot5_0.MOVE_STATE)
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._createTimer)

		slot0_1._createTimer = nil
	end)
end

slot5_0.updatePosition = function(slot0)
	slot0._pos = slot0._pos + slot0._speed
end

slot5_0._updateCreate = function(slot0)
	slot0:UpdateSpeed()
	slot0:updatePosition()
end

slot5_0.changeToMoveState = function(slot0)
	local slot2
	slot0._currentState = slot5_0.MOVE_STATE
	slot2 = slot0_0.Battle.AutoPilot.New(slot0, slot3_0.GetAITmpDataFromID(slot0._tmpData.funnel_behavior.AI))

	slot0._move:ImmuneMaxAreaLimit(true)
	slot0._move:CancelFormationCtrl()

	slot0._autoPilotAI = slot2

	slot0._autoPilotAI:SetHiveUnit(slot0._motherUnit)

	slot0.updatePatrol = slot0._updateMove
end

slot5_0._updateMove = function(slot0, slot1)
	slot0._move:Update()
	slot0._speed:Copy(slot0._move:GetSpeed())
	slot0._speed:Mul(slot0._velocity * slot0:GetSpeedRatio())
	slot0:updatePosition()
end
