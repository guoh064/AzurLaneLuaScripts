local slot2, slot3, slot0_0, slot1_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2 = slot0_0.Battle.BattleTargetChoise
slot3 = slot0_0.Battle.BattleUnitEvent
slot0_0.Battle.BattelUAVUnit = class("BattelUAVUnit", slot0_0.Battle.BattleAircraftUnit)
slot0_0.Battle.BattelUAVUnit.__name = "BattelUAVUnit"
slot4_0 = slot0_0.Battle.BattelUAVUnit
slot4_0.MOVE_STATE = "MOVE_STATE"
slot4_0.HOVER_STATE = "HOVER_STATE"

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1)

	slot0._dir = slot0_0.Battle.BattleConst.UnitDir.LEFT
	slot0._type = slot0_0.Battle.BattleConst.UnitType.UAV_UNIT
end

slot4_0.Update = function(slot0, slot1)
	slot0:updatePatrol(slot1)
end

slot4_0.SetTemplate = function(slot0, slot1)
	slot4_0.super.SetTemplate(slot0, slot1)

	slot0._centerPos = BuildVector3(slot0_0.Battle.BattleDataProxy.GetInstance():GetVanguardBornCoordinate(slot0:GetIFF())) + Vector3(slot1.funnel_behavior.offsetX * slot0:GetIFF(), 0, slot1.funnel_behavior.offsetZ)
	slot0._range = slot1.funnel_behavior.hover_range
end

slot4_0.changePartolState = function(slot0, slot1)
	if slot1 == slot4_0.MOVE_STATE then
		slot0:changeToMoveState()
	elseif slot1 == slot4_0.HOVER_STATE then
		slot0:changeToHoverState()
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

slot4_0._updateCreate = function(slot0)
	slot0:UpdateSpeed()

	slot0._pos = slot0._pos + slot0._speed
end

slot4_0.changeToMoveState = function(slot0)
	slot0._cruiseLimit = slot0._centerPos.x
	slot0.updatePatrol = slot0._updateMove
end

slot4_0._updateMove = function(slot0, slot1)
	slot0:UpdateSpeed()

	slot0._pos = slot0._pos + slot0._speed

	if slot0._IFF == slot1_0.FRIENDLY_CODE then
		if slot0._cruiseLimit < slot0._pos.x then
			slot0:changePartolState(slot4_0.HOVER_STATE)
		end
	elseif slot0._IFF == slot1_0.FOE_CODE and slot0._pos.x < slot0._cruiseLimit then
		slot0:changePartolState(slot4_0.HOVER_STATE)
	end
end

slot4_0.changeToHoverState = function(slot0)
	slot0._hoverStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0.updatePatrol = slot0._updateHover
end

slot4_0._updateHover = function(slot0, slot1)
	slot2 = slot1 - slot0._hoverStartTime
	slot0._pos = Vector3(math.sin(slot2) * slot0._range, 15, math.cos(slot2) * slot0._range):Add(slot0._centerPos)
end

slot4_0.GetSize = function(slot0)
	local slot2
	if slot0._portalState == slot4_0.HOVER_STATE then
		slot2 = math.cos(pg.TimeMgr.GetInstance():GetCombatTime() - slot0._hoverStartTime)

		if slot2 > 0 and slot2 < 0.2 then
			slot2 = 0.2
		elseif slot2 <= 0 and slot2 > -0.2 then
			slot2 = -0.2
		end

		return slot2
	else
		slot4_0.super.GetSize(slot0)
	end
end
