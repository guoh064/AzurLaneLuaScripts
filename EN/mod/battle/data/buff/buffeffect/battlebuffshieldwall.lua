local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = pg.effect_offset
slot0_0.Battle.BattleBuffShieldWall = class("BattleBuffShieldWall", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffShieldWall.__name = "BattleBuffShieldWall"
slot2_0 = slot0_0.Battle.BattleBuffShieldWall

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)
end

slot2_0.SetArgs = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot13, slot14, slot3_1, slot9_1
	slot3_1 = slot0_1._tempData.arg_list
	slot0_1._buffID = slot2:GetID()
	slot0_1._dir = slot1:GetDirection()
	slot0_1._count = slot3_1.count
	slot0_1._bulletType = slot3_1.bulletType or slot0_0.Battle.BattleConst.BulletType.CANNON
	slot0_1._doWhenHit = slot3_1.do_when_hit
	slot0_1._unit = slot1
	slot0_1._dataProxy = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot0_1._centerPos = slot1:GetPosition()
	slot0_1._startTime = pg.TimeMgr.GetInstance():GetCombatTime()

	slot4 = function(slot0)
		return slot0_1:onWallCld(slot0)
	end

	slot5 = slot1:GetTemplate().scale / 50
	slot6 = slot3_1.cld_list[1]
	slot7 = slot6.box
	slot8 = Clone(slot6.offset)

	if slot1:GetDirection() == slot0_0.Battle.BattleConst.UnitDir.LEFT then
		slot8[1] = -slot8[1] * slot5
	else
		slot8[1] = slot8[1] * slot5
	end

	slot0_1._wall = slot0_1._dataProxy:SpawnWall(slot0_1, slot4, slot7, slot8)
	slot9_1 = nil
	slot10 = slot1_0[slot3_1.effect]

	if slot10 then
		slot13 = slot1:GetTemplate().fx_container[slot10.container_index]
		slot14 = Vector3(slot13[1], slot13[2], slot13[3])

		slot14:Add(Vector3(slot10.offset[1], slot10.offset[2], slot10.offset[3]))

		slot9_1 = slot14
	end

	if slot9_1 then
		slot0_1._centerPosFun = function(slot0)
			local slot1
			slot1 = nil
			slot1 = slot3_1.centerPosFun(slot0):Add(slot9_1)
			slot1.x = slot1.x * slot0_1._dir

			return slot1
		end
	else
		slot0_1._centerPosFun = slot3_1.centerPosFun
	end

	slot0_1._currentTimeCount = 0

	if slot3_1.effect then
		slot0_1._effectIndex = "BattleBuffShieldWall" .. slot0_1._buffID .. slot0_1._tempData.id
		slot11 = nil
		slot0_1._unit = slot1
		slot0_1._evtData = {
			effect = slot3_1.effect,
			posFun = (not slot9_1 or function (slot0)
				local slot1
				slot1 = nil

				return slot3_1.centerPosFun(slot0):Add(slot9_1)
			end) and slot3_1.centerPosFun,
			index = slot0_1._effectIndex,
			rotationFun = slot3_1.rotationFun
		}

		slot1:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.ADD_EFFECT, slot0_1._evtData))
	end
end

slot2_0.onStack = function(slot0, slot1, slot2)
	slot0._count = slot0._tempData.arg_list.count

	slot0._unit:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.ADD_EFFECT, slot0._evtData))
end

slot2_0.onUpdate = function(slot0, slot1, slot2, slot3)
	slot4 = slot1:GetPosition()
	slot5 = slot1:GetTemplate().scale * 0.02
	slot6 = slot3.timeStamp

	if slot0._centerPosFun then
		slot0._currentTimeCount = slot6 - slot0._startTime
		slot4 = slot0._centerPosFun(slot0._currentTimeCount):Mul(slot5):Add(slot4)
	end

	slot0._centerPos = slot4
end

slot2_0.onWallCld = function(slot0, slot1)
	if not slot1:GetIgnoreShield() and slot1:GetType() == slot0._bulletType and slot0._count > 0 then
		if slot0._doWhenHit == "intercept" then
			slot1:Intercepted()
			slot0._dataProxy:RemoveBulletUnit(slot1:GetUniqueID())

			slot0._count = slot0._count - 1
		elseif slot0._doWhenHit == "reflect" and slot0:GetIFF() ~= slot1:GetIFF() then
			slot1:Reflected()

			slot0._count = slot0._count - 1
		end

		if slot0._count <= 0 then
			slot0:Deactive()
		end
	end

	return slot0._count > 0
end

slot2_0.GetIFF = function(slot0)
	return slot0._unit:GetIFF()
end

slot2_0.GetPosition = function(slot0)
	return slot0._centerPos
end

slot2_0.IsWallActive = function(slot0)
	return slot0._count > 0
end

slot2_0.Deactive = function(slot0)
	if slot0._effectIndex then
		slot0._unit:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.DEACTIVE_EFFECT, {
			index = slot0._effectIndex
		}))
	end

	if slot0._unit:IsAlive() then
		slot0._unit:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_SHIELD_BROKEN, {
			shieldBuffID = slot0._buffID
		})
	end
end

slot2_0.Clear = function(slot0)
	if slot0._effectIndex then
		slot0._unit:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CANCEL_EFFECT, {
			index = slot0._effectIndex
		}))
	end

	slot0._dataProxy:RemoveWall(slot0._wall:GetUniqueID())
end
