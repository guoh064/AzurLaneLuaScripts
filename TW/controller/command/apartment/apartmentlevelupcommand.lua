slot0 = class("ApartmentLevelUpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot7, slot3_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupId
	slot4 = slot2.triggerId
	slot5_1 = getProxy(ApartmentProxy)
	slot6_1 = slot5_1:getApartment(slot3_1)

	if not slot6_1:canLevelUp() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(28005, {
		ship_group = slot3_1
	}, 28006, function (slot0)
		local slot1
		if slot0.result == 0 then
			local slot2_2
			slot1 = slot5_1

			slot1:ModifyApartment(slot3_1, function (slot0)
				slot0:addLevel()
			end)

			slot1 = slot5_1
			slot6_1 = slot1:getApartment(slot3_1)
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			slot2_2 = slot0_1

			slot2_2:sendNotification(GAME.APARTMENT_LEVEL_UP_DONE, {
				apartment = slot6_1,
				award = slot1
			})

			slot2_2 = slot6_1
			slot2_2 = slot2_2:getLevel()

			_.each(pg.dorm3d_collection_template.all, function (slot0)
				local slot2
				slot2 = pg.dorm3d_collection_template[slot0].unlock

				if slot2[1] ~= 1 then
					return
				end

				if slot2[2] ~= slot2_2 then
					return
				end

				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCollectionItem(slot0, 1))
			end)

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
	end)
end

return slot0
