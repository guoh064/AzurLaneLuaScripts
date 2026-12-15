slot0 = class("FetchVoteInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.voteId
	slot4_1 = slot2.callback

	if not slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_error"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(17203, {
		type = slot3_1
	}, 17204, function (slot0)
		getProxy(VoteProxy):AddVoteGroup(slot0, slot3_1)
		slot0_1:sendNotification(GAME.FETCH_VOTE_INFO_DONE)
		slot4_1()
	end)
end

return slot0
