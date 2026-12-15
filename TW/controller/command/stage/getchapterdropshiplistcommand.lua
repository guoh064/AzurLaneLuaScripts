slot0 = class("GetChapterDropShipListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.chapterId
	slot4_1 = slot2.callback

	assert(slot3_1)

	slot5_1 = getProxy(ChapterProxy)

	if not slot5_1.FectchDropShipListFlags then
		slot5_1.FectchDropShipListFlags = {}
	end

	if not slot5_1.FectchDropShipListFlags[slot3_1] then
		slot6 = pg.ConnectionMgr.GetInstance()

		slot6:Send(13109, {
			id = slot3_1
		}, 13110, function (slot0)
			local slot1, slot2, slot3
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.drop_ship_list) do
				table.insert(slot1, slot6)
			end

			slot2 = slot5_1:getChapterById(slot3_1)

			slot2:UpdateDropShipList(slot1)

			slot5_1.FectchDropShipListFlags[slot3_1] = true

			slot5_1:updateChapter(slot2)

			slot3 = slot2:GetDropShipList()

			if slot4_1 then
				slot4_1(slot3)
			end

			slot0_1:sendNotification(GAME.GET_CHAPTER_DROP_SHIP_LIST_DONE, {
				shipIds = slot3
			})
		end)
	else
		slot7 = slot5_1:getChapterById(slot3_1):GetDropShipList()

		if slot4_1 then
			slot4_1(slot7)
		end

		slot0_1:sendNotification(GAME.GET_CHAPTER_DROP_SHIP_LIST_DONE, {
			shipIds = slot7
		})
	end
end

return slot0
