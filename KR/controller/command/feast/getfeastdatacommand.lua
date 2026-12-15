slot0 = class("GetFeastDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(26156, {
		act_id = slot2.activityId
	}, 26157, function (slot0)
		local slot1
		if slot0.ret == 0 then
			slot1 = FeastDorm.New({
				id = 4
			}, slot0)

			slot0_1:FixStoryList(slot1)
			getProxy(FeastProxy):SetData(slot1)
			slot0_1:sendNotification(GAME.GET_FEAST_DATA_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0.FixStoryList = function(slot0, slot1)
	local slot3, slot4
	slot3 = {}

	for slot7, slot8 in pairs(slot1:GetInvitedFeastShips()) do
		if slot8:GotTicket() then
			table.insert(slot3, slot8:GetInvitationStory())
		end

		if slot8:GotGift() then
			table.insert(slot3, slot8:GetGiftStory())
		end
	end

	if #slot3 <= 0 then
		return
	end

	slot4 = {}

	for slot8, slot9 in pairs(slot3) do
		if not pg.NewStoryMgr.GetInstance():IsPlayed(slot9) then
			table.insert(slot4, slot9)
		end
	end

	if #slot4 > 0 then
		for slot8, slot9 in ipairs(slot4) do
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot9
			})
		end
	end
end

return slot0
