slot0 = class("CollabrateBossRushRequestDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1.body.actId
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(26081, {
		act_id = slot3_1
	}, 26082, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(ActivityProxy):getActivityById(slot3_1)
			slot2 = {}

			for slot6, slot7 in ipairs(slot0.boss_list) do
				slot2[slot7.id] = {
					hpRate = slot7.boss_hp,
					deathTimeStamp = slot7.death,
					trafficPerHour = slot7.hour_traffic,
					damagePerHour = slot7.hour_off
				}
			end

			slot1:UpdateCollabrateBossData(slot2)
			getProxy(ActivityProxy):updateActivity(slot1)
			slot0_1:sendNotification(GAME.COLLABRATE_BOSS_RUSH_REQUEST_DATA_DONE, slot0.result)
		end
	end)
end

return slot0
