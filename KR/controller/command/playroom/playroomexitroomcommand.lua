local slot0_0
slot0_0 = class("PlayRoomExitRoomCommand", pm.SimpleCommand)
slot0_0.PLAY_ROOM_EXIT_ROOM_DONE = "PlayRoomExitRoomCommand:PLAY_ROOM_EXIT_ROOM_DONE"

slot0_0.execute = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(IslandProxy)
	slot2_1 = slot2_1:GetIsland()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23011, {
		arg = 1
	}, 23012, function (slot0)
		local slot1
		slot1 = getProxy(PlayRoomProxy)

		slot1:ExitRoom()
		slot1:SetMatchCD(slot0.time)
		existCall(slot1_1:getBody().callback)
		slot0_1:sendNotification(GAME.PLAY_ROOM_EXIT_ROOM_DONE)

		if slot2_1 then
			slot2_1:DispatchEvent(slot0_0.PLAY_ROOM_EXIT_ROOM_DONE)
		end
	end)
end

return slot0_0
