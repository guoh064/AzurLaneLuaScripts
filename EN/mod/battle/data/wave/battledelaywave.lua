local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleDelayWave = class("BattleDelayWave", slot0.Battle.BattleWaveInfo)
slot0.Battle.BattleDelayWave.__name = "BattleDelayWave"
slot1_0 = slot0.Battle.BattleDelayWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._duration = slot0._param.timeout
end

slot1_0.DoWave = function(slot0_1)
	local slot1_1
	slot1_0.super.DoWave(slot0_1)

	slot1_1 = nil
	slot1_1 = pg.TimeMgr.GetInstance():AddBattleTimer("delayWave", 1, slot0_1._duration, function ()
		slot0_1:doPass()
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot1_1)
	end, true)
end
