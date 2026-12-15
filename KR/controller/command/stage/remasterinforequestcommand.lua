slot0 = class("RemasterInfoRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(13505, {
		type = 0
	}, 13506, function (slot0)
		local slot1, slot7
		slot1 = getProxy(ChapterProxy).remasterInfo

		for slot5, slot6 in ipairs(slot0.remap_count_list) do
			slot7 = slot6.act_id
			slot7 = slot7 or 0

			if slot1[slot7] and slot1[slot7][slot6.chapter_id] and slot1[slot7][slot6.chapter_id][slot6.pos] then
				slot1[slot7][slot6.chapter_id][slot6.pos].count = slot6.count
				slot1[slot7][slot6.chapter_id][slot6.pos].receive = slot6.flag > 0
			end
		end

		slot0_1:sendNotification(GAME.CHAPTER_REMASTER_INFO_REQUEST_DONE)
	end)
end

return slot0
