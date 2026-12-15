slot0 = class("MiniGameModifyDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.map
	slot6 = getProxy(MiniGameProxy):GetMiniGameData(slot3)

	for slot10, slot11 in pairs(slot4) do
		slot6:SetRuntimeData(slot10, slot11)
	end

	slot0:sendNotification(GAME.MODIFY_MINI_GAME_DATA_DONE, {
		id = slot3,
		map = slot4
	})
end

return slot0
