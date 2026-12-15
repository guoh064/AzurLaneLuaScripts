slot0 = class("ChangeMedalDisplayCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot7, slot8, slot9, slot3_1, slot4_1
	slot3_1 = slot1:getBody().medalList
	slot4_1 = getProxy(PlayerProxy)
	slot6 = slot4_1:getData().displayTrophyList
	slot7 = 0

	while slot7 < 5 do
		if slot3_1[slot7] ~= slot6[slot7] then
			break
		end

		if slot7 == 5 then
			return
		end

		slot7 = slot7 + 1
	end

	slot8 = {}

	for slot12, slot13 in ipairs(slot3_1) do
		table.insert(slot8, slot13)
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(17401, {
		fixed_const = 1,
		medal_id = slot3_1
	}, 17402, function (slot0)
		if slot0.result == 0 then
			slot4_1:updatePlayerMedalDisplay(slot3_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("change_display_medal_success"))
			slot0_1:sendNotification(GAME.CHANGE_PLAYER_MEDAL_DISPLAY_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
