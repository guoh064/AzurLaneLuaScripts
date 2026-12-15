local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleCardPuzzleFormulas
slot2_0 = class("BattleCardPuzzleSkillSetFleetAttr", slot0.Battle.BattleCardPuzzleSkillEffect)
slot0.Battle.BattleCardPuzzleSkillSetFleetAttr = slot2_0
slot2_0.__name = "BattleCardPuzzleSkillSetFleetAttr"

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)

	slot0._attr = slot0._tempData.arg_list.attr
	slot0._number = slot0._tempData.arg_list.number
	slot0._enhance = slot0._tempData.arg_list.enhance_formula
end

slot2_0.SkillEffectHandler = function(slot0, slot1)
	local slot2
	slot2 = slot0._number

	if slot0._enhance then
		slot2 = slot2 + slot1_0.parseFormula(slot0._enhance, slot0:GetCardPuzzleComponent():GetAttrManager())
	end

	slot0:GetCardPuzzleComponent():UpdateAttrBySet(slot0._attr, slot2)
	slot0:Finale()
end
