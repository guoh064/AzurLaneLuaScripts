slot0 = class("IslandSelectgiftCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.pos
	slot4_1 = slot2.islandId
	slot5_1 = getProxy(IslandProxy):GetIsland()
	slot6_1 = slot5_1.id == slot4_1

	if not slot6_1 then
		slot7 = getProxy(IslandProxy):GetSharedIsland():GetSignInAgency()

		if slot7:IsFetched(getProxy(PlayerProxy):getRawData().id) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_get_git_tip"))

			return
		end

		if slot7:IsMaxFetchCnt() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_get_git_cnt_tip"))

			return
		end
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21310, {
		island_id = slot4_1,
		pos = slot3
	}, 21311, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0)
			slot2 = slot5_1:GetSignInAgency()

			if slot6_1 then
				slot2:SetFetchCnt()
			else
				slot2:SetOtherFetchCnt()
			end

			slot0_1:sendNotification(GAME.ISLAND_SELECT_GIFT_DONE, {
				dropData = slot1
			})
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandGetGift(slot4_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
