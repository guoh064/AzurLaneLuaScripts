slot0 = class("ReplaceRivalsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot2_1, slot3_1
	slot2_1 = getProxy(MilitaryExerciseProxy)
	slot3_1 = slot2_1:getSeasonInfo()
	slot4 = slot3_1:getconsumeGem()

	if MAX_REPLACE_RIVAL_COUNT <= slot3_1:getFlashCount() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_refresh_count_insufficient"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(18003, {
		type = 0
	}, 18004, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.target_list) do
				table.insert(slot1, Rival.New(slot6))
			end

			slot2_1:updateRivals(slot1)

			slot3_1 = slot2_1:getSeasonInfo()

			slot3_1:increaseFlashCount()
			slot2_1:updateSeasonInfo(slot3_1)
			slot0_1:sendNotification(GAME.REPLACE_RIVALS_DONE, slot1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
