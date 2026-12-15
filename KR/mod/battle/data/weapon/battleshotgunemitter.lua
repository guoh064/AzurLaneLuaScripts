local slot1, slot3, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2_0 = math
slot3 = class("BattleShotgunEmitter", slot0_0.Battle.BattleBulletEmitter)
slot0_0.Battle.BattleShotgunEmitter = slot3
slot3.__name = "BattleShotgunEmitter"

slot3.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.Battle.BattleShotgunEmitter.super.Ctor(slot0, slot1, slot2, slot3)

	slot0.PrimalIteration = slot0._nonDelayPrimalIteration
end

slot3.Fire = function(slot0, slot1, slot2, slot3)
	slot0._angleRange = slot3

	slot0_0.Battle.BattleShotgunEmitter.super.Fire(slot0, slot1, slot2)
end

slot3.GenerateBullet = function(slot0)
	local slot1, slot3
	slot1 = slot0._convertedDirBarrage[slot0._primalCounter]
	slot0._delay = slot1.Delay
	slot3 = nil

	slot0._spawnFunc(slot1.OffsetX, slot1.OffsetZ, slot0._isRandomAngle and (slot2_0.random() - 0.5) * slot2_0.random(slot0._angleRange) - slot0._angleRange / 2 or slot2_0.random(slot0._angleRange) - slot0._angleRange / 2, slot0._offsetPriority, slot0._target, slot0._primalCounter)
	slot0:Interation()
end
