local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleSkillAddBuff = class("BattleSkillAddBuff", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillAddBuff.__name = "BattleSkillAddBuff"

slot0_0.Battle.BattleSkillAddBuff.Ctor = function(slot0, slot1, slot2)
	slot0_0.Battle.BattleSkillAddBuff.super.Ctor(slot0, slot1, slot2)

	slot0._buffID = slot0._tempData.arg_list.buff_id
end

slot0_0.Battle.BattleSkillAddBuff.DoDataEffect = function(slot0, slot1, slot2)
	local slot3
	if slot2:IsAlive() then
		slot3 = slot0_0.Battle.BattleBuffUnit.New(slot0._buffID, slot0._level, slot1)

		slot3:SetCommander(slot0._commander)
		slot2:AddBuff(slot3)
	end
end
