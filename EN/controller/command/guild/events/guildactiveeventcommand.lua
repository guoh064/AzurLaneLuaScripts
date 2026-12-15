slot0 = class("GuildActiveEventCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot4, slot6, slot8, slot3_1, slot5_1, slot7_1
	slot3_1 = getProxy(GuildProxy)
	slot4 = slot1:getBody().eventId

	if not slot0_1:ExistEvent(slot4) then
		return
	end

	if not slot0_1:NotExistActiveEvent() then
		return
	end

	if not slot0_1:IsAnim() then
		return
	end

	slot5_1 = slot3_1:getData()
	slot6 = slot5_1:GetEventById(slot4)
	slot7_1 = slot6:GetConsume()

	if not slot0_1:CheckCapital(slot6, slot7_1) then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(61001, {
		chapter_id = slot4
	}, 61002, function (slot0)
		if slot0.result == 0 then
			slot5_1:IncActiveEventCnt()
			slot5_1:consumeCapital(slot7_1)
			slot3_1:updateGuild(slot5_1)
			slot0_1:sendNotification(GAME.GUILD_ACTIVE_EVENT_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
