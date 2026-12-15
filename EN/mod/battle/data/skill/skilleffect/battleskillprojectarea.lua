local slot2, slot3, slot0_0, slot1_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3 = slot0_0.Battle.BattleEvent
slot4_0 = class("BattleSkillProjectArea", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillProjectArea = slot4_0
slot4_0.__name = "BattleSkillProjectArea"

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1, lv)

	slot0._posX = slot0._tempData.arg_list.offset_x
	slot0._posZ = slot0._tempData.arg_list.offset_z
	slot0._width = slot0._tempData.arg_list.width
	slot0._height = slot0._tempData.arg_list.height
	slot0._lifeTime = slot0._tempData.arg_list.life_time
	slot0._fx = slot0._tempData.arg_list.effect
	slot0._expendDuration = slot0._tempData.arg_list.expend_duration
	slot0._widthSpeed = slot0._tempData.arg_list.width_expend_speed
	slot0._heightSpeed = slot0._tempData.arg_list.height_expend_speed
	slot0._buffID = slot0._tempData.arg_list.cld_buff_id
end

slot4_0.DoDataEffect = function(slot0, slot1)
	slot0:doSpawnAOE(slot1)
end

slot4_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doSpawnAOE(slot1)
end

slot4_0.doSpawnAOE = function(slot0_1, slot1)
	local slot5, slot7, slot8, slot2_1
	slot2_1 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot5 = slot1:GetPosition()
	slot7 = slot2_1:SpawnLastingCubeArea(slot1_0.AOEField.SURFACE, slot1:GetIFF(), Vector3(slot5.x + slot0_1._posX, 0, slot5.z + slot0_1._posZ), slot0_1._width, slot0_1._height, slot0_1._lifeTime, function (slot0)
		for slot4, slot5 in ipairs(slot0) do
			if slot5.Active then
				slot2_1:GetUnitList()[slot5.UID]:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_1._buffID), true)
			end
		end
	end, function (slot0)
		if slot0.Active then
			slot2_1:GetUnitList()[slot0.UID]:RemoveBuff(slot0_1._buffID, true)
		end
	end, true, slot0_1._fx, nil)

	if slot0_1._expendDuration > 0 then
		slot8 = slot0_0.Battle.BattleAOEScaleableComponent.New(slot7)

		slot8:SetReferenceUnit(slot1)
		slot8:ConfigData(slot8.EXPEND, {
			expendDuration = slot0_1._expendDuration,
			widthSpeed = slot0_1._widthSpeed,
			heightSpeed = slot0_1._heightSpeed
		})
	end
end
