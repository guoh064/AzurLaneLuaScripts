slot0 = class("GuildGetReportsCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot5, slot6, slot3_1, slot4_1
	slot3_1 = slot1:getBody().callback
	slot4_1 = getProxy(GuildProxy)

	if not slot4_1:ShouldRequestReport() then
		slot5 = slot4_1:GetReports()

		if slot3_1 then
			slot3_1(slot5)
		end

		return
	end

	slot5 = getProxy(GuildProxy)
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(61017, {
		index = slot5:GetMaxReportId()
	}, 61018, function (slot0)
		local slot1, slot7
		slot1 = {}

		for slot5, slot6 in ipairs(slot0.reports) do
			slot7 = nil

			slot4_1:AddReport((slot6.event_type ~= GuildConst.REPORT_TYPE_BOSS or GuildBossReport.New(slot6)) and GuildReport.New(slot6))
		end

		if slot3_1 then
			slot3_1(slot4_1:GetReports())
		end

		slot0_1:sendNotification(GAME.GET_GUILD_REPORT_DONE)
	end)
end

return slot0
