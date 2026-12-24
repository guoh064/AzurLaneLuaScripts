local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattleBulletEvent
slot4_0 = slot0_0.Battle.BattleFormulas
slot0_0.Battle.BattleShrapnelBulletUnit = class("BattleShrapnelBulletUnit", slot0_0.Battle.BattleBulletUnit)
slot0_0.Battle.BattleShrapnelBulletUnit.__name = "BattleShrapnelBulletUnit"
slot5_0 = slot0_0.Battle.BattleShrapnelBulletUnit
slot5_0.STATE_NORMAL = "normal"
slot5_0.STATE_SPLIT = "split"
slot5_0.STATE_SPIN = "spin"
slot5_0.STATE_FINAL_SPLIT = "final_split"
slot5_0.STATE_EXPIRE = "expire"
slot5_0.STATE_PRIORITY = {
	[slot5_0.STATE_EXPIRE] = 5,
	[slot5_0.STATE_FINAL_SPLIT] = 4,
	[slot5_0.STATE_SPLIT] = 3,
	[slot5_0.STATE_SPIN] = 2,
	[slot5_0.STATE_NORMAL] = 1
}

slot5_0.Ctor = function(slot0, slot1, slot2)
	slot5_0.super.Ctor(slot0, slot1, slot2)

	slot0._splitCount = 0
	slot0._cacheEmitter = {}

	slot0:ChangeShrapnelState(slot0.STATE_NORMAL)
end

slot5_0.Hit = function(slot0, slot1, slot2)
	if slot0:GetTemplate().extra_param.rangeAA then
		return
	end

	slot5_0.super.Hit(slot0, slot1, slot2)

	slot0._pierceCount = slot0._pierceCount - 1
end

slot5_0.SplitFinishCount = function(slot0)
	slot0._splitCount = slot0._splitCount + 1
end

slot5_0.IsAllSplitFinish = function(slot0)
	return slot0._splitCount >= #slot0._tempData.extra_param.shrapnel
end

slot5_0.SetTemplateData = function(slot0, slot1)
	slot5_0.super.SetTemplateData(slot0, slot1)

	slot0._outbound = slot0._tempData.out_bound
end

slot5_0.GetOutBound = function(slot0)
	return slot0._outbound
end

slot5_0.Update = function(slot0, slot1)
	local slot2
	if slot0._startCount == nil and slot0._outbound == slot2_0.BulletOutBound.SHIFT_SPLIT then
		slot0._startCount = slot1
	end

	if slot0._outbound == slot2_0.BulletOutBound.SHIFT_SPLIT then
		if slot0._startCount == nil then
			slot0._startCount = slot1
		elseif slot1_0.BULLET_SPLIT_SHIFT_DELAY < slot1 - slot0._startCount then
			slot0._outbound = slot2_0.BulletOutBound.SPLIT
		end
	end

	if slot0._currentState == slot5_0.STATE_NORMAL then
		slot2 = slot0._verticalSpeed

		slot5_0.super.Update(slot0, slot1)

		if slot2 ~= 0 and slot2 * slot0._verticalSpeed < 0 then
			slot0:ChangeShrapnelState(slot5_0.STATE_SPLIT)
		end
	elseif slot0._currentState == slot5_0.STATE_SPIN and (not slot0._tempData.extra_param.lastTime or slot0._tempData.extra_param.lastTime < slot1 - slot0._spinStartTime) then
		slot0:ChangeShrapnelState(slot5_0.STATE_SPLIT)
	end
end

slot5_0.ChangeShrapnelState = function(slot0, slot1)
	local slot2
	if slot0._disposed then
		return
	end

	slot2 = slot5_0.STATE_PRIORITY[slot0._currentState]

	if slot2 and slot5_0.STATE_PRIORITY[slot1] <= slot2 then
		return
	end

	slot0._currentState = slot1

	if slot0._currentState == slot5_0.STATE_SPIN then
		slot0._spinStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	elseif slot0._currentState == slot5_0.STATE_SPLIT then
		slot0:DispatchEvent(slot0_0.Event.New(slot3_0.SPLIT, {}))
	end
end

slot5_0.IsOutRange = function(slot0, slot1)
	if slot0._currentState == slot5_0.STATE_NORMAL then
		return slot5_0.super.IsOutRange(slot0, slot1)
	else
		return false
	end
end

slot5_0.SetSrcHost = function(slot0, slot1)
	slot0._srcHost = slot1
end

slot5_0.GetSrcHost = function(slot0)
	return slot0._srcHost
end

slot5_0.GetShrapnelParam = function(slot0)
	return slot0._tempData.extra_param
end

slot5_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot5_0.SetSpawnPosition = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot10, slot11
	slot2 = slot0:GetTemplate().extra_param
	slot3 = slot1

	if slot2.directHit then
		slot3 = Clone(slot0._explodePos)
	end

	slot5_0.super.SetSpawnPosition(slot0, slot3)

	slot5 = Vector3.Distance(pg.Tool.FilterY(slot0._spawnPos), pg.Tool.FilterY(slot0._explodePos))

	if slot2.flare then
		slot7 = slot0_0.Battle.BattleDataFunction.GetBulletTmpDataFromID(slot2.shrapnel[1].bullet_ID)
		slot10 = 0.5 * math.abs(slot7.extra_param.gravity or -0.0005) * (slot7.hit_type.time * slot1_0.calcFPS)^2 - slot0._spawnPos.y
		slot0._convertedVelocity = math.sqrt(-0.5 * slot0._gravity * slot5 * slot5 / slot10)
		slot11 = slot5 / slot0._convertedVelocity
		slot0._verticalSpeed = slot10 / slot11 - 0.5 * slot0._gravity * slot11
	elseif slot2.rangeAA then
		slot6 = slot1_0.AircraftHeight - slot0._spawnPos.y
		slot7 = 0.5 * slot0._gravity
		slot0._velocity = math.sqrt(-slot7 * slot5 * slot5 / slot6)
		slot8 = slot5 / slot0._velocity
		slot0._verticalSpeed = slot6 / slot8 - slot7 * slot8
		slot0._velocity = slot4_0.ConvertBulletDataSpeed(slot0._velocity)
	elseif slot0._convertedVelocity ~= 0 and slot0._explodePos.y ~= slot0._spawnPos.y then
		slot6 = slot5 / slot0._convertedVelocity
		slot0._verticalSpeed = slot2.launchVrtSpeed or (slot0._explodePos.y - slot0._spawnPos.y) / slot6 - 0.5 * slot0._gravity * slot6
	end
end

slot5_0.GetExplodePostion = function(slot0)
	return slot0._explodePos
end

slot5_0.SetExplodePosition = function(slot0, slot1)
	slot0._explodePos = Clone(slot1)
	slot0._explodePos.y = slot1_0.BombDetonateHeight
end

slot5_0.CacheChildEimtter = function(slot0, slot1)
	table.insert(slot0._cacheEmitter, slot1)
end

slot5_0.interruptChildEmitter = function(slot0)
	for slot4, slot5 in ipairs(slot0._cacheEmitter) do
		slot5:Destroy()
	end
end

slot5_0.Dispose = function(slot0)
	slot0:interruptChildEmitter()

	slot0._cacheEmitter = nil

	slot5_0.super.Dispose(slot0)
end
