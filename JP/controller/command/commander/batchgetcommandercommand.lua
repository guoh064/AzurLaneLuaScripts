slot0 = class("BatchGetCommanderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot4_1, slot5_1
	slot4_1 = {}
	slot5_1 = {}
	slot6 = {}

	for slot10, slot11_1 in ipairs(slot1:getBody().boxIds) do
		table.insert(slot6, function (slot0_2)
			if slot0_1:CheckFullCapacity() then
				slot0_2()

				return
			end

			slot0_1:sendNotification(GAME.COMMANDER_ON_OPEN_BOX, {
				notify = false,
				id = slot11_1,
				callback = function (slot0)
					if slot0 then
						table.insert(slot4_1, slot0)
						table.insert(slot5_1, slot11_1)
					end

					slot0_2()
				end
			})
		end)
	end

	seriesAsync(slot6, function ()
		slot0_1:sendNotification(GAME.COMMANDER_ON_BATCH_DONE, {
			boxIds = slot5_1,
			commanders = slot4_1
		})
	end)
end

slot0.CheckFullCapacity = function(slot0)
	if getProxy(PlayerProxy):getRawData().commanderBagMax <= getProxy(CommanderProxy):getCommanderCnt() then
		return true
	end

	return false
end

return slot0
