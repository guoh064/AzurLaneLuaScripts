slot0 = class("BossRushTracingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6, slot8, slot9, slot10, slot11, slot15, slot19, slot4_1, slot7_1, slot12_1, slot13_1, slot16_1, slot17_1, slot18_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2 = slot1.body
	slot3 = slot2.seriesId
	slot4_1 = slot2.actId
	slot5 = getProxy(ActivityProxy):getActivityById(slot4_1)

	if not slot5 then
		return
	end

	slot6 = slot2.mode
	slot7_1 = nil

	if slot5:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB then
		slot7_1 = slot5:GetCollabSeriesData(slot3)
		slot7_1.mode = slot6
		slot3 = slot7_1:GetActivitySeriesID()
	else
		slot7_1 = BossRushSeriesData.New({
			id = slot3,
			actId = slot4_1,
			mode = slot6
		})
	end

	slot8 = slot7_1:GetFleetIds()
	slot9 = slot2.mode
	slot10, slot11 = slot7_1:GetModeFleetIDs(slot9)
	slot12_1 = slot7_1:GetFleets(slot10)
	slot13_1 = slot7_1:GetFleets(slot11)[1]

	if slot13_1:isEmpty() then
		table.remove(slot11)
	end

	slot16_1 = slot7_1:GetOilCost()
	slot15 = (function ()
		local slot0, slot1, slot3, slot5, slot6, slot4_2
		slot0 = 0
		slot1 = nil
		slot3 = slot7_1:GetOilLimit()
		slot4_2 = pg.battle_cost_template[(slot7_1.__cname ~= "CollabrateBossRushSeriesData" or SYSTEM_BOSS_RUSH_COLLABRATE) and (slot7_1:GetType() ~= BossRushSeriesData.TYPE.EXTRA or SYSTEM_BOSS_RUSH_EX) and SYSTEM_BOSS_RUSH].oil_cost > 0

		slot5 = function(slot0, slot1)
			local slot2
			slot2 = 0

			if slot4_2 then
				slot2 = slot0:GetCostSum().oil

				if slot1 > 0 then
					slot2 = math.min(slot1, slot2)
				end
			end

			return slot2
		end

		slot6 = #slot7_1:GetExpeditionIds()
		slot0 = slot5(slot13_1, slot3[2]) * slot6

		for slot10 = 1, slot6 do
			slot0 = slot0 + slot5(slot12_1[slot10] or slot12_1[1], slot3[1])
		end

		return slot0
	end)() + slot16_1

	if getProxy(PlayerProxy):getRawData().oil < slot15 then
		if not ItemTipPanel.ShowOilBuyTip(slot15) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))
		end

		return
	end

	slot17_1 = slot2.remasterTicketCost
	slot17_1 = slot17_1 or BossRushChapterRemasterHelper.GetPermanentActivityTicketCost(slot4_1, slot2.seriesId)
	slot18_1 = getProxy(ChapterProxy)

	if slot17_1 > 0 and slot18_1.remasterTickets < slot17_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))
		slot0_1:sendNotification(GAME.BOSSRUSH_TRACE_ERROR)

		return
	end

	slot19 = pg.ConnectionMgr.GetInstance()

	slot19:Send(11202, {
		cmd = 1,
		activity_id = slot4_1,
		arg1 = slot3,
		arg2 = slot9,
		arg_list = slot10,
		arg_list2 = slot11
	}, 11203, function (slot0)
		local slot2
		if slot0.result == 0 then
			getProxy(ActivityProxy):getActivityById(slot4_1):SetSeriesData(slot7_1)

			if slot16_1 > 0 then
				slot2 = getProxy(PlayerProxy):getRawData()

				slot2:consume({
					oil = slot16_1
				})
				getProxy(PlayerProxy):updatePlayer(slot2)
			end

			if slot17_1 > 0 then
				slot18_1:updateRemasterTicketsNum(slot18_1.remasterTickets - slot17_1)
			end

			(function ()
				local slot0
				slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_EXTRA_BOSSRUSH_RANK)

				if not slot0 then
					return
				end

				slot0:ResetLast()
				getProxy(ActivityProxy):updateActivity(slot0)
			end)()
			slot0_1:sendNotification(GAME.BOSSRUSH_TRACE_DONE, slot7_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			slot0_1:sendNotification(GAME.BOSSRUSH_TRACE_ERROR, slot0.result)
		end
	end)
end

return slot0
