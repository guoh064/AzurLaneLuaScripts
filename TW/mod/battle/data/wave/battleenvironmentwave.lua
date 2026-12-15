local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleEnvironmentWave = class("BattleEnvironmentWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleEnvironmentWave.__name = "BattleEnvironmentWave"
slot1_0 = slot0_0.Battle.BattleEnvironmentWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0._spawnTimerList = {}
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._sapwnData = slot1.spawn or {}
	slot0._environWarning = slot1.warning
end

slot1_0.DoWave = function(slot0)
	slot1_0.super.DoWave(slot0)

	for slot4, slot5 in ipairs(slot0._sapwnData) do
		if slot5.delay and slot5.delay > 0 then
			slot0:spawnTimer(slot5)
		else
			slot0:doSpawn(slot5)
		end
	end

	if slot0._environWarning then
		slot0_0.Battle.BattleDataProxy.GetInstance():DispatchWarning(true)
	end
end

slot1_0.doSpawn = function(slot0_1, slot1)
	slot0_0.Battle.BattleDataProxy.GetInstance():SpawnEnvironment(slot1):ConfigCallback(function ()
		slot0_1:doPass()
	end)
end

slot1_0.doPass = function(slot0)
	if slot0._environWarning then
		slot0_0.Battle.BattleDataProxy.GetInstance():DispatchWarning(false)
	end
end

slot1_0.spawnTimer = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = nil
	slot2_1 = pg.TimeMgr.GetInstance():AddBattleTimer("", 1, slot1_1.delay, function ()
		slot0_1:doSpawn(slot1_1)
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot2_1)
	end, true)
	slot0_1._spawnTimerList[slot2_1] = true
end

slot1_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0._spawnTimerList) do
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot4)
	end

	slot0._spawnTimerList = nil
end
