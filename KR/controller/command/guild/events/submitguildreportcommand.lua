slot0 = class("SubmitGuildReportCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ids
	slot4_1 = getProxy(GuildProxy)

	if slot4_1:getRawData():getMemberById(getProxy(PlayerProxy):getRawData().id):IsRecruit() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_duty_is_too_low"))

		return
	end

	if _.any(slot3_1, function (slot0)
		return not slot4_1:GetReportById(slot0):CanSubmit()
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_get_report_failed"))

		return
	end

	slot8_1 = slot2.callback
	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(61019, {
		ids = slot3_1
	}, 61020, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)

			for slot5, slot6 in ipairs(slot3_1) do
				slot4_1:GetReportById(slot6):Submit()
			end

			slot0_1:sendNotification(GAME.SUBMIT_GUILD_REPORT_DONE, {
				awards = slot1,
				list = slot3_1,
				callback = slot8_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
