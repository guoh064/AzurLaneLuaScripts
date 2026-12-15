slot0 = class("AttireApplyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.type

	if not getProxy(AttireProxy):getAttireFrame(slot4_1, slot3_1) then
		return
	end

	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot6_1:getData()
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(11005, {
		id = slot3_1,
		type = slot4_1
	}, 11006, function (slot0)
		if slot0.result == 0 then
			slot7_1:updateAttireFrame(slot4_1, slot3_1)
			slot6_1:updatePlayer(slot7_1)
			slot0_1:sendNotification(GAME.ATTIRE_APPLY_DONE)
		else
			print(slot0.result)
		end
	end)
end

return slot0
