local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattleSubCharacterFactory", slot0_0.Battle.BattlePlayerCharacterFactory)
slot0_0.Battle.BattleSubCharacterFactory = slot1_0
slot1_0.__name = "BattleSubCharacterFactory"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.ARROW_BAR_NAME = "EnemyArrowContainer/SubArrow"
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleSubCharacter.New()
end
