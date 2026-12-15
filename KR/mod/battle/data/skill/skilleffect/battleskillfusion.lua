local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleAttr
slot2_0 = slot0_0.Battle.BattleTargetChoise
slot0_0.Battle.BattleSkillFusion = class("BattleSkillFusion", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillFusion.__name = "BattleSkillFusion"
slot3_0 = slot0_0.Battle.BattleSkillFusion
slot3_0.FREEZE_POS = {
	Vector3(-10000, 0, 58),
	[-1] = Vector3(10000, 0, 58)
}

slot3_0.Ctor = function(slot0, slot1, slot2)
	slot3_0.super.Ctor(slot0, slot1, slot2)

	slot0._fusionUnitTempID = slot0._tempData.arg_list.fusion_id
	slot0._fusionUnitSkinID = slot0._tempData.arg_list.ship_skin_id
	slot0._elementTagList = slot0._tempData.arg_list.element_tag_list
	slot0._attrInheritList = slot0._tempData.arg_list.attr_inherit_list
	slot0._fusionUnitEquipmentList = {}

	for slot6, slot7 in ipairs(slot0._tempData.arg_list.weapon_id_list) do
		table.insert(slot0._fusionUnitEquipmentList, {
			id = slot7,
			equipment = {
				weapon_id = {
					slot7
				}
			}
		})
	end

	slot0._fusionUnitSkillList = {}

	for slot6, slot7 in ipairs(slot0._tempData.arg_list.buff_list) do
		table.insert(slot0._fusionUnitSkillList, {
			id = slot7,
			level = slot0._level
		})
	end

	slot0._duration = slot0._tempData.arg_list.duration
end

slot3_0.DoDataEffect = function(slot0, slot1, slot2)
	slot0:doFusion(slot1)
end

slot3_0.DoDataEffectWithoutTarget = function(slot0, slot1, slot2)
	slot0:doFusion(slot1)
end

slot3_0.doFusion = function(slot0_1, slot1_1)
	local slot2, slot4, slot8, slot3_1, slot5_1, slot7_1, slot9_1
	slot2 = slot2_0.TargetAllHelp(slot1_1)
	slot3_1 = slot2_0.TargetShipTag(slot1_1, {
		ship_tag_list = slot0_1._elementTagList
	}, slot2)
	slot4 = {}

	for slot8, slot9_1 in ipairs(Ship.PROPERTIES) do
		slot4[slot9_1] = 1
	end

	slot5_1 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot7_1 = slot5_1:SpawnFusionUnit(slot1_1, {
		shipGS = 1,
		name = "123",
		id = slot1_1.id,
		tmpID = slot0_1._fusionUnitTempID,
		skinId = slot0_1._fusionUnitSkinID,
		level = slot1_0.GetCurrent(slot1_1, "formulaLevel"),
		equipment = slot0_1._fusionUnitEquipmentList,
		properties = slot4,
		baseProperties = slot4,
		proficiency = {
			1,
			1,
			1
		},
		rarity = slot1_1:GetRarity(),
		intimacy = slot1_1:GetIntimacy(),
		skills = slot0_1._fusionUnitSkillList,
		baseList = {
			1,
			1,
			1
		},
		preloasList = {
			0,
			0,
			0
		}
	}, slot3_1, slot0_1._attrInheritList)
	slot8 = slot7_1:GetHP()
	slot9_1 = {}

	for slot13, slot14 in ipairs(slot3_1) do
		if slot14:IsMainFleetUnit() then
			slot9_1[slot14] = Clone(slot14:GetPosition())
		end

		slot5_1:FreezeUnit(slot14)
		slot14:SetPosition(slot3_0.FREEZE_POS[slot14:GetIFF()])
	end

	if slot1_1:IsMainFleetUnit() then
		slot9_1[slot1_1] = Clone(slot1_1:GetPosition())
	end

	slot5_1:FreezeUnit(slot1_1)
	slot1_1:SetPosition(slot3_0.FREEZE_POS[slot1_1:GetIFF()])

	slot0_1._fusionTimer = nil
	slot0_1._fusionTimer = pg.TimeMgr.GetInstance():AddBattleTimer("fusionSkillTimer", 0, slot0_1._duration, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5
		slot0, slot1 = slot7_1:GetHP()
		slot2 = slot1 - slot0
		slot3 = 0
		slot4 = slot7_1:GetPosition()
		slot5 = slot7_1:GetAttrByName("hpProvideRate")

		if slot1_1:IsMainFleetUnit() then
			slot1_1:SetPosition(slot9_1[slot1_1])
		else
			slot1_1:SetPosition(Clone(slot4))
		end

		slot3 = math.floor(slot2 * slot5[slot1_1:GetAttrByName("id")])

		slot5_1:HandleDirectDamage(slot1_1, slot3)
		slot5_1:ActiveFreezeUnit(slot1_1)

		for slot9, slot10 in ipairs(slot3_1) do
			if slot10:IsMainFleetUnit() then
				slot10:SetPosition(slot9_1[slot10])
			else
				slot10:SetPosition(Clone(slot4))
			end

			slot5_1:HandleDirectDamage(slot10, math.floor(slot2 * slot5[slot10:GetAttrByName("id")]))
			slot5_1:ActiveFreezeUnit(slot10)
		end

		slot5_1:DefusionUnit(slot7_1)
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._fusionTimer)
	end, true)
end

slot3_0.Clear = function(slot0)
	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._fusionTimer)
	slot3_0.super.Clear(slot0)
end
