slot0 = class("BattleGateCardPuzzle")
ys.Battle.BattleGateCardPuzzle = slot0
slot0.__name = "BattleGateCardPuzzle"

slot0.Entrance = function(slot0, slot1_1)
	local slot3, slot2_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2_1 = slot0.combatID
	slot3 = ys.Battle.BattleDataFunction.GetPuzzleDungeonTemplate(slot2_1)
	slot4_1 = slot3.dungeon_id
	slot5_1 = {
		CardPuzzleShip.New({
			configId = slot3.scout_id
		}),
		CardPuzzleShip.New({
			configId = slot3.main_id
		})
	}
	slot6_1 = slot3.deck
	slot7_1 = {}

	for slot11, slot12 in ipairs(slot3.relic) do
		table.insert(slot7_1, CardPuzzleGift.New({
			configId = slot12
		}))
	end

	(function (slot0)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			hp = 1,
			cardPuzzleFleet = slot5_1,
			prefabFleet = {},
			cards = slot6_1,
			relics = slot7_1,
			stageId = slot4_1,
			system = SYSTEM_CARDPUZZLE,
			puzzleCombatID = slot2_1
		})
	end)()
end

slot0.Exit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.statistics._battleScore

	if ys.Battle.BattleConst.BattleScore.S <= slot2 then
		slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CARD_PUZZLE)

		slot1:sendNotification(GAME.ACT_CARD_PUZZLE, {
			cmd = 1,
			activity_id = slot3 and slot3.id,
			arg1 = slot0.puzzleCombatID
		})
	end

	slot1:sendNotification(GAME.FINISH_STAGE_DONE, {
		system = SYSTEM_CARDPUZZLE,
		score = slot2
	})
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot2, slot3, slot11
	slot1 = {}
	slot2 = {}
	slot3 = ys.Battle.BattleResourceManager.GetInstance()

	for slot8, slot9 in ipairs(slot0.cards) do
		slot11 = ys.Battle.BattleDataFunction.GetCardRes(ys.Battle.BattleDataFunction.GetPuzzleCardDataTemplate(slot9).effect[1])

		for slot15, slot16 in ipairs(slot11) do
			table.insert(slot11, slot16)
		end
	end

	for slot8, slot9 in ipairs(slot0.cardPuzzleFleet) do
		slot11 = ys.Battle.BattleDataFunction.GetPuzzleShipDataTemplate(slot9:getConfig("id"))

		table.insert(slot2, slot11.skin_id)
		table.insert(slot1, slot3.GetShipResource(slot11.id, slot11.skin_id, true))
	end

	table.insert(slot1, slot3.GetUIPath("CardTowerCardCombat"))
	table.insert(slot1, slot3.GetFXPath("kapai_weizhi"))

	return slot1, slot2
end

return slot0
