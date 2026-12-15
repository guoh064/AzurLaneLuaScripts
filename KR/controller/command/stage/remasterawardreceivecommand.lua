slot0 = class("RemasterAwardReceiveCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.chapterId
	slot4_1 = slot2.pos
	slot5_1 = slot2.actId
	slot5_1 = slot5_1 or 0
	slot6_1 = getProxy(ChapterProxy)
	slot7 = slot6_1:getRemasterInfo(slot5_1, slot3_1, slot4_1)

	if not slot7 or slot7.receive then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(13507, {
		chapter_id = slot3_1,
		pos = slot4_1,
		act_id = slot5_1
	}, 13508, function (slot0)
		if slot0.result == 0 then
			slot6_1:markRemasterPassReceive(slot3_1, slot4_1, slot5_1)
			slot0_1:sendNotification(GAME.CHAPTER_REMASTER_AWARD_RECEIVE_DONE, PlayerConst.addTranDrop(slot0.drop_list))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
