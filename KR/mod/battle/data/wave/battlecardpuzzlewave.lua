local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleFleetCardPuzzleCardManageComponent
slot0_0.Battle.BattleCardPuzzleWave = class("BattleCardPuzzleWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleCardPuzzleWave.__name = "BattleCardPuzzleWave"
slot3_0 = slot0_0.Battle.BattleCardPuzzleWave

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.SetWaveData = function(slot0, slot1)
	slot3_0.super.SetWaveData(slot0, slot1)

	slot0._cardID = slot0._param.card_id
	slot0._moveTo = slot0._param.move_to
	slot0._moveOP = slot0._param.move_op or slot2_0.FUNC_NAME_ADD
	slot0._op = slot0._param.shuffle or 1
end

slot3_0.DoWave = function(slot0)
	local slot2, slot4
	slot3_0.super.DoWave(slot0)

	slot2 = slot0_0.Battle.BattleDataProxy.GetInstance():GetFleetByIFF(slot1_0.FRIENDLY_CODE):GetCardPuzzleComponent()
	slot4 = slot2:GetCardPileByIndex(slot0._moveTo)

	slot4[slot0._moveOP](slot4, slot2:GenerateCard(slot0._cardID))

	if slot0._op == 1 then
		slot4:Shuffle()
	end

	slot0:doPass()
end
