local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleCardPuzzleSkillAddBuff", slot0_0.Battle.BattleCardPuzzleSkillEffect)
slot0_0.Battle.BattleCardPuzzleSkillAddBuff = slot1_0
slot1_0.__name = "BattleCardPuzzleSkillAddBuff"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._buffID = slot0._tempData.arg_list.buff_id
end

slot1_0.SkillEffectHandler = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:GetTarget()) do
		if slot7:IsAlive() then
			slot7:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0._buffID, 1, slot0._caster))
		end
	end

	slot0:Finale()
end
