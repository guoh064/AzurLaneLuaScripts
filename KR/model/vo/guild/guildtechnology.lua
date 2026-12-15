local slot0_0
slot0_0 = class("GuildTechnology", import("..BaseVO"))
slot0_0.UPGRADE_TYPE_SELF = 1
slot0_0.UPGRADE_TYPE_PUBLIC = 2

slot0_0.Ctor = function(slot0, slot1)
	slot0:Update(slot0:bindConfigTable().get_id_list_by_group[slot1.id][1], slot1)
end

slot0_0.Update = function(slot0, slot1, slot2)
	slot0.group = slot2

	if slot0.group:GuildMemberCntType() then
		slot0.id = slot0.group.pid
	else
		slot0.id = slot1
	end

	slot0.configId = slot0.id
	slot0.level = slot0:getConfig("level")
end

slot0_0.GetShipAttrAddition = function(slot0, slot1, slot2)
	slot3 = slot0:getConfig("effect_args")
	slot5 = slot3[2]

	if slot3[1] == slot1 and table.contains(slot5, slot2) then
		return slot0:getConfig("num")
	else
		return 0
	end
end

slot0_0.GetTargetLivness = function(slot0)
	local slot1
	slot1 = slot0:GetNextLevelId()

	if slot1 == 0 then
		return 0
	else
		return pg.guild_technology_template[slot1].need_guild_active
	end
end

slot0_0.ReachTargetLiveness = function(slot0, slot1)
	return slot0:GetTargetLivness() <= slot1:GetLiveness()
end

slot0_0._ReachTargetLiveness_ = function(slot0)
	return slot0:ReachTargetLiveness(getProxy(GuildProxy):getRawData():getMemberById(getProxy(PlayerProxy):getRawData().id))
end

slot0_0.levelUp = function(slot0)
	local slot1
	slot1 = slot0:GetNextLevelId()

	if slot1 ~= 0 then
		slot0:Update(slot1, slot0.group)
	end
end

slot0_0.GetNextLevelId = function(slot0)
	return slot0:getConfig("next_tech")
end

slot0_0.GetLevel = function(slot0)
	return slot0.level
end

slot0_0.isMaxLevel = function(slot0)
	return slot0:GetMaxLevel() <= slot0:GetLevel()
end

slot0_0.CanUpgradeBySelf = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:_ReachTargetLiveness_()
	slot3 = slot0:GetMaxLevel()
	slot2 = slot0:GetLevel() < slot3

	return slot1 and slot2, slot1, slot2
end

slot0_0.GetLivenessOffset = function(slot0)
	return slot0:GetTargetLivness() - getProxy(GuildProxy):getRawData():getMemberById(getProxy(PlayerProxy):getRawData().id):GetLiveness()
end

slot0_0.GetUpgradeType = function(slot0)
	local slot2
	if slot0:CanUpgradeBySelf() then
		return slot0_0.UPGRADE_TYPE_SELF
	else
		slot2 = slot0:GetMaxLevel()

		if slot0:GetLevel() < slot0.group:GetFakeLevel() then
			return slot0_0.UPGRADE_TYPE_PUBLIC
		end
	end

	return false
end

slot0_0.CanUpgrade = function(slot0)
	return slot0:GetUpgradeType() ~= false
end

slot0_0.GetMaxLevel = function(slot0)
	return slot0.group:GetLevel()
end

slot0_0.bindConfigTable = function(slot0)
	return pg.guild_technology_template
end

slot0_0.GetDesc = function(slot0)
	return GuildConst.GET_TECHNOLOGY_DESC(slot0:getConfig("effect_args"), slot0:getConfig("num"))
end

slot0_0.getAddition = function(slot0)
	if slot0:GetLevel() > 0 then
		return slot0:getConfig("num")
	else
		return 0
	end
end

slot0_0.GetConsume = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("contribution_consume")
	slot2 = slot0:getConfig("gold_consume")

	if slot0:IsRiseInPrice() then
		slot3 = slot0:getConfig("contribution_multiple")

		return slot1 * slot3, slot2 * slot3
	else
		return slot1, slot2
	end
end

slot0_0.IsRiseInPrice = function(slot0)
	return slot0:GetUpgradeType() == slot0_0.UPGRADE_TYPE_PUBLIC
end

slot0_0.IsGuildMember = function(slot0)
	return slot0:getConfig("group") == 1
end

return slot0_0
