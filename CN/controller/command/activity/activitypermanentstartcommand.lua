slot0 = class("ActivityPermanentStartCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot7, slot8, slot3_1, slot4_1, slot6_1
	slot3_1 = slot1:getBody().activity_id
	slot4_1 = getProxy(ActivityPermanentProxy)
	slot6_1 = slot4_1
	slot5 = slot4_1.GetActivityTypeById(slot6_1, slot3_1)
	slot6_1 = slot5 and slot4_1:getDoingActivityId(slot5)

	slot7 = function()
		if slot6_1 == slot3_1 then
			slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_START_DONE, {
				id = slot3_1
			})

			return
		end

		pg.ConnectionMgr.GetInstance():Send(11206, {
			activity_id = slot3_1
		}, 11207, function (slot0)
			if slot0.result == 0 then
				slot4_1:startSelectActivity(slot3_1)
				slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_START_DONE, {
					id = slot3_1
				})
			else
				warning("error permanent")
			end
		end)
	end

	slot8 = function(slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_STOP, {
			activity_id = slot0,
			callback = slot1
		})
	end

	if slot6_1 and slot6_1 ~= slot3_1 then
		slot8(slot6_1, slot7)
	else
		slot7()
	end
end

return slot0
