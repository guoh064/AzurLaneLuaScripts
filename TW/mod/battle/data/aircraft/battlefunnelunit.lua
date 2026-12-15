local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleTargetChoise
slot3 = slot0_0.Battle.BattleUnitEvent
slot0_0.Battle.BattleFunnelUnit = class("BattleFunnelUnit", slot0_0.Battle.BattleAircraftUnit)
slot0_0.Battle.BattleFunnelUnit.__name = "BattleFunnelUnit"
slot4_0 = slot0_0.Battle.BattleFunnelUnit
slot4_0.STOP_STATE = "STOP_STATE"
slot4_0.MOVE_STATE = "MOVE_STATE"
slot4_0.CRASH_STATE = "CRASH_STATE"

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1)

	slot0._dir = slot0_0.Battle.BattleConst.UnitDir.LEFT
	slot0._type = slot0_0.Battle.BattleConst.UnitType.FUNNEL_UNIT
end

slot4_0.Update = function(slot0, slot1)
	slot0:updateExist()
	slot0:updatePatrol(slot1)
end

slot4_0.updateExist = function(slot0)
	if not slot0._existStartTime then
		return
	end

	if slot0._existStartTime + slot0._existDuration < pg.TimeMgr.GetInstance():GetCombatTime() then
		slot0:changePartolState(slot4_0.CRASH_STATE)
	end
end

slot4_0.UpdateWeapon = function(slot0)
	for slot4, slot5 in ipairs(slot0:GetWeapon()) do
		slot5:Update()
	end
end

slot4_0.SetMotherUnit = function(slot0, slot1)
	slot4_0.super.SetMotherUnit(slot0, slot1)

	slot0._upperBound, slot0._lowerBound, slot0._leftBound, slot0._rightBound = slot0_0.Battle.BattleDataProxy.GetInstance():GetFleetBoundByIFF(slot0:GetIFF() * -1)
end

slot4_0.SetTemplate = function(slot0, slot1)
	slot4_0.super.SetTemplate(slot0, slot1)

	slot0._existDuration = slot1.funnel_behavior.exist
	slot0._stayDuration = slot1.funnel_behavior.stay
	slot0._frontOffset = slot1.funnel_behavior.front or 0
	slot0._rearOffset = slot1.funnel_behavior.rear or 0

	if slot0:GetWeapon()[1] then
		slot0.changeToStopState = slot4_0.stopState
	else
		slot0.changeToStopState = slot4_0.nonWeaponStopState
	end

	if slot0:GetIFF() == slot1_0.FRIENDLY_CODE then
		slot0._leftBound = slot0._leftBound + slot0._rearOffset
		slot0._rightBound = slot0._rightBound + slot0._frontOffset
	else
		slot0._leftBound = slot0._leftBound - slot0._frontOffset
		slot0._rightBound = slot0._rightBound - slot0._rearOffset
	end
end

slot4_0.changePartolState = function(slot0, slot1)
	if slot1 == slot4_0.MOVE_STATE then
		slot0:changeToMoveState()
	elseif slot1 == slot4_0.STOP_STATE then
		slot0:changeToStopState()
	elseif slot1 == slot4_0.CRASH_STATE then
		slot0:changeToCrashState()
	end

	slot0._portalState = slot1
end

slot4_0.AddCreateTimer = function(slot0_1, slot1, slot2)
	slot0_1._currentState = slot0_1.STATE_CREATE
	slot0_1._speedDir = slot1
	slot0_1._velocity = slot0_0.Battle.BattleFormulas.ConvertAircraftSpeed(20)
	slot0_1.updatePatrol = slot0_1._updateCreate
	slot0_1._createTimer = pg.TimeMgr.GetInstance():AddBattleTimer("AddCreateTimer", 0, slot2 or 1.5, function ()
		slot0_1._existStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
		slot0_1._velocity = slot0_0.Battle.BattleFormulas.ConvertAircraftSpeed(slot0_1._tmpData.speed)

		slot0_1:changePartolState(slot4_0.MOVE_STATE)
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._createTimer)

		slot0_1._createTimer = nil
	end)
end

slot4_0.updatePosition = function(slot0)
	slot0._pos = slot0._pos + slot0._speed
end

slot4_0._updateCreate = function(slot0)
	slot0:UpdateSpeed()
	slot0:updatePosition()
end

slot4_0.nonWeaponStopState = function(slot0)
	slot0._stopStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0.updatePatrol = slot0._updateStop
end

slot4_0.stopState = function(slot0)
	local slot1, slot2
	slot0._stopStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot1 = slot2_0.TargetHarmNearest(slot0)[1]
	slot2 = slot0:GetWeapon()[1]

	slot2:updateMovementInfo()

	if slot1 == nil then
		slot0:changePartolState(slot4_0.CRASH_STATE)
	elseif slot2:IsOutOfFireArea(slot1) then
		slot0:changePartolState(slot4_0.MOVE_STATE)
	else
		slot0.updatePatrol = slot0._updateStop
	end
end

slot4_0._updateStop = function(slot0, slot1)
	if slot0:getStopDuration() < pg.TimeMgr.GetInstance():GetCombatTime() then
		slot0:changePartolState(slot4_0.MOVE_STATE)
	else
		slot0:UpdateWeapon()
	end
end

slot4_0.getStopDuration = function(slot0)
	return slot0._stopStartTime + slot0._stayDuration
end

slot4_0.changeToMoveState = function(slot0)
	slot0:generateMoveTargetPoint()

	slot0.updatePatrol = slot0._updateMove
end

slot4_0._updateMove = function(slot0, slot1)
	slot0._speed = slot0._direction * slot0:GetSpeedRatio()

	slot0:updatePosition()

	if Vector3.Distance(slot0:GetPosition(), slot0._moveTargetPosition) < 1 then
		slot0:changePartolState(slot4_0.STOP_STATE)
	end
end

slot4_0.generateMoveTargetPoint = function(slot0)
	slot0._moveTargetPosition = Vector3(math.random(slot0._leftBound, slot0._rightBound), slot0:GetPosition().y, math.random(slot0._upperBound, slot0._lowerBound))
	slot3 = (slot0._moveTargetPosition - slot0._pos).normalized
	slot3.y = 0

	slot3:Mul(slot0._velocity)

	slot0._direction = slot3
end

slot4_0.changeToCrashState = function(slot0)
	slot0._existStartTime = nil

	if slot0:GetIFF() == slot1_0.FOE_CODE then
		slot0._speedDir = Vector3.left
	elseif slot0:GetIFF() == slot1_0.FRIENDLY_CODE then
		slot0._speedDir = Vector3.right
	end

	slot0.updatePatrol = slot0._updateCrash
end

slot4_0._updateCrash = function(slot0)
	slot0:UpdateSpeed()
	slot0:updatePosition()
end
