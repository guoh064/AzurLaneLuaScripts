slot0 = class("IslandFollowerOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot7, slot9, slot2_1, slot3_1, slot4_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.shipId
	slot4_1 = slot2_1.op
	slot5 = getProxy(IslandProxy):GetIsland()
	slot6_1 = slot5:GetFollowerAgency()
	slot7 = slot5:GetCharacterAgency()

	if not slot7:GetShipById(slot3_1) then
		return
	end

	if slot4_1 == IslandConst.FOLLOWER_OP_ADD and not slot7:CanFollowPlayer(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_follower_state_no_normal"))

		return
	end

	if slot4_1 == IslandConst.FOLLOWER_OP_ADD and slot6_1:ReachMaxCnt() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_follower_cnt_max"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(21630, {
		ship_id = slot3_1,
		type = slot4_1
	}, 21631, function (slot0)
		if slot0.result == 0 then
			if slot4_1 == IslandConst.FOLLOWER_OP_ADD then
				slot6_1:AddFollower(slot3_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_follow_success"))
			elseif slot4_1 == IslandConst.FOLLOWER_OP_DEL then
				slot6_1:DelFollower(slot3_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_cancel_follow_success"))
			end

			slot0_1:sendNotification(GAME.ISLAND_FOLLOWER_OP_DONE, slot3_1)

			if slot2_1.callback then
				slot2_1.callback()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
