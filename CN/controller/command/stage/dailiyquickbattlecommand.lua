slot0 = class("DailiyQuickBattleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.dailyLevelId
	slot4_1 = slot2.stageId
	slot5_1 = slot2.cnt
	slot6_1 = getProxy(DailyLevelProxy)

	if pg.expedition_daily_template[slot3_1].limit_time < (slot6_1.data[slot3_1] or 0) + slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("dailyLevel_restCount_notEnough"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(40007, {
		system = SYSTEM_ROUTINE,
		id = slot4_1,
		cnt = slot5_1
	}, 40008, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.reward_list) do
				table.insertto(slot1, PlayerConst.addTranDrop(slot6.drop_list))
				table.insertto(slot1, underscore.map(PlayerConst.addTranDrop(slot6.extra_drop_list or {}), function (slot0)
					slot0.riraty = true

					return slot0
				end))
			end

			slot6_1.data[slot3_1] = (slot6_1.data[slot3_1] or 0) + slot5_1

			slot0_1:sendNotification(GAME.DAILY_LEVEL_QUICK_BATTLE_DONE, {
				awards = slot1,
				stageId = slot4_1,
				dailyLevelId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
