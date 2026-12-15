local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleFleetCardPuzzleCardManageComponent
slot2_0 = class("BattleCardPuzzleSkillActiveCard", slot0.Battle.BattleCardPuzzleSkillEffect)
slot0.Battle.BattleCardPuzzleSkillActiveCard = slot2_0
slot2_0.__name = "BattleCardPuzzleSkillActiveCard"

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)

	slot0._activeFrom = slot0._tempData.arg_list.active_from or 0
	slot0._activeID = slot0._tempData.arg_list.active_ID_list
	slot0._activeLabel = slot0._tempData.arg_list.active_label_list
	slot0._activeAll = slot0._tempData.arg_list.active_all
end

slot2_0.SkillEffectHandler = function(slot0)
	local slot2, slot3
	slot2 = slot0._card:GetClient():GetCardPileByIndex(slot0._activeFrom)
	slot3 = {
		value = slot0._activeID or slot0._activeLabel,
		total = slot0._activeAll,
		type = slot0._activeID and slot1_0.SEARCH_BY_ID or slot1_0.SEARCH_BY_LABEL
	}

	for slot8, slot9 in ipairs(slot2:Search(slot3)) do
		slot9:Active()
	end

	slot0:Finale()
end
