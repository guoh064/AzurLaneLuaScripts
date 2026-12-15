local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleEnvironmentBehaviourBuff", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourBuff = slot3_0
slot3_0.__name = "BattleEnvironmentBehaviourBuff"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.SetTemplate = function(slot0, slot1)
	slot3_0.super.SetTemplate(slot0, slot1)

	slot0._buffID = slot0._tmpData.buff_id
	slot0._buffLevel = slot0._tmpData.level or 1
end

slot3_0.doBehaviour = function(slot0)
	for slot4, slot5 in ipairs(slot0._cldUnitList) do
		if slot5:IsAlive() then
			slot5:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0._buffID, slot0._buffLevel))
		end
	end

	slot3_0.super.doBehaviour(slot0)
end
