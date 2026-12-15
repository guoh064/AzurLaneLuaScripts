slot0 = class("ColoringClearCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.id
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(26006, {
		act_id = slot2.activityId,
		id = slot4_1
	}, 26007, function (slot0)
		if slot0.result == 0 then
			getProxy(ColoringProxy):getColorGroup(slot4_1):clearFill()
			slot0_1:sendNotification(GAME.COLORING_CLEAR_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("coloring_clear", slot0.result))
		end
	end)
end

return slot0
