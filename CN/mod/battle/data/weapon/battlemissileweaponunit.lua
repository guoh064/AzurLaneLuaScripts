local slot2, slot0_0, slot1_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleDataFunction
slot3_0 = class("BattleMissileWeaponUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleMissileWeaponUnit = slot3_0
slot3_0.__name = "BattleMissileWeaponUnit"

slot3_0.CalculateFixedExplodePosition = function(slot0, slot1)
	return Vector3(slot0._host:GetPosition().x + (slot0._host:GetDirection() == slot1_0.UnitDir.RIGHT and 1 or -1) * slot1._range, 0, 0)
end

slot3_0.CalculateRandTargetPosition = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8
	slot3 = slot2:GetCLDZCenterPosition()
	slot4 = slot1:GetTemplate().extra_param
	slot5 = slot4.accuracy
	slot6 = 0

	if slot5 then
		slot6 = slot1:GetAttrByName(slot5)
	end

	slot7 = math.max(0, (slot4.randomOffsetX or 0) - slot6)
	slot8 = math.max(0, (slot4.randomOffsetZ or 0) - slot6)
	slot9 = slot4.offsetX or 0
	slot10 = slot4.offsetZ or 0

	if slot7 ~= 0 then
		slot7 = slot7 * (math.random() - 0.5) + slot9
	end

	if slot8 ~= 0 then
		slot8 = slot8 * (math.random() - 0.5) + slot10
	end

	return Vector3(slot3.x + slot7 + (slot4.targetOffsetX or 0), 0, slot3.z + slot8 + (slot4.targetOffsetZ or 0))
end

slot3_0.createMajorEmitter = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	return slot3_0.super.createMajorEmitter(slot0_1, slot1, slot2_1, slot3, function (slot0, slot1, slot2, slot3, slot4)
		local slot6
		slot6 = slot0_1:Spawn(slot0_1._emitBulletIDList[slot2_1], slot4, slot3_0.INTERNAL)

		slot6:SetOffsetPriority(slot3)
		slot6:SetShiftInfo(slot0, slot1)
		slot6:SetRotateInfo(nil, slot0_1:GetBaseAngle(), slot2)
		slot6:RegisterOnTheAir(slot0_1:ChoiceOntheAir(slot6))
		slot0_1:DispatchBulletEvent(slot6)
	end, nil)
end

slot3_0.ChoiceOntheAir = function(slot0, slot1_1)
	return function ()
		local slot0, slot1, slot2, slot3, slot4, slot5
		slot0 = slot1_1:GetMissileTargetPosition()
		slot1, slot2, slot3 = slot1_1:GetRotateInfo()
		slot4, slot5 = slot1_1:GetOffset()

		slot0:Add(Vector3(slot4, 0, slot5))
		slot1_1:SetExplodePosition(slot1_1:GetSpawnPosition() + Quaternion.Euler(0, slot3, 0) * pg.Tool.FilterY(slot0 - slot1_1:GetSpawnPosition()))
		slot0_0.Battle.BattleMissileFactory.CreateBulletAlert(slot1_1)
	end
end
