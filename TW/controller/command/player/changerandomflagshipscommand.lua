slot0 = class("ChangeRandomFlagShipsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot9, slot10, slot11, slot12, slot13, slot3_1, slot4_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.addList
	slot4_1 = slot2.deleteList
	slot5 = {}

	for slot9, slot10 in ipairs({
		{
			slot3_1,
			1
		},
		{
			slot4_1,
			-1
		}
	}) do
		slot11, slot12 = unpack(slot10)

		for slot16, slot17 in ipairs(slot11) do
			slot5[slot17] = defaultValue(slot5[slot17], 0) + slot12
		end
	end

	for slot10, slot11 in ipairs(getProxy(BayProxy):getRandomFlagShipPhantomMarks()) do
		if slot5[slot11] then
			slot5[slot11] = slot5[slot11] + 1
		end
	end

	slot7_1 = {}

	for slot11, slot12 in pairs(slot5) do
		if slot12 == math.clamp(slot12, 0, 1) then
			local slot14_1
			slot13, slot14_1 = ShipPhantom.UnpackMark(slot11)

			table.insert(slot7_1, {
				ship_id = slot13,
				shadow = slot14_1,
				flag = slot12
			})
		end
	end

	slot8_1 = 300
	slot9 = math.ceil(#slot7_1 / slot8_1)
	slot10 = {}

	for slot14_1 = 1, slot9 do
		table.insert(slot10, function (slot0)
			slot0_1:Send(underscore.slice(slot7_1, (slot14_1 - 1) * slot8_1 + 1, slot8_1), slot0)
		end)
	end

	seriesAsync(slot10, function ()
		if #slot3_1 > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("random_ship_custom_mode_add_shadow_complete"))
		end

		if #slot4_1 > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("random_ship_custom_mode_remove_shadow_complete"))
		end

		slot0_1:sendNotification(GAME.CHANGE_RANDOM_SHIPS_DONE)
	end)
end

slot0.Send = function(slot0, slot1_1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(12208, {
		ship_shadow_list = underscore.map(slot1_1, function (slot0)
			return {
				key = slot0.ship_id,
				value1 = slot0.shadow,
				value2 = slot0.flag
			}
		end)
	}, 12209, function (slot0)
		if slot0.result == 0 then
			getProxy(BayProxy):updateRandomFlagShips(slot1_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end

		if slot2_1 then
			slot2_1()
		end
	end)
end

return slot0
