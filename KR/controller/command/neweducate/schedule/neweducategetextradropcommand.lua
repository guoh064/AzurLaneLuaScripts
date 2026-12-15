slot0 = class("NewEducateGetExtraDropCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.scheduleDrops
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29048, {
		id = slot2.id
	}, 29049, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_EXTRA_DROP_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop),
				scheduleDrops = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_GetExtraDrop: " .. slot0.result)
		end
	end)
end

return slot0
