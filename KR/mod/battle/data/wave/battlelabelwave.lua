local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleLabelWave = class("BattleLabelWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleLabelWave.__name = "BattleLabelWave"
slot1_0 = slot0_0.Battle.BattleLabelWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._labelData = {
		op = slot0._param.op,
		key = slot0._param.key,
		x = slot0._param.x,
		y = slot0._param.y,
		dialogue = slot0._param.dialogue,
		duration = slot0._param.duration
	}
end

slot1_0.DoWave = function(slot0)
	slot1_0.super.DoWave(slot0)
	slot0_0.Battle.BattleState.GetInstance():GetProxyByName(slot0_0.Battle.BattleDataProxy.__name):DispatchCustomWarning(slot0._labelData)
	slot0:doPass()
end
