slot0 = class("StartWorldChapterAutoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot9, slot3_1, slot4_1, slot5_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.list
	slot4_1 = slot2.needTicket
	slot5_1 = nowWorld()

	assert(slot5_1.type == World.TypeFull)

	slot6 = getProxy(ChapterAutoProxy)

	if slot4_1 and slot6:GetValidTicketCntByType(ChapterAutoTicket.TYPE.WORLD) < #slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_resource"))

		return
	end

	slot7_1 = 0

	for slot11, slot12 in ipairs(slot3_1) do
		slot7_1 = slot7_1 + ChapterAutoCommission.GetOnceOil(ChapterAutoProxy.TYPE.WORLD, slot12)
	end

	if slot5_1.staminaMgr:GetTotalStamina() < slot7_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_resource"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(13018, {
		map_id_list = slot3_1
	}, 13019, function (slot0)
		local slot1
		if slot0.result == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_start_tips"))

			slot1 = getProxy(ChapterAutoProxy)

			slot1:SetCommissionList(slot0.chapter_auto_battle_list)

			if slot4_1 then
				slot1:ReduceTicketByType(ChapterAutoTicket.TYPE.WORLD, #slot3_1)
			end

			slot5_1 = nowWorld()

			slot5_1.staminaMgr:ConsumeStamina(slot7_1)
			slot0_1:sendNotification(GAME.START_WORLD_CHAPTER_AUTO_DONE, {})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("chapter_auto_start_fail", slot0.result))
		end
	end)
end

return slot0
