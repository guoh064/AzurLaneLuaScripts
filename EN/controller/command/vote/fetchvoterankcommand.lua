slot0 = class("FetchVoteRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot5, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.voteId
	slot4_1 = slot2.callback
	slot5 = getProxy(VoteProxy):RawGetTempVoteGroup(slot3_1)

	if slot5 and slot5.id == slot3_1 then
		slot4_1()

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(17203, {
		type = slot3_1
	}, 17204, function (slot0)
		getProxy(VoteProxy):AddTempVoteGroup(slot0, slot3_1)
		slot4_1()
	end)
end

return slot0
