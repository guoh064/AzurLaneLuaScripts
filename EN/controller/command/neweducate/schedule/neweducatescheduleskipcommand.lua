slot0 = class("NewEducateScheduleSkipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().id
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(29046, {
		id = slot3_1
	}, 29047, function (slot0)
		local slot3
		if slot0.result == 0 then
			getProxy(NewEducateProxy):GetCurChar():GetFSM():GetState(NewEducateFSM.SYSTEM.PLAN):MarkFinish()

			slot3 = NewEducateDropHelper.HandleDrops(slot0.drop)

			slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_EXTRA_DROP, {
				id = slot3_1,
				scheduleDrops = slot3
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_Schedule_Skip: " .. slot0.result)
		end
	end)
end

return slot0
