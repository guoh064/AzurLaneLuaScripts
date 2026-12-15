slot0 = class("StartChapterAutoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot8, slot13, slot14, slot3_1, slot4_1, slot6_1, slot9_1, slot10_1, slot11_1, slot12_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.id
	slot5 = slot2.num
	slot6_1 = slot2.ticketNum

	if BeginStageCommand.DockOverload() then
		return
	end

	slot7 = getProxy(ChapterAutoProxy)
	slot8 = slot7:GetRemainTime()

	if slot8 <= 0 or slot8 <= slot7:GetRecord(slot3_1, slot4_1) * (slot5 - 1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_time"))

		return
	end

	if slot7:GetValidTicketCntByType(ChapterAutoTicket.TYPE.MAIN) < slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_resource"))

		return
	end

	slot9_1 = ChapterAutoCommission.GetOnceOil(slot3_1, slot4_1) * slot6_1
	slot10_1 = math.max(0, slot9_1 - slot7:GetOil())

	if getProxy(PlayerProxy):getRawData().oil < slot10_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_resource"))

		return
	end

	slot11_1 = false
	slot12_1 = 0
	slot13 = getProxy(ChapterProxy)

	if slot3_1 == ChapterAutoProxy.TYPE.SLG then
		if slot13:getMapById(slot13:getChapterById(slot4_1, true):getConfig("map")):isRemaster() then
			slot11_1 = true
			slot12_1 = getProxy(ChapterProxy):getRemasterTicketCost()
		end
	elseif slot3_1 == ChapterAutoProxy.TYPE.RUSH then
		slot14 = pg.activity_series_enemy_auto[slot4_1].link_id
		slot12_1 = BossRushChapterRemasterHelper.GetPermanentActivityTicketCost(slot14, slot4_1)
		slot11_1 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot14) ~= nil
	end

	if slot11_1 and slot13.remasterTickets < slot6_1 * slot12_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))

		return
	end

	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(13012, {
		type = slot3_1,
		id = slot4_1,
		num = slot5,
		ticket_num = slot6_1
	}, 13013, function (slot0)
		local slot1, slot3, slot4
		if slot0.result == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_start_tips"))

			slot1 = getProxy(ChapterAutoProxy)

			slot1:SetCommissionList(slot0.chapter_auto_battle_list)
			slot1:AddCostTime(underscore.reduce(slot0.chapter_auto_battle_list, 0, function (slot0, slot1)
				return slot0 + slot1.seconds
			end))
			slot1:ReduceTicketByType(ChapterAutoTicket.TYPE.MAIN, slot6_1)

			if slot10_1 > 0 then
				slot3 = getProxy(PlayerProxy)
				slot4 = slot3:getData()

				slot4:consume({
					oil = slot10_1
				})
				slot3:updatePlayer(slot4)
			end

			slot1:ReduceOil(slot9_1 - slot10_1)

			if slot11_1 then
				slot3 = getProxy(ChapterProxy)
				slot3.remasterTickets = slot3.remasterTickets - slot6_1 * slot12_1
			end

			slot0_1:sendNotification(GAME.START_CHAPTER_AUTO_DONE, {
				isRemaster = slot11_1,
				type = slot3_1,
				id = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("chapter_auto_start_fail", slot0.result))
		end
	end)
end

return slot0
