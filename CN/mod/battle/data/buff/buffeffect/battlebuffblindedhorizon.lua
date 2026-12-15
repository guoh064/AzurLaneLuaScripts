local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffBlindedHorizon", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffBlindedHorizon = slot1_0
slot1_0.__name = "BattleBuffBlindedHorizon"
slot2_0 = slot0_0.Battle.BattleConst

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0_1, slot1_1, slot2)
	local slot9, slot4_1
	slot0_1._horizonRange = slot0_1._tempData.arg_list.range
	slot4_1 = slot1_1:GetUniqueID()
	slot0_1._aura = slot0_0.Battle.BattleDataProxy.GetInstance():SpawnLastingColumnArea(slot2_0.AOEField.SURFACE, slot1_1:GetIFF(), slot1_1:GetPosition(), slot0_1._horizonRange, 0, function (slot0)
		for slot4, slot5 in ipairs(slot0) do
			if slot5.Active then
				for slot10, slot11 in ipairs(slot0_1:getTargetList(slot1_1, {
					"TargetAllHarm"
				})) do
					if slot11:GetUniqueID() == slot5.UID then
						slot11:AppendExposed(slot4_1)

						break
					end
				end
			end
		end
	end, function (slot0)
		if slot0.Active then
			for slot5, slot6 in ipairs(slot0_1:getTargetList(slot1_1, {
				"TargetAllHarm"
			})) do
				if slot6:GetUniqueID() == slot0.UID then
					slot6:RemoveExposed(slot4_1)

					break
				end
			end
		end
	end, false, nil, function (slot0)
		if slot0.Active then
			for slot5, slot6 in ipairs(slot0_1:getTargetList(slot1_1, {
				"TargetAllHarm"
			})) do
				if slot6:GetUniqueID() == slot0.UID then
					slot6:RemoveExposed(slot4_1)

					break
				end
			end
		end
	end, true)
	slot9 = slot0_0.Battle.BattleAOEMobilizedComponent.New(slot0_1._aura)

	slot9:SetReferenceUnit(slot1_1)
	slot9:ConfigData(slot9.FOLLOW)
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	local slot3
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "blindedHorizon", slot0._horizonRange)

	slot3 = slot1:GetFleetVO()

	if slot3 then
		slot3:UpdateHorizon()
	end
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleAttr.FlashByBuff(slot1, "blindedHorizon", 0)
end

slot1_0.Clear = function(slot0)
	slot0._aura:SetActiveFlag(false)

	slot0._aura = nil

	slot1_0.super.Clear(slot0)
end
