local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleClearWave = class("BattleClearWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleClearWave.__name = "BattleClearWave"
slot1_0 = slot0_0.Battle.BattleClearWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.DoWave = function(slot0)
	local slot1, slot2, slot3
	slot1_0.super.DoWave(slot0)

	slot1 = slot0_0.Battle.BattleState.GetInstance()
	slot2 = slot1:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)
	slot3 = slot1:GetMediatorByName(slot0_0.Battle.BattleSceneMediator.__name)

	slot2:KillAllAircraft()
	slot2:KillSubmarineByIFF(slot0_0.Battle.BattleConfig.FOE_CODE)
	slot3:AllBulletNeutralize()
	slot0:doPass()
end
