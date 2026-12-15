local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleGuideWave = class("BattleGuideWave", slot0.Battle.BattleWaveInfo)
slot0.Battle.BattleGuideWave.__name = "BattleGuideWave"
slot1_0 = slot0.Battle.BattleGuideWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._guideType = slot0._param.type or 0
	slot0._guideStep = slot0._param.id
	slot0._event = slot0._param.event
end

slot1_0.DoWave = function(slot0_1)
	slot1_0.super.DoWave(slot0_1)

	if not pg.NewGuideMgr.ENABLE_GUIDE then
		slot0_1:doPass()
	elseif slot0_1._guideType == 1 and pg.SeriesGuideMgr.GetInstance():isEnd() then
		slot0_1:doFail()
	else
		pg.NewGuideMgr.GetInstance():Play(slot0_1._guideStep, {
			slot0_1._event
		}, function ()
			slot0_1:doPass()
		end)
	end
end
