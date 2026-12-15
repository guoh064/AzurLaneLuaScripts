slot0 = class("IslandResetSeasonCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().callback
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21024, {
		type = 0
	}, 21025, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()
			slot2 = slot1:GetSeasonAgency()
			slot3 = slot2:GetHighestRank()
			slot4 = slot0.season_review and IslandSeasonReview.New(slot0.season_review)
			slot4 = slot4 or nil

			slot2:Reset(slot4)

			slot5 = slot1:GetInventoryAgency():OnSeasonReset()
			slot6 = IslandDropHelper.AddItems(slot0)
			slot7 = slot4 and slot4:GetRecordData(IslandSeasonReview.KEYS.PT_RANK)
			slot7 = slot7 or 0

			if slot7 ~= 0 and slot7 < slot3 then
				IslandAchievementHelper.OnSeasonReset(slot7)
			end

			existCall(slot3_1)
			IslandSeasonAgency.AddResetData({
				awards = slot6.awards,
				pt = slot5,
				seasonId = slot4 and slot4.id or 0,
				rank = slot7
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
