slot0 = class("AddChapterAutoTimeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type1Num
	slot4_1 = slot2.type3Num
	slot5_1 = slot2.callback
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(13016, {
		ticket_num_1 = slot3_1,
		ticket_num_3 = slot4_1
	}, 13017, function (slot0)
		local slot1
		if slot0.result == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_time_add_success"))

			slot1 = getProxy(ChapterAutoProxy)

			slot1:ReduceTicketByType(ChapterAutoTicket.TYPE.MAIN, slot3_1)
			slot1:ReduceTicketByType(ChapterAutoTicket.TYPE.TIME, slot4_1)
			slot1:AddDailyExtraTime(slot3_1 * pg.gameset.auto_battle_tickect_to_second_type1.key_value + slot4_1 * pg.gameset.auto_battle_tickect_to_second_type3.key_value)
			existCall(slot5_1)
			slot0_1:sendNotification(GAME.ADD_CHAPTER_AUTO_TIME_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("chapter_auto_add_time_fail", slot0.result))
		end
	end)
end

return slot0
