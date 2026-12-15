slot0 = class("VoteCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot7, slot10, slot4_1, slot5_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3 = slot2.voteId
	slot4_1 = slot2.gid
	slot5_1 = slot2.count
	slot6 = getProxy(VoteProxy)
	slot7 = slot6:GetVoteActivityByConfigId(slot3)

	if not slot7 or slot7:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot8_1 = slot7.id
	slot9_1 = slot6:RawGetVoteGroupByConfigId(slot3)

	if not slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if not slot9_1:IsOpening() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if slot6:GetVotesByConfigId(slot3) < slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("vote_not_enough"))

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(11202, {
		cmd = 1,
		activity_id = slot8_1,
		arg1 = slot3,
		arg2 = slot4_1,
		arg3 = slot5_1,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)
			slot2 = getProxy(ActivityProxy)
			slot3 = slot2:getActivityById(slot8_1)
			slot3.data1 = slot3.data1 - slot5_1
			slot3.data2 = slot3.data2 + slot5_1

			slot2:updateActivity(slot3)
			slot9_1:UpdateVoteCnt(slot4_1, slot5_1)
			slot0_1:sendNotification(GAME.ON_NEW_VOTE_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result])
		end
	end)
end

return slot0
