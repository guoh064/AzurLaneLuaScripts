slot0 = class("ActivityBeUpdatedCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot5, slot6
	slot3 = slot1:getBody().activity

	if ({
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = true,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = true
	})[slot3:getConfig("type")] and slot0:IsLinkVoteAct(slot3) then
		slot5 = ActivityPtData.New(slot3)

		if slot5:CanGetAward() then
			slot6 = slot5:GetCurrTarget()

			slot0:sendNotification(GAME.ACT_NEW_PT, {
				cmd = 4,
				activity_id = slot5:GetId(),
				arg1 = slot6
			})
		end
	end
end

slot0.IsLinkVoteAct = function(slot0, slot1)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.VOTE_ENTRANCE_ACT_ID)

	if slot2 and not slot2:isEnd() then
		return slot1.id == slot2:getConfig("config_client")[1]
	end

	return false
end

return slot0
