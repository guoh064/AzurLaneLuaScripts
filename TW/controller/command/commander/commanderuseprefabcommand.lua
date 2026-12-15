slot0 = class("CommanderUsePrefabCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.fleetId
	slot5_1 = getProxy(FleetProxy):getFleetById(slot4_1)
	slot6_1 = getProxy(CommanderProxy):getPrefabFleetById(slot2.pid)

	if slot6_1:isEmpty() or slot6_1:isSame(slot5_1:getCommanders()) then
		return
	end

	seriesAsync({
		function (slot0)
			if slot5_1:getCommanderByPos(1) then
				slot0_1:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
					commanderId = 0,
					pos = 1,
					fleetId = slot4_1,
					callback = slot0
				})
			else
				slot0()
			end
		end,
		function (slot0)
			if slot5_1:getCommanderByPos(2) then
				slot0_1:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
					commanderId = 0,
					pos = 2,
					fleetId = slot4_1,
					callback = slot0
				})
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1
			slot1 = slot6_1:getCommanderByPos(1)

			if slot1 then
				slot0_1:sendNotification(GAME.SELECT_FLEET_COMMANDER, {
					pos = 1,
					fleetId = slot4_1,
					commanderId = slot1.id,
					callback = slot0
				})
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1
			slot1 = slot6_1:getCommanderByPos(2)

			if slot1 then
				slot0_1:sendNotification(GAME.SELECT_FLEET_COMMANDER, {
					pos = 2,
					fleetId = slot4_1,
					commanderId = slot1.id,
					callback = slot0
				})
			else
				slot0()
			end
		end
	}, function ()
		slot0_1:sendNotification(GAME.USE_COMMANDER_PREFBA_DONE)
	end)
end

return slot0
