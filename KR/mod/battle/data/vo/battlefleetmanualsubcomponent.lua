local slot3, slot6, slot7, slot8, slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot9_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleFormulas
slot4_0 = slot0_0.Battle.BattleConst
slot5_0 = slot0_0.Battle.BattleConfig
slot6 = slot0_0.Battle.BattleAttr
slot7 = slot0_0.Battle.BattleDataFunction
slot8 = slot0_0.Battle.BattleAttr
slot9_0 = class("BattleFleetManualSubComponent")
slot0_0.Battle.BattleFleetManualSubComponent = slot9_0
slot9_0.__name = "BattleFleetManualSubComponent"

slot9_0.Ctor = function(slot0, slot1)
	slot0._fleetVO = slot1

	slot0:init()
	slot0:attachFunction()
end

slot9_0.attachFunction = function(slot0)
	slot0._fleetVO.GetSubBench = slot9_0.GetSubBench
	slot0._fleetVO.GetSubFreeDiveVO = slot9_0.GetSubFreeDiveVO
	slot0._fleetVO.GetSubFreeFloatVO = slot9_0.GetSubFreeFloatVO
	slot0._fleetVO.GetSubBoostVO = slot9_0.GetSubBoostVO
	slot0._fleetVO.GetSubSpecialVO = slot9_0.GetSubSpecialVO
	slot0._fleetVO.GetSubShiftVO = slot9_0.GetSubShiftVO
	slot0._fleetVO.AddManualSubmarine = slot9_0.AddManualSubmarine
end

slot9_0.UpdateAutoComponent = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._manualSubList) do
		slot6:UpdateOxygen(slot1)
	end
end

slot9_0.UpdateManualWeaponVO = function(slot0, slot1)
	slot0._submarineDiveVO:Update(slot1)
	slot0._submarineFloatVO:Update(slot1)
	slot0._submarineBoostVO:Update(slot1)
	slot0._submarineShiftVO:Update(slot1)
end

slot9_0.RemovePlayerUnit = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._subList, i) do
		if slot6 == slot1 then
			table.remove(slot0._subList, slot5)

			break
		end
	end

	for slot5, slot6 in ipairs(slot0._manualSubList) do
		if slot6 == slot1 then
			table.remove(slot0._manualSubList, slot5)

			break
		end
	end

	if not slot0._manualSubUnit then
		slot0:refreshFleetFormation(indexList)
	end
end

