local slot0_0
slot0_0 = class("ChangePlayerIconCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.skinPage
	slot4_1 = slot2.after
	slot5_1 = slot2.callback
	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot6_1:getData()
	slot8_1 = slot7_1:GetShipPhantomMarks()

	if #slot4_1 <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_error"))

		return
	end

	if #slot8_1 == #slot4_1 and underscore.all(underscore.keys(slot4_1), function (slot0)
		return slot8_1[slot0] == slot4_1[slot0]
	end) then
		if slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("change_skin_secretary_ship"))
		end

		existCall(slot5_1)

		return
	end

	for slot12 = #slot4_1, 1, -1 do
		for slot16 = slot12 - 1, 1, -1 do
			print(slot4_1[slot12], slot4_1[slot16])

			if slot4_1[slot12] == slot4_1[slot16] then
				table.remove(slot4_1, slot12)

				break
			end
		end
	end

	slot9_1 = underscore.map(slot4_1, function (slot0)
		slot1, slot2 = ShipPhantom.UnpackMark(slot0)

		return {
			key = slot1,
			value = slot2
		}
	end)
	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(11011, {
		character = slot9_1
	}, 11012, function (slot0)
		if slot0.result == 0 then
			slot0_0.UpdayePlayerCharas(slot7_1, slot9_1)
			slot6_1:updatePlayer(slot7_1)
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inAdmiral")

			if slot3_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("change_skin_secretary_ship"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("player_changePlayerIcon_ok"))
			end

			slot0_1:sendNotification(GAME.CHANGE_PLAYER_ICON_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("player_changePlayerIcon", slot0.result))
		end

		existCall(slot5_1)
	end)
end

slot0_0.UpdayePlayerCharas = function(slot0, slot1)
	slot0.characters = underscore.map(slot1, function (slot0)
		return slot0.key
	end)
	slot0.phantoms = underscore.map(slot1, function (slot0)
		return slot0.value
	end)
	slot0.character = slot0.characters[1]
	slot0.phantomId = slot0.phantoms[1] or 0
	slot2 = ShipPhantom.Change(getProxy(BayProxy):getShipById(slot0.character), slot0.phantoms[1])
	slot0.icon = slot2.configId
	slot0.skinId = slot2:getSkinId()

	getProxy(SettingsProxy):SetNpcFlagShipRecord(slot0.characters)
end

return slot0_0
