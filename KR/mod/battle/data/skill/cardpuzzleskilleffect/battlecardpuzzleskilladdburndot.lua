local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = "BattleCardPuzzleSkillAddBurnDot"
slot2_0 = class(slot1, slot0_0.Battle.BattleCardPuzzleSkillAddBuff)
slot0_0.Battle[slot1] = slot2_0
slot2_0.__name = slot1

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)

	slot0._buffID = slot0._tempData.arg_list.buff_id
	slot0._stack_count = slot0._tempData.arg_list.stack_count or 0
	slot0._stack_ratio = slot0._tempData.arg_list.stack_ratio or 0
end

slot2_0.SkillEffectHandler = function(slot0)
	local slot8, slot10, slot11
	for slot5, slot6 in ipairs(slot0:GetTarget()) do
		if slot6:IsAlive() then
			slot8 = slot6:GetBuff(slot0._buffID)
			slot10 = slot0_0.Battle.BattleStackableBuffUnit.New(slot0._buffID, 1, slot0._caster, slot0._stack_count + math.floor((slot8 and slot8:GetStack() or 0) * slot0._stack_ratio))
			slot11 = slot0:GetCardPuzzleComponent():GetAttrManager()

			slot10:SetStackCount(slot11:GetCurrent("BurnStackCount"))
			slot10:SetUnstackCount(slot11:GetCurrent("BurnUnStackCount"))
			slot6:AddBuff(slot10)
		end
	end

	slot0:Finale()
end
