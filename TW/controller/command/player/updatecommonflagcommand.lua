slot0 = class("UpdateCommonFlagCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = tonumber(slot1:getBody().flagID)
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11019, {
		flag_id = slot3_1
	}, 11020, function (slot0)
		local slot1, slot2
		slot1 = getProxy(PlayerProxy)

		if slot1 then
			slot2 = slot1:getData()

			slot2:UpdateCommonFlag(slot3_1, true)
			slot1:updatePlayer(slot2)
		end
	end)
end

return slot0
