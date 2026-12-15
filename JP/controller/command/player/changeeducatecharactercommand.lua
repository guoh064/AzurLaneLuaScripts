slot0 = class("ChangeEducateCharacterCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = slot1:getBody().id
	slot4 = getProxy(PlayerProxy)
	slot4 = slot4:getRawData()
	slot5_1 = slot4:GetEducateCharacter()
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(27041, {
		ending_id = slot3_1
	}, 27042, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			if slot3_1 > 0 and slot5_1 and pg.secretary_special_ship[slot5_1] and pg.secretary_special_ship[slot5_1].group == pg.secretary_special_ship[slot3_1].group and pg.secretary_special_ship[slot3_1].genghuan_word == 1 then
				getProxy(PlayerProxy):setFlag("change_tb", true)
			end

			slot1 = getProxy(PlayerProxy)
			slot2 = slot1:getData()

			slot2:SetEducateCharacter(slot3_1)
			slot1:updatePlayer(slot2)
			slot0_1:sendNotification(GAME.CHANGE_EDUCATE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
