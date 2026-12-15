local slot0_0
slot0_0 = class("ActivityBossPtData", import(".ActivityPtData"))

slot0_0.Ctor = function(slot0, slot1)
	local slot2, slot4, slot5
	slot0_0.super.Ctor(slot0, slot1)

	slot2 = slot1:getDataConfig("link_id")
	slot4 = getProxy(ActivityProxy):getActivityById(slot2):getConfig("config_id")
	slot5 = pg.activity_event_worldboss[slot4]

	assert(slot5, "miss activity_event_worldboss config, ID: " .. slot4)

	slot0.linkID = slot2
	slot0.progress_target = slot5.reward_pt
end

slot0_0.GetBossProgress = function(slot0)
	local slot2
	slot1 = slot0:getTargetLevel()
	slot2 = getProxy(ActivityProxy):getActivityById(slot0.linkID)
	slot3 = 0

	if slot2 and not slot2:isEnd() then
		slot3 = slot2:GetBossHP() or 0
	end

	return slot3, slot0.progress_target[slot1]
end

slot0_0.CanGetAward = function(slot0_1)
	local slot2, slot3
	slot2, slot3 = slot0_1:GetBossProgress()

	return slot0_1:CanGetNextAward() and (function ()
		local slot0, slot1, slot2
		slot0, slot1, slot2 = slot0_1:GetResProgress()

		return slot2 >= 1
	end)() and slot2 <= slot3
end

return slot0_0
