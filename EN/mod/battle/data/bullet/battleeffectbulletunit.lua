local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleEffectBulletUnit", slot0_0.Battle.BattleBulletUnit)
slot0_0.Battle.BattleEffectBulletUnit = slot1_0
slot1_0.__name = "BattleEffectBulletUnit"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)
end

slot1_0.Update = function(slot0, slot1)
	slot1_0.super.Update(slot0, slot1)

	if slot0._flare then
		slot0._flare:SetPosition(pg.Tool.FilterY(slot0:GetPosition():Clone()))
	end
end

slot1_0.IsFlare = function(slot0)
	return slot0:GetTemplate().attach_buff[1].flare
end

slot1_0.OutRange = function(slot0)
	slot1_0.super.OutRange(slot0)

	if slot0._flare then
		slot0._flare:SetActiveFlag(false)

		slot0._flare = nil
	end
end

slot1_0.spawnArea = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot7, slot8, slot9, slot5_1, slot6_1
	slot2 = slot0_1:GetTemplate()
	slot3 = slot2.hit_type
	slot4 = slot2.attach_buff[1]
	slot5_1 = slot4.buff_id
	slot6_1 = slot4.buff_level
	slot6_1 = slot6_1 or 1

	slot7 = function(slot0)
		for slot4, slot5 in ipairs(slot0) do
			if slot5.Active then
				slot0_1._battleProxy:GetUnitList()[slot5.UID]:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot5_1, slot6_1), true)
			end
		end
	end

	slot8 = function(slot0)
		if slot0.Active then
			slot0_1._battleProxy:GetUnitList()[slot0.UID]:RemoveBuff(slot5_1, true)
		end
	end

	time = slot3.time
	slot9 = nil
	slot9 = (not slot2.extra_param.ellipse_range or slot0_1._battleProxy:SpawnLastingEllipseArea(slot0_1:GetEffectField(), slot0_1:GetIFF(), pg.Tool.FilterY(slot0_1:GetPosition():Clone()), slot3.range, slot2.extra_param.ellipse_range, time, slot7, slot8, slot4.friendly, slot4.effect_id)) and slot0_1._battleProxy:SpawnLastingColumnArea(slot0_1:GetEffectField(), slot0_1:GetIFF(), pg.Tool.FilterY(slot0_1:GetPosition():Clone()), slot3.range, time, slot7, slot8, slot4.friendly, slot4.effect_id)

	if slot1 then
		slot0_1._flare = slot9
	end

	slot9:SetSource(slot9.SOURCE_BULLET_9)

	return slot9
end

slot1_0.GetExplodePostion = function(slot0)
	return slot0._explodePos
end

slot1_0.SetExplodePosition = function(slot0, slot1)
	slot0._explodePos = slot1
end
