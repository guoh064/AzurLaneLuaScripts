local slot0_0
slot0_0 = class("ActivityBossConfig", import("model.vo.BaseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_event_worldboss
end

slot0_0.GetConfigID = function(slot0)
	return slot0.configId
end

slot0_0.Ctor = function(slot0, slot1)
	local slot2
	slot0_0.super.Ctor(slot0, slot1)

	slot2 = slot0:getConfig("extrachallenge_id")

	if slot2 > 0 then
		slot0.spEnemy = ActivityBossSPEnemy.New({
			configId = slot2
		})
	end
end

slot0_0.GetTicketID = function(slot0)
	return slot0:getConfig("ticket")
end

slot0_0.GetBattleTime = function(slot0)
	return slot0:getConfig("time")
end

slot0_0.GetNormalStageIDs = function(slot0)
	return slot0:getConfig("normal_expedition")
end

slot0_0.GetEXStageID = function(slot0)
	return slot0:getConfig("ex_expedition")
end

slot0_0.GetOilLimits = function(slot0)
	return slot0:getConfig("use_oil_limit")
end

slot0_0.GetBossID = function(slot0)
	return slot0:getConfig("boss_id")[1]
end

slot0_0.GetMilestoneRewards = function(slot0)
	return AcessWithinNull(pg.extraenemy_template[slot0:GetBossID()], "reward_display") or {}
end

slot0_0.GetInitTicketPools = function(slot0)
	return slot0:getConfig("normal_expedition_drop_num")
end

slot0_0.GetSPEnemy = function(slot0)
	return slot0.spEnemy
end

slot0_0.GetSPStageID = function(slot0)
	if not slot0.spEnemy then
		return
	end

	return slot0.spEnemy:GetExtraStageId()
end

return slot0_0
