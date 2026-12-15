local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffFixVelocity", slot0_0.Battle.BattleBuffAddAttr)
slot0_0.Battle.BattleBuffFixVelocity = slot1_0
slot1_0.__name = "BattleBuffFixVelocity"
slot1_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TYPE_MOD_VELOCTIY

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.GetEffectType = function(slot0)
	return slot0_0.Battle.BattleBuffEffect.FX_TYPE_MOD_VELOCTIY
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._group = slot0._tempData.arg_list.group or slot2:GetID()
	slot0._baseAdd = slot0_0.Battle.BattleFormulas.ConvertShipSpeed(slot0._tempData.arg_list.add or 0)
	slot0._addValue = slot0._baseAdd
	slot0._baseMul = (slot0._tempData.arg_list.mul or 0) * 0.0001
	slot0._mulValue = slot0._baseMul
end

slot1_0.onStack = function(slot0, slot1, slot2)
	slot0._addValue = slot0._baseAdd * slot2._stack
	slot0._mulValue = slot0._baseMul * slot2._stack

	slot0:UpdateAttr(slot1)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0._addValue = 0
	slot0._mulValue = 0

	slot0:UpdateAttr(slot1)
end

slot1_0.UpdateAttr = function(slot0, slot1)
	slot0_0.Battle.BattleAttr.FlashVelocity(slot1, slot0:calcMulValue(slot1), slot0:calcAddValue(slot1))
end

slot1_0.calcMulValue = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot17, slot18, slot19, slot20, slot21
	slot2 = 1
	slot3 = 1
	slot4 = {}
	slot5 = {}

	for slot10, slot11 in pairs(slot1:GetBuffList()) do
		for slot15, slot16 in ipairs(slot11._effectList) do
			if slot16:GetEffectType() == slot1_0.FX_TYPE then
				slot17 = slot16._mulValue
				slot18 = slot16._group
				slot19 = slot4[slot18]
				slot19 = slot19 or 1
				slot20 = slot5[slot18]
				slot20 = slot20 or 1
				slot21 = 1 + slot17

				if slot17 > 0 and slot19 < slot21 then
					slot2 = slot2 / slot19 * slot21
					slot19 = slot21
				end

				if slot17 < 0 and slot21 < slot20 then
					slot3 = slot3 / slot20 * slot21
					slot20 = slot21
				end

				slot4[slot18] = slot19
				slot5[slot18] = slot20
			end
		end
	end

	return slot2 * slot3
end

slot1_0.calcAddValue = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot17, slot18, slot19, slot20
	slot3 = 0
	slot4 = 0
	slot5 = {}
	slot6 = {}

	for slot10, slot11 in pairs(slot1:GetBuffList()) do
		for slot15, slot16 in ipairs(slot11._effectList) do
			if slot16:GetEffectType() == slot1_0.FX_TYPE then
				slot17 = slot16._addValue
				slot18 = slot16._group
				slot19 = slot5[slot18]
				slot19 = slot19 or 0
				slot20 = slot6[slot18]
				slot20 = slot20 or 0

				if slot19 < slot17 and slot17 > 0 then
					slot3 = slot3 + slot17 - slot19
					slot19 = slot17
				end

				if slot17 < slot20 and slot17 < 0 then
					slot4 = slot4 + slot17 - slot20
					slot20 = slot17
				end

				slot5[slot18] = slot19
				slot6[slot18] = slot20
			end
		end
	end

	return slot3 + slot4
end
