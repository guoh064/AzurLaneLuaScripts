local slot0_0
slot0_0 = class("GuildEventReportMediator", import("...base.ContextMediator"))
slot0_0.ON_GET_REPORTS = "GuildEventReportMediator:ON_GET_REPORTS"
slot0_0.ON_SUBMIT_REPORTS = "GuildEventReportMediator:ON_SUBMIT_REPORTS"
slot0_0.GET_REPORT_RANK = "GuildEventReportMediator:GET_REPORT_RANK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GET_REPORT_RANK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GET_GUILD_REPORT_RANK, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_REPORTS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_GUILD_REPORT, {
			ids = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_GET_REPORTS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GET_GUILD_REPORT, {
			callback = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_GUILD_REPORT_DONE,
		GAME.GET_GUILD_REPORT_RANK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_GUILD_REPORT_DONE then
		slot0.viewComponent:UpdateReports(slot3.list)
	elseif slot2 == GAME.GET_GUILD_REPORT_RANK_DONE then
		slot0.viewComponent:OnGetReportRankList(slot3.ranks)
	end
end

return slot0_0
