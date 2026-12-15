local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleAntiAirUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleAntiAirUnit = slot1_0
slot1_0.__name = "BattleAntiAirUnit"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.TriggerBuffOnFire = function(slot0)
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ANTIAIR_FIRE_NEAR, {})
end

slot1_0.FilterTarget = function(slot0)
	local slot2
	slot2 = {}
	slot3 = slot0._host:GetIFF()
	slot4 = 1

	for slot8, slot9 in pairs(slot0._dataProxy:GetAircraftList()) do
		if slot9:GetIFF() ~= slot3 and slot9:IsVisitable() then
			slot2[slot4] = slot9
			slot4 = slot4 + 1
		end
	end

	return slot2
end

slot1_0.Spawn = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1_0.super.Spawn(slot0, slot1, slot2)

	slot3:SetDirectHitUnit(slot2)

	return slot3
end

slot1_0.TriggerBuffWhenSpawn = function(slot0, slot1)
	local slot2
	slot2 = {
		_bullet = slot1,
		bulletTag = slot1:GetExtraTag()
	}

	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_BULLET_CREATE, slot2)
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ANTIAIR_BULLET_CREATE, slot2)
end
