local slot2, slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst.AIStepType
slot2 = class("AutoPilot")
slot0_0.Battle.AutoPilot = slot2
slot2.__name = "AutoPilot"
slot2.PILOT_VALVE = 0.5

slot2.Ctor = function(slot0, slot1, slot2)
	slot0._aiCfg = slot2
	slot0._target = slot1

	slot1._move:SetAutoMoveAI(slot0, slot1)
	slot0:generateList()

	slot0._currentStep = slot0._stepList[slot0._aiCfg.default]

	slot0._currentStep:Active(slot0._target)
end

slot2.GetDirection = function(slot0)
	return slot0._currentStep:GetDirection(slot0._target:GetPosition())
end

slot2.GetTarget = function(slot0)
	return slot0._target
end

slot2.InputWeaponStateChange = function(slot0)
end

slot2.SetHiveUnit = function(slot0, slot1)
	slot0._hiveUnit = slot1
end

slot2.GetHiveUnit = function(slot0)
	return slot0._hiveUnit
end

slot2.OnHiveUnitDead = function(slot0)
	slot0._target:OnMotherDead()
end

slot2.NextStep = function(slot0)
	if slot0._stepList[slot0._currentStep:GetToIndex()] == nil then
		slot1 = slot0._aiCfg.default
	end

	slot0._currentStep = slot0._stepList[slot1]

	slot0._currentStep:Active(slot0._target)
end

slot2.generateList = function(slot0)
	local slot6, slot7, slot8, slot9, slot10
	slot0._stepList = {}

	for slot4, slot5 in ipairs(slot0._aiCfg.list) do
		slot6 = nil
		slot7 = slot5.index
		slot8 = slot5.to
		slot9 = slot5.type
		slot10 = slot5.param

		if slot9 == slot1_0.STAY then
			slot6 = slot0_0.Battle.AutoPilotStay.New(slot7, slot0)
		elseif slot9 == slot1_0.MOVE_TO then
			slot6 = slot0_0.Battle.AutoPilotMoveTo.New(slot7, slot0)
		elseif slot9 == slot1_0.MOVE then
			slot6 = slot0_0.Battle.AutoPilotMove.New(slot7, slot0)
		elseif slot9 == slot1_0.MOVE_RELATIVE then
			slot6 = slot0_0.Battle.AutoPilotMoveRelative.New(slot7, slot0)
		elseif slot9 == slot1_0.BROWNIAN then
			slot6 = slot0_0.Battle.AutoPilotBrownian.New(slot7, slot0)
		elseif slot9 == slot1_0.CIRCLE then
			slot6 = slot0_0.Battle.AutoPilotCircle.New(slot7, slot0)
		elseif slot9 == slot1_0.RELATIVE_BROWNIAN then
			slot6 = slot0_0.Battle.AutoPilotRelativeBrownian.New(slot7, slot0)
		elseif slot9 == slot1_0.RELATIVE_FLEET_MOVE_TO then
			slot6 = slot0_0.Battle.AutoPilotRelativeFleetMoveTo.New(slot7, slot0)
		elseif slot9 == slot1_0.HIVE_STAY then
			slot6 = slot0_0.Battle.AutoPilotHiveRelativeStay.New(slot7, slot0)
		elseif slot9 == slot1_0.HIVE_CIRCLE then
			slot6 = slot0_0.Battle.AutoPilotHiveRelativeCircle.New(slot7, slot0)
		elseif slot9 == slot1_0.MINION_STAY then
			slot6 = slot0_0.Battle.AutoPilotMinionRelativeStay.New(slot7, slot0)
		elseif slot9 == slot1_0.MINION_CIRCLE then
			slot6 = slot0_0.Battle.AutoPilotMinionRelativeCircle.New(slot7, slot0)
		end

		slot6:SetParameter(slot10, slot8)

		slot0._stepList[slot6:GetIndex()] = slot6
	end
end
