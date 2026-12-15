local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleCardPuzzleSkillAddFleetBuff", slot0_0.Battle.BattleCardPuzzleSkillEffect)
slot0_0.Battle.BattleCardPuzzleSkillAddFleetBuff = slot1_0
slot1_0.__name = "BattleCardPuzzleSkillAddFleetBuff"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._fleetBuffID = slot0._tempData.arg_list.fleet_buff_id
	slot0._initStack = slot0._tempData.arg_list.init_stack or 1
end

slot1_0.SkillEffectHandler = function(slot0)
	slot0:GetCardPuzzleComponent():GetBuffManager():AttachCardPuzzleBuff(slot0_0.Battle.BattleFleetBuffUnit.New(slot0._fleetBuffID))
	slot0:Finale()
end
