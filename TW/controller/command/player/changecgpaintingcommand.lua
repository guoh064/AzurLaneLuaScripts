slot0 = class("ChangeCgPaintingCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().id
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11036, {
		id = slot3_1
	}, 11037, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(PlayerProxy):getRawData()
			slot1.cgCharacter = slot3_1

			getProxy(PlayerProxy):updatePlayer(slot1)
		end
	end)
end

return slot0
