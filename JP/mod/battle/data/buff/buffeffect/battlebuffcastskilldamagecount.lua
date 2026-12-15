local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleAttr
slot0_0.Battle.BattleBuffCastSkillDamageCount = class("BattleBuffCastSkillDamageCount", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffCastSkillDamageCount.__name = "BattleBuffCastSkillDamageCount"
slot2_0 = slot0_0.Battle.BattleBuffCastSkillDamageCount
slot2_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TYPE_CASTER

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)
end

slot2_0.SetArgs = function(slot0, slot1, slot2)
	slot0._level = slot2:GetLv()
	slot0._skillTable = slot0._tempData.arg_list.damage_attr_list
	slot0._attrTable = {}
end

slot2_0.onTakeDamage = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3.damageAttr

	if slot4 then
		slot0._attrTable[slot4] = (slot0._attrTable[slot4] or 0) + slot3.damage
	end
end

slot2_0.onRemove = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = 0
	slot5 = nil

	for slot9, slot10 in pairs(slot0._attrTable) do
		if slot4 <= slot10 then
			slot4 = slot10
			slot5 = slot9
		end
	end

	if not slot5 then
		return
	end

	slot0._skill = slot0_0.Battle.BattleSkillUnit.GenerateSpell(slot0._skillTable[slot5], slot0._level, slot1, slot3)

	if slot3 and slot3.target then
		slot0._skill:SetTarget({
			slot3.target
		})
	end

	slot0._skill:Cast(slot1, slot0._commander)
end

slot2_0.Interrupt = function(slot0)
	slot2_0.super.Interrupt(slot0)

	if slot0._skill then
		slot0._skill:Interrupt()
	end
end

slot2_0.Clear = function(slot0)
	slot2_0.super.Clear(slot0)

	if slot0._skill then
		slot0._skill:Clear()

		slot0._skill = nil
	end
end
