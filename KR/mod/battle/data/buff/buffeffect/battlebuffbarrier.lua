local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = pg.effect_offset
slot0_0.Battle.BattleBuffBarrier = class("BattleBuffBarrier", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffBarrier.__name = "BattleBuffBarrier"
slot2_0 = slot0_0.Battle.BattleBuffBarrier

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)
end

slot2_0.SetArgs = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot0_1._tempData.arg_list
	slot0_1._durability = slot3.durability
	slot0_1._dir = slot1:GetDirection()
	slot0_1._unit = slot1
	slot0_1._dataProxy = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot0_1._centerPos = slot1:GetPosition()

	slot4 = function(slot0)
		slot0_1._dataProxy:HandleDamage(slot0, slot0_1._unit)
		slot0:Intercepted()
		slot0_1._dataProxy:RemoveBulletUnit(slot0:GetUniqueID())
	end

	slot5 = slot3.cld_data
	slot6 = slot5.box
	slot7 = Clone(slot5.offset)

	if slot1:GetDirection() == slot0_0.Battle.BattleConst.UnitDir.LEFT then
		slot7[1] = -slot7[1]
	end

	slot0_1._wall = slot0_1._dataProxy:SpawnWall(slot0_1, slot4, slot6, slot7)
end

slot2_0.onUpdate = function(slot0, slot1, slot2, slot3)
	slot4 = slot3.timeStamp
	slot0._centerPos = slot1:GetPosition()
end

slot2_0.onTakeDamage = function(slot0, slot1, slot2, slot3)
	if slot0:damageCheck(slot3) then
		slot0._durability = slot0._durability - slot3.damage

		if slot0._durability > 0 then
			slot3.damage = 0
		else
			slot3.damage = -slot0._durability

			slot2:SetToCancel()
		end
	end
end

slot2_0.onAttach = function(slot0, slot1, slot2, slot3)
	if slot0._unit:IsBoss() then
		slot0._unit:BarrierStateChange(slot0._durability, slot2:GetDuration())
	end
end

slot2_0.onRemove = function(slot0, slot1, slot2, slot3)
	if slot0._unit:IsBoss() then
		slot0._unit:BarrierStateChange(0)
	end
end

slot2_0.GetIFF = function(slot0)
	return slot0._unit:GetIFF()
end

slot2_0.GetPosition = function(slot0)
	return slot0._centerPos
end

slot2_0.IsWallActive = function(slot0)
	return slot0._durability > 0
end
