slot0 = class("MainRequestNPCShipSequence")

slot0.Execute = function(slot0, slot1)
	local slot2, slot6
	slot2 = {}
	slot6 = ActivityConst.ACTIVITY_TYPE_NPC_COLLECTION

	for slot6, slot7_1 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot6)) do
		local slot8_1
		slot8_1 = slot7_1:GetConfigClientSetting("story_id")

		if noEmptyStr(slot8_1) and not pg.NewStoryMgr.GetInstance():IsPlayed(slot8_1) then
			table.insert(slot2, function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot8_1, slot0, true, true)
			end)
		end

		if slot7_1.data1 == 0 then
			table.insert(slot2, function (slot0)
				pg.m02:sendNotification(GAME.FETCH_NPC_SHIP_ACTIVITY, {
					activity_id = slot7_1.id,
					callback = slot0
				})
			end)
		end
	end

	seriesAsync(slot2, slot1)
end

return slot0
