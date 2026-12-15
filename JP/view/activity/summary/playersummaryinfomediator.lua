local slot0_0
slot0_0 = class("PlayerSummaryInfoMediator", import("...base.ContextMediator"))
slot0_0.GET_PLAYER_SUMMARY_INFO = "PlayerSummaryInfoMediator:GET_PLAYER_SUMMARY_INFO"

slot0_0.register = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = getProxy(ActivityProxy)

	slot0_1:bind(slot0_0.GET_PLAYER_SUMMARY_INFO, function (slot0)
		local slot1
		slot1 = slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY)

		if slot1 and not slot1:isEnd() then
			slot0_1:sendNotification(GAME.GET_PLAYER_SUMMARY_INFO, {
				activityId = slot1.id
			})
		end
	end)
	slot0_1.viewComponent:setActivity(slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY))

	slot3 = getProxy(PlayerProxy)

	slot0_1.viewComponent:setPlayer(slot3:getData())
	slot0_1.viewComponent:setSummaryInfo(slot3:getSummaryInfo())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.GET_PLAYER_SUMMARY_INFO_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.GET_PLAYER_SUMMARY_INFO_DONE then
		slot0.viewComponent:setSummaryInfo(slot3)
		slot0.viewComponent:initSummaryInfo()
	end
end

return slot0_0
