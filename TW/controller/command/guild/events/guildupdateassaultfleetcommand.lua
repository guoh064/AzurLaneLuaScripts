slot0 = class("GuildUpdateAssaultFleetCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot10, slot13, slot18, slot3_1, slot4_1, slot5_1, slot6_1, slot9_1, slot11_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.fleet
	slot4_1 = slot2.callBack
	slot5_1 = getProxy(GuildProxy)
	slot6_1 = slot5_1:getData()
	slot7 = slot6_1:GetActiveEvent()

	if slot7 then
		slot8 = slot7:GetBossMission()

		if slot8 and slot8:IsActive() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_formation_erro_in_boss_battle"))

			return
		end
	end

	slot9_1 = slot6_1:getMemberById(getProxy(PlayerProxy):getRawData().id)
	slot10 = slot9_1:GetExternalAssaultFleet()

	if not slot10 then
		return
	end

	if not slot3_1 then
		return
	end

	if not slot10:AnyShipChanged(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_must_edit_fleet"))

		return
	end

	slot11_1 = {}

	for slot16, slot17 in pairs(slot3_1:GetShipList()) do
		if slot10:PositionIsChanged(slot3_1, slot16) then
			slot18 = GuildAssaultFleet.GetRealId(slot17.id)

			table.insert(slot11_1, {
				pos = slot16,
				shipId = slot18
			})
		end
	end

	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(61003, {
		shipIds = slot11_1
	}, 61004, function (slot0)
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot11_1) do
				slot5_1:UpdatePosCdTime(slot5.pos, pg.TimeMgr.GetInstance():GetServerTime())
			end

			slot9_1:UpdateAssaultFleet(slot3_1)
			slot9_1:UpdateExternalAssaultFleet(slot3_1)
			slot5_1:updateGuild(slot6_1)
			slot0_1:sendNotification(GAME.GUILD_UPDATE_MY_ASSAULT_FLEET_DONE)
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inGuildEvent")
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end

		if slot4_1 then
			slot4_1()
		end
	end)
end

return slot0
