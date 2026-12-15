local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffAntiSubMine", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffAntiSubMine = slot1_0
slot1_0.__name = "BattleBuffAntiSubMine"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.onAttach = function(slot0, slot1)
	slot1:InitOxygen()
	slot1:ChangeOxygenState(slot0_0.Battle.OxyState.STATE_DEEP_MINE)
end
