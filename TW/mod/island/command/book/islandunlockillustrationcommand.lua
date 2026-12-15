slot0 = class("IslandUnlockIllustrationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().ids
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21343, {
		book_ids = slot3_1
	}, 21344, function (slot0)
		local slot1, slot2, slot4
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland():GetBookAgency()
			slot2 = slot1:GetTotalPoints()

			slot1:AddUnlock(slot3_1)

			slot4 = slot1:GetTotalPoints() - slot2

			if slot4 > 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_get_collect_point_success", slot4))
			end

			slot0_1:sendNotification(GAME.ISLAND_UNLOCK_ILLUSTRATION_DONE, {
				dropData = IslandDropHelper.AddItems(slot0),
				ids = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
