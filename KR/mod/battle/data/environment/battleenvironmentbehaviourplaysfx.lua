local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleEnvironmentBehaviourPlaySFX", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourPlaySFX = slot3_0
slot3_0.__name = "BattleEnvironmentBehaviourPlaySFX"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.SetTemplate = function(slot0, slot1)
	slot3_0.super.SetTemplate(slot0, slot1)

	slot0._sfx = slot0._tmpData.SFX_ID
end

slot3_0.doBehaviour = function(slot0)
	slot0_0.Battle.PlayBattleSFX(slot0._sfx)
	slot3_0.super.doBehaviour(slot0)
end
