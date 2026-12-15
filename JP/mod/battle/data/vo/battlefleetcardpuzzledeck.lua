local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot0_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleCardPuzzleEvent
slot4 = slot0_0.Battle.BattleFormulas
slot5 = slot0_0.Battle.BattleConst
slot6 = slot0_0.Battle.BattleConfig
slot7 = slot0_0.Battle.BattleAttr
slot8 = slot0_0.Battle.BattleDataFunction
slot9 = slot0_0.Battle.BattleAttr
slot10 = class("BattleFleetCardPuzzleDeck")
slot0_0.Battle.BattleFleetCardPuzzleDeck = slot10
slot10.__name = "BattleFleetCardPuzzleDeck"
slot10.OP_ADD_TO = "add"
slot10.OP_SHUFFLE_TO = "shuffle"
slot10.NOT_INIT_SHUFFLE = 0

slot10.Ctor = function(slot0, slot1, slot2)
	slot0._cardPuzzleComponent = slot1
	slot0._indexID = slot2

	slot0:init()
end

slot10.GetIndexID = function(slot0)
	return slot0._indexID
end

slot10.Dispose = function(slot0)
end

slot10.GetCardList = function(slot0)
	return slot0._cardList
end

slot10.init = function(slot0)
	slot0._cardList = {}

	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)
	slot0_0.Battle.BattleFleetCardPuzzleCardManageComponent.AttachCardManager(slot0)
end