slot9_0.AddManualSubmarine = function(slot0, slot1)
	slot0._unitList[#slot0._unitList + 1] = slot1
	slot0._manualSubList[#slot0._manualSubList + 1] = slot1
	slot0._manualSubBench[#slot0._manualSubBench + 1] = slot1
	slot0._maxCount = slot0._maxCount + 1

	slot1:InitOxygen()
	slot1:SetFleetVO(slot0)
	slot1:SetMotion(slot0._motionVO)
	slot1:RegisterEventListener(slot0, slot1_0.UPDATE_HP, slot0.onUnitUpdateHP)
end

slot9_0.GetSubBench = function(slot0)
	return slot0._manualSubBench
end

slot9_0.GetSubFreeDiveVO = function(slot0)
	return slot0._manualSubComponent._submarineDiveVO
end

slot9_0.GetSubFreeFloatVO = function(slot0)
	return slot0._manualSubComponent._submarineFloatVO
end

slot9_0.GetSubBoostVO = function(slot0)
	return slot0._manualSubComponent._submarineBoostVO
end

slot9_0.GetSubSpecialVO = function(slot0)
	return slot0._manualSubComponent._submarineSpecialVO
end

slot9_0.GetSubShiftVO = function(slot0)
	return slot0._manualSubComponent._submarineShiftVO
end

slot9_0.init = function(slot0)
	slot0._submarineDiveVO = slot0_0.Battle.BattleSubmarineFuncVO.New(slot5_0.SR_CONFIG.DIVE_CD)
	slot0._submarineFloatVO = slot0_0.Battle.BattleSubmarineFuncVO.New(slot5_0.SR_CONFIG.FLOAT_CD)
	slot0._submarineVOList = {
		slot0._submarineDiveVO,
		slot0._submarineFloatVO
	}
	slot0._submarineBoostVO = slot0_0.Battle.BattleSubmarineFuncVO.New(slot5_0.SR_CONFIG.BOOST_CD)
	slot0._submarineShiftVO = slot0_0.Battle.BattleSubmarineFuncVO.New(slot5_0.SR_CONFIG.SHIFT_CD)
	slot0._submarineSpecialVO = slot0_0.Battle.BattleSubmarineAidVO.New()

	slot0._submarineSpecialVO:SetCount(1)
	slot0._submarineSpecialVO:SetTotal(1)

	slot0._manualSubList = {}
	slot0._manualSubBench = {}
	slot0._unitList = {}
	slot0._maxCount = 0
end

slot9_0.SetSubUnitData = function(slot0, slot1)
	slot0._subUntiDataList = slot1
end

slot9_0.GetSubUnitData = function(slot0)
	return slot0._subUntiDataList
end

slot9_0.GetSubList = function(slot0)
	return slot0._subList
end

slot9_0.ShiftManualSub = function(slot0)
	local slot1, slot2, slot4
	slot1 = nil

	if slot0._manualSubUnit then
		for slot6, slot7 in ipairs(slot0._manualSubUnit:GetTorpedoList()) do
			if slot7:IsAttacking() then
				slot0:CancelTorpedo()
			end

			slot0._torpedoWeaponVO:RemoveWeapon(slot7)
		end

		if slot0._manualSubUnit:IsAlive() then
			table.insert(slot0._manualSubBench, slot0._manualSubUnit)
		end

		slot1 = slot0._motionVO:GetPos():Clone()
	else
		slot1 = slot0._manualSubList[1]:GetPosition():Clone()
	end

	slot0._manualSubUnit = table.remove(slot0._manualSubBench, 1)
	slot0._scoutList[1] = slot0._manualSubUnit
	slot2 = {}

	for slot6, slot7 in ipairs(slot0._manualSubBench) do
		for slot11, slot12 in ipairs(slot0._unitList) do
			if slot12 == slot7 then
				table.insert(slot2, slot11)

				break
			end
		end
	end

	for slot6, slot7 in ipairs(slot0._unitList) do
		if slot7 == slot0._manualSubUnit then
			table.insert(slot2, 1, slot6)

			break
		end
	end

	slot0:refreshFleetFormation(slot2)
	slot0._manualSubUnit:SetMainUnitStatic(false)
	slot0._manualSubUnit:SetPosition(slot1)
	slot0:UpdateMotion()
	slot0._submarineSpecialVO:SetUseable(false)

	for slot7, slot8 in pairs(slot0._manualSubUnit:GetBuffList()) do
		if slot8:IsSubmarineSpecial() then
			slot0._submarineSpecialVO:SetCount(1)
			slot0._submarineSpecialVO:SetUseable(true)

			break
		end
	end

	slot0:ChangeSubmarineState(slot0_0.Battle.OxyState.STATE_FREE_DIVE)
	slot0._torpedoWeaponVO:Reset()

	slot4 = slot0._manualSubUnit:GetTorpedoList()

	for slot8, slot9 in ipairs(slot4) do
		if slot9:GetCurrentState() ~= slot9.STATE_OVER_HEAT then
			slot0._torpedoWeaponVO:AppendWeapon(slot9)
		end
	end

	for slot8, slot9 in ipairs(slot4) do
		if slot9:GetCurrentState() == slot9.STATE_OVER_HEAT then
			slot0._torpedoWeaponVO:AppendWeapon(slot9)
		end
	end

	for slot8, slot9 in ipairs(slot0._manualSubBench) do
		slot9:SetPosition(slot5_0.SUB_BENCH_POS[slot8])
		slot9:SetMainUnitStatic(true)
		slot9:ChangeOxygenState(slot0_0.Battle.OxyState.STATE_FREE_BENCH)
	end

	slot0._submarineShiftVO:ResetCurrent()

	if #slot0._manualSubBench == 0 then
		slot0._submarineShiftVO:SetActive(false)
	end
end

slot9_0.ChangeSubmarineState = function(slot0, slot1, slot2)
	local slot3
	if not slot0._manualSubUnit then
		return
	end

	slot0._manualSubUnit:ChangeOxygenState(slot1)

	if slot2 then
		for slot6, slot7 in ipairs(slot0._submarineVOList) do
			slot7:ResetCurrent()
		end

		slot3 = slot0._submarineShiftVO:GetMax() - slot0._submarineShiftVO:GetCurrent()

		if not slot0._submarineShiftVO:IsOverLoad() or slot5_0.SR_CONFIG.DIVE_CD >= slot3 then
			slot0._submarineShiftVO:SetMax(slot5_0.SR_CONFIG.DIVE_CD)
			slot0._submarineShiftVO:ResetCurrent()
		end
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot2_0.MANUAL_SUBMARINE_SHIFT, {
		state = slot1
	}))
end

slot9_0.SubmarinBoost = function(slot0)
	slot0._manualSubUnit:Boost(Vector3.right, slot5_0.SR_CONFIG.BOOST_SPEED, slot5_0.SR_CONFIG.BOOST_DECAY, slot5_0.SR_CONFIG.BOOST_DURATION, slot5_0.SR_CONFIG.BOOST_DECAY_STAMP)
	slot0._submarineBoostVO:ResetCurrent()
end

slot9_0.UnleashSubmarineSpecial = function(slot0)
	if slot0:GetWeaponBlock() then
		return
	end

	slot0._submarineSpecialVO:Cast()
	slot0._manualSubUnit:TriggerBuff(slot4_0.BuffEffectType.ON_SUBMARINE_FREE_SPECIAL)
end
