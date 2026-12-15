local slot0_0
slot0_0 = class("ShipSkill", import(".BaseVO"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.id = slot1.skill_id or slot1.id
	slot0.configId = slot0.id
	slot0.level = slot1.skill_lv or slot1.lv or slot1.level
	slot0.exp = slot1.skill_exp or slot1.exp
	slot0.maxLevel = slot0:getConfig("max_level")
	slot0.buff = pg.buffCfg["buff_" .. slot0.id]
	slot0.shipId = slot2
end

slot0_0.AddExp = function(slot0, slot1)
	local slot3, slot4
	if slot0:IsMaxLevel() then
		return
	end

	slot2 = slot0:GetMaxLevel()
	slot3 = slot1 + slot0.exp
	slot4 = slot0.level

	while pg.skill_need_exp[slot4].exp <= slot3 do
		slot3 = slot3 - pg.skill_need_exp[slot4].exp
		slot4 = slot4 + 1

		if slot4 == slot2 then
			slot3 = 0

			break
		end
	end

	slot0.level = slot4
	slot0.exp = slot3
end

slot0_0.GetExp = function(slot0)
	return slot0.exp
end

slot0_0.bindConfigTable = function(slot0)
	return pg.skill_data_template
end

slot0_0.GetMaxLevel = function(slot0)
	return slot0.maxLevel
end

slot0_0.WillReachMaxLevel = function(slot0)
	return slot0.level == slot0.maxLevel - 1
end

slot0_0.IsMaxLevel = function(slot0)
	return slot0.maxLevel <= slot0.level
end

slot0_0.GetNextLevelExp = function(slot0)
	return getConfigFromLevel1(pg.skill_need_exp, slot0.level).exp
end

slot0_0.StaticGetNextLevelExp = function(slot0)
	return getConfigFromLevel1(pg.skill_need_exp, slot0).exp
end

slot0_0.GetName = function(slot0)
	return getSkillName(slot0:GetDisplayId())
end

slot0_0.GetDesc = function(slot0)
	return getSkillDesc(slot0:GetDisplayId(), slot0.level)
end

slot0_0.GetTacticsDesc = function(slot0)
	return Student.getSkillDesc(slot0:GetDisplayId(), slot0.level)
end

slot0_0.GetIcon = function(slot0)
	local slot1
	slot1 = slot0:GetDisplayId()

	if slot1 ~= slot0.id then
		return pg.buffCfg["buff_" .. slot1].icon
	else
		return slot0.buff.icon
	end
end

slot0_0.GetColorType = function(slot0)
	local slot1
	slot1 = slot0:GetDisplayId()

	if slot1 ~= slot0.id then
		return slot0_0.bindConfigTable()[slot1].type
	else
		return slot0:getConfig("type")
	end
end

slot0_0.GetDisplayId = function(slot0)
	local slot1
	slot1 = getProxy(BayProxy):RawGetShipById(slot0.shipId)

	return slot1 and slot1:RemapSkillId(slot0.id) or slot0.id
end

return slot0_0
