slot0 = class("IslandSignInInvitationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot5_1, slot6_1
	slot5_1 = getProxy(IslandProxy):GetIsland():GetSignInAgency()
	slot6_1 = _.select(slot1:getBody().list or {}, function (slot0)
		return not slot5_1:IsInvited(slot0)
	end)

	if #slot6_1 == 0 then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21312, {
		friend_list = slot6_1
	}, 21313, function (slot0)
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot6_1) do
				slot5_1:AddInviter(slot5)
			end

			slot0_1:sendNotification(GAME.ISLAND_SIGN_IN_INVITATION_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_invitation_gift_success"))
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandInvitation(slot6_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
