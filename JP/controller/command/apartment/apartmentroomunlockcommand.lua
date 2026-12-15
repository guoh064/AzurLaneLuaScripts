slot0 = class("ApartmentRoomUnlockCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot3_1 = slot1:getBody().roomId
	slot4_1 = pg.dorm3d_rooms[slot3_1]
	slot5_1 = underscore.map(slot4_1.unlock_item, function (slot0)
		return Drop.Create(slot0)
	end)

	if #slot5_1 > 0 and underscore.any(slot5_1, function (slot0)
		return slot0:getOwnedCount() < slot0.count
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("temple_consume_not_enough"))

		return
	end

	slot6_1 = getProxy(ApartmentProxy)

	if slot6_1:getRoom(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips("this room already unlock")

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(28001, {
		room_id = slot3_1
	}, 28002, function (slot0)
		local slot1
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot5_1) do
				reducePlayerOwn(slot5)
			end

			slot1 = ApartmentRoom.New(slot0.room)

			slot6_1:updateRoom(slot1)

			if slot1:isPersonalRoom() then
				slot6_1:updateApartment(Apartment.New({
					daily_favor = 0,
					favor_lv = 1,
					cur_skin = 0,
					favor_exp = 0,
					ship_group = slot1:getPersonalGroupId()
				}))
			end

			(function ()
				local slot0, slot1, slot2
				slot0 = slot4_1.type == 1
				slot1 = slot0 and 4 or 2
				slot2 = ""

				if not slot0 then
					slot2 = table.concat(slot4_1.character, ",")
				end

				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataRoom(slot3_1, slot1, slot2))
			end)()

			if not DORM_LOCK_INS then
				getProxy(Dorm3dInsProxy):HandleInsData(slot0.ins)
			end

			slot0_1:sendNotification(GAME.APARTMENT_ROOM_UNLOCK_DONE, {
				roomId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
