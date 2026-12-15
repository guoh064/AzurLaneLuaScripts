slot0 = class("RecordActivityPermanentProgressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot8, slot4_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3 = slot2.remasterId
	slot4_1 = slot2.callback
	slot5 = pg.re_map_template[slot3]

	if not slot5 then
		slot4_1()

		return
	end

	slot6_1 = slot5.activity_id
	slot7_1 = BossRushChapterRemasterHelper.GetProgress(slot3)

	if slot7_1 <= 0 then
		slot4_1()

		return
	end

	print(slot6_1, slot7_1)

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(11216, {
		act_id = slot6_1,
		progress = slot7_1
	}, 11217, function (slot0)
		if slot0.result == 0 then
			getProxy(ActivityPermanentProxy):UpdateActivityProgress(slot6_1, slot7_1)
			slot0_1:sendNotification(GAME.RECORD_ACTIVITY_PERMANENT_PROGRESS_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end

		slot4_1()
	end)
end

return slot0
