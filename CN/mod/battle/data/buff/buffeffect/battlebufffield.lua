local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffField", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffField = slot1_0
slot1_0.__name = "BattleBuffField"
slot2_0 = slot0_0.Battle.BattleConst

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot7, slot10, slot11, slot12, slot13, slot14
	slot0_1._level = slot2:GetLv()
	slot0_1._caster = slot2:GetCaster()
	slot3 = slot0_1._tempData.arg_list
	slot0_1._auraBuffID = slot3.buff_id
	slot0_1._target = slot3.target
	slot0_1._check_target = slot3.check_target or "TargetNull"
	slot0_1._isUpdateAura = slot3.FAura
	slot4 = true
	slot5 = type(slot0_1._target)

	if slot5 == "string" and slot0_1._target == "TargetAllHarm" or slot5 == "table" and table.contains(slot0_1._target, "TargetAllHarm") or slot5 == "string" and slot0_1._target == "TargetAllFoe" or slot5 == "table" and table.contains(slot0_1._target, "TargetAllFoe") then
		slot4 = false
	end

	slot7 = function(slot0)
		local slot5
		if slot0.Active then
			slot5 = slot0_1._tempData.arg_list

			for slot5, slot6 in ipairs(slot0_1:getTargetList(slot1_1, slot0_1._target, slot5)) do
				if slot6:GetUniqueID() == slot0.UID then
					slot6:RemoveBuff(slot0_1._auraBuffID)

					break
				end
			end
		end
	end

	slot10 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot11, slot12, slot13, slot14 = slot10:GetFieldBound()
	slot0_1._aura = slot10:SpawnLastingCubeArea(slot2_0.AOEField.SURFACE, slot1_1:GetIFF(), Vector3((slot13 + slot14) * 0.5, 0, (slot11 + slot12) * 0.5), math.abs(slot14 - slot13), math.abs(slot11 - slot12), 0, function (slot0)
		local slot10
		for slot4, slot5 in ipairs(slot0) do
			if slot5.Active then
				slot10 = slot0_1._tempData.arg_list

				for slot10, slot11 in ipairs(slot0_1:getTargetList(slot1_1, slot0_1._target, slot10)) do
					if slot11:GetUniqueID() == slot5.UID then
						slot11:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_1._auraBuffID, slot0_1._level, slot0_1._caster))

						break
					end
				end
			end
		end
	end, slot7, slot4, nil, slot0_1._isUpdateAura and slot7 or nil, slot0_1._isUpdateAura and true or false)
end

slot1_0.Clear = function(slot0)
	slot0._aura:SetActiveFlag(false)

	slot0._aura = nil

	slot1_0.super.Clear(slot0)
end
