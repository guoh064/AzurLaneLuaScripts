local slot1, slot2, slot3, slot4, slot5, slot6, slot8, slot10, slot11, slot0_0, slot7_0, slot9_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleCardPuzzleEvent
slot4 = slot0_0.Battle.BattleFormulas
slot5 = slot0_0.Battle.BattleConst
slot6 = slot0_0.Battle.BattleConfig
slot7_0 = slot0_0.Battle.BattleCardPuzzleConfig
slot8 = slot0_0.Battle.BattleAttr
slot9_0 = slot0_0.Battle.BattleDataFunction
slot10 = slot0_0.Battle.BattleAttr
slot11 = class("BattleFleetCardPuzzleMoveDeck")
slot0_0.Battle.BattleFleetCardPuzzleMoveDeck = slot11
slot11.__name = "BattleFleetCardPuzzleMoveDeck"

slot11.Ctor = function(slot0, slot1, slot2)
	slot0._cardPuzzleComponent = slot1
	slot0._indexID = slot2

	slot0:init()
end

slot11.CustomConfig = function(slot0, slot1)
	slot0._generateRate = slot9_0.GetPuzzleDungeonTemplate(slot1).move_recovery
end

slot11.GetIndexID = function(slot0)
	return slot0._indexID
end

slot11.Dispose = function(slot0)
end

slot11.GetCardList = function(slot0)
	return slot0._moveCardList
end

slot11.Update = function(slot0, slot1)
	slot0:update(slot1)
end

slot11.init = function(slot0)
	slot0._moveCardList = {}

	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)
	slot0_0.Battle.BattleFleetCardPuzzleCardManageComponent.AttachCardManager(slot0)

	slot0._attrManager = slot0._cardPuzzleComponent:GetAttrManager()
	slot0._generateRate = slot7_0.moveCardGenerateSpeedPerSecond
	slot0._maxMoveCard = slot7_0.BASE_MAX_MOVE
	slot0._generating = 0

	slot0:updateTimeStamp()
end

slot11.updateTimeStamp = function(slot0)
	slot0._lastUpdateTimeStamp = pg.TimeMgr.GetInstance():GetCombatTime()
end

slot11.update = function(slot0, slot1)
	if slot0:GetLength() < slot0._maxMoveCard + slot0._attrManager:GetCurrent("MoveExtra") then
		slot0._generating = (slot1 - slot0._lastUpdateTimeStamp) * slot0._generateRate + slot0._generating
	end

	slot0:updateTimeStamp()
end

slot11.GetGeneratePorcess = function(slot0)
	return slot0._generating
end

slot11.TryPlayTopMoveCard = function(slot0)
	local slot1
	slot1 = slot0:GetLength()

	if slot1 > 0 then
		return slot0:GetCardList()[slot1]
	end
end

slot11.RestartGenrate = function(slot0)
	slot0._generating = 0
end
