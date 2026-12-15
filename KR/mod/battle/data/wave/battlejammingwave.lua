local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleJammingWave = class("BattleJammingWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleJammingWave.__name = "BattleJammingWave"
slot1_0 = slot0_0.Battle.BattleJammingWave
slot1_0.JAMMING_ENGAGE = 1
slot1_0.JAMMING_DODGE = 2

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.DoWave = function(slot0)
	local slot1, slot3
	slot1_0.super.DoWave(slot0)

	slot1 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot3 = slot1:GetInitData().KizunaJamming

	if slot3 and table.contains(slot3, slot1_0.JAMMING_ENGAGE) then
		slot1:KizunaJamming()
	end

	slot0:doFinish()
end
