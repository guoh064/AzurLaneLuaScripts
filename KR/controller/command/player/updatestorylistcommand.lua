slot0 = class("UpdateStoryListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.storyIds
	slot4_1 = slot2.callback

	if not pg.ConnectionMgr.GetInstance():getConnection() or not pg.ConnectionMgr.GetInstance():isConnected() then
		return
	end

	if not getProxy(PlayerProxy) then
		return
	end

	slot5_1 = pg.NewStoryMgr.GetInstance()
	slot6_1 = {}

	for slot10, slot11 in ipairs(slot3) do
		if not slot5_1:GetPlayedFlag(slot11) then
			table.insert(slot6_1, slot11)
		end
	end

	if #slot6_1 == 0 then
		existCall(slot4_1)

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(11032, {
		story_ids = slot6_1
	}, 11033, function (slot0)
		if slot0.result == 0 then
			slot5_1:SetPlayedFlagList(slot6_1)
			existCall(slot4_1)
			slot0_1:sendNotification(GAME.STORY_UPDATE_LIST_DONE, {
				storyIds = slot6_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
